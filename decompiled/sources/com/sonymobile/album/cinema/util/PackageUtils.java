package com.sonymobile.album.cinema.util;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.content.pm.Signature;
import android.graphics.drawable.Drawable;
import android.support.v4.media.session.PlaybackStateCompat;
import java.io.IOException;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public class PackageUtils {
    public static boolean validateSignatures(Context context, String str, Set<String> set) {
        try {
            PackageInfo packageInfo = context.getPackageManager().getPackageInfo(str, PackageManager.PackageInfoFlags.of(134217728L));
            Signature[] apkContentsSigners = packageInfo.signingInfo != null ? packageInfo.signingInfo.getApkContentsSigners() : null;
            if (apkContentsSigners == null) {
                return false;
            }
            HashGenerator hashGenerator = new HashGenerator("sha256");
            for (Signature signature : apkContentsSigners) {
                if (set.contains(hashGenerator.generateHash(signature.toByteArray()))) {
                    return true;
                }
            }
            return false;
        } catch (PackageManager.NameNotFoundException | IOException unused) {
        }
    }

    public static boolean isActivityAvailable(Context context, Intent intent) {
        return context.getPackageManager().resolveActivity(intent, PackageManager.ResolveInfoFlags.of(PlaybackStateCompat.ACTION_PREPARE_FROM_SEARCH)) != null;
    }

    public static Drawable getActivityIcon(Context context, ComponentName componentName, int i) {
        try {
            Drawable activityIcon = context.getPackageManager().getActivityIcon(componentName);
            if (activityIcon != null) {
                return ThumbnailUtils.toBitmapDrawable(context, activityIcon, i);
            }
            return null;
        } catch (PackageManager.NameNotFoundException unused) {
            return null;
        }
    }
}
