package com.sonyericsson.album.common.util;

import android.content.Context;
import android.net.Uri;
import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.security.DigestInputStream;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

/* JADX INFO: loaded from: classes.dex */
public class HashGenerator {
    private static final char[] HEX_DIGITS = {'0', '1', '2', '3', '4', '5', '6', '7', '8', '9', 'a', 'b', 'c', 'd', 'e', 'f'};
    public static final String MD5 = "md5";
    public static final String SHA256 = "sha256";
    private final byte[] mBuffer;
    private final StringBuilder mBuilder;
    private final MessageDigest mMd;

    public HashGenerator(String str) {
        try {
            this.mMd = MessageDigest.getInstance(str);
            this.mBuffer = new byte[1024];
            this.mBuilder = new StringBuilder();
        } catch (NoSuchAlgorithmException e) {
            throw new IllegalArgumentException(e);
        }
    }

    public String generateHash(Context context, Uri uri) throws IOException {
        try {
            InputStream inputStreamOpenInputStream = context.getContentResolver().openInputStream(uri);
            try {
                String strGenerateHash = generateHash(inputStreamOpenInputStream, -1);
                if (inputStreamOpenInputStream != null) {
                    inputStreamOpenInputStream.close();
                }
                return strGenerateHash;
            } catch (Throwable th) {
                if (inputStreamOpenInputStream != null) {
                    try {
                        inputStreamOpenInputStream.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                }
                throw th;
            }
        } catch (IOException e) {
            throw new IOException("Could'nt generate the hash string.", e);
        }
    }

    public String generateHash(byte[] bArr) throws IOException {
        return generateHash(new ByteArrayInputStream(bArr), -1);
    }

    private String generateHash(InputStream inputStream, int i) throws IOException {
        this.mMd.reset();
        this.mBuilder.setLength(0);
        try {
            DigestInputStream digestInputStream = new DigestInputStream(inputStream, this.mMd);
            long j = 0;
            int i2 = 0;
            while (i2 != -1 && (i < 0 || i > j)) {
                try {
                    i2 = digestInputStream.read(this.mBuffer);
                    j += (long) i2;
                } catch (Throwable th) {
                    try {
                        digestInputStream.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                    throw th;
                }
            }
            for (byte b : this.mMd.digest()) {
                StringBuilder sb = this.mBuilder;
                char[] cArr = HEX_DIGITS;
                sb.append(cArr[(b & 240) >> 4]);
                this.mBuilder.append(cArr[b & 15]);
            }
            String string = this.mBuilder.toString();
            digestInputStream.close();
            return string;
        } catch (IOException e) {
            throw new IOException("Could'nt generate the hash string.", e);
        }
    }
}
