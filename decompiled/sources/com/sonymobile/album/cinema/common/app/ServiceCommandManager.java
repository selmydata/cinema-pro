package com.sonymobile.album.cinema.common.app;

import android.app.Service;
import android.content.Intent;
import java.lang.ref.WeakReference;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/* JADX INFO: loaded from: classes.dex */
public class ServiceCommandManager {
    private final Service mService;
    private final ExecutorService mSignalQueue = Executors.newSingleThreadExecutor();

    public interface Command {
        void done();

        void setCommandListener(CommandListener commandListener);
    }

    public interface CommandListener {
        void onStopCommand(Intent intent, int i, int i2);
    }

    public ServiceCommandManager(Service service) {
        this.mService = service;
    }

    public Command newCommand(Intent intent, int i, int i2) {
        CommandImpl commandImpl = new CommandImpl(this.mService, intent, i, i2);
        this.mSignalQueue.submit(commandImpl);
        return commandImpl;
    }

    public void destroy() {
        this.mSignalQueue.shutdownNow();
    }

    private static class CommandImpl implements Command, Runnable {
        private final CountDownLatch mCountDownLatch = new CountDownLatch(1);
        private final int mFlags;
        private final Intent mIntent;
        private volatile WeakReference<CommandListener> mListener;
        private final WeakReference<Service> mService;
        private final int mStartId;

        CommandImpl(Service service, Intent intent, int i, int i2) {
            this.mService = new WeakReference<>(service);
            this.mIntent = intent;
            this.mFlags = i;
            this.mStartId = i2;
        }

        @Override // com.sonymobile.album.cinema.common.app.ServiceCommandManager.Command
        public void setCommandListener(CommandListener commandListener) {
            this.mListener = new WeakReference<>(commandListener);
        }

        @Override // com.sonymobile.album.cinema.common.app.ServiceCommandManager.Command
        public void done() {
            this.mCountDownLatch.countDown();
        }

        @Override // java.lang.Runnable
        public void run() {
            Service service;
            try {
                this.mCountDownLatch.await();
                CommandListener commandListener = this.mListener.get();
                if (commandListener != null) {
                    commandListener.onStopCommand(this.mIntent, this.mFlags, this.mStartId);
                }
                service = this.mService.get();
                if (service == null) {
                    return;
                }
            } catch (InterruptedException unused) {
                service = this.mService.get();
                if (service == null) {
                    return;
                }
            } catch (Throwable th) {
                Service service2 = this.mService.get();
                if (service2 != null) {
                    service2.stopSelf(this.mStartId);
                }
                throw th;
            }
            service.stopSelf(this.mStartId);
        }
    }
}
