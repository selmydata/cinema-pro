package com.sonymobile.album.cinema.p003ui.common;

import android.content.Context;
import android.database.ContentObserver;
import android.database.Cursor;
import android.net.Uri;
import androidx.core.os.CancellationSignal;
import androidx.core.os.OperationCanceledException;
import androidx.loader.content.AsyncTaskLoader;
import androidx.loader.content.Loader;
import com.sonymobile.cinemapro.common.util.PermissionUtils;
import com.sonymobile.cinemapro.common.util.database.OptCursor;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import com.sonymobile.cinemapro.common.util.storage.StorageUtil;

/* JADX INFO: loaded from: classes.dex */
public abstract class BaseItemLoader<D> extends AsyncTaskLoader<D> {
    private CancellationSignal mCancellationSignal;
    private OptCursor mCursor;
    private final Object mCursorLock;
    private final ContentObserver mForceLoadContentObserver;
    private boolean mIsLoading;
    private boolean mIsSkipped;
    private Uri mNotificationUri;
    private D mResult;
    private StorageType mStorageType;

    protected abstract Cursor query(Context context, CancellationSignal cancellationSignal);

    protected abstract D readCursor(OptCursor optCursor);

    public BaseItemLoader(Context context, Uri uri, StorageType storageType) {
        super(context);
        this.mForceLoadContentObserver = new Loader.ForceLoadContentObserver();
        this.mCursorLock = new Object();
        this.mNotificationUri = uri;
        this.mStorageType = storageType;
    }

    @Override // androidx.loader.content.AsyncTaskLoader, androidx.loader.content.Loader
    protected void onForceLoad() {
        if (!this.mIsLoading) {
            this.mIsLoading = true;
            synchronized (this.mCursorLock) {
                OptCursor optCursor = this.mCursor;
                if (optCursor != null && !optCursor.isClosed()) {
                    this.mCursor.unregisterContentObserver(this.mForceLoadContentObserver);
                    this.mCursor.close();
                }
                this.mCursor = null;
            }
            this.mResult = null;
            super.onForceLoad();
            return;
        }
        this.mIsSkipped = true;
    }

    @Override // androidx.loader.content.AsyncTaskLoader
    public D loadInBackground() {
        CancellationSignal cancellationSignal;
        if (!PermissionUtils.hasStoragePermission(getContext())) {
            return null;
        }
        synchronized (this.mCursorLock) {
            if (this.mCursor == null) {
                synchronized (this) {
                    if (isLoadInBackgroundCanceled()) {
                        throw new OperationCanceledException();
                    }
                    cancellationSignal = new CancellationSignal();
                    this.mCancellationSignal = cancellationSignal;
                }
                if (StorageUtil.isStorageMounted(getContext(), this.mStorageType)) {
                    try {
                        OptCursor optCursor = new OptCursor(query(getContext(), cancellationSignal));
                        this.mCursor = optCursor;
                        if (this.mNotificationUri != null) {
                            optCursor.setNotificationUri(getContext().getContentResolver(), this.mNotificationUri);
                        }
                        this.mCursor.registerContentObserver(this.mForceLoadContentObserver);
                        synchronized (this) {
                            this.mCancellationSignal = null;
                        }
                    } catch (Throwable th) {
                        synchronized (this) {
                            this.mCancellationSignal = null;
                            throw th;
                        }
                    }
                }
            }
        }
        return readCursor(this.mCursor);
    }

    @Override // androidx.loader.content.AsyncTaskLoader
    public void cancelLoadInBackground() {
        super.cancelLoadInBackground();
        synchronized (this) {
            CancellationSignal cancellationSignal = this.mCancellationSignal;
            if (cancellationSignal != null) {
                cancellationSignal.cancel();
            }
            this.mIsSkipped = false;
        }
    }

    @Override // androidx.loader.content.Loader
    public void deliverResult(D d) {
        this.mIsLoading = false;
        if (isReset()) {
            return;
        }
        this.mResult = d;
        if (d != null && PermissionUtils.hasStoragePermission(getContext())) {
            super.deliverResult(d);
        }
        if (this.mIsSkipped) {
            this.mIsSkipped = false;
            forceLoad();
        }
    }

    @Override // androidx.loader.content.Loader
    protected void onStartLoading() {
        D d;
        if (takeContentChanged() || (d = this.mResult) == null) {
            forceLoad();
        } else {
            deliverResult(d);
        }
    }

    @Override // androidx.loader.content.Loader
    protected void onStopLoading() {
        cancelLoad();
    }

    @Override // androidx.loader.content.Loader
    protected void onReset() {
        super.onReset();
        onStopLoading();
        synchronized (this.mCursorLock) {
            OptCursor optCursor = this.mCursor;
            if (optCursor != null && !optCursor.isClosed()) {
                this.mCursor.unregisterContentObserver(this.mForceLoadContentObserver);
                this.mCursor.close();
            }
            this.mCursor = null;
        }
        this.mResult = null;
    }
}
