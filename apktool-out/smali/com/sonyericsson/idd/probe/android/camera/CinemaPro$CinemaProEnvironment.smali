.class public final Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;
.super Lcom/google/protobuf/GeneratedMessageLite;
.source "CinemaPro.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonyericsson/idd/probe/android/camera/CinemaPro;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "CinemaProEnvironment"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;,
        Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;,
        Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;
    }
.end annotation


# static fields
.field public static final AWB_LOCK_FIELD_NUMBER:I = 0x1

.field public static final CAPTURE_TRIGGER_FIELD_NUMBER:I = 0x8

.field public static final HISTOGRAM_FIELD_NUMBER:I = 0x2

.field public static final IS_DIALOG_SHOWN_FIELD_NUMBER:I = 0x9

.field public static final IS_FAVORITE_FIELD_NUMBER:I = 0x4

.field public static final LONG_FRAMES_FIELD_NUMBER:I = 0x3

.field public static final PULL_FOCUS_FIELD_NUMBER:I = 0x5

.field public static final REC_TIME_FIELD_NUMBER:I = 0x6

.field public static final STOP_FACTOR_FIELD_NUMBER:I = 0x7

.field public static final ZOOM_FIELD_NUMBER:I = 0xa

.field public static final ZOOM_TIMES_FIELD_NUMBER:I = 0xb

.field private static final defaultInstance:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;


# instance fields
.field private awbLock_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

.field private captureTrigger_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;

.field private hasAwbLock:Z

.field private hasCaptureTrigger:Z

.field private hasHistogram:Z

.field private hasIsDialogShown:Z

.field private hasIsFavorite:Z

.field private hasLongFrames:Z

.field private hasPullFocus:Z

.field private hasRecTime:Z

.field private hasStopFactor:Z

.field private hasZoom:Z

.field private hasZoomTimes:Z

.field private histogram_:Ljava/lang/String;

.field private isDialogShown_:Z

.field private isFavorite_:Z

.field private longFrames_:Ljava/lang/String;

.field private memoizedSerializedSize:I

.field private pullFocus_:I

.field private recTime_:I

.field private stopFactor_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;

.field private zoomTimes_:I

.field private zoom_:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$fputawbLock_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)V
    .locals 0

    iput-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->awbLock_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputcaptureTrigger_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;)V
    .locals 0

    iput-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->captureTrigger_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhasAwbLock(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasAwbLock:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhasCaptureTrigger(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasCaptureTrigger:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhasHistogram(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasHistogram:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhasIsDialogShown(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasIsDialogShown:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhasIsFavorite(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasIsFavorite:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhasLongFrames(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasLongFrames:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhasPullFocus(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasPullFocus:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhasRecTime(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasRecTime:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhasStopFactor(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasStopFactor:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhasZoom(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasZoom:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhasZoomTimes(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasZoomTimes:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhistogram_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->histogram_:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputisDialogShown_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->isDialogShown_:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputisFavorite_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->isFavorite_:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputlongFrames_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->longFrames_:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputpullFocus_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;I)V
    .locals 0

    iput p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->pullFocus_:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputrecTime_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;I)V
    .locals 0

    iput p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->recTime_:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputstopFactor_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;)V
    .locals 0

    iput-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->stopFactor_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputzoomTimes_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;I)V
    .locals 0

    iput p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->zoomTimes_:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputzoom_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->zoom_:Ljava/lang/String;

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 3768
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;-><init>(Z)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->defaultInstance:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    .line 3769
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro;->internalForceInit()V

    .line 3770
    invoke-direct {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->initFields()V

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    .line 3024
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 3128
    const-string v0, ""

    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->histogram_:Ljava/lang/String;

    .line 3135
    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->longFrames_:Ljava/lang/String;

    const/4 v1, 0x0

    .line 3142
    iput-boolean v1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->isFavorite_:Z

    .line 3149
    iput v1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->pullFocus_:I

    .line 3156
    iput v1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->recTime_:I

    .line 3177
    iput-boolean v1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->isDialogShown_:Z

    .line 3184
    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->zoom_:Ljava/lang/String;

    .line 3191
    iput v1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->zoomTimes_:I

    const/4 v0, -0x1

    .line 3242
    iput v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->memoizedSerializedSize:I

    .line 3025
    invoke-direct {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->initFields()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;-><init>()V

    return-void
.end method

.method private constructor <init>(Z)V
    .locals 1

    .line 3027
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 3128
    const-string p1, ""

    iput-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->histogram_:Ljava/lang/String;

    .line 3135
    iput-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->longFrames_:Ljava/lang/String;

    const/4 v0, 0x0

    .line 3142
    iput-boolean v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->isFavorite_:Z

    .line 3149
    iput v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->pullFocus_:I

    .line 3156
    iput v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->recTime_:I

    .line 3177
    iput-boolean v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->isDialogShown_:Z

    .line 3184
    iput-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->zoom_:Ljava/lang/String;

    .line 3191
    iput v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->zoomTimes_:I

    const/4 p1, -0x1

    .line 3242
    iput p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->memoizedSerializedSize:I

    return-void
.end method

.method public static getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;
    .locals 1

    .line 3031
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->defaultInstance:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    return-object v0
.end method

.method private initFields()V
    .locals 1

    .line 3196
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->ON:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->awbLock_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    .line 3197
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;->USER_STOP:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;

    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->stopFactor_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;

    .line 3198
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;->SW_BUTTON:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;

    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->captureTrigger_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;

    return-void
.end method

.method public static newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;
    .locals 1

    .line 3363
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->-$$Nest$smcreate()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    move-result-object v0

    return-object v0
.end method

.method public static newBuilder(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;
    .locals 1

    .line 3366
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    move-result-object p0

    return-object p0
.end method

.method public static parseDelimitedFrom(Ljava/io/InputStream;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3332
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    move-result-object v0

    .line 3333
    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->mergeDelimitedFrom(Ljava/io/InputStream;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 3334
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static parseDelimitedFrom(Ljava/io/InputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3343
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    move-result-object v0

    .line 3344
    invoke-virtual {v0, p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->mergeDelimitedFrom(Ljava/io/InputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 3345
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static parseFrom(Lcom/google/protobuf/ByteString;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 3299
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->mergeFrom(Lcom/google/protobuf/ByteString;)Lcom/google/protobuf/AbstractMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    move-result-object p0

    return-object p0
.end method

.method public static parseFrom(Lcom/google/protobuf/ByteString;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 3305
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->mergeFrom(Lcom/google/protobuf/ByteString;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/google/protobuf/AbstractMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    .line 3306
    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    move-result-object p0

    return-object p0
.end method

.method public static parseFrom(Lcom/google/protobuf/CodedInputStream;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3353
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->mergeFrom(Lcom/google/protobuf/CodedInputStream;)Lcom/google/protobuf/AbstractMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    move-result-object p0

    return-object p0
.end method

.method public static parseFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3359
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->mergeFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    move-result-object p0

    .line 3360
    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    move-result-object p0

    return-object p0
.end method

.method public static parseFrom(Ljava/io/InputStream;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3321
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->mergeFrom(Ljava/io/InputStream;)Lcom/google/protobuf/AbstractMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    move-result-object p0

    return-object p0
.end method

.method public static parseFrom(Ljava/io/InputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3327
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->mergeFrom(Ljava/io/InputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/google/protobuf/AbstractMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    .line 3328
    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    move-result-object p0

    return-object p0
.end method

.method public static parseFrom([B)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 3310
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->mergeFrom([B)Lcom/google/protobuf/AbstractMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    move-result-object p0

    return-object p0
.end method

.method public static parseFrom([BLcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 3316
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->mergeFrom([BLcom/google/protobuf/ExtensionRegistryLite;)Lcom/google/protobuf/AbstractMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    .line 3317
    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getAwbLock()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;
    .locals 0

    .line 3123
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->awbLock_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    return-object p0
.end method

.method public getCaptureTrigger()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;
    .locals 0

    .line 3172
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->captureTrigger_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;

    return-object p0
.end method

.method public bridge synthetic getDefaultInstanceForType()Lcom/google/protobuf/MessageLite;
    .locals 0

    .line 3021
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    move-result-object p0

    return-object p0
.end method

.method public getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;
    .locals 0

    .line 3035
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->defaultInstance:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    return-object p0
.end method

.method public getHistogram()Ljava/lang/String;
    .locals 0

    .line 3130
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->histogram_:Ljava/lang/String;

    return-object p0
.end method

.method public getIsDialogShown()Z
    .locals 0

    .line 3179
    iget-boolean p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->isDialogShown_:Z

    return p0
.end method

.method public getIsFavorite()Z
    .locals 0

    .line 3144
    iget-boolean p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->isFavorite_:Z

    return p0
.end method

.method public getLongFrames()Ljava/lang/String;
    .locals 0

    .line 3137
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->longFrames_:Ljava/lang/String;

    return-object p0
.end method

.method public getPullFocus()I
    .locals 0

    .line 3151
    iget p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->pullFocus_:I

    return p0
.end method

.method public getRecTime()I
    .locals 0

    .line 3158
    iget p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->recTime_:I

    return p0
.end method

.method public getSerializedSize()I
    .locals 3

    .line 3244
    iget v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->memoizedSerializedSize:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    return v0

    .line 3248
    :cond_0
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasAwbLock()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 3250
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->getAwbLock()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->getNumber()I

    move-result v0

    const/4 v1, 0x1

    invoke-static {v1, v0}, Lcom/google/protobuf/CodedOutputStream;->computeEnumSize(II)I

    move-result v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 3252
    :goto_0
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasHistogram()Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v1, 0x2

    .line 3254
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->getHistogram()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/google/protobuf/CodedOutputStream;->computeStringSize(ILjava/lang/String;)I

    move-result v1

    add-int/2addr v0, v1

    .line 3256
    :cond_2
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasLongFrames()Z

    move-result v1

    if-eqz v1, :cond_3

    const/4 v1, 0x3

    .line 3258
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->getLongFrames()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/google/protobuf/CodedOutputStream;->computeStringSize(ILjava/lang/String;)I

    move-result v1

    add-int/2addr v0, v1

    .line 3260
    :cond_3
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasIsFavorite()Z

    move-result v1

    if-eqz v1, :cond_4

    const/4 v1, 0x4

    .line 3262
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->getIsFavorite()Z

    move-result v2

    invoke-static {v1, v2}, Lcom/google/protobuf/CodedOutputStream;->computeBoolSize(IZ)I

    move-result v1

    add-int/2addr v0, v1

    .line 3264
    :cond_4
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasPullFocus()Z

    move-result v1

    if-eqz v1, :cond_5

    const/4 v1, 0x5

    .line 3266
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->getPullFocus()I

    move-result v2

    invoke-static {v1, v2}, Lcom/google/protobuf/CodedOutputStream;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 3268
    :cond_5
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasRecTime()Z

    move-result v1

    if-eqz v1, :cond_6

    const/4 v1, 0x6

    .line 3270
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->getRecTime()I

    move-result v2

    invoke-static {v1, v2}, Lcom/google/protobuf/CodedOutputStream;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 3272
    :cond_6
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasStopFactor()Z

    move-result v1

    if-eqz v1, :cond_7

    .line 3274
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->getStopFactor()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;->getNumber()I

    move-result v1

    const/4 v2, 0x7

    invoke-static {v2, v1}, Lcom/google/protobuf/CodedOutputStream;->computeEnumSize(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 3276
    :cond_7
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasCaptureTrigger()Z

    move-result v1

    if-eqz v1, :cond_8

    .line 3278
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->getCaptureTrigger()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;->getNumber()I

    move-result v1

    const/16 v2, 0x8

    invoke-static {v2, v1}, Lcom/google/protobuf/CodedOutputStream;->computeEnumSize(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 3280
    :cond_8
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasIsDialogShown()Z

    move-result v1

    if-eqz v1, :cond_9

    const/16 v1, 0x9

    .line 3282
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->getIsDialogShown()Z

    move-result v2

    invoke-static {v1, v2}, Lcom/google/protobuf/CodedOutputStream;->computeBoolSize(IZ)I

    move-result v1

    add-int/2addr v0, v1

    .line 3284
    :cond_9
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasZoom()Z

    move-result v1

    if-eqz v1, :cond_a

    const/16 v1, 0xa

    .line 3286
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->getZoom()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/google/protobuf/CodedOutputStream;->computeStringSize(ILjava/lang/String;)I

    move-result v1

    add-int/2addr v0, v1

    .line 3288
    :cond_a
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasZoomTimes()Z

    move-result v1

    if-eqz v1, :cond_b

    const/16 v1, 0xb

    .line 3290
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->getZoomTimes()I

    move-result v2

    invoke-static {v1, v2}, Lcom/google/protobuf/CodedOutputStream;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 3292
    :cond_b
    iput v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->memoizedSerializedSize:I

    return v0
.end method

.method public getStopFactor()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;
    .locals 0

    .line 3165
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->stopFactor_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;

    return-object p0
.end method

.method public getZoom()Ljava/lang/String;
    .locals 0

    .line 3186
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->zoom_:Ljava/lang/String;

    return-object p0
.end method

.method public getZoomTimes()I
    .locals 0

    .line 3193
    iget p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->zoomTimes_:I

    return p0
.end method

.method public hasAwbLock()Z
    .locals 0

    .line 3122
    iget-boolean p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasAwbLock:Z

    return p0
.end method

.method public hasCaptureTrigger()Z
    .locals 0

    .line 3171
    iget-boolean p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasCaptureTrigger:Z

    return p0
.end method

.method public hasHistogram()Z
    .locals 0

    .line 3129
    iget-boolean p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasHistogram:Z

    return p0
.end method

.method public hasIsDialogShown()Z
    .locals 0

    .line 3178
    iget-boolean p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasIsDialogShown:Z

    return p0
.end method

.method public hasIsFavorite()Z
    .locals 0

    .line 3143
    iget-boolean p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasIsFavorite:Z

    return p0
.end method

.method public hasLongFrames()Z
    .locals 0

    .line 3136
    iget-boolean p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasLongFrames:Z

    return p0
.end method

.method public hasPullFocus()Z
    .locals 0

    .line 3150
    iget-boolean p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasPullFocus:Z

    return p0
.end method

.method public hasRecTime()Z
    .locals 0

    .line 3157
    iget-boolean p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasRecTime:Z

    return p0
.end method

.method public hasStopFactor()Z
    .locals 0

    .line 3164
    iget-boolean p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasStopFactor:Z

    return p0
.end method

.method public hasZoom()Z
    .locals 0

    .line 3185
    iget-boolean p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasZoom:Z

    return p0
.end method

.method public hasZoomTimes()Z
    .locals 0

    .line 3192
    iget-boolean p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasZoomTimes:Z

    return p0
.end method

.method public final isInitialized()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public bridge synthetic newBuilderForType()Lcom/google/protobuf/MessageLite$Builder;
    .locals 0

    .line 3021
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->newBuilderForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    move-result-object p0

    return-object p0
.end method

.method public newBuilderForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;
    .locals 0

    .line 3364
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic toBuilder()Lcom/google/protobuf/MessageLite$Builder;
    .locals 0

    .line 3021
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->toBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    move-result-object p0

    return-object p0
.end method

.method public toBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;
    .locals 0

    .line 3368
    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->newBuilder(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    move-result-object p0

    return-object p0
.end method

.method public writeTo(Lcom/google/protobuf/CodedOutputStream;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3206
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->getSerializedSize()I

    .line 3207
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasAwbLock()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3208
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->getAwbLock()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->getNumber()I

    move-result v0

    const/4 v1, 0x1

    invoke-virtual {p1, v1, v0}, Lcom/google/protobuf/CodedOutputStream;->writeEnum(II)V

    .line 3210
    :cond_0
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasHistogram()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x2

    .line 3211
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->getHistogram()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/google/protobuf/CodedOutputStream;->writeString(ILjava/lang/String;)V

    .line 3213
    :cond_1
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasLongFrames()Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x3

    .line 3214
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->getLongFrames()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/google/protobuf/CodedOutputStream;->writeString(ILjava/lang/String;)V

    .line 3216
    :cond_2
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasIsFavorite()Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v0, 0x4

    .line 3217
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->getIsFavorite()Z

    move-result v1

    invoke-virtual {p1, v0, v1}, Lcom/google/protobuf/CodedOutputStream;->writeBool(IZ)V

    .line 3219
    :cond_3
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasPullFocus()Z

    move-result v0

    if-eqz v0, :cond_4

    const/4 v0, 0x5

    .line 3220
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->getPullFocus()I

    move-result v1

    invoke-virtual {p1, v0, v1}, Lcom/google/protobuf/CodedOutputStream;->writeInt32(II)V

    .line 3222
    :cond_4
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasRecTime()Z

    move-result v0

    if-eqz v0, :cond_5

    const/4 v0, 0x6

    .line 3223
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->getRecTime()I

    move-result v1

    invoke-virtual {p1, v0, v1}, Lcom/google/protobuf/CodedOutputStream;->writeInt32(II)V

    .line 3225
    :cond_5
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasStopFactor()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 3226
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->getStopFactor()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;->getNumber()I

    move-result v0

    const/4 v1, 0x7

    invoke-virtual {p1, v1, v0}, Lcom/google/protobuf/CodedOutputStream;->writeEnum(II)V

    .line 3228
    :cond_6
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasCaptureTrigger()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 3229
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->getCaptureTrigger()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;->getNumber()I

    move-result v0

    const/16 v1, 0x8

    invoke-virtual {p1, v1, v0}, Lcom/google/protobuf/CodedOutputStream;->writeEnum(II)V

    .line 3231
    :cond_7
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasIsDialogShown()Z

    move-result v0

    if-eqz v0, :cond_8

    const/16 v0, 0x9

    .line 3232
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->getIsDialogShown()Z

    move-result v1

    invoke-virtual {p1, v0, v1}, Lcom/google/protobuf/CodedOutputStream;->writeBool(IZ)V

    .line 3234
    :cond_8
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasZoom()Z

    move-result v0

    if-eqz v0, :cond_9

    const/16 v0, 0xa

    .line 3235
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->getZoom()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/google/protobuf/CodedOutputStream;->writeString(ILjava/lang/String;)V

    .line 3237
    :cond_9
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasZoomTimes()Z

    move-result v0

    if-eqz v0, :cond_a

    const/16 v0, 0xb

    .line 3238
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->getZoomTimes()I

    move-result p0

    invoke-virtual {p1, v0, p0}, Lcom/google/protobuf/CodedOutputStream;->writeInt32(II)V

    :cond_a
    return-void
.end method
