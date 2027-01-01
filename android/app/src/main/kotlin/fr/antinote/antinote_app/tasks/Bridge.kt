package fr.antinote.antinote_app.tasks

import android.content.Context
import android.os.Build
import android.widget.Toast
import androidx.core.app.NotificationChannelCompat
import androidx.core.app.NotificationChannelGroupCompat
import androidx.core.app.NotificationManagerCompat
import fr.antinote.antinote_app.R
import fr.antinote.antinote_app.pigeon_posts.NativeTaskBridge
import fr.antinote.antinote_app.pigeon_posts.SyncType
import fr.antinote.antinote_app.pigeon_posts.TaskMessageType
import fr.antinote.antinote_app.pigeon_posts.dmNotificationChannel
import fr.antinote.antinote_app.pigeon_posts.gradesNotificationChannel
import fr.antinote.antinote_app.pigeon_posts.homeworkNotificationChannel
import fr.antinote.antinote_app.pigeon_posts.menusNotificationChannel
import fr.antinote.antinote_app.pigeon_posts.newsNotificationChannel
import fr.antinote.antinote_app.pigeon_posts.timetableNotificationChannel
import fr.antinote.antinote_app.sync.SyncBroadcastReceiver

class Bridge(val applicationContext: Context) : NativeTaskBridge {
    companion object {
        const val NOTIFICATION_CHANNEL_GROUP_DEFAULT_ID = "fr.antinote.antinote_app.channels"

        fun destroyNotificationChannels(context: Context, accountUid: String) {
            val manager = NotificationManagerCompat.from(context)
            manager.deleteNotificationChannelGroup(NOTIFICATION_CHANNEL_GROUP_DEFAULT_ID + "_" + accountUid)
        }
    }

    override fun displayMessage(messageType: TaskMessageType) {
        Toast.makeText(
            applicationContext, when (messageType) {
                TaskMessageType.MISSING_CALENDAR_PERMISSION -> R.string.calendar_permission_message
                TaskMessageType.MISSING_NOTIFICATION_PERMISSION -> R.string.notification_permission_message
            }, Toast.LENGTH_SHORT
        ).show()
    }

    override fun initNotificationChannels(accountUid: String, accountName: String) {
        val groupId = NOTIFICATION_CHANNEL_GROUP_DEFAULT_ID + "_" + accountUid
        val manager = NotificationManagerCompat.from(applicationContext)

        manager.createNotificationChannelGroup(NotificationChannelGroupCompat.Builder(groupId).run {
            setName(accountName)
            setDescription(applicationContext.getString(R.string.notification_group_description))

            build()
        })

        manager.createNotificationChannelsCompat(
            listOf(
                NotificationChannelCompat.Builder(
                    timetableNotificationChannel + "_" + accountUid,
                    NotificationManagerCompat.IMPORTANCE_MAX
                ).run {
                    setName(applicationContext.getString(R.string.timetable_channel_name))
                    setDescription(applicationContext.getString(R.string.timetable_channel_description))

                    setGroup(groupId)

                    build()
                },
                NotificationChannelCompat.Builder(
                    newsNotificationChannel + "_" + accountUid,
                    NotificationManagerCompat.IMPORTANCE_DEFAULT
                ).run {
                    setName(applicationContext.getString(R.string.news_channel_name))
                    setDescription(applicationContext.getString(R.string.news_channel_description))

                    setGroup(groupId)

                    build()
                },
                NotificationChannelCompat.Builder(
                    dmNotificationChannel + "_" + accountUid,
                    NotificationManagerCompat.IMPORTANCE_HIGH
                ).run {
                    setName(applicationContext.getString(R.string.discussion_channel_name))
                    setDescription(applicationContext.getString(R.string.discussion_channel_description))

                    setGroup(groupId)

                    build()
                },
                NotificationChannelCompat.Builder(
                    homeworkNotificationChannel + "_" + accountUid,
                    NotificationManagerCompat.IMPORTANCE_HIGH
                ).run {
                    setName(applicationContext.getString(R.string.homework_channel_name))
                    setDescription(applicationContext.getString(R.string.homework_channel_description))

                    setGroup(groupId)

                    build()
                },
                NotificationChannelCompat.Builder(
                    gradesNotificationChannel + "_" + accountUid,
                    NotificationManagerCompat.IMPORTANCE_DEFAULT
                ).run {
                    setName(applicationContext.getString(R.string.grade_channel_name))
                    setDescription(applicationContext.getString(R.string.grade_channel_description))

                    setGroup(groupId)

                    build()
                },
                NotificationChannelCompat.Builder(
                    menusNotificationChannel + "_" + accountUid,
                    NotificationManagerCompat.IMPORTANCE_LOW
                ).run {
                    setName(applicationContext.getString(R.string.menu_channel_name))
                    setDescription(applicationContext.getString(R.string.menu_channel_description))

                    setGroup(groupId)

                    build()
                },

                )
        )
    }

    override fun scheduleSync(accountUid: String, timestamp: Long, type: SyncType) {
        SyncBroadcastReceiver.scheduleSync(applicationContext, accountUid, timestamp, type)
    }
}