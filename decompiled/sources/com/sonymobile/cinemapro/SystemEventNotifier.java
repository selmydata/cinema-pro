package com.sonymobile.cinemapro;

import com.sonymobile.providers.media.ExtensionColumns;
import kotlin.Metadata;
import kotlin.enums.EnumEntries;
import kotlin.enums.EnumEntriesKt;

/* JADX INFO: compiled from: SystemEventNotifier.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(m88d1 = {"\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\bf\u0018\u00002\u00020\u0001:\u0003\u0007\b\tJ\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H&J\u0010\u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H&¨\u0006\n"}, m89d2 = {"Lcom/sonymobile/cinemapro/SystemEventNotifier;", "", "registerSystemEventListener", "", "listener", "Lcom/sonymobile/cinemapro/SystemEventNotifier$SystemEventListener;", "unregisterSystemEventListener", "BatteryState", "SystemEventListener", "ThermalState", "SomcCinemaPro_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
public interface SystemEventNotifier {

    /* JADX INFO: compiled from: SystemEventNotifier.kt */
    @Metadata(m88d1 = {"\u0000\f\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0002\b\u0005\b\u0086\u0081\u0002\u0018\u00002\b\u0012\u0004\u0012\u00020\u00000\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002j\u0002\b\u0003j\u0002\b\u0004j\u0002\b\u0005¨\u0006\u0006"}, m89d2 = {"Lcom/sonymobile/cinemapro/SystemEventNotifier$BatteryState;", "", "(Ljava/lang/String;I)V", "NORMAL", "WARNING", "CRITICAL", "SomcCinemaPro_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
    public enum BatteryState {
        NORMAL,
        WARNING,
        CRITICAL;

        private static final /* synthetic */ EnumEntries $ENTRIES = EnumEntriesKt.enumEntries(values());

        public static EnumEntries<BatteryState> getEntries() {
            return $ENTRIES;
        }
    }

    /* JADX INFO: compiled from: SystemEventNotifier.kt */
    @Metadata(m88d1 = {"\u0000$\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\bf\u0018\u00002\u00020\u0001J\u0018\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H&J\u0010\u0010\b\u001a\u00020\u00032\u0006\u0010\t\u001a\u00020\nH&¨\u0006\u000b"}, m89d2 = {"Lcom/sonymobile/cinemapro/SystemEventNotifier$SystemEventListener;", "", "onBatteryStateChanged", "", ExtensionColumns.STATE, "Lcom/sonymobile/cinemapro/SystemEventNotifier$BatteryState;", "batteryLevel", "", "onThermalStateChanged", "newState", "Lcom/sonymobile/cinemapro/SystemEventNotifier$ThermalState;", "SomcCinemaPro_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
    public interface SystemEventListener {
        void onBatteryStateChanged(BatteryState state, int batteryLevel);

        void onThermalStateChanged(ThermalState newState);
    }

    /* JADX INFO: compiled from: SystemEventNotifier.kt */
    @Metadata(m88d1 = {"\u0000\f\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0002\b\u0006\b\u0086\u0081\u0002\u0018\u00002\b\u0012\u0004\u0012\u00020\u00000\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002j\u0002\b\u0003j\u0002\b\u0004j\u0002\b\u0005j\u0002\b\u0006¨\u0006\u0007"}, m89d2 = {"Lcom/sonymobile/cinemapro/SystemEventNotifier$ThermalState;", "", "(Ljava/lang/String;I)V", "NORMAL", "WARNING", "WARNING_EXTRA", "CRITICAL", "SomcCinemaPro_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
    public enum ThermalState {
        NORMAL,
        WARNING,
        WARNING_EXTRA,
        CRITICAL;

        private static final /* synthetic */ EnumEntries $ENTRIES = EnumEntriesKt.enumEntries(values());

        public static EnumEntries<ThermalState> getEntries() {
            return $ENTRIES;
        }
    }

    void registerSystemEventListener(SystemEventListener listener);

    void unregisterSystemEventListener(SystemEventListener listener);
}
