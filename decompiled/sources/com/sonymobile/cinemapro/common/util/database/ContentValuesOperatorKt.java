package com.sonymobile.cinemapro.common.util.database;

import android.content.ContentValues;
import com.sonymobile.cinemapro.common.util.project.ProjectDataStore;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: ContentValuesOperator.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(m88d1 = {"\u0000>\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0005\n\u0000\n\u0002\u0010\u0006\n\u0000\n\u0002\u0010\u0007\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\n\n\u0002\b\u0002\u001a$\u0010\u0000\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u00042\b\u0010\u0005\u001a\u0004\u0018\u00010\u0006H\u0086\u0002¢\u0006\u0002\u0010\u0007\u001a$\u0010\u0000\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u00042\b\u0010\u0005\u001a\u0004\u0018\u00010\bH\u0086\u0002¢\u0006\u0002\u0010\t\u001a$\u0010\u0000\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u00042\b\u0010\u0005\u001a\u0004\u0018\u00010\nH\u0086\u0002¢\u0006\u0002\u0010\u000b\u001a$\u0010\u0000\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u00042\b\u0010\u0005\u001a\u0004\u0018\u00010\fH\u0086\u0002¢\u0006\u0002\u0010\r\u001a$\u0010\u0000\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u00042\b\u0010\u0005\u001a\u0004\u0018\u00010\u000eH\u0086\u0002¢\u0006\u0002\u0010\u000f\u001a$\u0010\u0000\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u00042\b\u0010\u0005\u001a\u0004\u0018\u00010\u0010H\u0086\u0002¢\u0006\u0002\u0010\u0011\u001a$\u0010\u0000\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u00042\b\u0010\u0005\u001a\u0004\u0018\u00010\u0012H\u0086\u0002¢\u0006\u0002\u0010\u0013\u001a\u001f\u0010\u0000\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u00042\b\u0010\u0005\u001a\u0004\u0018\u00010\u0004H\u0086\u0002¨\u0006\u0014"}, m89d2 = {"set", "", "Landroid/content/ContentValues;", ProjectDataStore.DatabaseMetadata.KEY, "", "value", "", "(Landroid/content/ContentValues;Ljava/lang/String;Ljava/lang/Boolean;)V", "", "(Landroid/content/ContentValues;Ljava/lang/String;Ljava/lang/Byte;)V", "", "(Landroid/content/ContentValues;Ljava/lang/String;Ljava/lang/Double;)V", "", "(Landroid/content/ContentValues;Ljava/lang/String;Ljava/lang/Float;)V", "", "(Landroid/content/ContentValues;Ljava/lang/String;Ljava/lang/Integer;)V", "", "(Landroid/content/ContentValues;Ljava/lang/String;Ljava/lang/Long;)V", "", "(Landroid/content/ContentValues;Ljava/lang/String;Ljava/lang/Short;)V", "common_release"}, m90k = 2, m91mv = {1, 9, 0}, m93xi = 48)
public final class ContentValuesOperatorKt {
    public static final void set(ContentValues contentValues, String key, Byte b) {
        Intrinsics.checkNotNullParameter(contentValues, "<this>");
        Intrinsics.checkNotNullParameter(key, "key");
        contentValues.put(key, b);
    }

    public static final void set(ContentValues contentValues, String key, Short sh) {
        Intrinsics.checkNotNullParameter(contentValues, "<this>");
        Intrinsics.checkNotNullParameter(key, "key");
        contentValues.put(key, sh);
    }

    public static final void set(ContentValues contentValues, String key, Integer num) {
        Intrinsics.checkNotNullParameter(contentValues, "<this>");
        Intrinsics.checkNotNullParameter(key, "key");
        contentValues.put(key, num);
    }

    public static final void set(ContentValues contentValues, String key, Long l) {
        Intrinsics.checkNotNullParameter(contentValues, "<this>");
        Intrinsics.checkNotNullParameter(key, "key");
        contentValues.put(key, l);
    }

    public static final void set(ContentValues contentValues, String key, Float f) {
        Intrinsics.checkNotNullParameter(contentValues, "<this>");
        Intrinsics.checkNotNullParameter(key, "key");
        contentValues.put(key, f);
    }

    public static final void set(ContentValues contentValues, String key, Double d) {
        Intrinsics.checkNotNullParameter(contentValues, "<this>");
        Intrinsics.checkNotNullParameter(key, "key");
        contentValues.put(key, d);
    }

    public static final void set(ContentValues contentValues, String key, Boolean bool) {
        Intrinsics.checkNotNullParameter(contentValues, "<this>");
        Intrinsics.checkNotNullParameter(key, "key");
        contentValues.put(key, bool);
    }

    public static final void set(ContentValues contentValues, String key, String str) {
        Intrinsics.checkNotNullParameter(contentValues, "<this>");
        Intrinsics.checkNotNullParameter(key, "key");
        contentValues.put(key, str);
    }
}
