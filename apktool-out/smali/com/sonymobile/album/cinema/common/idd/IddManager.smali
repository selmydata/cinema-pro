.class public final Lcom/sonymobile/album/cinema/common/idd/IddManager;
.super Ljava/lang/Object;
.source "IddManager.java"


# static fields
.field private static final IDD_CLASS_NAME:Ljava/lang/String; = "com.sonyericsson.idd.api.Idd"

.field private static final IDD_METHOD_NAME:Ljava/lang/String; = "addEvent"

.field public static final UNKNOWN:Ljava/lang/String; = "unknown"

.field private static sInstance:Lcom/sonymobile/album/cinema/common/idd/IddManager;


# instance fields
.field private mEnableSendIdd:Z

.field private mHandler:Landroid/os/Handler;

.field private mIsSupported:Z

.field private final mLogEnabled:Z

.field private final mTag:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$fgetmIsSupported(Lcom/sonymobile/album/cinema/common/idd/IddManager;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/sonymobile/album/cinema/common/idd/IddManager;->mIsSupported:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fputmIsSupported(Lcom/sonymobile/album/cinema/common/idd/IddManager;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonymobile/album/cinema/common/idd/IddManager;->mIsSupported:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$maddAppData(Lcom/sonymobile/album/cinema/common/idd/IddManager;Lcom/sonymobile/album/cinema/common/idd/IddEvent;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/album/cinema/common/idd/IddManager;->addAppData(Lcom/sonymobile/album/cinema/common/idd/IddEvent;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$misIddSupported(Lcom/sonymobile/album/cinema/common/idd/IddManager;)Z
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/album/cinema/common/idd/IddManager;->isIddSupported()Z

    move-result p0

    return p0
.end method

.method private constructor <init>(Landroid/content/Context;Ljava/lang/String;Z)V
    .locals 0

    .line 128
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x1

    .line 31
    iput-boolean p1, p0, Lcom/sonymobile/album/cinema/common/idd/IddManager;->mEnableSendIdd:Z

    .line 129
    iput-object p2, p0, Lcom/sonymobile/album/cinema/common/idd/IddManager;->mTag:Ljava/lang/String;

    .line 130
    iput-boolean p3, p0, Lcom/sonymobile/album/cinema/common/idd/IddManager;->mLogEnabled:Z

    .line 132
    new-instance p1, Lcom/sonymobile/album/cinema/common/idd/IddManager$1;

    const-string p2, "IddManagerThread"

    invoke-direct {p1, p0, p2}, Lcom/sonymobile/album/cinema/common/idd/IddManager$1;-><init>(Lcom/sonymobile/album/cinema/common/idd/IddManager;Ljava/lang/String;)V

    .line 140
    invoke-virtual {p1}, Landroid/os/HandlerThread;->start()V

    .line 141
    invoke-virtual {p1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object p2

    if-nez p2, :cond_0

    .line 143
    invoke-virtual {p1}, Landroid/os/HandlerThread;->quit()Z

    return-void

    .line 147
    :cond_0
    new-instance p1, Landroid/os/Handler;

    new-instance p3, Lcom/sonymobile/album/cinema/common/idd/IddManager$2;

    invoke-direct {p3, p0}, Lcom/sonymobile/album/cinema/common/idd/IddManager$2;-><init>(Lcom/sonymobile/album/cinema/common/idd/IddManager;)V

    invoke-direct {p1, p2, p3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    iput-object p1, p0, Lcom/sonymobile/album/cinema/common/idd/IddManager;->mHandler:Landroid/os/Handler;

    return-void
.end method

.method private addAppData(Lcom/sonymobile/album/cinema/common/idd/IddEvent;)V
    .locals 1

    .line 179
    :try_start_0
    invoke-virtual {p1}, Lcom/sonymobile/album/cinema/common/idd/IddEvent;->getProbeEvent()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    invoke-static {v0}, Lcom/sonyericsson/idd/api/Idd;->addEvent(Ljava/lang/Object;)V

    .line 180
    iget-boolean v0, p0, Lcom/sonymobile/album/cinema/common/idd/IddManager;->mLogEnabled:Z

    if-eqz v0, :cond_0

    .line 181
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/idd/IddManager;->mTag:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/sonymobile/album/cinema/common/idd/IddEvent;->getProbeDump()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/NoClassDefFoundError; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 185
    iget-boolean v0, p0, Lcom/sonymobile/album/cinema/common/idd/IddManager;->mLogEnabled:Z

    if-eqz v0, :cond_0

    .line 186
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/idd/IddManager;->mTag:Ljava/lang/String;

    invoke-static {p1}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :catch_1
    :cond_0
    :goto_0
    return-void
.end method

.method public static getProbeContentType(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;
    .locals 5

    .line 103
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x4

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x1

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v0, "clip"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    goto :goto_1

    :sswitch_1
    const-string v0, "clip_screen_grab"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    move p0, v3

    goto :goto_1

    :sswitch_2
    const-string v0, "unknown"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x5

    goto :goto_1

    :sswitch_3
    const-string v0, "project"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    move p0, v1

    goto :goto_1

    :sswitch_4
    const-string v0, "final_film"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    move p0, v4

    goto :goto_1

    :sswitch_5
    const-string v0, "final_film_screen_grab"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    move p0, v2

    goto :goto_1

    :cond_0
    :goto_0
    const/4 p0, -0x1

    :goto_1
    if-eqz p0, :cond_5

    if-eq p0, v4, :cond_4

    if-eq p0, v3, :cond_3

    if-eq p0, v2, :cond_2

    if-eq p0, v1, :cond_1

    .line 116
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;->CONTENTTYPE_UNKNOWN:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;

    return-object p0

    .line 113
    :cond_1
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;->PROJECT:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;

    return-object p0

    .line 111
    :cond_2
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;->FINAL_FILM_SCREEN_GRAB:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;

    return-object p0

    .line 109
    :cond_3
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;->CLIP_SCREEN_GRAB:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;

    return-object p0

    .line 107
    :cond_4
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;->FINAL_FILM:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;

    return-object p0

    .line 105
    :cond_5
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;->CLIP:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;

    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x7f7ff053 -> :sswitch_5
        -0x6ef79953 -> :sswitch_4
        -0x126fb4e7 -> :sswitch_3
        -0x10fa53b6 -> :sswitch_2
        -0x6669030 -> :sswitch_1
        0x2ea350 -> :sswitch_0
    .end sparse-switch
.end method

.method public static getProbeScreenName(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;
    .locals 1

    .line 61
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v0, "clip_player"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0xa

    goto/16 :goto_1

    :sswitch_1
    const-string v0, "clip_editor"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0xe

    goto/16 :goto_1

    :sswitch_2
    const-string v0, "project_list"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x4

    goto/16 :goto_1

    :sswitch_3
    const-string v0, "project_picker"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x5

    goto/16 :goto_1

    :sswitch_4
    const-string v0, "clip_screen_grab_player"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0xb

    goto/16 :goto_1

    :sswitch_5
    const-string v0, "final_film_list"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0x8

    goto/16 :goto_1

    :sswitch_6
    const-string v0, "final_film_player"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0xc

    goto/16 :goto_1

    :sswitch_7
    const-string v0, "top"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x3

    goto :goto_1

    :sswitch_8
    const-string v0, "final_film_editor"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0xf

    goto :goto_1

    :sswitch_9
    const-string v0, "clip_screen_grab_list"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x7

    goto :goto_1

    :sswitch_a
    const-string v0, "unknown"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0x10

    goto :goto_1

    :sswitch_b
    const-string v0, "app_shortcut"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x2

    goto :goto_1

    :sswitch_c
    const-string v0, "final_film_screen_grab_player"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0xd

    goto :goto_1

    :sswitch_d
    const-string v0, "clip_list"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x6

    goto :goto_1

    :sswitch_e
    const-string v0, "final_film_screen_grab_list"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0x9

    goto :goto_1

    :sswitch_f
    const-string v0, "album_drawer"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_1

    :sswitch_10
    const-string v0, "cinema_camera"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    goto :goto_1

    :cond_0
    :goto_0
    const/4 p0, -0x1

    :goto_1
    packed-switch p0, :pswitch_data_0

    .line 97
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;->UNKNOWN:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;

    return-object p0

    .line 94
    :pswitch_0
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;->FINAL_FILM_EDITOR:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;

    return-object p0

    .line 92
    :pswitch_1
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;->CLIP_EDITOR:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;

    return-object p0

    .line 89
    :pswitch_2
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;->FINAL_FILM_SCREEN_GRAB_PLAYER:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;

    return-object p0

    .line 87
    :pswitch_3
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;->FINAL_FILM_PLAYER:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;

    return-object p0

    .line 85
    :pswitch_4
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;->CLIP_SCREEN_GRAB_PLAYER:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;

    return-object p0

    .line 83
    :pswitch_5
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;->CLIP_PLAYER:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;

    return-object p0

    .line 81
    :pswitch_6
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;->FINAL_FILM_SCREEN_GRAB_LIST:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;

    return-object p0

    .line 79
    :pswitch_7
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;->FINAL_FILM_LIST:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;

    return-object p0

    .line 77
    :pswitch_8
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;->CLIP_SCREEN_GRAB_LIST:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;

    return-object p0

    .line 75
    :pswitch_9
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;->CLIP_LIST:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;

    return-object p0

    .line 73
    :pswitch_a
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;->PROJECT_PICKER:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;

    return-object p0

    .line 71
    :pswitch_b
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;->PROJECT_LIST:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;

    return-object p0

    .line 69
    :pswitch_c
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;->TOP:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;

    return-object p0

    .line 67
    :pswitch_d
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;->APP_SHORTCUT:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;

    return-object p0

    .line 65
    :pswitch_e
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;->ALBUM:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;

    return-object p0

    .line 63
    :pswitch_f
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;->CAMERA:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;

    return-object p0

    :sswitch_data_0
    .sparse-switch
        -0x72da33cd -> :sswitch_10
        -0x7067d33f -> :sswitch_f
        -0x6b2ae210 -> :sswitch_e
        -0x5f8fa7d3 -> :sswitch_d
        -0x4505044d -> :sswitch_c
        -0x2085975c -> :sswitch_b
        -0x10fa53b6 -> :sswitch_a
        -0xfaea453 -> :sswitch_9
        -0xb7fb4c1 -> :sswitch_8
        0x1c155 -> :sswitch_7
        0x7b2c4b3 -> :sswitch_6
        0xeeb26f0 -> :sswitch_5
        0x285ebe30 -> :sswitch_4
        0x3417bc74 -> :sswitch_3
        0x37fd2604 -> :sswitch_2
        0x397e213c -> :sswitch_1
        0x4cb09ab0 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static init(Landroid/content/Context;Ljava/lang/String;Z)V
    .locals 2

    .line 36
    sget-object v0, Lcom/sonymobile/album/cinema/common/idd/IddManager;->sInstance:Lcom/sonymobile/album/cinema/common/idd/IddManager;

    if-nez v0, :cond_0

    .line 37
    new-instance v0, Lcom/sonymobile/album/cinema/common/idd/IddManager;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p1, p2}, Lcom/sonymobile/album/cinema/common/idd/IddManager;-><init>(Landroid/content/Context;Ljava/lang/String;Z)V

    sput-object v0, Lcom/sonymobile/album/cinema/common/idd/IddManager;->sInstance:Lcom/sonymobile/album/cinema/common/idd/IddManager;

    if-eqz p2, :cond_0

    .line 39
    const-string p2, "IddManager#init: IDD manager has been initialized."

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 42
    :cond_0
    sget-object p1, Lcom/sonymobile/album/cinema/common/idd/IddManager;->sInstance:Lcom/sonymobile/album/cinema/common/idd/IddManager;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CinemaProPreferences;->getPrivacyPolicyValue(Landroid/content/Context;)Z

    move-result p0

    iput-boolean p0, p1, Lcom/sonymobile/album/cinema/common/idd/IddManager;->mEnableSendIdd:Z

    return-void
.end method

.method private isIddSupported()Z
    .locals 6

    const/4 v0, 0x0

    .line 164
    :try_start_0
    const-string v1, "com.sonyericsson.idd.api.Idd"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "addEvent"

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Class;

    const-class v5, Ljava/lang/Object;

    aput-object v5, v4, v0

    .line 165
    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_0

    return v3

    .line 168
    :catch_0
    iget-boolean v1, p0, Lcom/sonymobile/album/cinema/common/idd/IddManager;->mLogEnabled:Z

    if-eqz v1, :cond_0

    .line 169
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/idd/IddManager;->mTag:Ljava/lang/String;

    const-string v1, "IddManager#isIddSupported: IDD not supported."

    invoke-static {p0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return v0
.end method

.method public static log(Ljava/lang/String;)V
    .locals 1

    .line 55
    sget-object v0, Lcom/sonymobile/album/cinema/common/idd/IddManager;->sInstance:Lcom/sonymobile/album/cinema/common/idd/IddManager;

    if-eqz v0, :cond_0

    .line 56
    invoke-direct {v0, p0}, Lcom/sonymobile/album/cinema/common/idd/IddManager;->logInternal(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private logInternal(Ljava/lang/String;)V
    .locals 1

    .line 194
    iget-boolean v0, p0, Lcom/sonymobile/album/cinema/common/idd/IddManager;->mLogEnabled:Z

    if-eqz v0, :cond_0

    .line 195
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/idd/IddManager;->mTag:Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method public static send(Lcom/sonymobile/album/cinema/common/idd/IddEvent;)V
    .locals 2

    .line 46
    sget-object v0, Lcom/sonymobile/album/cinema/common/idd/IddManager;->sInstance:Lcom/sonymobile/album/cinema/common/idd/IddManager;

    if-eqz v0, :cond_1

    .line 47
    iget-boolean v1, v0, Lcom/sonymobile/album/cinema/common/idd/IddManager;->mEnableSendIdd:Z

    if-nez v1, :cond_0

    return-void

    .line 50
    :cond_0
    invoke-direct {v0, p0}, Lcom/sonymobile/album/cinema/common/idd/IddManager;->sendInternal(Lcom/sonymobile/album/cinema/common/idd/IddEvent;)V

    :cond_1
    return-void
.end method

.method private sendInternal(Lcom/sonymobile/album/cinema/common/idd/IddEvent;)V
    .locals 1

    .line 159
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/idd/IddManager;->mHandler:Landroid/os/Handler;

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method
