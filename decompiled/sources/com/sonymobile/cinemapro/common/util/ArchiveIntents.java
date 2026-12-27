package com.sonymobile.cinemapro.common.util;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import androidx.core.content.MimeTypeFilter;
import com.sonymobile.cinemapro.common.util.idd.value.IddContentType;
import com.sonymobile.cinemapro.common.util.idd.value.IddScreenName;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public class ArchiveIntents {
    public static final String ACTION_MIGRATE_CINEMA_PROJECT = "com.sonymobile.album.cinema.intent.action.MIGRATE_CINEMA_PROJECT";
    private static final String ACTION_PICK_CINEMA_PROJECT = "com.sonymobile.album.cinema.intent.action.PICK_CINEMA_PROJECT";
    private static final String ACTION_TOP_CINEMA_PROJECT = "com.sonymobile.album.cinema.intent.action.LAUNCH_ARCHIVE_TOP";
    private static final String ACTION_VIEW_CINEMA_PROJECT = "com.sonymobile.album.cinema.intent.action.VIEW_CINEMA_PROJECT";
    private static final String ACTION_VIEW_SCREEN_GRAB = "com.sonymobile.album.cinema.intent.action.VIEW_SCREEN_GRAB";
    private static final String EXTRA_ACCEPT_CTA_PRIVACY_POLICY_KEY = "accept_cta_privacy_policy";
    private static final String EXTRA_IS_SHOW_OTHER_CONTENT = "com.sonymobile.album.cinema.intent.extra.IS_SHOW_OTHER_CONTENT";
    public static final String EXTRA_PLAY_LIST_KEY = "play_list";
    public static final String EXTRA_PLAY_LIST_ORDER_KEY = "play_list_order";
    public static final String EXTRA_PROJECT_NAME_KEY = "com.sonymobile.album.cinema.intent.extra.PROJECT_NAME";
    public static final String EXTRA_STORAGE_TYPE = "com.sonymobile.album.cinema.intent.extra.STORAGE_TYPE";
    private static final String EXTRA_SUGGEST_SHORTCUT = "com.sonymobile.album.cinema.intent.extra.SUGGEST_SHORTCUT";
    private static final String MIME_TYPE_IMAGES = "image/*";
    private static final String MIME_TYPE_VIDEOS = "video/*";
    private static final String PLAYER_ACTIVITY_ACTION_VIEW = "com.sonyericsson.album.video.action.VIEW";
    private static final String PLAYER_ACTIVITY_EXTRA_SCREEN_ORIENTATION_SENSOR = "screen_orientation_sensor";
    private static final String PLAYER_ACTIVITY_EXTRA_VIEW_MODE = "view_mode";
    private static final int PLAY_LIST_NUM_LIMIT = 1000;
    private static final boolean SCREEN_ORIENTATION_SENSOR = true;
    private static final String VIEW_MODE_CINEMA_VIEW = "cinema_view";

    public static void startPlayerActivity(Context context, Uri uri, ArrayList<Uri> arrayList, String str, StorageType storageType, String str2, String str3, boolean z) {
        if (MimeTypeFilter.matches(str3, "video/*")) {
            Intent intent = new Intent("com.sonyericsson.album.video.action.VIEW");
            intent.setDataAndType(uri, str3);
            intent.putExtra("screen_orientation_sensor", true);
            intent.putExtra("view_mode", "cinema_view");
            intent.putParcelableArrayListExtra(EXTRA_PLAY_LIST_KEY, trimPlaylist(uri, arrayList));
            intent.putExtra(EXTRA_PLAY_LIST_ORDER_KEY, str2);
            intent.setPackage(context.getPackageName());
            intent.putExtra("accept_cta_privacy_policy", z);
            intent.putExtra("com.sonymobile.album.cinema.intent.extra.STORAGE_TYPE", storageType);
            context.startActivity(intent);
            return;
        }
        if (MimeTypeFilter.matches(str3, "image/*")) {
            Intent intent2 = new Intent(ACTION_VIEW_SCREEN_GRAB);
            intent2.setDataAndType(uri, str3);
            intent2.putExtra("com.sonymobile.album.cinema.intent.extra.PROJECT_NAME", str);
            intent2.putExtra("com.sonymobile.album.cinema.intent.extra.STORAGE_TYPE", storageType);
            intent2.putExtra(IddScreenName.EXTRA_SCREEN_NAME, IddScreenName.CLIP_SCREEN_GRAB_PLAYER);
            intent2.putExtra(IddContentType.EXTRA_CONTENT_TYPE, IddContentType.CLIP_SCREEN_GRAB);
            intent2.putExtra(EXTRA_IS_SHOW_OTHER_CONTENT, false);
            intent2.putParcelableArrayListExtra(EXTRA_PLAY_LIST_KEY, trimPlaylist(uri, arrayList));
            intent2.setPackage(context.getPackageName());
            intent2.putExtra("accept_cta_privacy_policy", z);
            context.startActivity(intent2);
        }
    }

    public static void startProjectActivity(Context context, String str, StorageType storageType) {
        Intent intent = new Intent("com.sonymobile.album.cinema.intent.action.VIEW_CINEMA_PROJECT");
        intent.setPackage(context.getPackageName());
        intent.putExtra("com.sonymobile.album.cinema.intent.extra.PROJECT_NAME", str);
        intent.putExtra("com.sonymobile.album.cinema.intent.extra.STORAGE_TYPE", storageType);
        context.startActivity(intent);
    }

    public static void startProjectPickerActivityForResult(Activity activity, int i, StorageType storageType) {
        Intent intent = new Intent("com.sonymobile.album.cinema.intent.action.PICK_CINEMA_PROJECT");
        intent.setPackage(activity.getPackageName());
        intent.putExtra("com.sonymobile.album.cinema.intent.extra.STORAGE_TYPE", storageType);
        activity.startActivityForResult(intent, i);
    }

    public static void startTopActivity(Activity activity, StorageType storageType) {
        Intent intent = new Intent(ACTION_TOP_CINEMA_PROJECT);
        intent.setPackage(activity.getPackageName());
        intent.putExtra(EXTRA_SUGGEST_SHORTCUT, true);
        intent.putExtra("com.sonymobile.album.cinema.intent.extra.STORAGE_TYPE", storageType);
        activity.startActivity(intent);
    }

    public static ArrayList<Uri> trimPlaylist(Uri uri, ArrayList<Uri> arrayList) {
        int iIndexOf;
        int size;
        int size2;
        if (arrayList == null || (iIndexOf = arrayList.indexOf(uri)) == -1) {
            return null;
        }
        if (arrayList.size() <= 1000) {
            return arrayList;
        }
        if (iIndexOf >= 500 && arrayList.size() - iIndexOf > 500) {
            size = iIndexOf - 500;
            size2 = iIndexOf + 500;
        } else if (iIndexOf < 500) {
            size = 0;
            size2 = 1000;
        } else {
            size = arrayList.size() - 1000;
            size2 = arrayList.size();
        }
        return new ArrayList<>(arrayList.subList(size, size2));
    }
}
