package com.sonymobile.cinemapro.common.util;

import android.content.Context;
import android.net.Uri;
import android.os.Environment;
import android.os.ParcelFileDescriptor;
import android.provider.DocumentsContract;
import android.text.TextUtils;
import android.webkit.MimeTypeMap;
import androidx.documentfile.provider.DocumentFile;
import com.sonymobile.cinemapro.common.util.database.OptCursor;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import com.sonymobile.cinemapro.common.util.storage.StorageUtil;
import com.sonymobile.cinemapro.util.capability.SharedPrefsTranslator;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.nio.channels.FileChannel;
import java.util.ArrayList;
import java.util.List;
import java.util.Objects;

/* JADX INFO: loaded from: classes.dex */
public class FileUtils {
    private static final String DCIM_DIR = File.separator + Environment.DIRECTORY_DCIM + File.separator;

    public static Uri getDocumentUri(Uri uri, String str) {
        return DocumentsContract.buildDocumentUriUsingTree(uri, DocumentsContract.getTreeDocumentId(uri) + SharedPrefsTranslator.CONNECTOR_SLASH + str);
    }

    public static Uri getDocumentUri(Context context, StorageType storageType, String str) {
        Uri treeUri = StorageUtil.getTreeUri(context, storageType);
        if (treeUri == null) {
            return null;
        }
        return getDocumentUri(treeUri, getPathAfterDcim(str));
    }

    public static String getPathAfterDcim(String str) {
        if (str.equals(Environment.DIRECTORY_DCIM)) {
            return "";
        }
        if (str.startsWith(Environment.DIRECTORY_DCIM + File.separator)) {
            return str.substring(str.indexOf(File.separator) + 1);
        }
        String str2 = DCIM_DIR;
        if (!str.contains(str2)) {
            return str;
        }
        String[] strArrSplit = str.split(str2, 2);
        return strArrSplit.length > 1 ? strArrSplit[1] : str;
    }

    public static Uri rename(Context context, Uri uri, String str) {
        if (!exists(context, uri)) {
            return null;
        }
        try {
            return DocumentsContract.renameDocument(context.getContentResolver(), uri, str);
        } catch (FileNotFoundException | IllegalStateException unused) {
            CamLog.m79e("file not found. uri = " + uri);
            return null;
        }
    }

    public static boolean delete(Context context, Uri uri) {
        try {
            return DocumentsContract.deleteDocument(context.getContentResolver(), uri);
        } catch (FileNotFoundException | IllegalArgumentException | IllegalStateException unused) {
            CamLog.m79e("file not found. uri = " + uri);
            return false;
        }
    }

    public static boolean delete(Context context, StorageType storageType, String str) {
        Uri documentUri = getDocumentUri(context, storageType, str);
        if (documentUri != null) {
            return delete(context, documentUri);
        }
        return false;
    }

    public static boolean exists(Context context, Uri uri) {
        try {
            OptCursor optCursor = new OptCursor(context, uri);
            try {
                if (optCursor.moveToNext()) {
                    optCursor.close();
                    return true;
                }
                optCursor.close();
                return false;
            } catch (Throwable th) {
                try {
                    optCursor.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
                throw th;
            }
        } catch (RuntimeException unused) {
            CamLog.m85w("exists not found, uri = " + uri);
            return false;
        }
    }

    public static boolean exists(Context context, StorageType storageType, String str) {
        Uri documentUri = getDocumentUri(context, storageType, getPathAfterDcim(str));
        return documentUri != null && exists(context, documentUri);
    }

    public static boolean isDirectory(Context context, Uri uri) {
        DocumentFile documentFileFromSingleUri = DocumentFile.fromSingleUri(context, uri);
        return documentFileFromSingleUri != null && documentFileFromSingleUri.isDirectory();
    }

    public static boolean canRead(Context context, Uri uri) {
        DocumentFile documentFileFromSingleUri = DocumentFile.fromSingleUri(context, uri);
        return documentFileFromSingleUri != null && documentFileFromSingleUri.canRead();
    }

    public static boolean canWrite(Context context, Uri uri) {
        DocumentFile documentFileFromSingleUri = DocumentFile.fromSingleUri(context, uri);
        return documentFileFromSingleUri != null && documentFileFromSingleUri.canWrite();
    }

    public static void writeDocument(Context context, Uri uri, String str) throws Throwable {
        ParcelFileDescriptor.AutoCloseOutputStream autoCloseOutputStream = null;
        try {
            try {
                try {
                    ParcelFileDescriptor.AutoCloseOutputStream autoCloseOutputStream2 = new ParcelFileDescriptor.AutoCloseOutputStream(context.getContentResolver().openFileDescriptor(uri, "rwt"));
                    try {
                        autoCloseOutputStream2.write(str.getBytes());
                        autoCloseOutputStream2.flush();
                        autoCloseOutputStream2.getFD().sync();
                        autoCloseOutputStream2.close();
                    } catch (FileNotFoundException e) {
                        e = e;
                        autoCloseOutputStream = autoCloseOutputStream2;
                        CamLog.m79e("Unable to write document. " + e);
                        if (autoCloseOutputStream != null) {
                            autoCloseOutputStream.close();
                        }
                    } catch (IOException e2) {
                        e = e2;
                        autoCloseOutputStream = autoCloseOutputStream2;
                        CamLog.m79e("Unable to write document. " + e);
                        if (autoCloseOutputStream != null) {
                            autoCloseOutputStream.close();
                        }
                    } catch (Throwable th) {
                        th = th;
                        autoCloseOutputStream = autoCloseOutputStream2;
                        if (autoCloseOutputStream != null) {
                            try {
                                autoCloseOutputStream.close();
                            } catch (IOException e3) {
                                e3.printStackTrace();
                            }
                        }
                        throw th;
                    }
                } catch (IOException e4) {
                    e4.printStackTrace();
                }
            } catch (FileNotFoundException e5) {
                e = e5;
            } catch (IOException e6) {
                e = e6;
            }
        } catch (Throwable th2) {
            th = th2;
        }
    }

    /* JADX WARN: Code duplicated, block: B:34:0x004d A[EXC_TOP_SPLITTER, SYNTHETIC] */
    public static List<String> readAllLines(Context context, StorageType storageType, String str) {
        Uri documentUri = getDocumentUri(context, storageType, str);
        DocumentFile documentFileFromSingleUri = DocumentFile.fromSingleUri(context, documentUri);
        ArrayList arrayList = new ArrayList();
        if (documentFileFromSingleUri != null && documentFileFromSingleUri.exists()) {
            try {
                InputStream inputStreamOpenInputStream = context.getContentResolver().openInputStream(documentUri);
                try {
                    BufferedReader bufferedReader = new BufferedReader(new InputStreamReader((InputStream) Objects.requireNonNull(inputStreamOpenInputStream)));
                    while (true) {
                        try {
                            String line = bufferedReader.readLine();
                            if (line == null) {
                                break;
                            }
                            arrayList.add(line);
                        } catch (Throwable th) {
                            try {
                                bufferedReader.close();
                            } catch (Throwable th2) {
                                th.addSuppressed(th2);
                            }
                            throw th;
                        }
                        if (inputStreamOpenInputStream != null) {
                            try {
                                inputStreamOpenInputStream.close();
                            } catch (Throwable th3) {
                                th.addSuppressed(th3);
                            }
                        }
                        throw th;
                    }
                    bufferedReader.close();
                    if (inputStreamOpenInputStream != null) {
                        inputStreamOpenInputStream.close();
                    }
                } catch (Throwable th4) {
                    if (inputStreamOpenInputStream != null) {
                        inputStreamOpenInputStream.close();
                    }
                    throw th4;
                }
            } catch (IOException e) {
                CamLog.m79e("Fail to read from BufferedReader : " + e);
            }
        }
        return arrayList;
    }

    public static Uri mkdirs(Context context, StorageType storageType, String str) {
        Uri documentUri = getDocumentUri(context, storageType, str);
        if (exists(context, documentUri)) {
            return documentUri;
        }
        String name = getName(str);
        if (name == null || TextUtils.isEmpty(name)) {
            CamLog.m79e("mkdirs failed, display name not found.");
            return null;
        }
        Uri documentUri2 = getDocumentUri(context, storageType, getParentPath(str));
        if (!exists(context, documentUri2)) {
            documentUri2 = mkdirs(context, storageType, getParentPath(str));
        }
        if (documentUri2 == null) {
            CamLog.m79e("mkdirs failed, create parent directory failed.");
            return null;
        }
        try {
            return DocumentsContract.createDocument(context.getContentResolver(), documentUri2, "vnd.android.document/directory", name);
        } catch (FileNotFoundException | SecurityException e) {
            CamLog.m84w("mkdirs failed", e);
            return null;
        }
    }

    public static Uri createNewFile(Context context, StorageType storageType, String str) {
        Uri documentUri = getDocumentUri(context, storageType, str);
        if (exists(context, documentUri)) {
            return documentUri;
        }
        String name = getName(str);
        String extension = getExtension(name);
        if (!TextUtils.isEmpty(extension) && !TextUtils.isEmpty(name)) {
            String mimeTypeFromExtension = MimeTypeMap.getSingleton().getMimeTypeFromExtension(extension);
            try {
                Uri documentUri2 = getDocumentUri(context, storageType, getParentPath(str));
                if (!exists(context, documentUri2)) {
                    CamLog.m85w("parent directory not found.");
                    return null;
                }
                return DocumentsContract.createDocument(context.getContentResolver(), documentUri2, mimeTypeFromExtension, name);
            } catch (FileNotFoundException | SecurityException e) {
                CamLog.m84w("createFile() failed", e);
            }
        }
        return null;
    }

    public static boolean isDcimFolder(Context context, String str) {
        if (context == null) {
            throw new IllegalArgumentException("context is not allowed to be null");
        }
        if (TextUtils.isEmpty(str)) {
            return false;
        }
        return str.startsWith(Environment.DIRECTORY_DCIM + File.separator);
    }

    public static boolean copyFileToExternal(Context context, String str, Uri uri) {
        try {
            FileOutputStream fileOutputStream = (FileOutputStream) context.getContentResolver().openOutputStream(uri);
            if (fileOutputStream != null) {
                FileChannel channel = new FileInputStream(str).getChannel();
                FileChannel channel2 = fileOutputStream.getChannel();
                channel.transferTo(0L, channel.size(), channel2);
                channel.close();
                channel2.close();
                if (CamLog.DEBUG) {
                    CamLog.m77d("Database copy to external is successful. srcFile = " + str + ", dstUri = " + uri);
                }
                return true;
            }
            CamLog.m79e("Failed to create the destination file.");
            return false;
        } catch (FileNotFoundException e) {
            CamLog.m77d("Copy file is not found : " + e);
            return false;
        } catch (IOException e2) {
            CamLog.m77d("Unexpected file copy failure : " + e2);
            return false;
        }
    }

    public static boolean copyFileToPrivate(Context context, Uri uri, String str) {
        try {
            FileInputStream fileInputStream = (FileInputStream) context.getContentResolver().openInputStream(uri);
            if (fileInputStream != null) {
                FileChannel channel = fileInputStream.getChannel();
                FileChannel channel2 = new FileOutputStream(str).getChannel();
                channel.transferTo(0L, channel.size(), channel2);
                channel.close();
                channel2.close();
                if (CamLog.DEBUG) {
                    CamLog.m77d("Database copy to private is successful. srcUri = " + uri + ", dstPath = " + str);
                }
                return true;
            }
            CamLog.m79e("Failed to create the source file.");
            return false;
        } catch (FileNotFoundException e) {
            CamLog.m79e("Copy file is not found : " + e);
            return false;
        } catch (IOException e2) {
            CamLog.m79e("Unexpected file copy failure : " + e2);
            return false;
        }
    }

    public static String concat(String str, String str2) {
        return new File(str, str2).getAbsolutePath();
    }

    public static String getName(Context context, Uri uri) {
        DocumentFile documentFileFromSingleUri = DocumentFile.fromSingleUri(context, uri);
        if (documentFileFromSingleUri != null) {
            return documentFileFromSingleUri.getName();
        }
        return null;
    }

    public static long getLength(Context context, Uri uri) {
        DocumentFile documentFileFromSingleUri = DocumentFile.fromSingleUri(context, uri);
        if (documentFileFromSingleUri != null) {
            return documentFileFromSingleUri.length();
        }
        return 0L;
    }

    private static String getExtension(String str) {
        int iLastIndexOf;
        if (!TextUtils.isEmpty(str) && (iLastIndexOf = str.lastIndexOf(46)) >= 0) {
            return str.substring(iLastIndexOf + 1);
        }
        return "";
    }

    private static String getParentPath(String str) {
        String parent = new File(str).getParent();
        return parent != null ? parent : "";
    }

    private static String getName(String str) {
        String name = new File(str).getName();
        return name != null ? name : "";
    }
}
