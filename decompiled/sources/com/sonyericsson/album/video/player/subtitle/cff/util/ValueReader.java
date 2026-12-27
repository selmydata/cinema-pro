package com.sonyericsson.album.video.player.subtitle.cff.util;

import androidx.core.view.MotionEventCompat;
import androidx.core.view.ViewCompat;
import com.sonyericsson.album.video.common.Constants;
import java.io.UnsupportedEncodingException;
import java.nio.ByteBuffer;
import kotlin.UByte;

/* JADX INFO: loaded from: classes.dex */
public final class ValueReader {
    private static int byteToInt(byte b) {
        return b < 0 ? b + UByte.MIN_VALUE : b;
    }

    private ValueReader() {
    }

    public static long readByte(ByteBuffer byteBuffer, int i) {
        int uInt8;
        if (i == 1) {
            uInt8 = readUInt8(byteBuffer);
        } else if (i == 2) {
            uInt8 = readUInt16(byteBuffer);
        } else {
            if (i != 3) {
                if (i == 4) {
                    return readUInt32(byteBuffer);
                }
                if (i == 8) {
                    return readUInt64(byteBuffer);
                }
                throw new IllegalArgumentException("Unsupported bytes");
            }
            uInt8 = readUInt24(byteBuffer);
        }
        return uInt8;
    }

    public static long readUInt64(ByteBuffer byteBuffer) {
        long uInt32 = readUInt32(byteBuffer) << 32;
        if (uInt32 < 0) {
            throw new IllegalArgumentException("Too big. long is not sufficient");
        }
        return uInt32 + readUInt32(byteBuffer);
    }

    public static long readUInt32BE(ByteBuffer byteBuffer) {
        return (((long) readUInt8(byteBuffer)) << 24) + (((long) readUInt8(byteBuffer)) << 16) + (readUInt8(byteBuffer) << 8) + readUInt8(byteBuffer);
    }

    public static long readUInt32(ByteBuffer byteBuffer) {
        long j = byteBuffer.getInt();
        return j < 0 ? j + 4294967296L : j;
    }

    public static int readUInt24(ByteBuffer byteBuffer) {
        return (readUInt16(byteBuffer) << 8) + byteToInt(byteBuffer.get());
    }

    public static int readUInt16BE(ByteBuffer byteBuffer) {
        return byteToInt(byteBuffer.get()) + (byteToInt(byteBuffer.get()) << 8);
    }

    public static int readUInt16(ByteBuffer byteBuffer) {
        return (byteToInt(byteBuffer.get()) << 8) + byteToInt(byteBuffer.get());
    }

    public static int readUInt8(ByteBuffer byteBuffer) {
        return byteToInt(byteBuffer.get());
    }

    public static double readFixedPoint1616(ByteBuffer byteBuffer) {
        byte[] bArr = new byte[4];
        byteBuffer.get(bArr);
        return ((double) (((((bArr[0] << 24) & ViewCompat.MEASURED_STATE_MASK) | ((bArr[1] << 16) & 16711680)) | ((bArr[2] << 8) & MotionEventCompat.ACTION_POINTER_INDEX_MASK)) | (bArr[3] & UByte.MAX_VALUE))) / 65536.0d;
    }

    public static float readFixedPoint88(ByteBuffer byteBuffer) {
        byte[] bArr = new byte[2];
        byteBuffer.get(bArr);
        return ((short) (((short) ((bArr[0] << 8) & MotionEventCompat.ACTION_POINTER_INDEX_MASK)) | (bArr[1] & UByte.MAX_VALUE))) / 256.0f;
    }

    public static String readFourCC(ByteBuffer byteBuffer) throws UnsupportedEncodingException {
        byte[] bArr = new byte[4];
        byteBuffer.get(bArr);
        return new String(bArr, Constants.CHARSET_UTF8);
    }
}
