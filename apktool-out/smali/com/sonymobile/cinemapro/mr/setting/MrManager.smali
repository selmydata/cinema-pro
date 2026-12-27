.class public final Lcom/sonymobile/cinemapro/mr/setting/MrManager;
.super Ljava/lang/Object;
.source "MrManager.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMrManager.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MrManager.kt\ncom/sonymobile/cinemapro/mr/setting/MrManager\n+ 2 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n*L\n1#1,74:1\n13309#2,2:75\n*S KotlinDebug\n*F\n+ 1 MrManager.kt\ncom/sonymobile/cinemapro/mr/setting/MrManager\n*L\n21#1:75,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000<\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010%\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0002\u0008\u0006\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u0006\u0010\r\u001a\u00020\u000eJ\u000e\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\tJ\u000e\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0011\u001a\u00020\tJ\u0010\u0010\u0014\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\tH\u0002J\u0016\u0010\u0015\u001a\u00020\u000e2\u0006\u0010\u0011\u001a\u00020\t2\u0006\u0010\u0016\u001a\u00020\u0010J\u0016\u0010\u0017\u001a\u00020\u000e2\u0006\u0010\u0011\u001a\u00020\t2\u0006\u0010\u0018\u001a\u00020\u0013R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006R\u001a\u0010\u0007\u001a\u000e\u0012\u0004\u0012\u00020\t\u0012\u0004\u0012\u00020\n0\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u000cX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0019"
    }
    d2 = {
        "Lcom/sonymobile/cinemapro/mr/setting/MrManager;",
        "",
        "context",
        "Landroid/content/Context;",
        "(Landroid/content/Context;)V",
        "getContext",
        "()Landroid/content/Context;",
        "mrInfoMap",
        "",
        "Lcom/sonymobile/cinemapro/mr/setting/SlotItem;",
        "Lcom/sonymobile/cinemapro/mr/setting/MrInfo;",
        "mrPreferences",
        "Lcom/sonymobile/cinemapro/mr/setting/CinemaMrPreferences;",
        "apply",
        "",
        "getMrSettings",
        "Lcom/sonymobile/cinemapro/mr/setting/MrSettings;",
        "slotItem",
        "getSavedTime",
        "",
        "getSettingsFromShare",
        "setMrSettings",
        "mrSettings",
        "setSavedTime",
        "time",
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


# instance fields
.field private final context:Landroid/content/Context;

.field private final mrInfoMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/sonymobile/cinemapro/mr/setting/SlotItem;",
            "Lcom/sonymobile/cinemapro/mr/setting/MrInfo;",
            ">;"
        }
    .end annotation
.end field

.field private final mrPreferences:Lcom/sonymobile/cinemapro/mr/setting/CinemaMrPreferences;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 8

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/sonymobile/cinemapro/mr/setting/MrManager;->context:Landroid/content/Context;

    .line 15
    new-instance v0, Lcom/sonymobile/cinemapro/mr/setting/CinemaMrPreferences;

    const/4 v1, 0x1

    invoke-direct {v0, p1, v1}, Lcom/sonymobile/cinemapro/mr/setting/CinemaMrPreferences;-><init>(Landroid/content/Context;Z)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrManager;->mrPreferences:Lcom/sonymobile/cinemapro/mr/setting/CinemaMrPreferences;

    .line 17
    new-instance p1, Ljava/util/LinkedHashMap;

    invoke-direct {p1}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast p1, Ljava/util/Map;

    iput-object p1, p0, Lcom/sonymobile/cinemapro/mr/setting/MrManager;->mrInfoMap:Ljava/util/Map;

    .line 21
    invoke-static {}, Lcom/sonymobile/cinemapro/mr/setting/SlotItem;->values()[Lcom/sonymobile/cinemapro/mr/setting/SlotItem;

    move-result-object v0

    .line 75
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 22
    new-instance v4, Lcom/sonymobile/cinemapro/mr/setting/MrInfo;

    iget-object v5, p0, Lcom/sonymobile/cinemapro/mr/setting/MrManager;->mrPreferences:Lcom/sonymobile/cinemapro/mr/setting/CinemaMrPreferences;

    invoke-virtual {v5, v3}, Lcom/sonymobile/cinemapro/mr/setting/CinemaMrPreferences;->getSavedTime(Lcom/sonymobile/cinemapro/mr/setting/SlotItem;)J

    move-result-wide v5

    invoke-direct {p0, v3}, Lcom/sonymobile/cinemapro/mr/setting/MrManager;->getSettingsFromShare(Lcom/sonymobile/cinemapro/mr/setting/SlotItem;)Lcom/sonymobile/cinemapro/mr/setting/MrSettings;

    move-result-object v7

    invoke-direct {v4, v3, v5, v6, v7}, Lcom/sonymobile/cinemapro/mr/setting/MrInfo;-><init>(Lcom/sonymobile/cinemapro/mr/setting/SlotItem;JLcom/sonymobile/cinemapro/mr/setting/MrSettings;)V

    invoke-interface {p1, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private final getSettingsFromShare(Lcom/sonymobile/cinemapro/mr/setting/SlotItem;)Lcom/sonymobile/cinemapro/mr/setting/MrSettings;
    .locals 3

    .line 45
    new-instance v0, Lcom/sonymobile/cinemapro/mr/setting/MrSettings;

    .line 46
    iget-object v1, p0, Lcom/sonymobile/cinemapro/mr/setting/MrManager;->mrPreferences:Lcom/sonymobile/cinemapro/mr/setting/CinemaMrPreferences;

    invoke-virtual {v1, p1}, Lcom/sonymobile/cinemapro/mr/setting/CinemaMrPreferences;->getMrCameraSettings(Lcom/sonymobile/cinemapro/mr/setting/SlotItem;)Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;

    move-result-object v1

    const-string v2, "getMrCameraSettings(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 47
    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrManager;->mrPreferences:Lcom/sonymobile/cinemapro/mr/setting/CinemaMrPreferences;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/mr/setting/CinemaMrPreferences;->getMrCommonSettings(Lcom/sonymobile/cinemapro/mr/setting/SlotItem;)Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;

    move-result-object p0

    const-string p1, "getMrCommonSettings(...)"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 45
    invoke-direct {v0, v1, p0}, Lcom/sonymobile/cinemapro/mr/setting/MrSettings;-><init>(Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;)V

    return-object v0
.end method


# virtual methods
.method public final apply()V
    .locals 0

    .line 51
    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrManager;->mrPreferences:Lcom/sonymobile/cinemapro/mr/setting/CinemaMrPreferences;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/mr/setting/CinemaMrPreferences;->apply()V

    return-void
.end method

.method public final getContext()Landroid/content/Context;
    .locals 0

    .line 13
    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrManager;->context:Landroid/content/Context;

    return-object p0
.end method

.method public final getMrSettings(Lcom/sonymobile/cinemapro/mr/setting/SlotItem;)Lcom/sonymobile/cinemapro/mr/setting/MrSettings;
    .locals 1

    const-string v0, "slotItem"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 34
    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrManager;->mrInfoMap:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast p0, Lcom/sonymobile/cinemapro/mr/setting/MrInfo;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/mr/setting/MrInfo;->getSettings()Lcom/sonymobile/cinemapro/mr/setting/MrSettings;

    move-result-object p0

    return-object p0
.end method

.method public final getSavedTime(Lcom/sonymobile/cinemapro/mr/setting/SlotItem;)J
    .locals 1

    const-string v0, "slotItem"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 42
    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrManager;->mrInfoMap:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast p0, Lcom/sonymobile/cinemapro/mr/setting/MrInfo;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/mr/setting/MrInfo;->getSavedTime()J

    move-result-wide p0

    return-wide p0
.end method

.method public final setMrSettings(Lcom/sonymobile/cinemapro/mr/setting/SlotItem;Lcom/sonymobile/cinemapro/mr/setting/MrSettings;)V
    .locals 2

    const-string v0, "slotItem"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "mrSettings"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 28
    iget-object v0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrManager;->mrInfoMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v0, Lcom/sonymobile/cinemapro/mr/setting/MrInfo;

    invoke-virtual {v0, p2}, Lcom/sonymobile/cinemapro/mr/setting/MrInfo;->setSettings(Lcom/sonymobile/cinemapro/mr/setting/MrSettings;)V

    .line 30
    iget-object v0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrManager;->mrPreferences:Lcom/sonymobile/cinemapro/mr/setting/CinemaMrPreferences;

    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/mr/setting/MrSettings;->getCameraSettings()Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/sonymobile/cinemapro/mr/setting/CinemaMrPreferences;->setMrCameraSettings(Lcom/sonymobile/cinemapro/mr/setting/SlotItem;Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;)V

    .line 31
    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrManager;->mrPreferences:Lcom/sonymobile/cinemapro/mr/setting/CinemaMrPreferences;

    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/mr/setting/MrSettings;->getCommonSettings()Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/cinemapro/mr/setting/CinemaMrPreferences;->setMrCommonSettings(Lcom/sonymobile/cinemapro/mr/setting/SlotItem;Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;)V

    return-void
.end method

.method public final setSavedTime(Lcom/sonymobile/cinemapro/mr/setting/SlotItem;J)V
    .locals 1

    const-string v0, "slotItem"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 37
    iget-object v0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrManager;->mrInfoMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v0, Lcom/sonymobile/cinemapro/mr/setting/MrInfo;

    invoke-virtual {v0, p2, p3}, Lcom/sonymobile/cinemapro/mr/setting/MrInfo;->setSavedTime(J)V

    .line 39
    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrManager;->mrPreferences:Lcom/sonymobile/cinemapro/mr/setting/CinemaMrPreferences;

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/cinemapro/mr/setting/CinemaMrPreferences;->setSavedTime(Lcom/sonymobile/cinemapro/mr/setting/SlotItem;Ljava/lang/Long;)V

    return-void
.end method
