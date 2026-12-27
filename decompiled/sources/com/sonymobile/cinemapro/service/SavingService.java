package com.sonymobile.cinemapro.service;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.Service;
import android.content.Intent;
import android.os.IBinder;
import com.sonyericsson.album.video.common.Constants;
import com.sonymobile.cinemapro.C1007R;
import com.sonymobile.cinemapro.common.util.CamLog;
import java.util.Timer;
import java.util.TimerTask;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: SavingService.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(m88d1 = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0007\u0018\u0000 \u00112\u00020\u0001:\u0002\u0011\u0012B\u0005¢\u0006\u0002\u0010\u0002J\u0014\u0010\u0005\u001a\u0004\u0018\u00010\u00062\b\u0010\u0007\u001a\u0004\u0018\u00010\bH\u0016J\b\u0010\t\u001a\u00020\nH\u0016J\"\u0010\u000b\u001a\u00020\f2\b\u0010\u0007\u001a\u0004\u0018\u00010\b2\u0006\u0010\r\u001a\u00020\f2\u0006\u0010\u000e\u001a\u00020\fH\u0016J\b\u0010\u000f\u001a\u00020\nH\u0002J\b\u0010\u0010\u001a\u00020\nH\u0002R\u0010\u0010\u0003\u001a\u0004\u0018\u00010\u0004X\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006\u0013"}, m89d2 = {"Lcom/sonymobile/cinemapro/service/SavingService;", "Landroid/app/Service;", "()V", "selfTimer", "Ljava/util/Timer;", "onBind", "Landroid/os/IBinder;", Constants.INTENT, "Landroid/content/Intent;", "onDestroy", "", "onStartCommand", "", "flags", "startId", "startSelfTimer", "stopSelfTimer", "Companion", "StopSavingServiceTask", "SomcCinemaPro_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
public final class SavingService extends Service {
    public static final int NOTIFICATION_ID = 1;
    private static final String NOTIFICATION_ID_NAME = "cinemapro_foregroundservice";
    private static final long SLEEP_TIME_MILLIS = 60000;
    private Timer selfTimer;

    @Override // android.app.Service
    public IBinder onBind(Intent intent) {
        return null;
    }

    @Override // android.app.Service
    public void onDestroy() {
        super.onDestroy();
        stopSelfTimer();
    }

    @Override // android.app.Service
    public int onStartCommand(Intent intent, int flags, int startId) {
        Object systemService = getSystemService("notification");
        Intrinsics.checkNotNull(systemService, "null cannot be cast to non-null type android.app.NotificationManager");
        NotificationManager notificationManager = (NotificationManager) systemService;
        String string = getString(C1007R.string.cinema_rec_notification_channel_title_saving_process_txt);
        Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
        String string2 = getString(C1007R.string.cinema_rec_notification_channel_description_saving_process_txt);
        Intrinsics.checkNotNullExpressionValue(string2, "getString(...)");
        if (notificationManager.getNotificationChannel(NOTIFICATION_ID_NAME) == null) {
            NotificationChannel notificationChannel = new NotificationChannel(NOTIFICATION_ID_NAME, string, 2);
            notificationChannel.setDescription(string2);
            notificationManager.createNotificationChannel(notificationChannel);
        }
        Notification.Builder builder = new Notification.Builder(this, NOTIFICATION_ID_NAME);
        builder.setContentTitle(getString(C1007R.string.cinema_rec_notification_title_saving_in_progress_txt));
        builder.setContentText(getString(C1007R.string.cinema_rec_notification_text_saving_in_progress_txt));
        builder.setSmallIcon(C1007R.drawable.cine_notification_app_icn);
        builder.setForegroundServiceBehavior(1);
        Notification notificationBuild = builder.build();
        Intrinsics.checkNotNullExpressionValue(notificationBuild, "build(...)");
        try {
            startForeground(1, notificationBuild, 64);
        } catch (RuntimeException e) {
            CamLog.m84w("start SavingService failed.", e);
        }
        startSelfTimer();
        return 1;
    }

    private final void startSelfTimer() {
        if (this.selfTimer == null) {
            Timer timer = new Timer(true);
            this.selfTimer = timer;
            Intrinsics.checkNotNull(timer);
            timer.schedule(new StopSavingServiceTask(this), SLEEP_TIME_MILLIS);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final synchronized void stopSelfTimer() {
        Timer timer = this.selfTimer;
        if (timer != null) {
            Intrinsics.checkNotNull(timer);
            timer.cancel();
            Timer timer2 = this.selfTimer;
            Intrinsics.checkNotNull(timer2);
            timer2.purge();
            this.selfTimer = null;
        }
    }

    /* JADX INFO: compiled from: SavingService.kt */
    @Metadata(m88d1 = {"\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0000\b\u0002\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0002\u0010\u0004J\b\u0010\u0005\u001a\u00020\u0006H\u0016R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u0007"}, m89d2 = {"Lcom/sonymobile/cinemapro/service/SavingService$StopSavingServiceTask;", "Ljava/util/TimerTask;", "savingService", "Lcom/sonymobile/cinemapro/service/SavingService;", "(Lcom/sonymobile/cinemapro/service/SavingService;)V", "run", "", "SomcCinemaPro_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
    private static final class StopSavingServiceTask extends TimerTask {
        private final SavingService savingService;

        public StopSavingServiceTask(SavingService savingService) {
            Intrinsics.checkNotNullParameter(savingService, "savingService");
            this.savingService = savingService;
        }

        @Override // java.util.TimerTask, java.lang.Runnable
        public void run() {
            this.savingService.stopSelfTimer();
            this.savingService.stopSelf();
        }
    }
}
