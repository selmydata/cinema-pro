package com.sonyericsson.album.idd.common;

import android.content.Context;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.os.Message;
import android.util.Log;
import com.sonyericsson.idd.api.Idd;
import com.sonyericsson.idd.probe.android.camera.CinemaProArchive;
import java.util.LinkedList;

/* JADX INFO: loaded from: classes.dex */
public final class DataSenderManager {
    private static final String LOG_TAG = "DataSenderManager";
    public static final String UNKNOWN = "unknown";
    private static final DataSenderManager sInstance = new DataSenderManager();
    private static final Object sLock = new Object();
    private boolean mEnableSendIdd = true;
    private DataHandler mHandler;
    private HandlerThread mHandlerThread;

    private class DataHandler extends Handler {
        private static final String IDD_CLASS_NAME = "com.sonyericsson.idd.api.Idd";
        private static final String IDD_METHOD_NAME = "addEvent";
        private static final int INIT_MESSAGE = 100;
        private static final int SEND_DATA_MESSAGE = 200;
        private final LinkedList<IddEvent> mEventQueue;
        private Boolean sIddSupport;

        public DataHandler(Looper looper) {
            super(looper);
            this.mEventQueue = new LinkedList<>();
            this.sIddSupport = null;
        }

        @Override // android.os.Handler
        public void handleMessage(Message message) {
            int i = message.what;
            if (i != 100) {
                if (i == 200) {
                    if (message.obj == null) {
                        return;
                    }
                    IddEvent iddEvent = (IddEvent) message.obj;
                    Boolean bool = this.sIddSupport;
                    if (bool == null) {
                        this.mEventQueue.offer(iddEvent);
                        return;
                    }
                    if (bool.booleanValue()) {
                        try {
                            Log.d(DataSenderManager.LOG_TAG, iddEvent.getProbeDump());
                            Idd.addEvent(iddEvent.getProbeEvent());
                            return;
                        } catch (Exception e) {
                            Log.e(DataSenderManager.LOG_TAG, "IDDException: " + e);
                            return;
                        }
                    }
                    return;
                }
                super.handleMessage(message);
                return;
            }
            if (this.sIddSupport != null || message.obj == null) {
                return;
            }
            Boolean boolInitInternal = initInternal((Context) message.obj);
            this.sIddSupport = boolInitInternal;
            if (!boolInitInternal.booleanValue()) {
                return;
            }
            while (true) {
                IddEvent iddEventPollLast = this.mEventQueue.pollLast();
                if (iddEventPollLast == null) {
                    return;
                } else {
                    sendMessageAtFrontOfQueue(obtainMessage(200, iddEventPollLast));
                }
            }
        }

        private Boolean initInternal(Context context) {
            Boolean bool = new Boolean(checkIddSupportedPlatform());
            if (!bool.booleanValue()) {
                synchronized (DataSenderManager.sLock) {
                    DataSenderManager.this.mHandler.removeCallbacksAndMessages(null);
                    DataSenderManager.this.mHandlerThread.quit();
                    DataSenderManager.this.mHandlerThread = null;
                    DataSenderManager.this.mHandler = null;
                }
                this.mEventQueue.clear();
            }
            return bool;
        }

        private boolean checkIddSupportedPlatform() {
            try {
                Class.forName(IDD_CLASS_NAME).getMethod(IDD_METHOD_NAME, Object.class);
                return true;
            } catch (ClassNotFoundException | ExceptionInInitializerError | LinkageError | NoSuchMethodException unused) {
                Log.d(DataSenderManager.LOG_TAG, "Not supported");
                return false;
            } catch (Throwable th) {
                Log.d(DataSenderManager.LOG_TAG, "Not supported");
                throw th;
            }
        }
    }

    private DataSenderManager() {
        HandlerThread handlerThread = new HandlerThread("DataSenderManagerThread");
        this.mHandlerThread = handlerThread;
        handlerThread.start();
        Looper looper = this.mHandlerThread.getLooper();
        if (looper != null) {
            this.mHandler = new DataHandler(looper);
            return;
        }
        Log.e(LOG_TAG, "Could not start thread");
        this.mHandler = null;
        this.mHandlerThread.quit();
        this.mHandlerThread = null;
    }

    public static DataSenderManager getInstance() {
        return sInstance;
    }

    public void init(Context context) {
        synchronized (sLock) {
            DataHandler dataHandler = this.mHandler;
            if (dataHandler != null) {
                dataHandler.sendMessage(dataHandler.obtainMessage(100, context));
            }
        }
    }

    public void sendEvent(IddEvent iddEvent) {
        if (this.mEnableSendIdd) {
            synchronized (sLock) {
                DataHandler dataHandler = this.mHandler;
                if (dataHandler != null) {
                    dataHandler.sendMessage(dataHandler.obtainMessage(200, iddEvent));
                }
            }
        }
    }

    public void setIddEnabled(boolean z) {
        this.mEnableSendIdd = z;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:56:0x00c7  */
    public CinemaProArchive.CinemaArchiveCommon.ScreenName getProbeScreenName(String str) {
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
    public CinemaProArchive.CinemaArchiveCommon.ContentType getProbeContentType(String str) {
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

    public void log(String str) {
        Log.i(LOG_TAG, str);
    }
}
