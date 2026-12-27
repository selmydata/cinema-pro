.class public final Lcom/sonymobile/cinemapro/debug/DebugMenuFragment;
.super Landroidx/preference/PreferenceFragmentCompat;
.source "DebugMenuFragment.kt"

# interfaces
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000R\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\t\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0018\u00002\u00020\u00012\u00020\u0002B\u0005\u00a2\u0006\u0002\u0010\u0003J\u0008\u0010\u0004\u001a\u00020\u0005H\u0003J\u0008\u0010\u0006\u001a\u00020\u0005H\u0002J\u0008\u0010\u0007\u001a\u00020\u0005H\u0002J\u0008\u0010\u0008\u001a\u00020\u0005H\u0002J\u0008\u0010\t\u001a\u00020\u0005H\u0002J\u0008\u0010\n\u001a\u00020\u0005H\u0002J\u0008\u0010\u000b\u001a\u00020\u0005H\u0002J\u0008\u0010\u000c\u001a\u00020\u0005H\u0002J\u0012\u0010\r\u001a\u00020\u00052\u0008\u0010\u000e\u001a\u0004\u0018\u00010\u000fH\u0016J\u0018\u0010\u0010\u001a\u00020\u00052\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u0014H\u0016J\u001c\u0010\u0015\u001a\u00020\u00052\u0008\u0010\u000e\u001a\u0004\u0018\u00010\u000f2\u0008\u0010\u0016\u001a\u0004\u0018\u00010\u0017H\u0016J\u0010\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u001a\u001a\u00020\u001bH\u0016J\u0008\u0010\u001c\u001a\u00020\u0005H\u0016J\u0008\u0010\u001d\u001a\u00020\u0005H\u0016J\u001a\u0010\u001e\u001a\u00020\u00052\u0006\u0010\u001f\u001a\u00020 2\u0008\u0010!\u001a\u0004\u0018\u00010\u0017H\u0016J\u0010\u0010\"\u001a\u00020\u00052\u0006\u0010#\u001a\u00020$H\u0002J\u0008\u0010%\u001a\u00020\u0005H\u0002\u00a8\u0006&"
    }
    d2 = {
        "Lcom/sonymobile/cinemapro/debug/DebugMenuFragment;",
        "Landroidx/preference/PreferenceFragmentCompat;",
        "Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;",
        "()V",
        "clearFingerPrint",
        "",
        "initialize",
        "initializeAutoPowerOff",
        "initializeChangeProjectSetting",
        "initializeExecutorException",
        "initializeForceSettingMigration",
        "initializeLowPowerMode",
        "initializeShowSpiritLevelInDegrees",
        "onActivityCreated",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "onCreateOptionsMenu",
        "menu",
        "Landroid/view/Menu;",
        "inflater",
        "Landroid/view/MenuInflater;",
        "onCreatePreferences",
        "rootKey",
        "",
        "onOptionsItemSelected",
        "",
        "item",
        "Landroid/view/MenuItem;",
        "onPause",
        "onResume",
        "onSharedPreferenceChanged",
        "sharedPreferences",
        "Landroid/content/SharedPreferences;",
        "key",
        "reset",
        "context",
        "Landroid/content/Context;",
        "showKillProcessToast",
        "SomcCinemaPro_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method public static synthetic $r8$lambda$CMneI03OLpYu_0VS2P8tZK3DWGA(Lcom/sonymobile/cinemapro/debug/DebugMenuFragment;Landroidx/preference/Preference;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/debug/DebugMenuFragment;->initializeForceSettingMigration$lambda$0(Lcom/sonymobile/cinemapro/debug/DebugMenuFragment;Landroidx/preference/Preference;)Z

    move-result p0

    return p0
.end method

.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Landroidx/preference/PreferenceFragmentCompat;-><init>()V

    return-void
.end method

.method private final clearFingerPrint()V
    .locals 6

    .line 170
    invoke-static {}, Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;->values()[Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_2

    aget-object v4, v0, v3

    .line 171
    invoke-static {v4}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isCameraIdSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result v5

    if-nez v5, :cond_0

    goto :goto_1

    .line 175
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/debug/DebugMenuFragment;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v4}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getFileNameForCameraCapability(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Ljava/lang/String;

    move-result-object v4

    .line 174
    invoke-static {v5, v4, v2}, Lcom/sonymobile/cinemapro/setting/SharedPreferencesAccessor;->getSharedPreferences(Landroid/content/Context;Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v4

    if-nez v4, :cond_1

    return-void

    .line 178
    :cond_1
    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    .line 179
    const-string v5, "android.os.Build.FINGERPRINT"

    invoke-interface {v4, v5}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 181
    :cond_2
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/debug/DebugMenuFragment;->getContext()Landroid/content/Context;

    move-result-object p0

    const v0, 0x7f1002fa

    invoke-static {p0, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    .line 183
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private final initialize()V
    .locals 0

    .line 97
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/debug/DebugMenuFragment;->initializeAutoPowerOff()V

    .line 98
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/debug/DebugMenuFragment;->initializeLowPowerMode()V

    .line 99
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/debug/DebugMenuFragment;->initializeForceSettingMigration()V

    .line 100
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/debug/DebugMenuFragment;->initializeShowSpiritLevelInDegrees()V

    .line 101
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/debug/DebugMenuFragment;->initializeChangeProjectSetting()V

    .line 102
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/debug/DebugMenuFragment;->initializeExecutorException()V

    return-void
.end method

.method private final initializeAutoPowerOff()V
    .locals 3

    .line 107
    const-string v0, "KEY_DEBUG_DISABLE_AUTO_POWER_OFF"

    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    .line 106
    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/debug/DebugMenuFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type androidx.preference.SwitchPreference"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroidx/preference/SwitchPreference;

    .line 108
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/debug/DebugMenuFragment;->getPreferenceScreen()Landroidx/preference/PreferenceScreen;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/preference/PreferenceScreen;->getSharedPreferences()Landroid/content/SharedPreferences;

    move-result-object p0

    const/4 v2, 0x0

    .line 109
    invoke-interface {p0, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    invoke-virtual {v1, p0}, Landroidx/preference/SwitchPreference;->setChecked(Z)V

    return-void
.end method

.method private final initializeChangeProjectSetting()V
    .locals 3

    .line 140
    const-string v0, "KEY_DEBUG_ENABLE_CHANGE_PROJECT_SETTING"

    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    .line 139
    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/debug/DebugMenuFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type androidx.preference.SwitchPreference"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroidx/preference/SwitchPreference;

    .line 141
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/debug/DebugMenuFragment;->getPreferenceScreen()Landroidx/preference/PreferenceScreen;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/preference/PreferenceScreen;->getSharedPreferences()Landroid/content/SharedPreferences;

    move-result-object p0

    const/4 v2, 0x0

    .line 142
    invoke-interface {p0, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    invoke-virtual {v1, p0}, Landroidx/preference/SwitchPreference;->setChecked(Z)V

    return-void
.end method

.method private final initializeExecutorException()V
    .locals 3

    .line 148
    const-string v0, "KEY_DEBUG_ENABLE_EXECUTOR_EXCEPTION"

    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    .line 147
    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/debug/DebugMenuFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type androidx.preference.SwitchPreference"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroidx/preference/SwitchPreference;

    .line 149
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/debug/DebugMenuFragment;->getPreferenceScreen()Landroidx/preference/PreferenceScreen;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/preference/PreferenceScreen;->getSharedPreferences()Landroid/content/SharedPreferences;

    move-result-object p0

    const/4 v2, 0x0

    .line 150
    invoke-interface {p0, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    invoke-virtual {v1, p0}, Landroidx/preference/SwitchPreference;->setChecked(Z)V

    return-void
.end method

.method private final initializeForceSettingMigration()V
    .locals 2

    .line 123
    const-string v0, "KEY_DEBUG_FORCE_MIGRATE_SETTINGS"

    check-cast v0, Ljava/lang/CharSequence;

    .line 122
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/debug/DebugMenuFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    .line 124
    new-instance v1, Lcom/sonymobile/cinemapro/debug/DebugMenuFragment$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/sonymobile/cinemapro/debug/DebugMenuFragment$$ExternalSyntheticLambda0;-><init>(Lcom/sonymobile/cinemapro/debug/DebugMenuFragment;)V

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    return-void
.end method

.method private static final initializeForceSettingMigration$lambda$0(Lcom/sonymobile/cinemapro/debug/DebugMenuFragment;Landroidx/preference/Preference;)Z
    .locals 0

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 125
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/debug/DebugMenuFragment;->clearFingerPrint()V

    const/4 p0, 0x1

    return p0
.end method

.method private final initializeLowPowerMode()V
    .locals 3

    .line 115
    const-string v0, "KEY_DEBUG_DISABLE_LOW_POWER_MODE"

    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    .line 114
    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/debug/DebugMenuFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type androidx.preference.SwitchPreference"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroidx/preference/SwitchPreference;

    .line 116
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/debug/DebugMenuFragment;->getPreferenceScreen()Landroidx/preference/PreferenceScreen;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/preference/PreferenceScreen;->getSharedPreferences()Landroid/content/SharedPreferences;

    move-result-object p0

    const/4 v2, 0x0

    .line 117
    invoke-interface {p0, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    invoke-virtual {v1, p0}, Landroidx/preference/SwitchPreference;->setChecked(Z)V

    return-void
.end method

.method private final initializeShowSpiritLevelInDegrees()V
    .locals 3

    .line 132
    const-string v0, "KEY_DEBUG_SHOW_SPIRIT_LEVEL_IN_DEGREES"

    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    .line 131
    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/debug/DebugMenuFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type androidx.preference.SwitchPreference"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroidx/preference/SwitchPreference;

    .line 133
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/debug/DebugMenuFragment;->getPreferenceScreen()Landroidx/preference/PreferenceScreen;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/preference/PreferenceScreen;->getSharedPreferences()Landroid/content/SharedPreferences;

    move-result-object p0

    const/4 v2, 0x0

    .line 134
    invoke-interface {p0, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    invoke-virtual {v1, p0}, Landroidx/preference/SwitchPreference;->setChecked(Z)V

    return-void
.end method

.method private final reset(Landroid/content/Context;)V
    .locals 1

    .line 155
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/debug/DebugParameterUtils;->INSTANCE:Lcom/sonymobile/cinemapro/common/util/debug/DebugParameterUtils;

    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/common/util/debug/DebugParameterUtils;->reset(Landroid/content/Context;)V

    .line 156
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/debug/DebugMenuFragment;->initialize()V

    return-void
.end method

.method private final showKillProcessToast()V
    .locals 2

    .line 160
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/debug/DebugMenuFragment;->getContext()Landroid/content/Context;

    move-result-object p0

    const v0, 0x7f1002fb

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    .line 162
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 0

    .line 40
    invoke-super {p0, p1}, Landroidx/preference/PreferenceFragmentCompat;->onActivityCreated(Landroid/os/Bundle;)V

    const/4 p1, 0x1

    .line 41
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/debug/DebugMenuFragment;->setHasOptionsMenu(Z)V

    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;Landroid/view/MenuInflater;)V
    .locals 1

    const-string v0, "menu"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "inflater"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 45
    invoke-super {p0, p1, p2}, Landroidx/preference/PreferenceFragmentCompat;->onCreateOptionsMenu(Landroid/view/Menu;Landroid/view/MenuInflater;)V

    const p0, 0x7f0d0008

    .line 46
    invoke-virtual {p2, p0, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    return-void
.end method

.method public onCreatePreferences(Landroid/os/Bundle;Ljava/lang/String;)V
    .locals 1

    .line 33
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/debug/DebugMenuFragment;->getPreferenceManager()Landroidx/preference/PreferenceManager;

    move-result-object p1

    .line 34
    const-string v0, "com.sonymobile.cinemapro.shared_preferences_debug"

    .line 33
    invoke-virtual {p1, v0}, Landroidx/preference/PreferenceManager;->setSharedPreferencesName(Ljava/lang/String;)V

    const p1, 0x7f130002

    .line 35
    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/cinemapro/debug/DebugMenuFragment;->setPreferencesFromResource(ILjava/lang/String;)V

    .line 36
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/debug/DebugMenuFragment;->initialize()V

    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 2

    const-string v0, "item"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 50
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/debug/DebugMenuFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 52
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result p1

    const v1, 0x7f0900c4

    if-ne p1, v1, :cond_0

    .line 53
    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/debug/DebugMenuFragment;->reset(Landroid/content/Context;)V

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public onPause()V
    .locals 1

    .line 66
    invoke-super {p0}, Landroidx/preference/PreferenceFragmentCompat;->onPause()V

    .line 67
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/debug/DebugMenuFragment;->getPreferenceScreen()Landroidx/preference/PreferenceScreen;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/preference/PreferenceScreen;->getSharedPreferences()Landroid/content/SharedPreferences;

    move-result-object v0

    if-eqz v0, :cond_0

    check-cast p0, Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

    invoke-interface {v0, p0}, Landroid/content/SharedPreferences;->unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    :cond_0
    return-void
.end method

.method public onResume()V
    .locals 1

    .line 61
    invoke-super {p0}, Landroidx/preference/PreferenceFragmentCompat;->onResume()V

    .line 62
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/debug/DebugMenuFragment;->getPreferenceScreen()Landroidx/preference/PreferenceScreen;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/preference/PreferenceScreen;->getSharedPreferences()Landroid/content/SharedPreferences;

    move-result-object v0

    if-eqz v0, :cond_0

    check-cast p0, Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

    invoke-interface {v0, p0}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    :cond_0
    return-void
.end method

.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 3

    const-string v0, "sharedPreferences"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p2, :cond_4

    .line 71
    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x0

    const-string v2, "null cannot be cast to non-null type androidx.preference.SwitchPreference"

    sparse-switch v0, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v0, "KEY_DEBUG_DISABLE_LOW_POWER_MODE"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_0

    .line 77
    :cond_0
    move-object v0, p2

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/debug/DebugMenuFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroidx/preference/SwitchPreference;

    .line 78
    invoke-interface {p1, p2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    invoke-virtual {v0, p1}, Landroidx/preference/SwitchPreference;->setChecked(Z)V

    .line 79
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/debug/DebugMenuFragment;->showKillProcessToast()V

    goto/16 :goto_0

    .line 71
    :sswitch_1
    const-string v0, "KEY_DEBUG_ENABLE_EXECUTOR_EXCEPTION"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 86
    :cond_1
    move-object v0, p2

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/debug/DebugMenuFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object p0

    invoke-static {p0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroidx/preference/SwitchPreference;

    .line 87
    invoke-interface {p1, p2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    invoke-virtual {p0, p1}, Landroidx/preference/SwitchPreference;->setChecked(Z)V

    goto :goto_0

    .line 71
    :sswitch_2
    const-string v0, "KEY_DEBUG_DISABLE_AUTO_POWER_OFF"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 73
    move-object v0, p2

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/debug/DebugMenuFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object p0

    invoke-static {p0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroidx/preference/SwitchPreference;

    .line 74
    invoke-interface {p1, p2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    invoke-virtual {p0, p1}, Landroidx/preference/SwitchPreference;->setChecked(Z)V

    goto :goto_0

    .line 71
    :sswitch_3
    const-string v0, "KEY_DEBUG_ENABLE_CHANGE_PROJECT_SETTING"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    .line 82
    :cond_2
    move-object v0, p2

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/debug/DebugMenuFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object p0

    invoke-static {p0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroidx/preference/SwitchPreference;

    .line 83
    invoke-interface {p1, p2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    invoke-virtual {p0, p1}, Landroidx/preference/SwitchPreference;->setChecked(Z)V

    goto :goto_0

    .line 71
    :sswitch_4
    const-string v0, "KEY_DEBUG_DEVICE_STATE_TRANSITION_RESTRICTED"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    .line 90
    :cond_3
    move-object v0, p2

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/debug/DebugMenuFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object p0

    invoke-static {p0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroidx/preference/SwitchPreference;

    .line 91
    invoke-interface {p1, p2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    invoke-virtual {p0, p1}, Landroidx/preference/SwitchPreference;->setChecked(Z)V

    :cond_4
    :goto_0
    return-void

    :sswitch_data_0
    .sparse-switch
        -0x47c856a6 -> :sswitch_4
        0x2d9a9b8b -> :sswitch_3
        0x3bf72c48 -> :sswitch_2
        0x3e1dbef3 -> :sswitch_1
        0x77f1fa8b -> :sswitch_0
    .end sparse-switch
.end method
