package com.sonyericsson.album.video.common;

import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.pm.PathPermission;
import android.content.pm.ProviderInfo;
import android.net.Uri;
import android.text.TextUtils;
import com.sonyericsson.album.idd.IddCinemaHelper;
import com.sonyericsson.album.video.C0686R;

/* JADX INFO: loaded from: classes.dex */
public final class ShareManager {
    private static final String TYPE_TEXT = "text/plain";
    private static final String TYPE_VIDEO = "video/*";

    public static void startShare(Context context, Uri uri, String str, String str2) {
        if (context == null || uri == null) {
            throw new IllegalArgumentException("Context, Uri should not be null.");
        }
        Intent intent = new Intent();
        intent.setAction("android.intent.action.SEND");
        intent.putExtra("android.intent.extra.STREAM", uri);
        if (TextUtils.isEmpty(str)) {
            str = context.getContentResolver().getType(uri);
        }
        if (TextUtils.isEmpty(str)) {
            str = "video/*";
        }
        intent.setType(str);
        intent.addFlags(1);
        if (IddCinemaHelper.getContentTypes(str2) == null || !startCinemaShareAction(context, intent, str2)) {
            context.startActivity(Intent.createChooser(intent, context.getText(C0686R.string.share)));
            IddCinemaHelper.trackShareEventIfNeeded(str2, null);
        }
    }

    public static boolean isUriSharable(Context context, Uri uri) {
        ProviderInfo providerInfoResolveContentProvider;
        if (context == null || uri == null) {
            throw new IllegalArgumentException("Context, Uri should not be null.");
        }
        if (!"content".equals(uri.getScheme()) || (providerInfoResolveContentProvider = context.getPackageManager().resolveContentProvider(uri.getAuthority(), PackageManager.ComponentInfoFlags.of(0L))) == null) {
            return true;
        }
        return hasPermissionForProvider(context, providerInfoResolveContentProvider, uri);
    }

    private static boolean hasPermissionForProvider(Context context, ProviderInfo providerInfo, Uri uri) {
        if (providerInfo.pathPermissions == null) {
            return true;
        }
        for (PathPermission pathPermission : providerInfo.pathPermissions) {
            if (pathPermission.match(uri.getPath()) && context.checkCallingOrSelfPermission(pathPermission.getReadPermission()) != 0) {
                Logger.m70w(" checkCallingUriPermission denyed : " + pathPermission.getReadPermission());
                return false;
            }
        }
        return true;
    }

    private static boolean startCinemaShareAction(Context context, Intent intent, String str) {
        Intent intent2 = new Intent(context, (Class<?>) ChosenShareComponentReceiver.class);
        intent2.setAction(ChosenShareComponentReceiver.ACTION_CHOOSE_COMPONENT);
        intent2.putExtra(ChosenShareComponentReceiver.SHARE_CONTENT_PATH_EXTRA, str);
        PendingIntent broadcast = PendingIntent.getBroadcast(context, ChosenShareComponentReceiver.REQUEST_SEND_CHOSEN_COMPONENT, intent2, 201326592);
        if (broadcast == null) {
            return false;
        }
        context.startActivity(Intent.createChooser(intent, context.getText(C0686R.string.share), broadcast.getIntentSender()));
        return true;
    }
}
