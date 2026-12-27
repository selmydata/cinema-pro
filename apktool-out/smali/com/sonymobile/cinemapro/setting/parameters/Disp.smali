.class public final enum Lcom/sonymobile/cinemapro/setting/parameters/Disp;
.super Ljava/lang/Enum;
.source "Disp.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/setting/parameters/Disp;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/setting/parameters/Disp;

.field public static final enum OFF:Lcom/sonymobile/cinemapro/setting/parameters/Disp;

.field public static final enum ON:Lcom/sonymobile/cinemapro/setting/parameters/Disp;


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/setting/parameters/Disp;
    .locals 2

    .line 12
    sget-object v0, Lcom/sonymobile/cinemapro/setting/parameters/Disp;->ON:Lcom/sonymobile/cinemapro/setting/parameters/Disp;

    sget-object v1, Lcom/sonymobile/cinemapro/setting/parameters/Disp;->OFF:Lcom/sonymobile/cinemapro/setting/parameters/Disp;

    filled-new-array {v0, v1}, [Lcom/sonymobile/cinemapro/setting/parameters/Disp;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 13
    new-instance v0, Lcom/sonymobile/cinemapro/setting/parameters/Disp;

    const-string v1, "ON"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/setting/parameters/Disp;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/setting/parameters/Disp;->ON:Lcom/sonymobile/cinemapro/setting/parameters/Disp;

    .line 14
    new-instance v0, Lcom/sonymobile/cinemapro/setting/parameters/Disp;

    const-string v1, "OFF"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/setting/parameters/Disp;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/setting/parameters/Disp;->OFF:Lcom/sonymobile/cinemapro/setting/parameters/Disp;

    .line 12
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/parameters/Disp;->$values()[Lcom/sonymobile/cinemapro/setting/parameters/Disp;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/setting/parameters/Disp;->$VALUES:[Lcom/sonymobile/cinemapro/setting/parameters/Disp;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 12
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/setting/parameters/Disp;
    .locals 1

    .line 12
    const-class v0, Lcom/sonymobile/cinemapro/setting/parameters/Disp;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/setting/parameters/Disp;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/setting/parameters/Disp;
    .locals 1

    .line 12
    sget-object v0, Lcom/sonymobile/cinemapro/setting/parameters/Disp;->$VALUES:[Lcom/sonymobile/cinemapro/setting/parameters/Disp;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/setting/parameters/Disp;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/setting/parameters/Disp;

    return-object v0
.end method
