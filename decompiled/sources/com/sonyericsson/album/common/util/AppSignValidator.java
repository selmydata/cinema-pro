package com.sonyericsson.album.common.util;

import android.content.Context;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.content.pm.Signature;
import java.io.IOException;
import java.util.HashSet;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public class AppSignValidator {
    public static final Set<String> SOMC_CERT_FINGERPRINTS = new HashSet<String>() { // from class: com.sonyericsson.album.common.util.AppSignValidator.1
        {
            add("ba96bd54b5e71823644c826309ab4b2aaf2543021779e40d46f5a151bdce4f62");
            add("ff61eda8f583df412c5dff08d5575a9976f25ce63b9e06ce2bc48fc44968fbcf");
            add("bc01a8cd9e5d87854f6dc4c84aed49edc34ac196c00b89623cea6ccbbdea627b");
            add("6339375ac295cb0cd22811b97accd40104bd4a0185d4dd2289b81860c15d623c");
            add("4db4fd9ac8647ebe1e745656c3607270eaae43de0dc051ddf935682c8d71ce0f");
        }
    };

    public static boolean validate(Context context, String str, Set<String> set) {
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
}
