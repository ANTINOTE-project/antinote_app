package fr.antinote.antinote_app.sync

import android.app.AlarmManager
import android.app.PendingIntent
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.os.Build
import androidx.core.content.getSystemService
import androidx.work.BackoffPolicy
import androidx.work.Constraints
import androidx.work.ExperimentalWorkRequestBuilderApi
import androidx.work.NetworkType
import androidx.work.OneTimeWorkRequestBuilder
import androidx.work.OutOfQuotaPolicy
import androidx.work.WorkManager
import androidx.work.workDataOf
import com.google.protobuf.duration
import fr.antinote.antinote_app.pigeon_posts.SyncType
import fr.antinote.antinote_app.proto.TaskRequestKt
import fr.antinote.antinote_app.proto.TaskType
import fr.antinote.antinote_app.proto.taskRequest
import fr.antinote.antinote_app.tasks.BackgroundWorker
import kotlin.time.Duration.Companion.seconds
import kotlin.time.toJavaDuration

class SyncBroadcastReceiver : BroadcastReceiver() {
    companion object {
        const val REGULAR_SYNC_WORK = "r"
        const val KEY_ACCOUNT_UID = "a"
        const val KEY_SYNC_TYPE = "t"

        fun syncTaskTypes(type: SyncType): Set<TaskType> = when(type) {
            SyncType.COMPLETE -> SYNC_TASK_TYPES
            SyncType.LUNCH -> setOf(
                TaskType.SYNC_MENU_NOTIFICATIONS
            )
            SyncType.BREAK_TIME -> setOf(
//                TODO
            )
            SyncType.PAUSE -> TODO()
        }

        val SYNC_TASK_TYPES = setOf(
            TaskType.SYNC_CALENDAR,
            TaskType.SYNC_DM_NOTIFICATIONS,
            TaskType.SYNC_GRADE_NOTIFICATIONS,
            TaskType.SYNC_HOMEWORK_NOTIFICATIONS,
            TaskType.SYNC_MENU_NOTIFICATIONS,
            TaskType.SYNC_NEWS_NOTIFICATIONS,
            TaskType.SYNC_TIMETABLE_NOTIFICATIONS
        )

        fun scheduleSync(
            context: Context,
            accountUid: String,
            triggerTime: Long,
            type: SyncType
        ) {
            val am = context.getSystemService<AlarmManager>() ?: return

            val pi = PendingIntent.getBroadcast(
                context,
                0,
                Intent().apply {
                    setClass(context, SyncBroadcastReceiver::class.java)

                    putExtra(KEY_ACCOUNT_UID, accountUid)
                    putExtra(KEY_SYNC_TYPE, type.raw)
                },
                PendingIntent.FLAG_CANCEL_CURRENT or PendingIntent.FLAG_IMMUTABLE
            )

            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S && am.canScheduleExactAlarms()) {
                am.setExactAndAllowWhileIdle(
                    AlarmManager.RTC_WAKEUP, triggerTime, pi
                )
            } else {
                am.setAndAllowWhileIdle(AlarmManager.RTC_WAKEUP, triggerTime, pi)
            }
        }
    }

    @OptIn(ExperimentalWorkRequestBuilderApi::class)
    override fun onReceive(context: Context, intent: Intent) {
        // When the account UID is null, it's an on boot received call.
        val accountUid = intent.extras?.getString(KEY_ACCOUNT_UID);

        val req = OneTimeWorkRequestBuilder<BackgroundWorker>().run {
            addTag(REGULAR_SYNC_WORK)

            setBackoffCriteria(BackoffPolicy.EXPONENTIAL, 30.seconds.toJavaDuration())
            setBackoffForSystemInterruptions()
            setConstraints(
                Constraints(
                    requiredNetworkType = NetworkType.CONNECTED,
                    requiresCharging = false,
                    requiresBatteryNotLow = true,
                    requiresDeviceIdle = false,
                    requiresStorageNotLow = false
                )
            )
            setExpedited(OutOfQuotaPolicy.RUN_AS_NON_EXPEDITED_WORK_REQUEST)

            setInputData(
                workDataOf(
                    BackgroundWorker.KEY_DATA to TaskRequestKt.bundle {
                        for (syncTaskType in SYNC_TASK_TYPES) requests.add(taskRequest {
                            type = syncTaskType
                            if(accountUid != null) {
                                accountRestriction.add(accountUid)
                            }
                            perAccountTimeRestriction = duration {
                                seconds = 60
                            }
                        })
                    }.toByteArray()
                )
            )

            build()
        }

        WorkManager.getInstance(context).enqueue(listOf(req))
    }
}