.class final enum Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;
.super Ljava/lang/Enum;
.source "AudioDeviceManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "State"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;

.field public static final enum ACTIVE:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;

.field public static final enum ERROR:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;

.field public static final enum PROXY:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;

.field public static final enum UNINITIALIZED:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;
    .locals 4

    .line 626
    sget-object v0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;->UNINITIALIZED:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;

    sget-object v1, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;->PROXY:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;

    sget-object v2, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;->ACTIVE:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;

    sget-object v3, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;->ERROR:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;

    filled-new-array {v0, v1, v2, v3}, [Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 627
    new-instance v0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;

    const-string v1, "UNINITIALIZED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;->UNINITIALIZED:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;

    .line 628
    new-instance v0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;

    const-string v1, "PROXY"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;->PROXY:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;

    .line 629
    new-instance v0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;

    const-string v1, "ACTIVE"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;->ACTIVE:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;

    .line 630
    new-instance v0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;

    const-string v1, "ERROR"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;->ERROR:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;

    .line 626
    invoke-static {}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;->$values()[Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;->$VALUES:[Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 626
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;
    .locals 1

    .line 626
    const-class v0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;
    .locals 1

    .line 626
    sget-object v0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;->$VALUES:[Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;

    return-object v0
.end method
