package com.sonyericsson.album.idd;

import android.content.ComponentName;
import android.net.Uri;
import android.util.Pair;
import com.sonyericsson.album.video.common.VideoTypeChecker;
import com.sonymobile.cinemapro.common.util.Constants;
import com.sonymobile.cinemapro.common.util.idd.IddUtilCommon;
import com.sonymobile.cinemapro.common.util.storage.StorageType;

/* JADX INFO: loaded from: classes.dex */
public class IddCinemaHelper {
    private static final String CINEMA_DCIM_DIR = Constants.CINEMA_DCIM_PATH;
    public static final String CINEMA_PRO_PACKAGE = "com.sonymobile.cinemapro";
    private static final String PROJECT_DIR = "/PROJECTS";
    private static final String SCREEN_GRAB_DIR = "/SCREEN_GRABS";

    public static Pair<IddCinemaScreenName, IddCinemaContentType> getContentTypes(String str) {
        if (str == null) {
            return null;
        }
        String str2 = CINEMA_DCIM_DIR;
        if (!str.startsWith(str2)) {
            return null;
        }
        if (str.startsWith(str2 + PROJECT_DIR)) {
            if (str.contains(SCREEN_GRAB_DIR)) {
                return Pair.create(IddCinemaScreenName.CLIP_SCREEN_GRAB_PLAYER, IddCinemaContentType.CLIP_SCREEN_GRAB);
            }
            return Pair.create(IddCinemaScreenName.CLIP_PLAYER, IddCinemaContentType.CLIP);
        }
        if (str.contains(SCREEN_GRAB_DIR)) {
            return Pair.create(IddCinemaScreenName.FINAL_FILM_SCREEN_GRAB_PLAYER, IddCinemaContentType.FINAL_FILM_SCREEN_GRAB);
        }
        return Pair.create(IddCinemaScreenName.FINAL_FILM_PLAYER, IddCinemaContentType.FINAL_FILM);
    }

    private static IddCinemaLaunchAppName getLaunchAppName(Uri uri) {
        if (VideoTypeChecker.isPhotosUri(uri)) {
            return IddCinemaLaunchAppName.PHOTOS;
        }
        if (VideoTypeChecker.isOfflinePhotosUri(uri)) {
            return IddCinemaLaunchAppName.OFFLINE_PHOTOS;
        }
        return IddCinemaLaunchAppName.CINEMA;
    }

    public static boolean trackFavoriteEventIfNeeded(String str, boolean z) {
        Pair<IddCinemaScreenName, IddCinemaContentType> contentTypes = getContentTypes(str);
        if (contentTypes == null) {
            return false;
        }
        if (z) {
            IddCinemaFavoriteActionEvent.create().from((IddCinemaScreenName) contentTypes.first).contents((IddCinemaContentType) contentTypes.second, 1).trackEvent();
        }
        return true;
    }

    public static boolean trackDeleteEventIfNeeded(String str) {
        Pair<IddCinemaScreenName, IddCinemaContentType> contentTypes = getContentTypes(str);
        if (contentTypes == null) {
            return false;
        }
        IddCinemaDeleteActionEvent.create().from((IddCinemaScreenName) contentTypes.first).contents((IddCinemaContentType) contentTypes.second, 1).trackEvent();
        return true;
    }

    public static boolean trackShareEventIfNeeded(String str, ComponentName componentName) {
        Pair<IddCinemaScreenName, IddCinemaContentType> contentTypes = getContentTypes(str);
        if (contentTypes == null) {
            return false;
        }
        IddCinemaShareActionEvent.create().from((IddCinemaScreenName) contentTypes.first).m64to(componentName).contents((IddCinemaContentType) contentTypes.second, 1).trackEvent();
        return true;
    }

    public static boolean trackPlayEventIfNeeded(String str, Uri uri, StorageType storageType, boolean z) {
        Pair<IddCinemaScreenName, IddCinemaContentType> contentTypes = getContentTypes(str);
        IddCinemaLaunchAppName launchAppName = getLaunchAppName(uri);
        if (contentTypes == null) {
            return false;
        }
        IddCinemaPlayEvent.create().contentType((IddCinemaContentType) contentTypes.second).from(launchAppName).destinationToSave(storageType).setIsHighRefreshRateChanged(z).trackEvent();
        return true;
    }

    public static boolean trackScreenGrabEventIfNeeded(String str) {
        Pair<IddCinemaScreenName, IddCinemaContentType> contentTypes = getContentTypes(str);
        if (contentTypes == null) {
            return false;
        }
        int i = C06831.$SwitchMap$com$sonyericsson$album$idd$IddCinemaScreenName[((IddCinemaScreenName) contentTypes.first).ordinal()];
        if (i == 1) {
            IddCinemaScreenEvent.create().m63to(IddCinemaScreenName.CLIP_EDITOR).trackEvent();
            return true;
        }
        if (i != 2) {
            return false;
        }
        IddCinemaScreenEvent.create().m63to(IddCinemaScreenName.FINAL_FILM_EDITOR).trackEvent();
        return true;
    }

    /* JADX INFO: renamed from: com.sonyericsson.album.idd.IddCinemaHelper$1 */
    static /* synthetic */ class C06831 {
        static final /* synthetic */ int[] $SwitchMap$com$sonyericsson$album$idd$IddCinemaScreenName;

        static {
            int[] iArr = new int[IddCinemaScreenName.values().length];
            $SwitchMap$com$sonyericsson$album$idd$IddCinemaScreenName = iArr;
            try {
                iArr[IddCinemaScreenName.CLIP_PLAYER.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$com$sonyericsson$album$idd$IddCinemaScreenName[IddCinemaScreenName.FINAL_FILM_PLAYER.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
        }
    }

    public static boolean trackPlayerClosedEventIfNeeded(String str, IddUtilCommon.ClosedBy closedBy) {
        Pair<IddCinemaScreenName, IddCinemaContentType> contentTypes = getContentTypes(str);
        if (contentTypes == null) {
            return false;
        }
        IddPlayerClosedEvent.create().contentType((IddCinemaContentType) contentTypes.second).closedBy(closedBy).trackEvent();
        return true;
    }

    public static <T> String toString(T t, T t2) {
        return t != null ? t.toString() : t2.toString();
    }
}
