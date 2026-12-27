package com.sonymobile.cinemapro.setting;

import android.text.TextUtils;
import android.util.Log;
import com.sonymobile.cinemapro.CinemaProApplication;
import com.sonymobile.cinemapro.common.util.ThreadUtil;
import com.sonymobile.cinemapro.common.util.project.ProjectInfo;
import com.sonymobile.cinemapro.configuration.parameters.CapturingMode;
import com.sonymobile.cinemapro.configuration.parameters.UserSettingValueHolder;
import com.sonymobile.cinemapro.preference.CinemaProPreferences;
import com.sonymobile.cinemapro.setting.parameters.FrameLine;
import com.sonymobile.cinemapro.setting.parameters.GridLine;
import java.io.BufferedWriter;
import java.io.File;
import java.io.FileWriter;
import java.io.IOException;
import java.util.Iterator;
import java.util.Map;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes.dex */
public class CinemaSettingsMigrator {
    private static final boolean DEBUG_CREATE_REPORT = false;
    private static final long MIGRATE_TIMEOUT_MILLIS = 1000;
    private static final String PAST_KEY_FRAME_LINE = "visible_frame_lines";
    private static final String PAST_KEY_GRID_LINES = "visible_grid_lines";
    private static final String PAST_KEY_LAST_PROJECT = "last_project";
    private static CountDownLatch sLatch;
    private static final String TAG = "cinemamigrator";
    private static final boolean DEBUG_ENABLED = Log.isLoggable(TAG, 3);
    private static final String MIGRATE_THREAD_NAME = "MigrateTask";
    private static final ExecutorService sMigrateExecService = ThreadUtil.buildExecutor(CinemaProApplication.getContext(), MIGRATE_THREAD_NAME);
    private static final Object sLockObject = new Object();
    private static boolean sIsCompleted = false;

    public static void migrate() {
        synchronized (sLockObject) {
            if (sLatch != null) {
                if (DEBUG_ENABLED) {
                    Log.d(TAG, "Migrate task already executed.");
                }
            } else {
                sLatch = new CountDownLatch(1);
                sMigrateExecService.execute(new MigrateTask());
            }
        }
    }

    public static boolean await() {
        CountDownLatch countDownLatch;
        synchronized (sLockObject) {
            countDownLatch = sLatch;
        }
        if (countDownLatch == null) {
            throw new IllegalStateException("Invoked before starting migration process.");
        }
        if (countDownLatch.getCount() == 0) {
            if (DEBUG_ENABLED) {
                Log.d(TAG, "Migration is already completed.");
            }
            return true;
        }
        boolean z = DEBUG_ENABLED;
        if (z) {
            Log.d(TAG, "Migrating now.");
        }
        try {
            if (countDownLatch.await(1000L, TimeUnit.MILLISECONDS)) {
                return true;
            }
            if (z) {
                Log.e(TAG, "Migration of cinema settings is timed-out.");
            }
            return false;
        } catch (InterruptedException unused) {
            if (DEBUG_ENABLED) {
                Log.e(TAG, "Migration of cinema settings is interrupted.");
            }
            return false;
        }
    }

    static boolean isCompleted() {
        boolean z;
        synchronized (sLockObject) {
            z = sIsCompleted;
        }
        return z;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void migrateInternal() {
        CinemaProPreferences cinemaProPreferences = new CinemaProPreferences(CinemaProApplication.getContext());
        for (int i = cinemaProPreferences.getInt(CinemaSettingKeys.KEY_VERSION.getName(), 0); i < 1; i++) {
            migrateEachVersion(i, cinemaProPreferences);
        }
        onMigrateCompleted();
    }

    private static void migrateEachVersion(int i, CinemaProPreferences cinemaProPreferences) {
        for (Map.Entry<String, ?> entry : cinemaProPreferences.getAll().entrySet()) {
            String key = entry.getKey();
            if (i == 0) {
                if (TextUtils.equals(key, PAST_KEY_FRAME_LINE)) {
                    cinemaProPreferences.setString(CinemaSettingKeys.KEY_FRAME_LINE.getName(), getCorrespondFrameLine(entry.getValue()).name());
                }
                if (TextUtils.equals(key, PAST_KEY_GRID_LINES)) {
                    cinemaProPreferences.setString(CinemaSettingKeys.KEY_GRID_LINE.getName(), getCorrespondGridLine(entry.getValue()).name());
                }
                if (TextUtils.equals(key, PAST_KEY_LAST_PROJECT)) {
                    cinemaProPreferences.setString(CinemaSettingKeys.KEY_LAST_PROJECT_NAME.getName(), getLastProjectName(entry.getValue()));
                }
                if (TextUtils.equals(key, CinemaSettingKeys.KEY_LAST_CAPTURING_MODE.getName())) {
                    cinemaProPreferences.setString(CinemaSettingKeys.KEY_LAST_CAPTURING_MODE.getName(), getLastCapturingMode(entry.getValue()).name());
                }
            }
            if (getKey(key) == null) {
                cinemaProPreferences.remove(key);
            }
        }
        cinemaProPreferences.setInt(CinemaSettingKeys.KEY_VERSION.getName(), i + 1);
        cinemaProPreferences.apply();
    }

    private static FrameLine getCorrespondFrameLine(Object obj) {
        if (obj instanceof Boolean) {
            return ((Boolean) obj).booleanValue() ? FrameLine._16_9 : FrameLine.OFF;
        }
        return CinemaSettingKeys.KEY_FRAME_LINE.getDefault();
    }

    private static GridLine getCorrespondGridLine(Object obj) {
        if (obj instanceof Boolean) {
            return ((Boolean) obj).booleanValue() ? GridLine.ON : GridLine.OFF;
        }
        return CinemaSettingKeys.KEY_GRID_LINE.getDefault();
    }

    private static String getLastProjectName(Object obj) {
        ProjectInfo projectInfoDeserialize;
        if (!(obj instanceof String) || (projectInfoDeserialize = ProjectInfo.deserialize((String) obj)) == null) {
            return null;
        }
        return projectInfoDeserialize.getProjectName();
    }

    private static CapturingMode getLastCapturingMode(Object obj) {
        if (obj instanceof Integer) {
            Integer num = (Integer) obj;
            if (CapturingMode.values().length >= num.intValue()) {
                return CapturingMode.values()[num.intValue()];
            }
        }
        return CinemaSettingKeys.KEY_LAST_CAPTURING_MODE.getDefault();
    }

    private static CinemaSettingKeys.Key getKey(String str) {
        for (CinemaSettingKeys.Key key : CinemaSettingKeys.ALL_KEYS) {
            if (TextUtils.equals(str, key.getName())) {
                return key;
            }
        }
        return null;
    }

    private static void createMigrationReport(int i, Map<String, ?> map, CinemaProPreferences cinemaProPreferences) {
        CinemaSettingKeys.Key key;
        String str;
        try {
            BufferedWriter bufferedWriter = new BufferedWriter(new FileWriter(new File(CinemaProApplication.getContext().getExternalFilesDir(null) + File.separator + "cinema_settings_migration_report_" + i + ".xls")));
            try {
                bufferedWriter.write("KEY\tPREVIOUS_VALUE\tDEFAULT_VALUE\tFINAL_VALUE");
                bufferedWriter.newLine();
                Map<String, ?> all = cinemaProPreferences.getAll();
                Iterator<Map.Entry<String, ?>> it = map.entrySet().iterator();
                while (it.hasNext()) {
                    String key2 = it.next().getKey();
                    CinemaSettingKeys.Key key3 = getKey(key2);
                    if (key3 == null) {
                        String strValueOf = String.valueOf(map.get(key2));
                        if (TextUtils.equals(key2, PAST_KEY_LAST_PROJECT)) {
                            strValueOf = strValueOf.replaceAll("\"", "");
                        }
                        str = String.format("%s\t%s\t%s\t%s", key2, strValueOf, "", UserSettingValueHolder.NO_VALUE);
                    } else {
                        str = String.format("%s\t%s\t%s\t%s", key2, map.get(key2), key3.getDefault(), all.get(key3.getName()));
                    }
                    bufferedWriter.write(str);
                    bufferedWriter.newLine();
                }
                Iterator<Map.Entry<String, ?>> it2 = all.entrySet().iterator();
                while (it2.hasNext()) {
                    String key4 = it2.next().getKey();
                    if (!map.keySet().contains(key4) && (key = getKey(key4)) != null) {
                        bufferedWriter.write(String.format("%s\t%s\t%s\t%s", key4, UserSettingValueHolder.NO_VALUE, key.getDefault(), all.get(key4)));
                        bufferedWriter.newLine();
                    }
                }
                bufferedWriter.flush();
                bufferedWriter.close();
            } catch (Throwable th) {
                try {
                    bufferedWriter.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
                throw th;
            }
        } catch (IOException e) {
            if (DEBUG_ENABLED) {
                Log.d(TAG, "Create cinema settings migration report failed: " + e);
            }
        }
    }

    private static void onMigrateCompleted() {
        if (DEBUG_ENABLED) {
            Log.d(TAG, "Migrate completed.");
        }
        synchronized (sLockObject) {
            sLatch.countDown();
            sIsCompleted = true;
        }
    }

    private static class MigrateTask implements Runnable {
        private MigrateTask() {
        }

        @Override // java.lang.Runnable
        public void run() {
            CinemaSettingsMigrator.migrateInternal();
        }
    }
}
