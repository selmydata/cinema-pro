package com.sonyericsson.cameracommon.storage;

import android.content.Context;
import android.net.Uri;
import com.sonyericsson.cameracommon.constants.CommonConstants;
import com.sonymobile.cinemapro.CinemaProApplication;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.common.util.FileUtils;
import com.sonymobile.cinemapro.common.util.PerfLog;
import com.sonymobile.cinemapro.common.util.ThreadUtil;
import com.sonymobile.cinemapro.common.util.storage.GrantCheckResult;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import com.sonymobile.cinemapro.common.util.storage.StorageUtil;
import java.util.concurrent.Callable;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Future;

/* JADX INFO: loaded from: classes.dex */
public class DcfPathBuilder {
    public static final String TAG = "DcfPathBuilder";
    private ExecutorService mScanExecutor = ThreadUtil.buildExecutor(CinemaProApplication.getContext(), CommonConstants.THREAD_SCAN_STORAGE);
    private Future<?> mScanFuture;

    private enum ScanResultState {
        SCAN_SUCCEEDED,
        SCAN_FAILED
    }

    private static class ScanResult {
        final ScanResultState resultState;

        ScanResult(ScanResultState scanResultState) {
            this.resultState = scanResultState;
        }
    }

    public void startScan(Context context, StorageType storageType) {
        if (CamLog.VERBOSE) {
            CamLog.m77d("startScan is called: " + storageType);
        }
        synchronized (this) {
            Future<?> future = this.mScanFuture;
            if (future != null) {
                if (future.isDone()) {
                    if (CamLog.VERBOSE) {
                        CamLog.m77d("Discard previous unread scan result. " + storageType);
                    }
                    this.mScanFuture = null;
                } else {
                    if (CamLog.VERBOSE) {
                        CamLog.m77d("Now scanning. Ignore: " + storageType);
                    }
                    return;
                }
            }
            if (this.mScanFuture == null) {
                this.mScanFuture = this.mScanExecutor.submit(new ScanTask(context, storageType));
                if (CamLog.VERBOSE) {
                    CamLog.m77d("Scan has submitted: " + storageType);
                }
            }
        }
    }

    class ScanTask implements Callable<ScanResult> {
        private Context mContext;
        private StorageType mStorageType;

        public ScanTask(Context context, StorageType storageType) {
            this.mContext = context;
            this.mStorageType = storageType;
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // java.util.concurrent.Callable
        public ScanResult call() {
            ScanResultState scanResultState;
            if (CamLog.VERBOSE) {
                CamLog.m77d("ScanTask in: " + this.mStorageType);
            }
            if (CamLog.VERBOSE) {
                CamLog.m77d("start: " + System.currentTimeMillis());
            }
            PerfLog.DCF_PATH_BUILDER_SCAN.begin();
            Uri documentUri = FileUtils.getDocumentUri(this.mContext, this.mStorageType, "");
            if (documentUri == null || !FileUtils.isDirectory(this.mContext, documentUri)) {
                CamLog.m79e("Scan failed.");
                scanResultState = ScanResultState.SCAN_FAILED;
            } else {
                scanResultState = ScanResultState.SCAN_SUCCEEDED;
            }
            PerfLog.DCF_PATH_BUILDER_SCAN.end();
            if (CamLog.VERBOSE) {
                CamLog.m77d("end  : " + System.currentTimeMillis());
            }
            if (CamLog.VERBOSE) {
                CamLog.m77d("ScanTask out:" + this.mStorageType);
            }
            return new ScanResult(scanResultState);
        }
    }

    public static boolean checkWritable(Context context, Uri uri) {
        if (FileUtils.isDirectory(context, uri) && C08131.f146xbafa03db[StorageUtil.checkStorageWritable(context, uri).ordinal()] == 1) {
            return FileUtils.canWrite(context, uri);
        }
        return false;
    }

    /* JADX INFO: renamed from: com.sonyericsson.cameracommon.storage.DcfPathBuilder$1 */
    static /* synthetic */ class C08131 {

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$common$util$storage$GrantCheckResult */
        static final /* synthetic */ int[] f146xbafa03db;

        static {
            int[] iArr = new int[GrantCheckResult.values().length];
            f146xbafa03db = iArr;
            try {
                iArr[GrantCheckResult.GRANTED.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f146xbafa03db[GrantCheckResult.UNGRANTED.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f146xbafa03db[GrantCheckResult.READ_ONLY.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
        }
    }
}
