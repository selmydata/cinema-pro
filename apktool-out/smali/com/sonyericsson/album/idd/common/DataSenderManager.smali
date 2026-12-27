.class public final Lcom/sonyericsson/album/idd/common/DataSenderManager;
.super Ljava/lang/Object;
.source "DataSenderManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonyericsson/album/idd/common/DataSenderManager$DataHandler;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "DataSenderManager"

.field public static final UNKNOWN:Ljava/lang/String; = "unknown"

.field private static final sInstance:Lcom/sonyericsson/album/idd/common/DataSenderManager;

.field private static final sLock:Ljava/lang/Object;


# instance fields
.field private mEnableSendIdd:Z

.field private mHandler:Lcom/sonyericsson/album/idd/common/DataSenderManager$DataHandler;

.field private mHandlerThread:Landroid/os/HandlerThread;


# direct methods
.method static bridge synthetic -$$Nest$fgetmHandler(Lcom/sonyericsson/album/idd/common/DataSenderManager;)Lcom/sonyericsson/album/idd/common/DataSenderManager$DataHandler;
    .locals 0

    iget-object p0, p0, Lcom/sonyericsson/album/idd/common/DataSenderManager;->mHandler:Lcom/sonyericsson/album/idd/common/DataSenderManager$DataHandler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHandlerThread(Lcom/sonyericsson/album/idd/common/DataSenderManager;)Landroid/os/HandlerThread;
    .locals 0

    iget-object p0, p0, Lcom/sonyericsson/album/idd/common/DataSenderManager;->mHandlerThread:Landroid/os/HandlerThread;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmHandler(Lcom/sonyericsson/album/idd/common/DataSenderManager;Lcom/sonyericsson/album/idd/common/DataSenderManager$DataHandler;)V
    .locals 0

    iput-object p1, p0, Lcom/sonyericsson/album/idd/common/DataSenderManager;->mHandler:Lcom/sonyericsson/album/idd/common/DataSenderManager$DataHandler;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmHandlerThread(Lcom/sonyericsson/album/idd/common/DataSenderManager;Landroid/os/HandlerThread;)V
    .locals 0

    iput-object p1, p0, Lcom/sonyericsson/album/idd/common/DataSenderManager;->mHandlerThread:Landroid/os/HandlerThread;

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetsLock()Ljava/lang/Object;
    .locals 1

    sget-object v0, Lcom/sonyericsson/album/idd/common/DataSenderManager;->sLock:Ljava/lang/Object;

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 28
    new-instance v0, Lcom/sonyericsson/album/idd/common/DataSenderManager;

    invoke-direct {v0}, Lcom/sonyericsson/album/idd/common/DataSenderManager;-><init>()V

    sput-object v0, Lcom/sonyericsson/album/idd/common/DataSenderManager;->sInstance:Lcom/sonyericsson/album/idd/common/DataSenderManager;

    .line 29
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/sonyericsson/album/idd/common/DataSenderManager;->sLock:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    .line 130
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 30
    iput-boolean v0, p0, Lcom/sonyericsson/album/idd/common/DataSenderManager;->mEnableSendIdd:Z

    .line 133
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "DataSenderManagerThread"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/sonyericsson/album/idd/common/DataSenderManager;->mHandlerThread:Landroid/os/HandlerThread;

    .line 134
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 135
    iget-object v0, p0, Lcom/sonyericsson/album/idd/common/DataSenderManager;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 137
    new-instance v1, Lcom/sonyericsson/album/idd/common/DataSenderManager$DataHandler;

    invoke-direct {v1, p0, v0}, Lcom/sonyericsson/album/idd/common/DataSenderManager$DataHandler;-><init>(Lcom/sonyericsson/album/idd/common/DataSenderManager;Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/sonyericsson/album/idd/common/DataSenderManager;->mHandler:Lcom/sonyericsson/album/idd/common/DataSenderManager$DataHandler;

    goto :goto_0

    .line 139
    :cond_0
    const-string v0, "DataSenderManager"

    const-string v1, "Could not start thread"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 140
    iput-object v0, p0, Lcom/sonyericsson/album/idd/common/DataSenderManager;->mHandler:Lcom/sonyericsson/album/idd/common/DataSenderManager$DataHandler;

    .line 141
    iget-object v1, p0, Lcom/sonyericsson/album/idd/common/DataSenderManager;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->quit()Z

    .line 142
    iput-object v0, p0, Lcom/sonyericsson/album/idd/common/DataSenderManager;->mHandlerThread:Landroid/os/HandlerThread;

    :goto_0
    return-void
.end method

.method public static getInstance()Lcom/sonyericsson/album/idd/common/DataSenderManager;
    .locals 1

    .line 147
    sget-object v0, Lcom/sonyericsson/album/idd/common/DataSenderManager;->sInstance:Lcom/sonyericsson/album/idd/common/DataSenderManager;

    return-object v0
.end method


# virtual methods
.method public getProbeContentType(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;
    .locals 4

    .line 216
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p1

    const/4 v0, 0x4

    const/4 v1, 0x3

    const/4 v2, 0x2

    const/4 v3, 0x1

    sparse-switch p1, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string p1, "clip"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    goto :goto_1

    :sswitch_1
    const-string p1, "clip_screen_grab"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    move p0, v2

    goto :goto_1

    :sswitch_2
    const-string p1, "unknown"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x5

    goto :goto_1

    :sswitch_3
    const-string p1, "project"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    move p0, v0

    goto :goto_1

    :sswitch_4
    const-string p1, "final_film"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    move p0, v3

    goto :goto_1

    :sswitch_5
    const-string p1, "final_film_screen_grab"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    move p0, v1

    goto :goto_1

    :cond_0
    :goto_0
    const/4 p0, -0x1

    :goto_1
    if-eqz p0, :cond_5

    if-eq p0, v3, :cond_4

    if-eq p0, v2, :cond_3

    if-eq p0, v1, :cond_2

    if-eq p0, v0, :cond_1

    .line 229
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;->CONTENTTYPE_UNKNOWN:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;

    return-object p0

    .line 226
    :cond_1
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;->PROJECT:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;

    return-object p0

    .line 224
    :cond_2
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;->FINAL_FILM_SCREEN_GRAB:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;

    return-object p0

    .line 222
    :cond_3
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;->CLIP_SCREEN_GRAB:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;

    return-object p0

    .line 220
    :cond_4
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;->FINAL_FILM:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;

    return-object p0

    .line 218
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

.method public getProbeScreenName(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;
    .locals 0

    .line 175
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p1

    sparse-switch p1, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string p1, "clip_player"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0xa

    goto/16 :goto_1

    :sswitch_1
    const-string p1, "clip_editor"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0xe

    goto/16 :goto_1

    :sswitch_2
    const-string p1, "project_list"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x4

    goto/16 :goto_1

    :sswitch_3
    const-string p1, "project_picker"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x5

    goto/16 :goto_1

    :sswitch_4
    const-string p1, "clip_screen_grab_player"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0xb

    goto/16 :goto_1

    :sswitch_5
    const-string p1, "final_film_list"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0x8

    goto/16 :goto_1

    :sswitch_6
    const-string p1, "final_film_player"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0xc

    goto/16 :goto_1

    :sswitch_7
    const-string p1, "top"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x3

    goto :goto_1

    :sswitch_8
    const-string p1, "final_film_editor"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0xf

    goto :goto_1

    :sswitch_9
    const-string p1, "clip_screen_grab_list"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x7

    goto :goto_1

    :sswitch_a
    const-string p1, "unknown"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0x10

    goto :goto_1

    :sswitch_b
    const-string p1, "app_shortcut"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x2

    goto :goto_1

    :sswitch_c
    const-string p1, "final_film_screen_grab_player"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0xd

    goto :goto_1

    :sswitch_d
    const-string p1, "clip_list"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x6

    goto :goto_1

    :sswitch_e
    const-string p1, "final_film_screen_grab_list"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0x9

    goto :goto_1

    :sswitch_f
    const-string p1, "album_drawer"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_1

    :sswitch_10
    const-string p1, "cinema_camera"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    goto :goto_1

    :cond_0
    :goto_0
    const/4 p0, -0x1

    :goto_1
    packed-switch p0, :pswitch_data_0

    .line 211
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;->UNKNOWN:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;

    return-object p0

    .line 208
    :pswitch_0
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;->FINAL_FILM_EDITOR:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;

    return-object p0

    .line 206
    :pswitch_1
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;->CLIP_EDITOR:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;

    return-object p0

    .line 203
    :pswitch_2
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;->FINAL_FILM_SCREEN_GRAB_PLAYER:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;

    return-object p0

    .line 201
    :pswitch_3
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;->FINAL_FILM_PLAYER:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;

    return-object p0

    .line 199
    :pswitch_4
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;->CLIP_SCREEN_GRAB_PLAYER:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;

    return-object p0

    .line 197
    :pswitch_5
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;->CLIP_PLAYER:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;

    return-object p0

    .line 195
    :pswitch_6
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;->FINAL_FILM_SCREEN_GRAB_LIST:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;

    return-object p0

    .line 193
    :pswitch_7
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;->FINAL_FILM_LIST:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;

    return-object p0

    .line 191
    :pswitch_8
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;->CLIP_SCREEN_GRAB_LIST:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;

    return-object p0

    .line 189
    :pswitch_9
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;->CLIP_LIST:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;

    return-object p0

    .line 187
    :pswitch_a
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;->PROJECT_PICKER:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;

    return-object p0

    .line 185
    :pswitch_b
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;->PROJECT_LIST:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;

    return-object p0

    .line 183
    :pswitch_c
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;->TOP:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;

    return-object p0

    .line 181
    :pswitch_d
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;->APP_SHORTCUT:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;

    return-object p0

    .line 179
    :pswitch_e
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;->ALBUM:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;

    return-object p0

    .line 177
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

.method public init(Landroid/content/Context;)V
    .locals 2

    .line 151
    sget-object v0, Lcom/sonyericsson/album/idd/common/DataSenderManager;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 152
    :try_start_0
    iget-object p0, p0, Lcom/sonyericsson/album/idd/common/DataSenderManager;->mHandler:Lcom/sonyericsson/album/idd/common/DataSenderManager$DataHandler;

    if-eqz p0, :cond_0

    const/16 v1, 0x64

    .line 153
    invoke-virtual {p0, v1, p1}, Lcom/sonyericsson/album/idd/common/DataSenderManager$DataHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/sonyericsson/album/idd/common/DataSenderManager$DataHandler;->sendMessage(Landroid/os/Message;)Z

    .line 155
    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public log(Ljava/lang/String;)V
    .locals 0

    .line 234
    const-string p0, "DataSenderManager"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public sendEvent(Lcom/sonyericsson/album/idd/common/IddEvent;)V
    .locals 2

    .line 159
    iget-boolean v0, p0, Lcom/sonyericsson/album/idd/common/DataSenderManager;->mEnableSendIdd:Z

    if-nez v0, :cond_0

    return-void

    .line 163
    :cond_0
    sget-object v0, Lcom/sonyericsson/album/idd/common/DataSenderManager;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 164
    :try_start_0
    iget-object p0, p0, Lcom/sonyericsson/album/idd/common/DataSenderManager;->mHandler:Lcom/sonyericsson/album/idd/common/DataSenderManager$DataHandler;

    if-eqz p0, :cond_1

    const/16 v1, 0xc8

    .line 165
    invoke-virtual {p0, v1, p1}, Lcom/sonyericsson/album/idd/common/DataSenderManager$DataHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/sonyericsson/album/idd/common/DataSenderManager$DataHandler;->sendMessage(Landroid/os/Message;)Z

    .line 167
    :cond_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public setIddEnabled(Z)V
    .locals 0

    .line 171
    iput-boolean p1, p0, Lcom/sonyericsson/album/idd/common/DataSenderManager;->mEnableSendIdd:Z

    return-void
.end method
