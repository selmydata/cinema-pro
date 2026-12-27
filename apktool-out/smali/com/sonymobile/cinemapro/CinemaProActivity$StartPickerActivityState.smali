.class final enum Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;
.super Ljava/lang/Enum;
.source "CinemaProActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/CinemaProActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "StartPickerActivityState"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;

.field public static final enum COMPLETED:Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;

.field public static final enum NONE:Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;

.field public static final enum REQUESTED:Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;
    .locals 3

    .line 269
    sget-object v0, Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;->NONE:Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;

    sget-object v1, Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;->REQUESTED:Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;

    sget-object v2, Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;->COMPLETED:Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;

    filled-new-array {v0, v1, v2}, [Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 270
    new-instance v0, Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;->NONE:Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;

    .line 271
    new-instance v0, Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;

    const-string v1, "REQUESTED"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;->REQUESTED:Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;

    .line 272
    new-instance v0, Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;

    const-string v1, "COMPLETED"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;->COMPLETED:Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;

    .line 269
    invoke-static {}, Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;->$values()[Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;->$VALUES:[Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 269
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;
    .locals 1

    .line 269
    const-class v0, Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;
    .locals 1

    .line 269
    sget-object v0, Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;->$VALUES:[Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;

    return-object v0
.end method
