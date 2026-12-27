.class public final Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItemUtils;
.super Ljava/lang/Object;
.source "ContentRecordSettingsItemUtils.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItemUtils$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\u0018\u0000 \u00032\u00020\u0001:\u0001\u0003B\u0005\u00a2\u0006\u0002\u0010\u0002\u00a8\u0006\u0004"
    }
    d2 = {
        "Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItemUtils;",
        "",
        "()V",
        "Companion",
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
.field public static final Companion:Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItemUtils$Companion;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItemUtils$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItemUtils$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItemUtils;->Companion:Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItemUtils$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final generateDetailDialogText(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItemUtils;->Companion:Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItemUtils$Companion;

    invoke-virtual {v0, p0, p1}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItemUtils$Companion;->generateDetailDialogText(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final generateFilePathDetailDialogValue(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItemUtils;->Companion:Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItemUtils$Companion;

    invoke-virtual {v0, p0, p1}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItemUtils$Companion;->generateFilePathDetailDialogValue(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final generateFpsDetailDialogValue(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItemUtils;->Companion:Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItemUtils$Companion;

    invoke-virtual {v0, p0, p1, p2}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItemUtils$Companion;->generateFpsDetailDialogValue(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final generateSavedToDetailDialogValue(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItemUtils;->Companion:Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItemUtils$Companion;

    invoke-virtual {v0, p0, p1}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItemUtils$Companion;->generateSavedToDetailDialogValue(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final generateShutterAngleDetailDialogValue(FZI)Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItemUtils;->Companion:Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItemUtils$Companion;

    invoke-virtual {v0, p0, p1, p2}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItemUtils$Companion;->generateShutterAngleDetailDialogValue(FZI)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final generateWhiteBalanceDetailDialogDescription(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;FF)Ljava/lang/String;
    .locals 6
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItemUtils;->Companion:Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItemUtils$Companion;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    invoke-virtual/range {v0 .. v5}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItemUtils$Companion;->generateWhiteBalanceDetailDialogDescription(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;FF)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final generateWhiteBalanceDetailDialogValue(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;FF)Ljava/lang/String;
    .locals 6
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItemUtils;->Companion:Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItemUtils$Companion;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    invoke-virtual/range {v0 .. v5}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItemUtils$Companion;->generateWhiteBalanceDetailDialogValue(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;FF)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
