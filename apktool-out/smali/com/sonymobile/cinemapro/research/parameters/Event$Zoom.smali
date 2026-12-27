.class public final enum Lcom/sonymobile/cinemapro/research/parameters/Event$Zoom;
.super Ljava/lang/Enum;
.source "Event.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/research/parameters/Event;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Zoom"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/research/parameters/Event$Zoom;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/research/parameters/Event$Zoom;

.field public static final enum ZOOM:Lcom/sonymobile/cinemapro/research/parameters/Event$Zoom;


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/research/parameters/Event$Zoom;
    .locals 1

    .line 157
    sget-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$Zoom;->ZOOM:Lcom/sonymobile/cinemapro/research/parameters/Event$Zoom;

    filled-new-array {v0}, [Lcom/sonymobile/cinemapro/research/parameters/Event$Zoom;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 158
    new-instance v0, Lcom/sonymobile/cinemapro/research/parameters/Event$Zoom;

    const-string v1, "ZOOM"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/research/parameters/Event$Zoom;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$Zoom;->ZOOM:Lcom/sonymobile/cinemapro/research/parameters/Event$Zoom;

    .line 157
    invoke-static {}, Lcom/sonymobile/cinemapro/research/parameters/Event$Zoom;->$values()[Lcom/sonymobile/cinemapro/research/parameters/Event$Zoom;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$Zoom;->$VALUES:[Lcom/sonymobile/cinemapro/research/parameters/Event$Zoom;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 157
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/research/parameters/Event$Zoom;
    .locals 1

    .line 157
    const-class v0, Lcom/sonymobile/cinemapro/research/parameters/Event$Zoom;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/research/parameters/Event$Zoom;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/research/parameters/Event$Zoom;
    .locals 1

    .line 157
    sget-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$Zoom;->$VALUES:[Lcom/sonymobile/cinemapro/research/parameters/Event$Zoom;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/research/parameters/Event$Zoom;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/research/parameters/Event$Zoom;

    return-object v0
.end method
