.class public final enum Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;
.super Ljava/lang/Enum;
.source "Event.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/research/parameters/Event;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ChangeLocation"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

.field public static final enum AUTO_BUTTON:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

.field public static final enum MENU:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

.field public static final enum PREVIEW_FOOTER:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

.field public static final enum PREVIEW_TAB:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

.field public static final enum T_W_BUTTON:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

.field public static final enum VOLUME_KEY:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

.field public static final enum ZOOM_SLIDER:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;
    .locals 7

    .line 25
    sget-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->MENU:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

    sget-object v1, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->ZOOM_SLIDER:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

    sget-object v2, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->T_W_BUTTON:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

    sget-object v3, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->VOLUME_KEY:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

    sget-object v4, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->AUTO_BUTTON:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

    sget-object v5, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->PREVIEW_FOOTER:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

    sget-object v6, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->PREVIEW_TAB:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

    filled-new-array/range {v0 .. v6}, [Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 26
    new-instance v0, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

    const-string v1, "MENU"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->MENU:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

    .line 27
    new-instance v0, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

    const-string v1, "ZOOM_SLIDER"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->ZOOM_SLIDER:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

    .line 28
    new-instance v0, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

    const-string v1, "T_W_BUTTON"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->T_W_BUTTON:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

    .line 29
    new-instance v0, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

    const-string v1, "VOLUME_KEY"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->VOLUME_KEY:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

    .line 30
    new-instance v0, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

    const-string v1, "AUTO_BUTTON"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->AUTO_BUTTON:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

    .line 31
    new-instance v0, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

    const-string v1, "PREVIEW_FOOTER"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->PREVIEW_FOOTER:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

    .line 32
    new-instance v0, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

    const-string v1, "PREVIEW_TAB"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->PREVIEW_TAB:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

    .line 25
    invoke-static {}, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->$values()[Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->$VALUES:[Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 25
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;
    .locals 1

    .line 25
    const-class v0, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;
    .locals 1

    .line 25
    sget-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->$VALUES:[Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

    return-object v0
.end method
