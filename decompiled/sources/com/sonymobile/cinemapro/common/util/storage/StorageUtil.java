package com.sonymobile.cinemapro.common.util.storage;

import android.content.ContentValues;
import android.content.Context;
import android.content.UriPermission;
import android.net.Uri;
import android.os.Environment;
import android.os.StatFs;
import android.os.storage.StorageManager;
import android.os.storage.StorageVolume;
import android.provider.DocumentsContract;
import android.provider.MediaStore;
import androidx.documentfile.provider.DocumentFile;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.providers.media.ExtensionColumns;
import java.io.File;
import java.io.FileNotFoundException;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Objects;
import java.util.concurrent.Callable;

/* JADX INFO: loaded from: classes.dex */
public class StorageUtil {
    public static final String COLON_CHAR = ":";
    private static final String DUMMY_FILE_MIME_TYPE = "image/jpeg";
    private static final String DUMMY_FILE_NAME = "sdcard_write_test.jpg";
    public static final String EXTERNAL_STORAGE_PRIMARY_EMULATED_ROOT_ID = "primary";
    private static final List<StorageType> MOUNTABLE_STORAGE_TYPES;
    public static final String TAG = "StorageUtil";

    static {
        ArrayList arrayList = new ArrayList();
        MOUNTABLE_STORAGE_TYPES = arrayList;
        arrayList.add(StorageType.EXTERNAL_CARD);
        arrayList.add(StorageType.INTERNAL);
    }

    public static String getVolumeState(Context context, StorageType storageType) {
        String state;
        Iterator<StorageVolume> it = getStorageManager(context).getStorageVolumes().iterator();
        while (true) {
            if (!it.hasNext()) {
                state = "removed";
                break;
            }
            StorageVolume next = it.next();
            if (getVolumeType(next) == storageType) {
                state = next.getState();
                break;
            }
        }
        if (CamLog.VERBOSE) {
            CamLog.m77d("getVolumeState type: " + storageType + " = " + state);
        }
        return state;
    }

    public static StorageType getStorageTypeFromVolumePath(Context context, String str) {
        if (CamLog.VERBOSE) {
            CamLog.m77d("getStorageTypeFromVolumePath: " + str);
        }
        if (str == null) {
            return StorageType.UNKNOWN;
        }
        return getStorageTypeFromVolumeName(getStorageManager(context).getStorageVolume(new File(str)).getMediaStoreVolumeName());
    }

    public static StorageType getStorageTypeFromVolumeName(String str) {
        if (str == null) {
            return StorageType.UNKNOWN;
        }
        if (str.equals("external_primary")) {
            return StorageType.INTERNAL;
        }
        return StorageType.EXTERNAL_CARD;
    }

    public static String getPathFromType(Context context, StorageType storageType) {
        for (File file : context.getExternalFilesDirs(null)) {
            if (file != null && getVolumeType(getStorageManager(context).getStorageVolume(file)) == storageType) {
                return file.getPath();
            }
        }
        return null;
    }

    public static class GetStatFsTask implements Callable<StatFs> {
        private final String mPath;

        public GetStatFsTask(String str) {
            if (str == null) {
                throw new IllegalArgumentException("Target path is null.");
            }
            this.mPath = str;
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // java.util.concurrent.Callable
        public StatFs call() {
            try {
                return new StatFs(this.mPath);
            } catch (IllegalArgumentException e) {
                CamLog.m78e("Create StatFs failed.", e);
                return null;
            }
        }
    }

    public static StorageType getVolumeType(StorageVolume storageVolume) {
        if (storageVolume == null) {
            return StorageType.UNKNOWN;
        }
        if (storageVolume.isPrimary()) {
            return StorageType.INTERNAL;
        }
        return StorageType.EXTERNAL_CARD;
    }

    public static List<StorageType> getMountableStorageTypes() {
        return MOUNTABLE_STORAGE_TYPES;
    }

    public static List<StorageType> getGrantedStorageTypes(Context context) {
        ArrayList arrayList = new ArrayList();
        for (StorageType storageType : getMountableStorageTypes()) {
            if (isStorageAccessGranted(context, storageType)) {
                arrayList.add(storageType);
            }
        }
        return arrayList;
    }

    public static String getVolume(StorageType storageType, Context context) {
        if (storageType == StorageType.INTERNAL) {
            return "external_primary";
        }
        String str = null;
        for (String str2 : MediaStore.getExternalVolumeNames(context)) {
            if (Objects.equals(normalizeUuid(getVolumeUuid(storageType, context)), str2)) {
                str = str2;
            }
        }
        return str;
    }

    public static String getVolumeUuid(StorageType storageType, Context context) {
        String uuid;
        Iterator<StorageVolume> it = getStorageManager(context).getStorageVolumes().iterator();
        while (true) {
            if (!it.hasNext()) {
                uuid = null;
                break;
            }
            StorageVolume next = it.next();
            if (getVolumeType(next) == storageType) {
                uuid = next.getUuid();
                break;
            }
        }
        if (CamLog.VERBOSE) {
            CamLog.m77d("getVolumeUuid : " + uuid);
        }
        return uuid;
    }

    /* JADX INFO: renamed from: com.sonymobile.cinemapro.common.util.storage.StorageUtil$1 */
    static /* synthetic */ class C10181 {

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$common$util$storage$StorageType */
        static final /* synthetic */ int[] f233x75a551c3;

        static {
            int[] iArr = new int[StorageType.values().length];
            f233x75a551c3 = iArr;
            try {
                iArr[StorageType.INTERNAL.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f233x75a551c3[StorageType.EXTERNAL_CARD.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f233x75a551c3[StorageType.UNKNOWN.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
        }
    }

    public static String getStorageRootId(Context context, StorageType storageType) {
        int i = C10181.f233x75a551c3[storageType.ordinal()];
        if (i == 1) {
            return EXTERNAL_STORAGE_PRIMARY_EMULATED_ROOT_ID;
        }
        if (i != 2) {
            return i != 3 ? null : null;
        }
        return getVolumeUuid(StorageType.EXTERNAL_CARD, context);
    }

    public static String getCinemaStorageRootId(Context context, StorageType storageType) {
        String storageRootId = getStorageRootId(context, storageType);
        if (storageRootId != null) {
            return storageRootId + COLON_CHAR + Environment.DIRECTORY_DCIM;
        }
        return null;
    }

    public static Uri getTreeUri(Context context, StorageType storageType) {
        List<UriPermission> persistedUriPermissions = context.getContentResolver().getPersistedUriPermissions();
        if (persistedUriPermissions.isEmpty()) {
            return null;
        }
        String cinemaStorageRootId = getCinemaStorageRootId(context, storageType);
        for (UriPermission uriPermission : persistedUriPermissions) {
            if (Objects.equals(DocumentsContract.getTreeDocumentId(uriPermission.getUri()), cinemaStorageRootId)) {
                return uriPermission.getUri();
            }
        }
        return null;
    }

    public static boolean isStorageMounted(Context context, StorageType storageType) {
        return "mounted".equals(getVolumeState(context, storageType)) && getPathFromType(context, storageType) != null;
    }

    public static boolean isStorageAccessGranted(Context context, StorageType storageType) {
        Uri treeUri = getTreeUri(context, storageType);
        if (treeUri == null) {
            createDcimDirectory(context, storageType);
            return false;
        }
        DocumentFile documentFileFromTreeUri = DocumentFile.fromTreeUri(context, treeUri);
        if (documentFileFromTreeUri == null) {
            createDcimDirectory(context, storageType);
            return false;
        }
        if (documentFileFromTreeUri.exists()) {
            return true;
        }
        createDcimDirectory(context, storageType);
        return true;
    }

    private static void createDcimDirectory(Context context, StorageType storageType) {
        String volume = getVolume(storageType, context);
        if (volume != null) {
            ContentValues contentValues = new ContentValues();
            contentValues.put(ExtensionColumns.DISPLAY_NAME, DUMMY_FILE_NAME);
            contentValues.put(ExtensionColumns.MIME_TYPE, "image/jpeg");
            contentValues.put(ExtensionColumns.RELATIVE_PATH, Environment.DIRECTORY_DCIM);
            context.getContentResolver().delete(context.getContentResolver().insert(MediaStore.Images.Media.getContentUri(volume), contentValues), null, null);
        }
    }

    public static GrantCheckResult checkStorageWritable(Context context, Uri uri) {
        if (CamLog.DEBUG) {
            CamLog.m77d("checkWritableStorage()");
        }
        GrantCheckResult grantCheckResult = GrantCheckResult.UNGRANTED;
        if (uri == null) {
            CamLog.m85w("checkUri is null");
            return grantCheckResult;
        }
        try {
            Uri uriCreateDocument = DocumentsContract.createDocument(context.getContentResolver(), uri, "image/jpeg", DUMMY_FILE_NAME);
            if (uriCreateDocument != null) {
                if (DocumentsContract.deleteDocument(context.getContentResolver(), uriCreateDocument)) {
                    if (CamLog.DEBUG) {
                        CamLog.m77d("Storage is granted.");
                    }
                    grantCheckResult = GrantCheckResult.GRANTED;
                } else {
                    CamLog.m79e("Storage is no granted for delete error.");
                }
            } else if (CamLog.DEBUG) {
                CamLog.m77d("Storage is no granted for createDocument failed.");
            }
        } catch (FileNotFoundException | SecurityException e) {
            CamLog.m84w("file create failed", e);
        } catch (IllegalStateException e2) {
            CamLog.m84w("file create failed", e2);
            grantCheckResult = GrantCheckResult.READ_ONLY;
        }
        if (CamLog.DEBUG) {
            CamLog.m77d("result :" + grantCheckResult);
        }
        return grantCheckResult;
    }

    private static StorageManager getStorageManager(Context context) {
        return (StorageManager) context.getSystemService("storage");
    }

    public static String getVolumePathFromVolumeName(Context context, String str) {
        for (StorageVolume storageVolume : getStorageManager(context).getStorageVolumes()) {
            if (storageVolume.getMediaStoreVolumeName().equals(str)) {
                return storageVolume.getDirectory().getAbsolutePath();
            }
        }
        return null;
    }

    private static String normalizeUuid(String str) {
        if (str != null) {
            return str.toLowerCase(Locale.US);
        }
        return null;
    }
}
