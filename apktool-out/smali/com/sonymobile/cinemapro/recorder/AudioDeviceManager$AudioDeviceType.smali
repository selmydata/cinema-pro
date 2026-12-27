.class final enum Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioDeviceType;
.super Ljava/lang/Enum;
.source "AudioDeviceManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "AudioDeviceType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioDeviceType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioDeviceType;

.field public static final enum EXTERNAL_MIC:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioDeviceType;

.field public static final enum LR:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioDeviceType;

.field public static final enum REAR:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioDeviceType;


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioDeviceType;
    .locals 3

    .line 104
    sget-object v0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioDeviceType;->LR:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioDeviceType;

    sget-object v1, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioDeviceType;->REAR:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioDeviceType;

    sget-object v2, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioDeviceType;->EXTERNAL_MIC:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioDeviceType;

    filled-new-array {v0, v1, v2}, [Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioDeviceType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 105
    new-instance v0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioDeviceType;

    const-string v1, "LR"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioDeviceType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioDeviceType;->LR:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioDeviceType;

    .line 106
    new-instance v0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioDeviceType;

    const-string v1, "REAR"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioDeviceType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioDeviceType;->REAR:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioDeviceType;

    .line 107
    new-instance v0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioDeviceType;

    const-string v1, "EXTERNAL_MIC"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioDeviceType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioDeviceType;->EXTERNAL_MIC:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioDeviceType;

    .line 104
    invoke-static {}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioDeviceType;->$values()[Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioDeviceType;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioDeviceType;->$VALUES:[Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioDeviceType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 104
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioDeviceType;
    .locals 1

    .line 104
    const-class v0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioDeviceType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioDeviceType;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioDeviceType;
    .locals 1

    .line 104
    sget-object v0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioDeviceType;->$VALUES:[Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioDeviceType;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioDeviceType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioDeviceType;

    return-object v0
.end method
