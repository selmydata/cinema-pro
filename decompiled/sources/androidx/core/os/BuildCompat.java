package androidx.core.os;

import android.os.Build;
import android.os.ext.SdkExtensions;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public class BuildCompat {
    public static final int R_EXTENSION_INT = Extensions30Impl.f37R;
    public static final int S_EXTENSION_INT = Extensions30Impl.f38S;
    public static final int T_EXTENSION_INT = Extensions30Impl.TIRAMISU;
    public static final int AD_SERVICES_EXTENSION_INT = Extensions30Impl.AD_SERVICES;

    public @interface PrereleaseSdkCheck {
    }

    @Deprecated
    public static boolean isAtLeastN() {
        return true;
    }

    @Deprecated
    public static boolean isAtLeastNMR1() {
        return true;
    }

    @Deprecated
    public static boolean isAtLeastO() {
        return true;
    }

    @Deprecated
    public static boolean isAtLeastOMR1() {
        return true;
    }

    @Deprecated
    public static boolean isAtLeastP() {
        return true;
    }

    @Deprecated
    public static boolean isAtLeastQ() {
        return true;
    }

    @Deprecated
    public static boolean isAtLeastR() {
        return true;
    }

    @Deprecated
    public static boolean isAtLeastS() {
        return true;
    }

    @Deprecated
    public static boolean isAtLeastSv2() {
        return true;
    }

    public static boolean isAtLeastT() {
        return true;
    }

    private BuildCompat() {
    }

    protected static boolean isAtLeastPreReleaseCodename(String str, String str2) {
        return !"REL".equals(str2) && str2.toUpperCase(Locale.ROOT).compareTo(str.toUpperCase(Locale.ROOT)) >= 0;
    }

    public static boolean isAtLeastU() {
        return isAtLeastPreReleaseCodename("UpsideDownCake", Build.VERSION.CODENAME);
    }

    private static final class Extensions30Impl {

        /* JADX INFO: renamed from: R */
        static final int f37R = SdkExtensions.getExtensionVersion(30);

        /* JADX INFO: renamed from: S */
        static final int f38S = SdkExtensions.getExtensionVersion(31);
        static final int TIRAMISU = SdkExtensions.getExtensionVersion(33);
        static final int AD_SERVICES = SdkExtensions.getExtensionVersion(1000000);

        private Extensions30Impl() {
        }
    }
}
