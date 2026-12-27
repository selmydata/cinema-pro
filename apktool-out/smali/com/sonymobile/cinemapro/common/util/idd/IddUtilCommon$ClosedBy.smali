.class public final enum Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon$ClosedBy;
.super Ljava/lang/Enum;
.source "IddUtilCommon.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ClosedBy"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon$ClosedBy;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon$ClosedBy;

.field public static final enum BACK_KEY:Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon$ClosedBy;

.field public static final enum SWIPE:Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon$ClosedBy;


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon$ClosedBy;
    .locals 2

    .line 50
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon$ClosedBy;->SWIPE:Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon$ClosedBy;

    sget-object v1, Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon$ClosedBy;->BACK_KEY:Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon$ClosedBy;

    filled-new-array {v0, v1}, [Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon$ClosedBy;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 51
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon$ClosedBy;

    const-string v1, "SWIPE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon$ClosedBy;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon$ClosedBy;->SWIPE:Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon$ClosedBy;

    .line 52
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon$ClosedBy;

    const-string v1, "BACK_KEY"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon$ClosedBy;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon$ClosedBy;->BACK_KEY:Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon$ClosedBy;

    .line 50
    invoke-static {}, Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon$ClosedBy;->$values()[Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon$ClosedBy;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon$ClosedBy;->$VALUES:[Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon$ClosedBy;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 50
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon$ClosedBy;
    .locals 1

    .line 50
    const-class v0, Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon$ClosedBy;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon$ClosedBy;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon$ClosedBy;
    .locals 1

    .line 50
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon$ClosedBy;->$VALUES:[Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon$ClosedBy;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon$ClosedBy;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon$ClosedBy;

    return-object v0
.end method
