package com.sonymobile.cinemapro.common.util.database;

import android.database.Cursor;
import android.database.CursorJoiner;
import android.database.MatrixCursor;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.util.Arrays;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public class CursorUtils {
    public static final int INTERSECTION = 2;
    public static final int LEFT = 1;
    public static final int UNION = 0;

    @Retention(RetentionPolicy.SOURCE)
    public @interface MergeMethod {
    }

    public static Cursor merge(int i, Cursor cursor, Cursor cursor2, String... strArr) {
        if (cursor == null) {
            return cursor2 != null ? cursor2 : new NullCursor();
        }
        if (cursor2 == null) {
            return cursor;
        }
        try {
            if (strArr != null) {
                try {
                    if (strArr.length > 0) {
                        if (!Arrays.deepEquals(cursor.getColumnNames(), cursor2.getColumnNames())) {
                            throw new IllegalArgumentException();
                        }
                        MatrixCursor matrixCursor = new MatrixCursor(cursor.getColumnNames());
                        Iterator<CursorJoiner.Result> it = new CursorJoiner(cursor, strArr, cursor2, strArr).iterator();
                        while (it.hasNext()) {
                            int i2 = C10111.$SwitchMap$android$database$CursorJoiner$Result[it.next().ordinal()];
                            if (i2 != 1) {
                                if (i2 != 2) {
                                    if (i2 == 3 && i <= 2) {
                                        matrixCursor.addRow(getRow(cursor2));
                                    }
                                } else if (i <= 1) {
                                    matrixCursor.addRow(getRow(cursor));
                                }
                            } else if (i <= 0) {
                                matrixCursor.addRow(getRow(cursor2));
                            }
                        }
                        if (cursor2 != null) {
                            cursor2.close();
                        }
                        if (cursor != null) {
                            cursor.close();
                        }
                        return matrixCursor;
                    }
                } catch (Throwable th) {
                    if (cursor2 != null) {
                        try {
                            cursor2.close();
                        } catch (Throwable th2) {
                            th.addSuppressed(th2);
                        }
                    }
                    throw th;
                }
            }
            throw new IllegalArgumentException();
        } catch (Throwable th3) {
            if (cursor != null) {
                try {
                    cursor.close();
                } catch (Throwable th4) {
                    th3.addSuppressed(th4);
                }
            }
            throw th3;
        }
    }

    /* JADX INFO: renamed from: com.sonymobile.cinemapro.common.util.database.CursorUtils$1 */
    static /* synthetic */ class C10111 {
        static final /* synthetic */ int[] $SwitchMap$android$database$CursorJoiner$Result;

        static {
            int[] iArr = new int[CursorJoiner.Result.values().length];
            $SwitchMap$android$database$CursorJoiner$Result = iArr;
            try {
                iArr[CursorJoiner.Result.RIGHT.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$android$database$CursorJoiner$Result[CursorJoiner.Result.LEFT.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                $SwitchMap$android$database$CursorJoiner$Result[CursorJoiner.Result.BOTH.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
        }
    }

    public static Cursor extract(Cursor cursor) {
        if (cursor == null) {
            if (cursor == null) {
                return null;
            }
            cursor.close();
            return null;
        }
        try {
            MatrixCursor matrixCursor = new MatrixCursor(cursor.getColumnNames());
            while (cursor.moveToNext()) {
                matrixCursor.addRow(getRow(cursor));
            }
            if (cursor != null) {
                cursor.close();
            }
            return matrixCursor;
        } catch (Throwable th) {
            if (cursor != null) {
                try {
                    cursor.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
            }
            throw th;
        }
    }

    private static Object[] getRow(Cursor cursor) {
        int columnCount = cursor.getColumnCount();
        Object[] objArr = new Object[columnCount];
        for (int i = 0; i < columnCount; i++) {
            int type = cursor.getType(i);
            if (type == 0) {
                objArr[i] = null;
            } else if (type == 1) {
                objArr[i] = Long.valueOf(cursor.getLong(i));
            } else if (type == 2) {
                objArr[i] = Double.valueOf(cursor.getDouble(i));
            } else if (type == 3) {
                objArr[i] = cursor.getString(i);
            } else if (type == 4) {
                objArr[i] = cursor.getBlob(i);
            }
        }
        return objArr;
    }
}
