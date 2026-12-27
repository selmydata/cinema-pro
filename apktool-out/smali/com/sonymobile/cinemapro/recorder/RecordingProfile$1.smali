.class synthetic Lcom/sonymobile/cinemapro/recorder/RecordingProfile$1;
.super Ljava/lang/Object;
.source "RecordingProfile.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/recorder/RecordingProfile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$CaptureFps:[I

.field static final synthetic $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$VideoSize:[I


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .line 588
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->values()[Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$VideoSize:[I

    const/4 v1, 0x1

    :try_start_0
    sget-object v2, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->_3840_2160:Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->ordinal()I

    move-result v2

    aput v1, v0, v2
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const/4 v0, 0x2

    :try_start_1
    sget-object v2, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$VideoSize:[I

    sget-object v3, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->_3840_1644:Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->ordinal()I

    move-result v3

    aput v0, v2, v3
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    const/4 v2, 0x3

    :try_start_2
    sget-object v3, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$VideoSize:[I

    sget-object v4, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->UHD:Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    invoke-virtual {v4}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->ordinal()I

    move-result v4

    aput v2, v3, v4
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    const/4 v3, 0x4

    :try_start_3
    sget-object v4, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$VideoSize:[I

    sget-object v5, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->_2520_1080:Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->ordinal()I

    move-result v5

    aput v3, v4, v5
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_3

    :catch_3
    const/4 v4, 0x5

    :try_start_4
    sget-object v5, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$VideoSize:[I

    sget-object v6, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->QUHD:Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    invoke-virtual {v6}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->ordinal()I

    move-result v6

    aput v4, v5, v6
    :try_end_4
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4 .. :try_end_4} :catch_4

    :catch_4
    const/4 v5, 0x6

    :try_start_5
    sget-object v6, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$VideoSize:[I

    sget-object v7, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->_1920_1080:Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    invoke-virtual {v7}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->ordinal()I

    move-result v7

    aput v5, v6, v7
    :try_end_5
    .catch Ljava/lang/NoSuchFieldError; {:try_start_5 .. :try_end_5} :catch_5

    .line 594
    :catch_5
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->values()[Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    move-result-object v6

    array-length v6, v6

    new-array v6, v6, [I

    sput-object v6, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$CaptureFps:[I

    :try_start_6
    sget-object v7, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->CAPTURE_FPS_24:Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    invoke-virtual {v7}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->ordinal()I

    move-result v7

    aput v1, v6, v7
    :try_end_6
    .catch Ljava/lang/NoSuchFieldError; {:try_start_6 .. :try_end_6} :catch_6

    :catch_6
    :try_start_7
    sget-object v1, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$CaptureFps:[I

    sget-object v6, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->CAPTURE_FPS_25:Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    invoke-virtual {v6}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->ordinal()I

    move-result v6

    aput v0, v1, v6
    :try_end_7
    .catch Ljava/lang/NoSuchFieldError; {:try_start_7 .. :try_end_7} :catch_7

    :catch_7
    :try_start_8
    sget-object v0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$CaptureFps:[I

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->CAPTURE_FPS_30:Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->ordinal()I

    move-result v1

    aput v2, v0, v1
    :try_end_8
    .catch Ljava/lang/NoSuchFieldError; {:try_start_8 .. :try_end_8} :catch_8

    :catch_8
    :try_start_9
    sget-object v0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$CaptureFps:[I

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->CAPTURE_FPS_60:Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->ordinal()I

    move-result v1

    aput v3, v0, v1
    :try_end_9
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_9} :catch_9

    :catch_9
    :try_start_a
    sget-object v0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$CaptureFps:[I

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->CAPTURE_FPS_119_88:Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->ordinal()I

    move-result v1

    aput v4, v0, v1
    :try_end_a
    .catch Ljava/lang/NoSuchFieldError; {:try_start_a .. :try_end_a} :catch_a

    :catch_a
    :try_start_b
    sget-object v0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$CaptureFps:[I

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->CAPTURE_FPS_120:Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->ordinal()I

    move-result v1

    aput v5, v0, v1
    :try_end_b
    .catch Ljava/lang/NoSuchFieldError; {:try_start_b .. :try_end_b} :catch_b

    :catch_b
    return-void
.end method
