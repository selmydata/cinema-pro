package com.sonymobile.album.cinema.util;

import android.media.ExifInterface;
import java.io.FileDescriptor;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public class ExifUtils {
    public static int getOrientationInDegree(FileDescriptor fileDescriptor) {
        try {
            return getOrientationInDegree(new ExifInterface(fileDescriptor));
        } catch (IOException unused) {
            return 0;
        }
    }

    public static boolean setOrientationInDegree(FileDescriptor fileDescriptor, int i) {
        int i2;
        try {
            ExifInterface exifInterface = new ExifInterface(fileDescriptor);
            int orientationInDegree = (getOrientationInDegree(exifInterface) + i) % 360;
            if (orientationInDegree < 0) {
                orientationInDegree += 360;
            }
            if (orientationInDegree == 90) {
                i2 = 6;
            } else if (orientationInDegree != 180) {
                i2 = orientationInDegree != 270 ? 0 : 8;
            } else {
                i2 = 3;
            }
            exifInterface.setAttribute(androidx.exifinterface.media.ExifInterface.TAG_ORIENTATION, String.valueOf(i2));
            exifInterface.saveAttributes();
            return true;
        } catch (IOException unused) {
            return false;
        }
    }

    private static int getOrientationInDegree(ExifInterface exifInterface) {
        String attribute = exifInterface.getAttribute(androidx.exifinterface.media.ExifInterface.TAG_ORIENTATION);
        if (attribute == null) {
            return 0;
        }
        int i = Integer.parseInt(attribute);
        if (i == 3) {
            return 180;
        }
        if (i != 6) {
            return i != 8 ? 0 : 270;
        }
        return 90;
    }
}
