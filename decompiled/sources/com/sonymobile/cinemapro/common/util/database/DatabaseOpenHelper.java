package com.sonymobile.cinemapro.common.util.database;

import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteException;
import java.io.Closeable;
import java.io.File;

/* JADX INFO: loaded from: classes.dex */
public abstract class DatabaseOpenHelper implements AutoCloseable, Closeable {
    protected SQLiteDatabase mDatabase;
    private final String mDatabasePath;
    private final SQLiteDatabase.OpenParams.Builder mOpenParams;
    private final int mVersion;

    protected void onConfigure(SQLiteDatabase sQLiteDatabase) {
    }

    protected void onCreate(SQLiteDatabase sQLiteDatabase) {
    }

    protected void onDowngrade(SQLiteDatabase sQLiteDatabase, int i, int i2) {
    }

    protected void onOpen(SQLiteDatabase sQLiteDatabase) {
    }

    protected void onUpgrade(SQLiteDatabase sQLiteDatabase, int i, int i2) {
    }

    public DatabaseOpenHelper(String str, int i) {
        SQLiteDatabase.OpenParams.Builder builder = new SQLiteDatabase.OpenParams.Builder();
        this.mOpenParams = builder;
        this.mDatabasePath = str;
        this.mVersion = i;
        builder.addOpenFlags(268435456);
        builder.addOpenFlags(0);
    }

    public SQLiteDatabase.OpenParams.Builder getOpenParams() {
        return this.mOpenParams;
    }

    public synchronized SQLiteDatabase open() throws SQLiteException {
        File file = new File(this.mDatabasePath);
        if (!file.getParentFile().exists() || (file.exists() && !file.isFile())) {
            throw new SQLiteException("Database path is incorrect.");
        }
        SQLiteDatabase sQLiteDatabase = this.mDatabase;
        if (sQLiteDatabase != null && sQLiteDatabase.isOpen()) {
            this.mDatabase.acquireReference();
            return this.mDatabase;
        }
        SQLiteDatabase sQLiteDatabaseOpenDatabase = SQLiteDatabase.openDatabase(file, this.mOpenParams.build());
        this.mDatabase = sQLiteDatabaseOpenDatabase;
        try {
            if (sQLiteDatabaseOpenDatabase.isReadOnly()) {
                throw new SQLiteException("read-only database.");
            }
            onConfigure(this.mDatabase);
            initializeDatabaseIfNeeded(this.mDatabase, this.mVersion);
            onOpen(this.mDatabase);
            return this.mDatabase;
        } catch (Throwable th) {
            if (this.mDatabase.isOpen()) {
                this.mDatabase.close();
            }
            this.mDatabase = null;
            throw th;
        }
    }

    public synchronized String getDatabasePath() {
        return this.mDatabasePath;
    }

    @Override // java.lang.AutoCloseable, java.io.Closeable
    public synchronized void close() {
        SQLiteDatabase sQLiteDatabase = this.mDatabase;
        if (sQLiteDatabase != null) {
            if (sQLiteDatabase.isOpen()) {
                this.mDatabase.releaseReference();
            }
            if (!this.mDatabase.isOpen()) {
                this.mDatabase = null;
            }
        }
    }

    private void initializeDatabaseIfNeeded(SQLiteDatabase sQLiteDatabase, int i) {
        int version = sQLiteDatabase.getVersion();
        if (version != i) {
            sQLiteDatabase.beginTransaction();
            try {
                if (version == 0) {
                    onCreate(sQLiteDatabase);
                } else if (version < i) {
                    onUpgrade(sQLiteDatabase, version, i);
                } else {
                    onDowngrade(sQLiteDatabase, version, i);
                }
                sQLiteDatabase.setVersion(i);
                sQLiteDatabase.setTransactionSuccessful();
                sQLiteDatabase.endTransaction();
            } catch (Throwable th) {
                sQLiteDatabase.endTransaction();
                throw th;
            }
        }
    }
}
