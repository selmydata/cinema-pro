.class public final enum Lcom/sonymobile/cinemapro/SettingInfoActivity$LayoutType;
.super Ljava/lang/Enum;
.source "SettingInfoActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/SettingInfoActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "LayoutType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/SettingInfoActivity$LayoutType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/SettingInfoActivity$LayoutType;

.field public static final enum INFO_PAGE_COMMON:Lcom/sonymobile/cinemapro/SettingInfoActivity$LayoutType;

.field public static final enum INFO_PAGE_NO_IMAGE:Lcom/sonymobile/cinemapro/SettingInfoActivity$LayoutType;


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/SettingInfoActivity$LayoutType;
    .locals 2

    .line 29
    sget-object v0, Lcom/sonymobile/cinemapro/SettingInfoActivity$LayoutType;->INFO_PAGE_COMMON:Lcom/sonymobile/cinemapro/SettingInfoActivity$LayoutType;

    sget-object v1, Lcom/sonymobile/cinemapro/SettingInfoActivity$LayoutType;->INFO_PAGE_NO_IMAGE:Lcom/sonymobile/cinemapro/SettingInfoActivity$LayoutType;

    filled-new-array {v0, v1}, [Lcom/sonymobile/cinemapro/SettingInfoActivity$LayoutType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 30
    new-instance v0, Lcom/sonymobile/cinemapro/SettingInfoActivity$LayoutType;

    const-string v1, "INFO_PAGE_COMMON"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/SettingInfoActivity$LayoutType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/SettingInfoActivity$LayoutType;->INFO_PAGE_COMMON:Lcom/sonymobile/cinemapro/SettingInfoActivity$LayoutType;

    .line 31
    new-instance v0, Lcom/sonymobile/cinemapro/SettingInfoActivity$LayoutType;

    const-string v1, "INFO_PAGE_NO_IMAGE"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/SettingInfoActivity$LayoutType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/SettingInfoActivity$LayoutType;->INFO_PAGE_NO_IMAGE:Lcom/sonymobile/cinemapro/SettingInfoActivity$LayoutType;

    .line 29
    invoke-static {}, Lcom/sonymobile/cinemapro/SettingInfoActivity$LayoutType;->$values()[Lcom/sonymobile/cinemapro/SettingInfoActivity$LayoutType;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/SettingInfoActivity$LayoutType;->$VALUES:[Lcom/sonymobile/cinemapro/SettingInfoActivity$LayoutType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 29
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/SettingInfoActivity$LayoutType;
    .locals 1

    .line 29
    const-class v0, Lcom/sonymobile/cinemapro/SettingInfoActivity$LayoutType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/SettingInfoActivity$LayoutType;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/SettingInfoActivity$LayoutType;
    .locals 1

    .line 29
    sget-object v0, Lcom/sonymobile/cinemapro/SettingInfoActivity$LayoutType;->$VALUES:[Lcom/sonymobile/cinemapro/SettingInfoActivity$LayoutType;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/SettingInfoActivity$LayoutType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/SettingInfoActivity$LayoutType;

    return-object v0
.end method
