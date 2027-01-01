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
import androidx.work.ExistingWorkPolicy
import androidx.work.ExperimentalWorkRequestBuilderApi
import androidx.work.NetworkType
import androidx.work.OneTimeWorkRequest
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

        val SYNC_TASK_TYPES = setOf(
            TaskType.SYNC_CALENDAR,
            TaskType.SYNC_DM_NOTIFICATIONS,
            TaskType.SYNC_GRADE_NOTIFICATIONS,
            TaskType.SYNC_HOMEWORK_NOTIFICATIONS,
            TaskType.SYNC_MENU_NOTIFICATIONS,
            TaskType.SYNC_NEWS_NOTIFICATIONS,
            TaskType.SYNC_TIMETABLE_NOTIFICATIONS
        )

        fun syncConstraints(taskType: TaskType, syncType: SyncType): Constraints = when (syncType) {
            SyncType.COMPLETE -> Constraints(
                requiredNetworkType = NetworkType.CONNECTED,
                requiresCharging = false,
                requiresBatteryNotLow = true,
                requiresDeviceIdle = false,
                requiresStorageNotLow = false
            )

            SyncType.LUNCH -> when (taskType) {
                TaskType.SYNC_MENU_NOTIFICATIONS -> Constraints(
                    requiredNetworkType = NetworkType.CONNECTED,
                    requiresCharging = false,
                    requiresBatteryNotLow = false,
                    requiresDeviceIdle = false,
                    requiresStorageNotLow = false
                )

                else -> Constraints(
                    requiredNetworkType = NetworkType.UNMETERED,
                    requiresCharging = false,
                    requiresBatteryNotLow = true,
                    requiresDeviceIdle = false,
                    requiresStorageNotLow = false
                )
            }

            SyncType.BREAK_TIME -> when (taskType) {
                TaskType.SYNC_MENU_NOTIFICATIONS, TaskType.SYNC_GRADE_NOTIFICATIONS, TaskType.SYNC_TIMETABLE_NOTIFICATIONS, TaskType.SYNC_HOMEWORK_NOTIFICATIONS -> Constraints(
                    requiredNetworkType = NetworkType.CONNECTED,
                    requiresCharging = false,
                    requiresBatteryNotLow = false,
                    requiresDeviceIdle = false,
                    requiresStorageNotLow = false
                )

                else -> Constraints(
                    requiredNetworkType = NetworkType.UNMETERED,
                    requiresCharging = false,
                    requiresBatteryNotLow = true,
                    requiresDeviceIdle = false,
                    requiresStorageNotLow = false
                )
            }

            SyncType.PAUSE -> when (taskType) {
                TaskType.SYNC_MENU_NOTIFICATIONS, TaskType.SYNC_GRADE_NOTIFICATIONS, TaskType.SYNC_TIMETABLE_NOTIFICATIONS -> Constraints(
                    requiredNetworkType = NetworkType.CONNECTED,
                    requiresCharging = false,
                    requiresBatteryNotLow = false,
                    requiresDeviceIdle = false,
                    requiresStorageNotLow = false
                )

                else -> Constraints(
                    requiredNetworkType = NetworkType.UNMETERED,
                    requiresCharging = false,
                    requiresBatteryNotLow = true,
                    requiresDeviceIdle = false,
                    requiresStorageNotLow = false
                )
            }
        }

        fun scheduleSync(
            context: Context, accountUid: String, triggerTime: Long, type: SyncType
        ) {
            val am = context.getSystemService<AlarmManager>() ?: return

            val pi = PendingIntent.getBroadcast(
                context, 0, Intent().apply {
                    setClass(context, SyncBroadcastReceiver::class.java)

                    putExtra(KEY_ACCOUNT_UID, accountUid)
                    putExtra(KEY_SYNC_TYPE, type.raw)
                }, PendingIntent.FLAG_CANCEL_CURRENT or PendingIntent.FLAG_IMMUTABLE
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
        val syncType = SyncType.ofRaw(intent.extras?.getInt(KEY_SYNC_TYPE) ?: SyncType.COMPLETE.raw) ?: SyncType.COMPLETE
        val wm = WorkManager.getInstance(context)

        for (taskType in SYNC_TASK_TYPES) {
            val req = OneTimeWorkRequestBuilder<BackgroundWorker>().run {
                addTag(REGULAR_SYNC_WORK)
                addTag(taskType.ordinal.toString())

                setBackoffCriteria(BackoffPolicy.EXPONENTIAL, 30.seconds.toJavaDuration())
                setBackoffForSystemInterruptions()
                setConstraints(
                    syncConstraints(taskType, syncType)
                )
                setExpedited(OutOfQuotaPolicy.RUN_AS_NON_EXPEDITED_WORK_REQUEST)

                setInputData(
                    workDataOf(
                        BackgroundWorker.KEY_DATA to TaskRequestKt.bundle {
                            requests.add(taskRequest {
                                type = taskType
                                if (accountUid != null) {
                                    accountRestriction.add(accountUid)
                                }
                                perAccountTimeRestriction = duration {
                                    seconds = 45
                                }
                            })
                        }.toByteArray()
                    )
                )

                build()
            }

            wm.enqueueUniqueWork(
                REGULAR_SYNC_WORK + "_" + (accountUid ?: "all") + "_" + taskType.ordinal.toString(),
                ExistingWorkPolicy.KEEP,
                req
            )
        }

        wm.enqueue(OneTimeWorkRequestBuilder<BackgroundWorker>().run {
            setBackoffCriteria(BackoffPolicy.EXPONENTIAL, 30.seconds.toJavaDuration())
            setConstraints(Constraints(requiredNetworkType = NetworkType.CONNECTED))
            setExpedited(OutOfQuotaPolicy.RUN_AS_NON_EXPEDITED_WORK_REQUEST)

            setInputData(
                workDataOf(
                    BackgroundWorker.KEY_DATA to TaskRequestKt.bundle {
                        requests.add(taskRequest {
                            type = TaskType.SCHEDULE_TASKS
                            if (accountUid != null) {
                                accountRestriction.add(accountUid)
                            }
                            perAccountTimeRestriction = duration {
                                seconds = 45
                            }
                        })
                    }.toByteArray()
                )
            )

            build()
        })
    }
}