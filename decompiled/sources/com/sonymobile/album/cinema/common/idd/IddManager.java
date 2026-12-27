package com.sonymobile.album.cinema.common.idd;

import android.content.Context;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.os.Message;
import android.util.Log;
import com.sonyericsson.idd.api.Idd;
import com.sonyericsson.idd.probe.android.camera.CinemaProArchive;
import com.sonymobile.cinemapro.common.util.CinemaProPreferences;

/* JADX INFO: loaded from: classes.dex */
public final class IddManager {
    private static final String IDD_CLASS_NAME = "com.sonyericsson.idd.api.Idd";
    private static final String IDD_METHOD_NAME = "addEvent";
    public static final String UNKNOWN = "unknown";
    private static IddManager sInstance;
    private boolean mEnableSendIdd = true;
    private Handler mHandler;
    private boolean mIsSupported;
    private final boolean mLogEnabled;
    private final String mTag;

    public static void init(Context context, String str, boolean z) {
        if (sInstance == null) {
            sInstance = new IddManager(context.getApplicationContext(), str, z);
            if (z) {
                Log.i(str, "IddManager#init: IDD manager has been initialized.");
            }
        }
        sInstance.mEnableSendIdd = CinemaProPreferences.getPrivacyPolicyValue(context);
    }

    public static void send(IddEvent iddEvent) {
        IddManager iddManager = sInstance;
        if (iddManager == null || !iddManager.mEnableSendIdd) {
            return;
        }
        iddManager.sendInternal(iddEvent);
    }

    public static void log(String str) {
        IddManager iddManager = sInstance;
        if (iddManager != null) {
            iddManager.logInternal(str);
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:56:0x00c7  */
    public static CinemaProArchive.CinemaArchiveCommon.ScreenName getProbeScreenName(String str) {
        switch (str.toLowerCase()) {
            case "cinema_camera":
                return CinemaProArchive.CinemaArchiveCommon.ScreenName.CAMERA;
            case "album_drawer":
                return CinemaProArchive.CinemaArchiveCommon.ScreenName.ALBUM;
            case "app_shortcut":
                return CinemaProArchive.CinemaArchiveCommon.ScreenName.APP_SHORTCUT;
            case "top":
                return CinemaProArchive.CinemaArchiveCommon.ScreenName.TOP;
            case "project_list":
                return CinemaProArchive.CinemaArchiveCommon.ScreenName.PROJECT_LIST;
            case "project_picker":
                return CinemaProArchive.CinemaArchiveCommon.ScreenName.PROJECT_PICKER;
            case "clip_list":
                return CinemaProArchive.CinemaArchiveCommon.ScreenName.CLIP_LIST;
            case "clip_screen_grab_list":
                return CinemaProArchive.CinemaArchiveCommon.ScreenName.CLIP_SCREEN_GRAB_LIST;
            case "final_film_list":
                return CinemaProArchive.CinemaArchiveCommon.ScreenName.FINAL_FILM_LIST;
            case "final_film_screen_grab_list":
                return CinemaProArchive.CinemaArchiveCommon.ScreenName.FINAL_FILM_SCREEN_GRAB_LIST;
            case "clip_player":
                return CinemaProArchive.CinemaArchiveCommon.ScreenName.CLIP_PLAYER;
            case "clip_screen_grab_player":
                return CinemaProArchive.CinemaArchiveCommon.ScreenName.CLIP_SCREEN_GRAB_PLAYER;
            case "final_film_player":
                return CinemaProArchive.CinemaArchiveCommon.ScreenName.FINAL_FILM_PLAYER;
            case "final_film_screen_grab_player":
                return CinemaProArchive.CinemaArchiveCommon.ScreenName.FINAL_FILM_SCREEN_GRAB_PLAYER;
            case "clip_editor":
                return CinemaProArchive.CinemaArchiveCommon.ScreenName.CLIP_EDITOR;
            case "final_film_editor":
                return CinemaProArchive.CinemaArchiveCommon.ScreenName.FINAL_FILM_EDITOR;
            case "unknown":
            default:
                return CinemaProArchive.CinemaArchiveCommon.ScreenName.UNKNOWN;
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:23:0x004c  */
    public static CinemaProArchive.CinemaArchiveCommon.ContentType getProbeContentType(String str) {
        byte b;
        switch (str.toLowerCase()) {
            case "final_film_screen_grab":
                b = 3;
                break;
            case "final_film":
                b = 1;
                break;
            case "project":
                b = 4;
                break;
            case "unknown":
                b = 5;
                break;
            case "clip_screen_grab":
                b = 2;
                break;
            case "clip":
                b = 0;
                break;
            default:
                b = -1;
                break;
        }
        if (b == 0) {
            return CinemaProArchive.CinemaArchiveCommon.ContentType.CLIP;
        }
        if (b == 1) {
            return CinemaProArchive.CinemaArchiveCommon.ContentType.FINAL_FILM;
        }
        if (b == 2) {
            return CinemaProArchive.CinemaArchiveCommon.ContentType.CLIP_SCREEN_GRAB;
        }
        if (b == 3) {
            return CinemaProArchive.CinemaArchiveCommon.ContentType.FINAL_FILM_SCREEN_GRAB;
        }
        if (b == 4) {
            return CinemaProArchive.CinemaArchiveCommon.ContentType.PROJECT;
        }
        return CinemaProArchive.CinemaArchiveCommon.ContentType.CONTENTTYPE_UNKNOWN;
    }

    private IddManager(Context context, String str, boolean z) {
        this.mTag = str;
        this.mLogEnabled = z;
        HandlerThread handlerThread = new HandlerThread("IddManagerThread") { // from class: com.sonymobile.album.cinema.common.idd.IddManager.1
            @Override // android.os.HandlerThread
            protected void onLooperPrepared() {
                super.onLooperPrepared();
                IddManager iddManager = IddManager.this;
                iddManager.mIsSupported = iddManager.isIddSupported();
            }
        };
        handlerThread.start();
        Looper looper = handlerThread.getLooper();
        if (looper == null) {
            handlerThread.quit();
        } else {
            this.mHandler = new Handler(looper, new Handler.Callback() { // from class: com.sonymobile.album.cinema.common.idd.IddManager.2
                @Override // android.os.Handler.Callback
                public boolean handleMessage(Message message) {
                    if (!IddManager.this.mIsSupported || message.obj == null) {
                        return true;
                    }
                    IddManager.this.addAppData((IddEvent) message.obj);
                    return true;
                }
            });
        }
    }

    private void sendInternal(IddEvent iddEvent) {
        this.mHandler.obtainMessage(0, iddEvent).sendToTarget();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean isIddSupported() {
        try {
            Class.forName(IDD_CLASS_NAME).getMethod(IDD_METHOD_NAME, Object.class);
            return true;
        } catch (LinkageError | ReflectiveOperationException unused) {
            if (this.mLogEnabled) {
                Log.i(this.mTag, "IddManager#isIddSupported: IDD not supported.");
            }
            return false;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void addAppData(IddEvent iddEvent) {
        try {
            Idd.addEvent(iddEvent.getProbeEvent());
            if (this.mLogEnabled) {
                Log.d(this.mTag, iddEvent.getProbeDump());
            }
        } catch (NoClassDefFoundError e) {
            if (this.mLogEnabled) {
                Log.e(this.mTag, Log.getStackTraceString(e));
            }
        } catch (RuntimeException unused) {
        }
    }

    private void logInternal(String str) {
        if (this.mLogEnabled) {
            Log.i(this.mTag, str);
        }
    }
}
