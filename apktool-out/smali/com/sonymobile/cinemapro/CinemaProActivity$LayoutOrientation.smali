.class public final enum Lcom/sonymobile/cinemapro/CinemaProActivity$LayoutOrientation;
.super Ljava/lang/Enum;
.source "CinemaProActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/CinemaProActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "LayoutOrientation"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/CinemaProActivity$LayoutOrientation;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/CinemaProActivity$LayoutOrientation;

.field public static final enum Landscape:Lcom/sonymobile/cinemapro/CinemaProActivity$LayoutOrientation;

.field public static final enum Portrait:Lcom/sonymobile/cinemapro/CinemaProActivity$LayoutOrientation;

.field public static final enum ReverseLandscape:Lcom/sonymobile/cinemapro/CinemaProActivity$LayoutOrientation;

.field public static final enum ReversePortrait:Lcom/sonymobile/cinemapro/CinemaProActivity$LayoutOrientation;

.field public static final enum Unknown:Lcom/sonymobile/cinemapro/CinemaProActivity$LayoutOrientation;


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/CinemaProActivity$LayoutOrientation;
    .locals 5

    .line 346
    sget-object v0, Lcom/sonymobile/cinemapro/CinemaProActivity$LayoutOrientation;->Unknown:Lcom/sonymobile/cinemapro/CinemaProActivity$LayoutOrientation;

    sget-object v1, Lcom/sonymobile/cinemapro/CinemaProActivity$LayoutOrientation;->Portrait:Lcom/sonymobile/cinemapro/CinemaProActivity$LayoutOrientation;

    sget-object v2, Lcom/sonymobile/cinemapro/CinemaProActivity$LayoutOrientation;->Landscape:Lcom/sonymobile/cinemapro/CinemaProActivity$LayoutOrientation;

    sget-object v3, Lcom/sonymobile/cinemapro/CinemaProActivity$LayoutOrientation;->ReversePortrait:Lcom/sonymobile/cinemapro/CinemaProActivity$LayoutOrientation;

    sget-object v4, Lcom/sonymobile/cinemapro/CinemaProActivity$LayoutOrientation;->ReverseLandscape:Lcom/sonymobile/cinemapro/CinemaProActivity$LayoutOrientation;

    filled-new-array {v0, v1, v2, v3, v4}, [Lcom/sonymobile/cinemapro/CinemaProActivity$LayoutOrientation;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 347
    new-instance v0, Lcom/sonymobile/cinemapro/CinemaProActivity$LayoutOrientation;

    const-string v1, "Unknown"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/CinemaProActivity$LayoutOrientation;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/CinemaProActivity$LayoutOrientation;->Unknown:Lcom/sonymobile/cinemapro/CinemaProActivity$LayoutOrientation;

    .line 348
    new-instance v0, Lcom/sonymobile/cinemapro/CinemaProActivity$LayoutOrientation;

    const-string v1, "Portrait"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/CinemaProActivity$LayoutOrientation;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/CinemaProActivity$LayoutOrientation;->Portrait:Lcom/sonymobile/cinemapro/CinemaProActivity$LayoutOrientation;

    .line 349
    new-instance v0, Lcom/sonymobile/cinemapro/CinemaProActivity$LayoutOrientation;

    const-string v1, "Landscape"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/CinemaProActivity$LayoutOrientation;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/CinemaProActivity$LayoutOrientation;->Landscape:Lcom/sonymobile/cinemapro/CinemaProActivity$LayoutOrientation;

    .line 350
    new-instance v0, Lcom/sonymobile/cinemapro/CinemaProActivity$LayoutOrientation;

    const-string v1, "ReversePortrait"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/CinemaProActivity$LayoutOrientation;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/CinemaProActivity$LayoutOrientation;->ReversePortrait:Lcom/sonymobile/cinemapro/CinemaProActivity$LayoutOrientation;

    .line 351
    new-instance v0, Lcom/sonymobile/cinemapro/CinemaProActivity$LayoutOrientation;

    const-string v1, "ReverseLandscape"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/CinemaProActivity$LayoutOrientation;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/CinemaProActivity$LayoutOrientation;->ReverseLandscape:Lcom/sonymobile/cinemapro/CinemaProActivity$LayoutOrientation;

    .line 346
    invoke-static {}, Lcom/sonymobile/cinemapro/CinemaProActivity$LayoutOrientation;->$values()[Lcom/sonymobile/cinemapro/CinemaProActivity$LayoutOrientation;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/CinemaProActivity$LayoutOrientation;->$VALUES:[Lcom/sonymobile/cinemapro/CinemaProActivity$LayoutOrientation;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 346
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/CinemaProActivity$LayoutOrientation;
    .locals 1

    .line 346
    const-class v0, Lcom/sonymobile/cinemapro/CinemaProActivity$LayoutOrientation;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/CinemaProActivity$LayoutOrientation;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/CinemaProActivity$LayoutOrientation;
    .locals 1

    .line 346
    sget-object v0, Lcom/sonymobile/cinemapro/CinemaProActivity$LayoutOrientation;->$VALUES:[Lcom/sonymobile/cinemapro/CinemaProActivity$LayoutOrientation;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/CinemaProActivity$LayoutOrientation;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/CinemaProActivity$LayoutOrientation;

    return-object v0
.end method
