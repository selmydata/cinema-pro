package com.sonymobile.album.cinema.util;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.Context;
import androidx.core.app.NotificationCompat;
import com.sonymobile.album.cinema.C0877R;

/* JADX INFO: loaded from: classes.dex */
public class NotificationUtils {
    public static final String CHANNEL_ID_CINEMA_CLIP_COMBINE = "0600_cinema_clip_combine";
    public static final int NOTIFICATION_ID_CINEMA_CLIP_COMBINE_ERROR = 1;
    public static final int NOTIFICATION_ID_VIDEO_COMBINE_SERVICE = 13;

    public static Notification create(Context context, String str, int i, String str2, String str3, PendingIntent pendingIntent) {
        return new NotificationCompat.Builder(context, str).setSmallIcon(i).setContentTitle(str2).setContentText(str3).setContentIntent(pendingIntent).build();
    }

    public static void notify(Context context, String str, int i, int i2, String str2, String str3, PendingIntent pendingIntent) {
        NotificationManager notificationManager = (NotificationManager) context.getSystemService("notification");
        if (notificationManager != null) {
            notificationManager.notify(i, new NotificationCompat.Builder(context, str).setSmallIcon(i2).setContentTitle(str2).setContentText(str3).setContentIntent(pendingIntent).build());
        }
    }

    public static void cancel(Context context, int i) {
        NotificationManager notificationManager = (NotificationManager) context.getSystemService("notification");
        if (notificationManager != null) {
            notificationManager.cancel(i);
        }
    }

    public static boolean createNotificationChannel(Context context) {
        NotificationManager notificationManager = (NotificationManager) context.getSystemService("notification");
        if (notificationManager == null) {
            return false;
        }
        if (notificationManager.getNotificationChannel(CHANNEL_ID_CINEMA_CLIP_COMBINE) != null) {
            return true;
        }
        NotificationChannel notificationChannel = new NotificationChannel(CHANNEL_ID_CINEMA_CLIP_COMBINE, context.getString(C0877R.string.cinema_arch_rec_notification_channel_title_creating_process_txt), 2);
        notificationChannel.setDescription(context.getString(C0877R.string.f165x1ac6af03));
        notificationManager.createNotificationChannel(notificationChannel);
        return true;
    }
}
