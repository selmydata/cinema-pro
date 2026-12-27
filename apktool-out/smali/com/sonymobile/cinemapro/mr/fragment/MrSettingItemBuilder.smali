.class public final Lcom/sonymobile/cinemapro/mr/fragment/MrSettingItemBuilder;
.super Ljava/lang/Object;
.source "MrSettingItemBuilder.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/mr/fragment/MrSettingItemBuilder$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\u0018\u0000 \u00032\u00020\u0001:\u0001\u0003B\u0005\u00a2\u0006\u0002\u0010\u0002\u00a8\u0006\u0004"
    }
    d2 = {
        "Lcom/sonymobile/cinemapro/mr/fragment/MrSettingItemBuilder;",
        "",
        "()V",
        "Companion",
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


# static fields
.field public static final Companion:Lcom/sonymobile/cinemapro/mr/fragment/MrSettingItemBuilder$Companion;

.field private static final TIME_FORMAT:Ljava/lang/String; = "yyyy-MM-dd-HH:mm:ss"


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingItemBuilder$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingItemBuilder$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingItemBuilder;->Companion:Lcom/sonymobile/cinemapro/mr/fragment/MrSettingItemBuilder$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final createMRLeftPreviewItems(Landroid/content/Context;Lcom/sonymobile/cinemapro/mr/setting/MrSettings;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/sonymobile/cinemapro/mr/setting/MrSettings;",
            ")",
            "Ljava/util/List<",
            "Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSettingItem;",
            ">;"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingItemBuilder;->Companion:Lcom/sonymobile/cinemapro/mr/fragment/MrSettingItemBuilder$Companion;

    invoke-virtual {v0, p0, p1}, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingItemBuilder$Companion;->createMRLeftPreviewItems(Landroid/content/Context;Lcom/sonymobile/cinemapro/mr/setting/MrSettings;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static final createMRMenuItems(Landroid/content/Context;Lcom/sonymobile/cinemapro/mr/setting/MrSettings;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/sonymobile/cinemapro/mr/setting/MrSettings;",
            ")",
            "Ljava/util/List<",
            "Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSettingItem;",
            ">;"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingItemBuilder;->Companion:Lcom/sonymobile/cinemapro/mr/fragment/MrSettingItemBuilder$Companion;

    invoke-virtual {v0, p0, p1}, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingItemBuilder$Companion;->createMRMenuItems(Landroid/content/Context;Lcom/sonymobile/cinemapro/mr/setting/MrSettings;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static final createMRRightPreviewItems(Landroid/content/Context;Lcom/sonymobile/cinemapro/mr/setting/MrSettings;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/sonymobile/cinemapro/mr/setting/MrSettings;",
            ")",
            "Ljava/util/List<",
            "Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSettingItem;",
            ">;"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingItemBuilder;->Companion:Lcom/sonymobile/cinemapro/mr/fragment/MrSettingItemBuilder$Companion;

    invoke-virtual {v0, p0, p1}, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingItemBuilder$Companion;->createMRRightPreviewItems(Landroid/content/Context;Lcom/sonymobile/cinemapro/mr/setting/MrSettings;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static final createMRTemperatureItem(Landroid/content/Context;Lcom/sonymobile/cinemapro/mr/setting/MrSettings;)Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSettingItem;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingItemBuilder;->Companion:Lcom/sonymobile/cinemapro/mr/fragment/MrSettingItemBuilder$Companion;

    invoke-virtual {v0, p0, p1}, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingItemBuilder$Companion;->createMRTemperatureItem(Landroid/content/Context;Lcom/sonymobile/cinemapro/mr/setting/MrSettings;)Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSettingItem;

    move-result-object p0

    return-object p0
.end method

.method public static final createMRWhiteBalanceItem(Landroid/content/Context;Lcom/sonymobile/cinemapro/mr/setting/MrSettings;Z)Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSettingItem;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingItemBuilder;->Companion:Lcom/sonymobile/cinemapro/mr/fragment/MrSettingItemBuilder$Companion;

    invoke-virtual {v0, p0, p1, p2}, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingItemBuilder$Companion;->createMRWhiteBalanceItem(Landroid/content/Context;Lcom/sonymobile/cinemapro/mr/setting/MrSettings;Z)Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSettingItem;

    move-result-object p0

    return-object p0
.end method

.method public static final createMrSlotItems(Landroid/content/Context;Lcom/sonymobile/cinemapro/mr/setting/MrManager;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/sonymobile/cinemapro/mr/setting/MrManager;",
            ")",
            "Ljava/util/List<",
            "Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;",
            ">;"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingItemBuilder;->Companion:Lcom/sonymobile/cinemapro/mr/fragment/MrSettingItemBuilder$Companion;

    invoke-virtual {v0, p0, p1}, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingItemBuilder$Companion;->createMrSlotItems(Landroid/content/Context;Lcom/sonymobile/cinemapro/mr/setting/MrManager;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method
