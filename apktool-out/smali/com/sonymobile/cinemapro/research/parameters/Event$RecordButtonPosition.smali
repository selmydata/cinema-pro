.class public final enum Lcom/sonymobile/cinemapro/research/parameters/Event$RecordButtonPosition;
.super Ljava/lang/Enum;
.source "Event.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/research/parameters/Event;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "RecordButtonPosition"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/research/parameters/Event$RecordButtonPosition;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/research/parameters/Event$RecordButtonPosition;

.field public static final enum RECORD_BUTTON_POSITION:Lcom/sonymobile/cinemapro/research/parameters/Event$RecordButtonPosition;


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/research/parameters/Event$RecordButtonPosition;
    .locals 1

    .line 115
    sget-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$RecordButtonPosition;->RECORD_BUTTON_POSITION:Lcom/sonymobile/cinemapro/research/parameters/Event$RecordButtonPosition;

    filled-new-array {v0}, [Lcom/sonymobile/cinemapro/research/parameters/Event$RecordButtonPosition;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 116
    new-instance v0, Lcom/sonymobile/cinemapro/research/parameters/Event$RecordButtonPosition;

    const-string v1, "RECORD_BUTTON_POSITION"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/research/parameters/Event$RecordButtonPosition;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$RecordButtonPosition;->RECORD_BUTTON_POSITION:Lcom/sonymobile/cinemapro/research/parameters/Event$RecordButtonPosition;

    .line 115
    invoke-static {}, Lcom/sonymobile/cinemapro/research/parameters/Event$RecordButtonPosition;->$values()[Lcom/sonymobile/cinemapro/research/parameters/Event$RecordButtonPosition;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$RecordButtonPosition;->$VALUES:[Lcom/sonymobile/cinemapro/research/parameters/Event$RecordButtonPosition;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 115
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/research/parameters/Event$RecordButtonPosition;
    .locals 1

    .line 115
    const-class v0, Lcom/sonymobile/cinemapro/research/parameters/Event$RecordButtonPosition;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/research/parameters/Event$RecordButtonPosition;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/research/parameters/Event$RecordButtonPosition;
    .locals 1

    .line 115
    sget-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$RecordButtonPosition;->$VALUES:[Lcom/sonymobile/cinemapro/research/parameters/Event$RecordButtonPosition;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/research/parameters/Event$RecordButtonPosition;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/research/parameters/Event$RecordButtonPosition;

    return-object v0
.end method
