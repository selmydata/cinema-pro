.class public final Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;
.super Lcom/google/protobuf/GeneratedMessageLite;
.source "CinemaPro.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonyericsson/idd/probe/android/camera/CinemaPro;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "CinemaProDialogClosed"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;
    }
.end annotation


# static fields
.field public static final DLG_NUMBER_FIELD_NUMBER:I = 0x3

.field public static final LAUNCHED_BY_FIELD_NUMBER:I = 0x1

.field public static final MODE_FIELD_NUMBER:I = 0x2

.field private static final defaultInstance:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;


# instance fields
.field private dlgNumber_:I

.field private hasDlgNumber:Z

.field private hasLaunchedBy:Z

.field private hasMode:Z

.field private launchedBy_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

.field private memoizedSerializedSize:I

.field private mode_:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$fputdlgNumber_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;I)V
    .locals 0

    iput p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;->dlgNumber_:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhasDlgNumber(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;->hasDlgNumber:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhasLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;->hasLaunchedBy:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhasMode(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;->hasMode:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputlaunchedBy_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)V
    .locals 0

    iput-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;->launchedBy_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmode_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;->mode_:Ljava/lang/String;

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 8829
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;-><init>(Z)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;->defaultInstance:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;

    .line 8830
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro;->internalForceInit()V

    .line 8831
    invoke-direct {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;->initFields()V

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 8499
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 8523
    const-string v0, ""

    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;->mode_:Ljava/lang/String;

    const/4 v0, 0x0

    .line 8530
    iput v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;->dlgNumber_:I

    const/4 v0, -0x1

    .line 8555
    iput v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;->memoizedSerializedSize:I

    .line 8500
    invoke-direct {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;->initFields()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;-><init>()V

    return-void
.end method

.method private constructor <init>(Z)V
    .locals 0

    .line 8502
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 8523
    const-string p1, ""

    iput-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;->mode_:Ljava/lang/String;

    const/4 p1, 0x0

    .line 8530
    iput p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;->dlgNumber_:I

    const/4 p1, -0x1

    .line 8555
    iput p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;->memoizedSerializedSize:I

    return-void
.end method

.method public static getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;
    .locals 1

    .line 8506
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;->defaultInstance:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;

    return-object v0
.end method

.method private initFields()V
    .locals 1

    .line 8535
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;->HOME:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;->launchedBy_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    return-void
.end method

.method public static newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;
    .locals 1

    .line 8644
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;->-$$Nest$smcreate()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;

    move-result-object v0

    return-object v0
.end method

.method public static newBuilder(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;
    .locals 1

    .line 8647
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;->mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;

    move-result-object p0

    return-object p0
.end method

.method public static parseDelimitedFrom(Ljava/io/InputStream;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 8613
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;

    move-result-object v0

    .line 8614
    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;->mergeDelimitedFrom(Ljava/io/InputStream;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 8615
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static parseDelimitedFrom(Ljava/io/InputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 8624
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;

    move-result-object v0

    .line 8625
    invoke-virtual {v0, p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;->mergeDelimitedFrom(Ljava/io/InputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 8626
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static parseFrom(Lcom/google/protobuf/ByteString;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 8580
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;->mergeFrom(Lcom/google/protobuf/ByteString;)Lcom/google/protobuf/AbstractMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;

    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;

    move-result-object p0

    return-object p0
.end method

.method public static parseFrom(Lcom/google/protobuf/ByteString;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 8586
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;->mergeFrom(Lcom/google/protobuf/ByteString;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/google/protobuf/AbstractMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;

    .line 8587
    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;

    move-result-object p0

    return-object p0
.end method

.method public static parseFrom(Lcom/google/protobuf/CodedInputStream;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 8634
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;->mergeFrom(Lcom/google/protobuf/CodedInputStream;)Lcom/google/protobuf/AbstractMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;

    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;

    move-result-object p0

    return-object p0
.end method

.method public static parseFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 8640
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;->mergeFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;

    move-result-object p0

    .line 8641
    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;

    move-result-object p0

    return-object p0
.end method

.method public static parseFrom(Ljava/io/InputStream;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 8602
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;->mergeFrom(Ljava/io/InputStream;)Lcom/google/protobuf/AbstractMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;

    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;

    move-result-object p0

    return-object p0
.end method

.method public static parseFrom(Ljava/io/InputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 8608
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;->mergeFrom(Ljava/io/InputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/google/protobuf/AbstractMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;

    .line 8609
    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;

    move-result-object p0

    return-object p0
.end method

.method public static parseFrom([B)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 8591
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;->mergeFrom([B)Lcom/google/protobuf/AbstractMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;

    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;

    move-result-object p0

    return-object p0
.end method

.method public static parseFrom([BLcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 8597
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;->mergeFrom([BLcom/google/protobuf/ExtensionRegistryLite;)Lcom/google/protobuf/AbstractMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;

    .line 8598
    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public bridge synthetic getDefaultInstanceForType()Lcom/google/protobuf/MessageLite;
    .locals 0

    .line 8496
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;->getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;

    move-result-object p0

    return-object p0
.end method

.method public getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;
    .locals 0

    .line 8510
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;->defaultInstance:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;

    return-object p0
.end method

.method public getDlgNumber()I
    .locals 0

    .line 8532
    iget p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;->dlgNumber_:I

    return p0
.end method

.method public getLaunchedBy()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;
    .locals 0

    .line 8518
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;->launchedBy_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    return-object p0
.end method

.method public getMode()Ljava/lang/String;
    .locals 0

    .line 8525
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;->mode_:Ljava/lang/String;

    return-object p0
.end method

.method public getSerializedSize()I
    .locals 3

    .line 8557
    iget v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;->memoizedSerializedSize:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    return v0

    .line 8561
    :cond_0
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;->hasLaunchedBy()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 8563
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;->getLaunchedBy()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;->getNumber()I

    move-result v0

    const/4 v1, 0x1

    invoke-static {v1, v0}, Lcom/google/protobuf/CodedOutputStream;->computeEnumSize(II)I

    move-result v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 8565
    :goto_0
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;->hasMode()Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v1, 0x2

    .line 8567
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;->getMode()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/google/protobuf/CodedOutputStream;->computeStringSize(ILjava/lang/String;)I

    move-result v1

    add-int/2addr v0, v1

    .line 8569
    :cond_2
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;->hasDlgNumber()Z

    move-result v1

    if-eqz v1, :cond_3

    const/4 v1, 0x3

    .line 8571
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;->getDlgNumber()I

    move-result v2

    invoke-static {v1, v2}, Lcom/google/protobuf/CodedOutputStream;->computeUInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 8573
    :cond_3
    iput v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;->memoizedSerializedSize:I

    return v0
.end method

.method public hasDlgNumber()Z
    .locals 0

    .line 8531
    iget-boolean p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;->hasDlgNumber:Z

    return p0
.end method

.method public hasLaunchedBy()Z
    .locals 0

    .line 8517
    iget-boolean p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;->hasLaunchedBy:Z

    return p0
.end method

.method public hasMode()Z
    .locals 0

    .line 8524
    iget-boolean p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;->hasMode:Z

    return p0
.end method

.method public final isInitialized()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public bridge synthetic newBuilderForType()Lcom/google/protobuf/MessageLite$Builder;
    .locals 0

    .line 8496
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;->newBuilderForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;

    move-result-object p0

    return-object p0
.end method

.method public newBuilderForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;
    .locals 0

    .line 8645
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic toBuilder()Lcom/google/protobuf/MessageLite$Builder;
    .locals 0

    .line 8496
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;->toBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;

    move-result-object p0

    return-object p0
.end method

.method public toBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;
    .locals 0

    .line 8649
    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;->newBuilder(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed$Builder;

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

    .line 8543
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;->getSerializedSize()I

    .line 8544
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;->hasLaunchedBy()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 8545
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;->getLaunchedBy()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;->getNumber()I

    move-result v0

    const/4 v1, 0x1

    invoke-virtual {p1, v1, v0}, Lcom/google/protobuf/CodedOutputStream;->writeEnum(II)V

    .line 8547
    :cond_0
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;->hasMode()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x2

    .line 8548
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;->getMode()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/google/protobuf/CodedOutputStream;->writeString(ILjava/lang/String;)V

    .line 8550
    :cond_1
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;->hasDlgNumber()Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x3

    .line 8551
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProDialogClosed;->getDlgNumber()I

    move-result p0

    invoke-virtual {p1, v0, p0}, Lcom/google/protobuf/CodedOutputStream;->writeUInt32(II)V

    :cond_2
    return-void
.end method
