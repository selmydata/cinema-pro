package com.sonyericsson.album.video.player.controller;

import android.content.Context;
import android.net.Uri;
import com.sonyericsson.album.video.common.FileDecoder;
import com.sonyericsson.album.video.common.Logger;
import com.sonymobile.cinemapro.common.util.FileUtils;
import java.io.File;

/* JADX INFO: loaded from: classes.dex */
public final class SrtCacheManager {
    private static final String DECODED_SUBTITLE_CACHE_DIR = "subtitle";

    private SrtCacheManager() {
    }

    public static String getSrtPath(Context context, Uri uri) {
        if (context == null || uri == null) {
            throw new IllegalArgumentException("Args cannnot be null");
        }
        File cachedFile = getCachedFile(context, uri);
        if (cachedFile == null) {
            return null;
        }
        if (cachedFile.exists()) {
            return cachedFile.getAbsolutePath();
        }
        delete(cachedFile.getParentFile());
        return FileDecoder.decodeToUTF8(context, uri, DECODED_SUBTITLE_CACHE_DIR);
    }

    private static File getCachedFile(Context context, Uri uri) {
        String name;
        File externalCacheDir = context.getExternalCacheDir();
        if (externalCacheDir == null || (name = FileUtils.getName(context, uri)) == null) {
            return null;
        }
        return new File(new File(externalCacheDir, DECODED_SUBTITLE_CACHE_DIR), name);
    }

    private static void delete(File file) {
        File[] fileArrListFiles;
        if (file == null || !file.exists()) {
            return;
        }
        if (file.isFile()) {
            if (file.delete()) {
                return;
            }
            Logger.m70w("Cannot delete file: " + file.getAbsolutePath());
        } else {
            if (!file.isDirectory() || (fileArrListFiles = file.listFiles()) == null) {
                return;
            }
            for (File file2 : fileArrListFiles) {
                delete(file2);
            }
        }
    }
}
