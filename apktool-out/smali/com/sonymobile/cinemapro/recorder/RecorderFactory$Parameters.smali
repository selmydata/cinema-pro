.class public Lcom/sonymobile/cinemapro/recorder/RecorderFactory$Parameters;
.super Ljava/lang/Object;
.source "RecorderFactory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/recorder/RecorderFactory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Parameters"
.end annotation


# instance fields
.field private final mIsShutterSoundOn:Z

.field private final mListener:Lcom/sonymobile/cinemapro/recorder/RecorderController$RecorderListener;

.field private final mProgressNotificationIntervalMillis:I

.field private final mVideoStabilizationMode:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$fgetmIsShutterSoundOn(Lcom/sonymobile/cinemapro/recorder/RecorderFactory$Parameters;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/sonymobile/cinemapro/recorder/RecorderFactory$Parameters;->mIsShutterSoundOn:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmListener(Lcom/sonymobile/cinemapro/recorder/RecorderFactory$Parameters;)Lcom/sonymobile/cinemapro/recorder/RecorderController$RecorderListener;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/RecorderFactory$Parameters;->mListener:Lcom/sonymobile/cinemapro/recorder/RecorderController$RecorderListener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmProgressNotificationIntervalMillis(Lcom/sonymobile/cinemapro/recorder/RecorderFactory$Parameters;)I
    .locals 0

    iget p0, p0, Lcom/sonymobile/cinemapro/recorder/RecorderFactory$Parameters;->mProgressNotificationIntervalMillis:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmVideoStabilizationMode(Lcom/sonymobile/cinemapro/recorder/RecorderFactory$Parameters;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/RecorderFactory$Parameters;->mVideoStabilizationMode:Ljava/lang/String;

    return-object p0
.end method

.method public constructor <init>(Lcom/sonymobile/cinemapro/recorder/RecorderController$RecorderListener;IZLjava/lang/String;)V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput-object p1, p0, Lcom/sonymobile/cinemapro/recorder/RecorderFactory$Parameters;->mListener:Lcom/sonymobile/cinemapro/recorder/RecorderController$RecorderListener;

    .line 39
    iput p2, p0, Lcom/sonymobile/cinemapro/recorder/RecorderFactory$Parameters;->mProgressNotificationIntervalMillis:I

    .line 40
    iput-boolean p3, p0, Lcom/sonymobile/cinemapro/recorder/RecorderFactory$Parameters;->mIsShutterSoundOn:Z

    .line 41
    iput-object p4, p0, Lcom/sonymobile/cinemapro/recorder/RecorderFactory$Parameters;->mVideoStabilizationMode:Ljava/lang/String;

    return-void
.end method
