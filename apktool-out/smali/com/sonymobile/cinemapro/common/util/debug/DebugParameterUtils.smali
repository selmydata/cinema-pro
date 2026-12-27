.class public final Lcom/sonymobile/cinemapro/common/util/debug/DebugParameterUtils;
.super Ljava/lang/Object;
.source "DebugParameterUtils.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0008\n\u0002\u0010\u000b\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\t\n\u0002\u0010\u0002\n\u0002\u0008\u0002\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0012\u0010\u0011\u001a\u0004\u0018\u00010\u00122\u0006\u0010\u0013\u001a\u00020\u0014H\u0002J\u000e\u0010\u0015\u001a\u00020\r2\u0006\u0010\u0013\u001a\u00020\u0014J\u000e\u0010\u0016\u001a\u00020\r2\u0006\u0010\u0013\u001a\u00020\u0014J\u000e\u0010\u0017\u001a\u00020\r2\u0006\u0010\u0013\u001a\u00020\u0014J\u000e\u0010\u0018\u001a\u00020\r2\u0006\u0010\u0013\u001a\u00020\u0014J\u000e\u0010\u0019\u001a\u00020\r2\u0006\u0010\u0013\u001a\u00020\u0014J\u000e\u0010\u001a\u001a\u00020\r2\u0006\u0010\u0013\u001a\u00020\u0014J\u0018\u0010\u001b\u001a\u00020\r2\u0006\u0010\u0013\u001a\u00020\u00142\u0006\u0010\u001c\u001a\u00020\u0004H\u0002J\u000e\u0010\u001d\u001a\u00020\u001e2\u0006\u0010\u0013\u001a\u00020\u0014J\u000e\u0010\u001f\u001a\u00020\u001e2\u0006\u0010\u0013\u001a\u00020\u0014R\u000e\u0010\u0003\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u001b\u0010\u000c\u001a\u00020\r8FX\u0086\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u000f\u0010\u0010\u001a\u0004\u0008\u000c\u0010\u000e\u00a8\u0006 "
    }
    d2 = {
        "Lcom/sonymobile/cinemapro/common/util/debug/DebugParameterUtils;",
        "",
        "()V",
        "KEY_DEBUG_DEVICE_STATE_TRANSITION_RESTRICTED",
        "",
        "KEY_DEBUG_DISABLE_AUTO_POWER_OFF",
        "KEY_DEBUG_DISABLE_LOW_POWER_MODE",
        "KEY_DEBUG_ENABLE_CHANGE_PROJECT_SETTING",
        "KEY_DEBUG_ENABLE_EXECUTOR_EXCEPTION",
        "KEY_DEBUG_FORCE_MIGRATE_SETTINGS",
        "KEY_DEBUG_SHOW_SPIRIT_LEVEL_IN_DEGREES",
        "SHARED_PREFERENCES_CINEMAPRO_DEBUG",
        "isUserBuild",
        "",
        "()Z",
        "isUserBuild$delegate",
        "Lkotlin/Lazy;",
        "getSharedPreferences",
        "Landroid/content/SharedPreferences;",
        "context",
        "Landroid/content/Context;",
        "isAutoPowerOffDisabled",
        "isChangeProjectSettingEnabled",
        "isDeviceStateTransitionRestrictEnabled",
        "isExecutorExceptionEnabled",
        "isLowPowerModeDisabled",
        "isShowSpiritLevelInDegrees",
        "isTrue",
        "key",
        "preload",
        "",
        "reset",
        "common_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final INSTANCE:Lcom/sonymobile/cinemapro/common/util/debug/DebugParameterUtils;

.field public static final KEY_DEBUG_DEVICE_STATE_TRANSITION_RESTRICTED:Ljava/lang/String; = "KEY_DEBUG_DEVICE_STATE_TRANSITION_RESTRICTED"

.field public static final KEY_DEBUG_DISABLE_AUTO_POWER_OFF:Ljava/lang/String; = "KEY_DEBUG_DISABLE_AUTO_POWER_OFF"

.field public static final KEY_DEBUG_DISABLE_LOW_POWER_MODE:Ljava/lang/String; = "KEY_DEBUG_DISABLE_LOW_POWER_MODE"

.field public static final KEY_DEBUG_ENABLE_CHANGE_PROJECT_SETTING:Ljava/lang/String; = "KEY_DEBUG_ENABLE_CHANGE_PROJECT_SETTING"

.field public static final KEY_DEBUG_ENABLE_EXECUTOR_EXCEPTION:Ljava/lang/String; = "KEY_DEBUG_ENABLE_EXECUTOR_EXCEPTION"

.field public static final KEY_DEBUG_FORCE_MIGRATE_SETTINGS:Ljava/lang/String; = "KEY_DEBUG_FORCE_MIGRATE_SETTINGS"

.field public static final KEY_DEBUG_SHOW_SPIRIT_LEVEL_IN_DEGREES:Ljava/lang/String; = "KEY_DEBUG_SHOW_SPIRIT_LEVEL_IN_DEGREES"

.field public static final SHARED_PREFERENCES_CINEMAPRO_DEBUG:Ljava/lang/String; = "com.sonymobile.cinemapro.shared_preferences_debug"

.field private static final isUserBuild$delegate:Lkotlin/Lazy;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/sonymobile/cinemapro/common/util/debug/DebugParameterUtils;

    invoke-direct {v0}, Lcom/sonymobile/cinemapro/common/util/debug/DebugParameterUtils;-><init>()V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/debug/DebugParameterUtils;->INSTANCE:Lcom/sonymobile/cinemapro/common/util/debug/DebugParameterUtils;

    .line 39
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/debug/DebugParameterUtils$isUserBuild$2;->INSTANCE:Lcom/sonymobile/cinemapro/common/util/debug/DebugParameterUtils$isUserBuild$2;

    check-cast v0, Lkotlin/jvm/functions/Function0;

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/debug/DebugParameterUtils;->isUserBuild$delegate:Lkotlin/Lazy;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 1

    .line 123
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/common/util/debug/DebugParameterUtils;->isUserBuild()Z

    move-result p0

    if-nez p0, :cond_0

    .line 124
    const-string p0, "com.sonymobile.cinemapro.shared_preferences_debug"

    const/4 v0, 0x0

    invoke-virtual {p1, p0, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method private final isTrue(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 2

    .line 116
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/common/util/debug/DebugParameterUtils;->isUserBuild()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    .line 117
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/common/util/debug/DebugParameterUtils;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    if-nez p0, :cond_0

    return v1

    :cond_0
    invoke-interface {p0, p2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0

    :cond_1
    return v1
.end method


# virtual methods
.method public final isAutoPowerOffDisabled(Landroid/content/Context;)Z
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 68
    const-string v0, "KEY_DEBUG_DISABLE_AUTO_POWER_OFF"

    invoke-direct {p0, p1, v0}, Lcom/sonymobile/cinemapro/common/util/debug/DebugParameterUtils;->isTrue(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public final isChangeProjectSettingEnabled(Landroid/content/Context;)Z
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 95
    const-string v0, "KEY_DEBUG_ENABLE_CHANGE_PROJECT_SETTING"

    invoke-direct {p0, p1, v0}, Lcom/sonymobile/cinemapro/common/util/debug/DebugParameterUtils;->isTrue(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public final isDeviceStateTransitionRestrictEnabled(Landroid/content/Context;)Z
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 113
    const-string v0, "KEY_DEBUG_DEVICE_STATE_TRANSITION_RESTRICTED"

    invoke-direct {p0, p1, v0}, Lcom/sonymobile/cinemapro/common/util/debug/DebugParameterUtils;->isTrue(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public final isExecutorExceptionEnabled(Landroid/content/Context;)Z
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 104
    const-string v0, "KEY_DEBUG_ENABLE_EXECUTOR_EXCEPTION"

    invoke-direct {p0, p1, v0}, Lcom/sonymobile/cinemapro/common/util/debug/DebugParameterUtils;->isTrue(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public final isLowPowerModeDisabled(Landroid/content/Context;)Z
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 77
    const-string v0, "KEY_DEBUG_DISABLE_LOW_POWER_MODE"

    invoke-direct {p0, p1, v0}, Lcom/sonymobile/cinemapro/common/util/debug/DebugParameterUtils;->isTrue(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public final isShowSpiritLevelInDegrees(Landroid/content/Context;)Z
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 86
    const-string v0, "KEY_DEBUG_SHOW_SPIRIT_LEVEL_IN_DEGREES"

    invoke-direct {p0, p1, v0}, Lcom/sonymobile/cinemapro/common/util/debug/DebugParameterUtils;->isTrue(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public final isUserBuild()Z
    .locals 0

    .line 39
    sget-object p0, Lcom/sonymobile/cinemapro/common/util/debug/DebugParameterUtils;->isUserBuild$delegate:Lkotlin/Lazy;

    invoke-interface {p0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public final preload(Landroid/content/Context;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 47
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/common/util/debug/DebugParameterUtils;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    return-void
.end method

.method public final reset(Landroid/content/Context;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 51
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/common/util/debug/DebugParameterUtils;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 52
    const-string p1, "KEY_DEBUG_DISABLE_AUTO_POWER_OFF"

    invoke-interface {p0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 53
    const-string p1, "KEY_DEBUG_DISABLE_LOW_POWER_MODE"

    invoke-interface {p0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 54
    const-string p1, "KEY_DEBUG_ENABLE_CHANGE_PROJECT_SETTING"

    invoke-interface {p0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 55
    const-string p1, "KEY_DEBUG_ENABLE_EXECUTOR_EXCEPTION"

    invoke-interface {p0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 56
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_0
    return-void
.end method
