.class public Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon;
.super Ljava/lang/Object;
.source "IddUtilCommon.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon$ClosedBy;
    }
.end annotation


# static fields
.field public static final DIALOG_NUM_UNKNOWN:I = 0x270f

.field private static final EMPTY_STRING:Ljava/lang/String; = ""

.field private static final IDD_CLASS_NAME:Ljava/lang/String; = "com.sonyericsson.idd.api.Idd"

.field private static final IDD_DUMP_ENABLE:Z = true

.field private static final IDD_METHOD_NAME:Ljava/lang/String; = "addEvent"

.field private static final KEY_DLG_NUMBER:Ljava/lang/String; = "dlg_number"

.field private static final KEY_LAUNCHEDBY:Ljava/lang/String; = "launched_by"

.field private static final KEY_MODE:Ljava/lang/String; = "mode"

.field private static final KEY_TYPE:Ljava/lang/String; = "type"

.field private static final TYPE_DIALOG_CLOSED_EVENT:Ljava/lang/String; = "DIALOG_CLOSED"

.field private static final VALUE_MODE:Ljava/lang/String; = "CINEMA"

.field private static mEnableSendIdd:Z = true

.field private static mIsIddSupportAlreadyChecked:Z = false

.field private static mIsIddSupported:Z = false

.field private static mLaunchedBy:Ljava/lang/String; = ""


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static canSendIdd()Z
    .locals 1

    .line 80
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon;->mEnableSendIdd:Z

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon;->checkIddSupported()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static checkIddSupported()Z
    .locals 6

    .line 60
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon;->mIsIddSupportAlreadyChecked:Z

    if-eqz v0, :cond_0

    .line 61
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon;->mIsIddSupported:Z

    return v0

    :cond_0
    const/4 v0, 0x0

    .line 64
    sput-boolean v0, Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon;->mIsIddSupported:Z

    const/4 v1, 0x1

    .line 66
    :try_start_0
    const-string v2, "com.sonyericsson.idd.api.Idd"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "addEvent"

    new-array v4, v1, [Ljava/lang/Class;

    const-class v5, Ljava/lang/Object;

    aput-object v5, v4, v0

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 67
    sput-boolean v1, Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon;->mIsIddSupported:Z

    .line 68
    sget-boolean v2, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v2, :cond_1

    new-array v2, v1, [Ljava/lang/String;

    const-string v3, "Idd.addEvent is supported"

    aput-object v3, v2, v0

    invoke-static {v2}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 70
    :catch_0
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v0, :cond_1

    const-string v0, "Idd.addEvent is not supported"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w([Ljava/lang/String;)V

    .line 72
    :cond_1
    :goto_0
    sput-boolean v1, Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon;->mIsIddSupportAlreadyChecked:Z

    .line 73
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon;->mIsIddSupported:Z

    return v0
.end method

.method public static getErrorDialogNumber(Lcom/sonymobile/cinemapro/common/util/storage/DialogType;)I
    .locals 1

    .line 145
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon$1;->$SwitchMap$com$sonymobile$cinemapro$common$util$storage$DialogType:[I

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/common/util/storage/DialogType;->ordinal()I

    move-result p0

    aget p0, v0, p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_2

    const/4 v0, 0x2

    if-eq p0, v0, :cond_1

    const/4 v0, 0x3

    if-eq p0, v0, :cond_0

    const p0, 0x7fffffff

    return p0

    :cond_0
    const/16 p0, 0x21

    return p0

    :cond_1
    const/16 p0, 0x20

    return p0

    :cond_2
    const/16 p0, 0x1e

    return p0
.end method

.method private static getProbeLaunchBy(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;
    .locals 2

    .line 134
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "IDD: getProbeLaunchBy launchBy = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 135
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const v1, 0x21ecdf

    if-eq v0, v1, :cond_1

    const v1, 0x44687954

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "CINEMA_ARCHIVE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    .line 137
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;->CINEMA_ARCHIVE:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    return-object p0

    .line 135
    :cond_1
    const-string v0, "HOME"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    .line 140
    :cond_2
    :goto_0
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;->HOME:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    return-object p0
.end method

.method public static sendDialogClosedEvent(I)V
    .locals 7

    const-string v0, "IDD: dlg_number: "

    const-string v1, "IDD: launched_by: "

    .line 93
    invoke-static {}, Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon;->canSendIdd()Z

    move-result v2

    if-nez v2, :cond_0

    return-void

    .line 96
    :cond_0
    sget-boolean v2, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v2, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "sendDialogClosedEvent(): dialogNum = "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 101
    :cond_1
    :try_start_0
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;

    move-result-object v2

    .line 102
    const-string v3, "CINEMA"

    invoke-virtual {v2, v3}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;->setMode(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;

    .line 103
    sget-object v3, Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon;->mLaunchedBy:Ljava/lang/String;

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    .line 104
    sget-object v3, Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon;->mLaunchedBy:Ljava/lang/String;

    invoke-static {v3}, Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon;->getProbeLaunchBy(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;->setLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;

    .line 106
    :cond_2
    invoke-virtual {v2, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;->setDlgNumber(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;

    const/4 v3, 0x1

    .line 109
    new-array v4, v3, [Ljava/lang/String;

    const-string v5, "IDD:start"

    const/4 v6, 0x0

    aput-object v5, v4, v6

    invoke-static {v4}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 110
    new-array v4, v3, [Ljava/lang/String;

    const-string v5, "IDD: type: DIALOG_CLOSED"

    aput-object v5, v4, v6

    invoke-static {v4}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 111
    new-array v4, v3, [Ljava/lang/String;

    const-string v5, "IDD: mode: CINEMA"

    aput-object v5, v4, v6

    invoke-static {v4}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 112
    new-array v4, v3, [Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon;->mLaunchedBy:Ljava/lang/String;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v4, v6

    invoke-static {v4}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 113
    new-array v1, v3, [Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    aput-object p0, v1, v6

    invoke-static {v1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 114
    new-array p0, v3, [Ljava/lang/String;

    const-string v0, "IDD:end"

    aput-object v0, p0, v6

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 117
    invoke-virtual {v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon;->sendProbeData(Lcom/google/protobuf/GeneratedMessageLite;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 119
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "sendProbeData(): Could not send event: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 120
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    .line 119
    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w([Ljava/lang/String;)V

    :cond_3
    :goto_0
    return-void
.end method

.method private static sendProbeData(Lcom/google/protobuf/GeneratedMessageLite;)V
    .locals 2

    .line 126
    :try_start_0
    invoke-static {p0}, Lcom/sonyericsson/idd/api/Idd;->addEvent(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 128
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "sendProbeData(): Could not send event: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 129
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    .line 128
    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w([Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method

.method public static setIddEnabled(Z)V
    .locals 0

    .line 158
    sput-boolean p0, Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon;->mEnableSendIdd:Z

    return-void
.end method

.method public static setLaunchedBy(Ljava/lang/String;)V
    .locals 0

    .line 84
    sput-object p0, Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon;->mLaunchedBy:Ljava/lang/String;

    return-void
.end method
