package com.sonyericsson.album.video.common;

import android.content.Context;
import android.net.Uri;
import android.support.v4.media.session.PlaybackStateCompat;
import com.ibm.icu.text.CharsetDetector;
import com.ibm.icu.text.CharsetMatch;
import com.sonymobile.cinemapro.common.util.FileUtils;
import java.io.BufferedWriter;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.io.OutputStreamWriter;
import java.nio.ByteBuffer;
import java.nio.CharBuffer;
import java.nio.charset.Charset;
import java.nio.charset.CharsetDecoder;
import kotlin.UByte;

/* JADX INFO: loaded from: classes.dex */
public class FileDecoder {
    private static final int MAX_FILE_SIZE = 524288;

    private FileDecoder() {
    }

    public static String decodeToUTF8(Context context, Uri uri, String str) {
        File externalCacheDir;
        if (context == null || uri == null || str == null) {
            throw new IllegalArgumentException("context, srcPath and destDir cannnot be null");
        }
        String name = FileUtils.getName(context, uri);
        if (name == null) {
            Logger.m65d("Original file is not exists.");
            return null;
        }
        if (FileUtils.getLength(context, uri) > PlaybackStateCompat.ACTION_SET_SHUFFLE_MODE_ENABLED || (externalCacheDir = context.getExternalCacheDir()) == null) {
            return null;
        }
        File file = new File(externalCacheDir.getAbsolutePath() + File.separator + str, name);
        if (file.exists()) {
            return file.getAbsolutePath();
        }
        if (tryDecodeToUTF8(context, uri, file)) {
            return file.getAbsolutePath();
        }
        return null;
    }

    private static boolean tryDecodeToUTF8(Context context, Uri uri, File file) throws Throwable {
        StringBuilder sb;
        long length = FileUtils.getLength(context, uri);
        if (length < 0) {
            return false;
        }
        int i = (int) length;
        byte[] bArr = new byte[i];
        FileInputStream fileInputStream = null;
        try {
            try {
                FileInputStream fileInputStream2 = (FileInputStream) context.getContentResolver().openInputStream(uri);
                if (fileInputStream2 == null) {
                    if (fileInputStream2 != null) {
                        try {
                            fileInputStream2.close();
                        } catch (IOException e) {
                            e = e;
                            sb = new StringBuilder("IOException: ");
                            Logger.m66e(sb.append(e).toString());
                        }
                    }
                    return false;
                }
                try {
                    int i2 = fileInputStream2.read(bArr, 0, i);
                    if (i2 < i) {
                        Logger.m66e("Cannot read file");
                        if (fileInputStream2 != null) {
                            try {
                                fileInputStream2.close();
                            } catch (IOException e2) {
                                e = e2;
                                sb = new StringBuilder("IOException: ");
                            }
                        }
                        return false;
                    }
                    if (fileInputStream2 != null) {
                        try {
                            fileInputStream2.close();
                        } catch (IOException e3) {
                            e = e3;
                            sb = new StringBuilder("IOException: ");
                        }
                    }
                    String[] charsets = getCharsets(bArr);
                    if (charsets == null) {
                        return false;
                    }
                    ByteBuffer byteBufferWrap = ByteBuffer.wrap(bArr);
                    for (int i3 = 0; i3 < charsets.length; i3++) {
                        if (Charset.isSupported(charsets[i3])) {
                            skipBOM(byteBufferWrap, charsets[i3]);
                            CharsetDecoder charsetDecoderNewDecoder = Charset.forName(charsets[i3]).newDecoder();
                            CharBuffer charBufferAllocate = CharBuffer.allocate(i2);
                            charBufferAllocate.position(0);
                            if (!charsetDecoderNewDecoder.decode(byteBufferWrap, charBufferAllocate, true).isError()) {
                                charBufferAllocate.flip();
                                return writeDecodedFile(charBufferAllocate, file);
                            }
                            byteBufferWrap.rewind();
                        }
                    }
                    return false;
                } catch (FileNotFoundException e4) {
                    e = e4;
                    fileInputStream = fileInputStream2;
                    Logger.m66e("FileNotFoundException: " + e);
                    if (fileInputStream != null) {
                        try {
                            fileInputStream.close();
                        } catch (IOException e5) {
                            e = e5;
                            sb = new StringBuilder("IOException: ");
                        }
                    }
                    return false;
                } catch (IOException e6) {
                    e = e6;
                    fileInputStream = fileInputStream2;
                    Logger.m66e("IOException: " + e);
                    if (fileInputStream != null) {
                        try {
                            fileInputStream.close();
                        } catch (IOException e7) {
                            e = e7;
                            sb = new StringBuilder("IOException: ");
                        }
                    }
                    return false;
                } catch (Throwable th) {
                    th = th;
                    fileInputStream = fileInputStream2;
                    if (fileInputStream != null) {
                        try {
                            fileInputStream.close();
                        } catch (IOException e8) {
                            e = e8;
                            sb = new StringBuilder("IOException: ");
                        }
                    }
                    throw th;
                }
                return false;
            } catch (Throwable th2) {
                th = th2;
            }
        } catch (FileNotFoundException e9) {
            e = e9;
        } catch (IOException e10) {
            e = e10;
        }
        Logger.m66e(sb.append(e).toString());
    }

    private static String[] getCharsets(byte[] bArr) {
        CharsetMatch charsetMatchDetect;
        try {
            CharsetDetector charsetDetector = new CharsetDetector();
            charsetDetector.setText(bArr);
            charsetMatchDetect = charsetDetector.detect();
        } catch (Exception unused) {
            charsetMatchDetect = null;
        }
        String name = charsetMatchDetect == null ? null : charsetMatchDetect.getName();
        if (name == null) {
            String[] strArr = CharsetLocaleMap.LOCALE_MAP.get(Language.getISO3Code());
            if (strArr == null) {
                return null;
            }
            return strArr;
        }
        name.equals(Constants.CHARSET_UTF8);
        return new String[]{name};
    }

    private static boolean skipBOM(ByteBuffer byteBuffer, String str) {
        if (!str.startsWith("UTF-")) {
            return false;
        }
        if ("UTF-16BE".equals(str)) {
            return skipBOM(byteBuffer, 65279, 2);
        }
        if ("UTF-16LE".equals(str)) {
            return skipBOM(byteBuffer, 65534, 2);
        }
        if ("UTF-32BE".equals(str)) {
            return skipBOM(byteBuffer, 65279, 4);
        }
        if ("UTF-32LE".equals(str)) {
            return skipBOM(byteBuffer, -131072, 4);
        }
        return false;
    }

    private static boolean skipBOM(ByteBuffer byteBuffer, int i, int i2) {
        if (byteBuffer.remaining() < i2) {
            return false;
        }
        int iPosition = byteBuffer.position();
        int i3 = 0;
        for (int i4 = 0; i4 < i2; i4++) {
            i3 = (i3 << 8) | (byteBuffer.get(iPosition + i4) & UByte.MAX_VALUE);
        }
        if (i3 != i) {
            return false;
        }
        byteBuffer.position(iPosition + i2);
        return true;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r4v0, types: [boolean] */
    /* JADX WARN: Type inference failed for: r4v1 */
    /* JADX WARN: Type inference failed for: r4v2 */
    /* JADX WARN: Type inference failed for: r4v3 */
    /* JADX WARN: Type inference failed for: r4v4 */
    /* JADX WARN: Type inference failed for: r4v5, types: [java.io.FileOutputStream] */
    /* JADX WARN: Type inference failed for: r4v6, types: [java.io.FileOutputStream] */
    /* JADX WARN: Type inference failed for: r4v7, types: [java.io.FileOutputStream] */
    /* JADX WARN: Type inference failed for: r4v8 */
    /* JADX WARN: Type inference failed for: r4v9, types: [java.io.FileOutputStream, java.io.OutputStream] */
    private static boolean writeDecodedFile(CharBuffer charBuffer, File file) throws Throwable {
        ?? Mkdir;
        StringBuilder sb;
        File parentFile = file.getParentFile();
        boolean z = false;
        if (parentFile == null || ((Mkdir = parentFile.mkdir()) == 0 && !parentFile.exists())) {
            return false;
        }
        BufferedWriter bufferedWriter = null;
        try {
            try {
                Mkdir = new FileOutputStream(file);
                try {
                    BufferedWriter bufferedWriter2 = new BufferedWriter(new OutputStreamWriter((OutputStream) Mkdir, Constants.CHARSET_UTF8));
                    try {
                        bufferedWriter2.write(charBuffer.toString());
                        bufferedWriter2.flush();
                        bufferedWriter2.close();
                        try {
                            bufferedWriter2.close();
                        } catch (IOException e) {
                            Logger.m66e("IOException: " + e);
                        }
                        try {
                            Mkdir.close();
                        } catch (IOException e2) {
                            Logger.m66e("IOException: " + e2);
                        }
                        z = true;
                    } catch (FileNotFoundException e3) {
                        e = e3;
                        bufferedWriter = bufferedWriter2;
                        Logger.m66e("FileNotFoundException: " + e);
                        if (bufferedWriter != null) {
                            try {
                                bufferedWriter.close();
                            } catch (IOException e4) {
                                Logger.m66e("IOException: " + e4);
                            }
                        }
                        if (Mkdir != 0) {
                            try {
                                Mkdir.close();
                            } catch (IOException e5) {
                                e = e5;
                                sb = new StringBuilder("IOException: ");
                                Logger.m66e(sb.append(e).toString());
                            }
                        }
                    } catch (IOException e6) {
                        e = e6;
                        bufferedWriter = bufferedWriter2;
                        Logger.m66e("IOException: " + e);
                        if (bufferedWriter != null) {
                            try {
                                bufferedWriter.close();
                            } catch (IOException e7) {
                                Logger.m66e("IOException: " + e7);
                            }
                        }
                        if (Mkdir != 0) {
                            try {
                                Mkdir.close();
                            } catch (IOException e8) {
                                e = e8;
                                sb = new StringBuilder("IOException: ");
                                Logger.m66e(sb.append(e).toString());
                            }
                        }
                    } catch (Throwable th) {
                        th = th;
                        bufferedWriter = bufferedWriter2;
                        if (bufferedWriter != null) {
                            try {
                                bufferedWriter.close();
                            } catch (IOException e9) {
                                Logger.m66e("IOException: " + e9);
                            }
                        }
                        if (Mkdir == 0) {
                            throw th;
                        }
                        try {
                            Mkdir.close();
                            throw th;
                        } catch (IOException e10) {
                            Logger.m66e("IOException: " + e10);
                            throw th;
                        }
                    }
                } catch (FileNotFoundException e11) {
                    e = e11;
                } catch (IOException e12) {
                    e = e12;
                }
            } catch (Throwable th2) {
                th = th2;
            }
        } catch (FileNotFoundException e13) {
            e = e13;
            Mkdir = 0;
        } catch (IOException e14) {
            e = e14;
            Mkdir = 0;
        } catch (Throwable th3) {
            th = th3;
            Mkdir = 0;
        }
        return z;
    }
}
