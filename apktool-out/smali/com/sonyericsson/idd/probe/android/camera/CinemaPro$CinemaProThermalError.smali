.class public final Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;
.super Lcom/google/protobuf/GeneratedMessageLite;
.source "CinemaPro.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonyericsson/idd/probe/android/camera/CinemaPro;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "CinemaProThermalError"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;,
        Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorLabel;,
        Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;
    }
.end annotation


# static fields
.field public static final ACTION_FIELD_NUMBER:I = 0x3

.field public static final LABEL_FIELD_NUMBER:I = 0x4

.field public static final LAUNCHED_BY_FIELD_NUMBER:I = 0x1

.field public static final MODE_FIELD_NUMBER:I = 0x2

.field private static final defaultInstance:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;


# instance fields
.field private action_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;

.field private hasAction:Z

.field private hasLabel:Z

.field private hasLaunchedBy:Z

.field private hasMode:Z

.field private label_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorLabel;

.field private launchedBy_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

.field private memoizedSerializedSize:I

.field private mode_:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$fputaction_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;)V
    .locals 0

    iput-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->action_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhasAction(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->hasAction:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhasLabel(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->hasLabel:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhasLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->hasLaunchedBy:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhasMode(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->hasMode:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputlabel_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorLabel;)V
    .locals 0

    iput-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->label_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorLabel;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputlaunchedBy_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)V
    .locals 0

    iput-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->launchedBy_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmode_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->mode_:Ljava/lang/String;

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 6076
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;-><init>(Z)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->defaultInstance:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    .line 6077
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro;->internalForceInit()V

    .line 6078
    invoke-direct {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->initFields()V

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 5605
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 5715
    const-string v0, ""

    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->mode_:Ljava/lang/String;

    const/4 v0, -0x1

    .line 5759
    iput v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->memoizedSerializedSize:I

    .line 5606
    invoke-direct {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->initFields()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;-><init>()V

    return-void
.end method

.method private constructor <init>(Z)V
    .locals 0

    .line 5608
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 5715
    const-string p1, ""

    iput-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->mode_:Ljava/lang/String;

    const/4 p1, -0x1

    .line 5759
    iput p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->memoizedSerializedSize:I

    return-void
.end method

.method public static getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;
    .locals 1

    .line 5612
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->defaultInstance:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    return-object v0
.end method

.method private initFields()V
    .locals 1

    .line 5734
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;->HOME:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->launchedBy_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    .line 5735
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;->FAIL_TO_START:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;

    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->action_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;

    .line 5736
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorLabel;->DURING_PREVIEW:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorLabel;

    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->label_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorLabel;

    return-void
.end method

.method public static newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;
    .locals 1

    .line 5852
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->-$$Nest$smcreate()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;

    move-result-object v0

    return-object v0
.end method

.method public static newBuilder(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;
    .locals 1

    .line 5855
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;

    move-result-object p0

    return-object p0
.end method

.method public static parseDelimitedFrom(Ljava/io/InputStream;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 5821
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;

    move-result-object v0

    .line 5822
    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->mergeDelimitedFrom(Ljava/io/InputStream;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 5823
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static parseDelimitedFrom(Ljava/io/InputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 5832
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;

    move-result-object v0

    .line 5833
    invoke-virtual {v0, p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->mergeDelimitedFrom(Ljava/io/InputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 5834
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static parseFrom(Lcom/google/protobuf/ByteString;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 5788
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->mergeFrom(Lcom/google/protobuf/ByteString;)Lcom/google/protobuf/AbstractMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;

    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    move-result-object p0

    return-object p0
.end method

.method public static parseFrom(Lcom/google/protobuf/ByteString;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 5794
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->mergeFrom(Lcom/google/protobuf/ByteString;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/google/protobuf/AbstractMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;

    .line 5795
    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    move-result-object p0

    return-object p0
.end method

.method public static parseFrom(Lcom/google/protobuf/CodedInputStream;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 5842
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->mergeFrom(Lcom/google/protobuf/CodedInputStream;)Lcom/google/protobuf/AbstractMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;

    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    move-result-object p0

    return-object p0
.end method

.method public static parseFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 5848
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->mergeFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;

    move-result-object p0

    .line 5849
    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    move-result-object p0

    return-object p0
.end method

.method public static parseFrom(Ljava/io/InputStream;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 5810
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->mergeFrom(Ljava/io/InputStream;)Lcom/google/protobuf/AbstractMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;

    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    move-result-object p0

    return-object p0
.end method

.method public static parseFrom(Ljava/io/InputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 5816
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->mergeFrom(Ljava/io/InputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/google/protobuf/AbstractMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;

    .line 5817
    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    move-result-object p0

    return-object p0
.end method

.method public static parseFrom([B)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 5799
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->mergeFrom([B)Lcom/google/protobuf/AbstractMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;

    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    move-result-object p0

    return-object p0
.end method

.method public static parseFrom([BLcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 5805
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->mergeFrom([BLcom/google/protobuf/ExtensionRegistryLite;)Lcom/google/protobuf/AbstractMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;

    .line 5806
    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getAction()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;
    .locals 0

    .line 5724
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->action_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;

    return-object p0
.end method

.method public bridge synthetic getDefaultInstanceForType()Lcom/google/protobuf/MessageLite;
    .locals 0

    .line 5602
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    move-result-object p0

    return-object p0
.end method

.method public getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;
    .locals 0

    .line 5616
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->defaultInstance:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    return-object p0
.end method

.method public getLabel()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorLabel;
    .locals 0

    .line 5731
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->label_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorLabel;

    return-object p0
.end method

.method public getLaunchedBy()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;
    .locals 0

    .line 5710
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->launchedBy_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    return-object p0
.end method

.method public getMode()Ljava/lang/String;
    .locals 0

    .line 5717
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->mode_:Ljava/lang/String;

    return-object p0
.end method

.method public getSerializedSize()I
    .locals 3

    .line 5761
    iget v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->memoizedSerializedSize:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    return v0

    .line 5765
    :cond_0
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->hasLaunchedBy()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 5767
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->getLaunchedBy()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;->getNumber()I

    move-result v0

    const/4 v1, 0x1

    invoke-static {v1, v0}, Lcom/google/protobuf/CodedOutputStream;->computeEnumSize(II)I

    move-result v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 5769
    :goto_0
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->hasMode()Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v1, 0x2

    .line 5771
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->getMode()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/google/protobuf/CodedOutputStream;->computeStringSize(ILjava/lang/String;)I

    move-result v1

    add-int/2addr v0, v1

    .line 5773
    :cond_2
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->hasAction()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 5775
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->getAction()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;->getNumber()I

    move-result v1

    const/4 v2, 0x3

    invoke-static {v2, v1}, Lcom/google/protobuf/CodedOutputStream;->computeEnumSize(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 5777
    :cond_3
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->hasLabel()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 5779
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->getLabel()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorLabel;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorLabel;->getNumber()I

    move-result v1

    const/4 v2, 0x4

    invoke-static {v2, v1}, Lcom/google/protobuf/CodedOutputStream;->computeEnumSize(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 5781
    :cond_4
    iput v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->memoizedSerializedSize:I

    return v0
.end method

.method public hasAction()Z
    .locals 0

    .line 5723
    iget-boolean p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->hasAction:Z

    return p0
.end method

.method public hasLabel()Z
    .locals 0

    .line 5730
    iget-boolean p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->hasLabel:Z

    return p0
.end method

.method public hasLaunchedBy()Z
    .locals 0

    .line 5709
    iget-boolean p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->hasLaunchedBy:Z

    return p0
.end method

.method public hasMode()Z
    .locals 0

    .line 5716
    iget-boolean p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->hasMode:Z

    return p0
.end method

.method public final isInitialized()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public bridge synthetic newBuilderForType()Lcom/google/protobuf/MessageLite$Builder;
    .locals 0

    .line 5602
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->newBuilderForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;

    move-result-object p0

    return-object p0
.end method

.method public newBuilderForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;
    .locals 0

    .line 5853
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic toBuilder()Lcom/google/protobuf/MessageLite$Builder;
    .locals 0

    .line 5602
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->toBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;

    move-result-object p0

    return-object p0
.end method

.method public toBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;
    .locals 0

    .line 5857
    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->newBuilder(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;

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

    .line 5744
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->getSerializedSize()I

    .line 5745
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->hasLaunchedBy()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 5746
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->getLaunchedBy()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;->getNumber()I

    move-result v0

    const/4 v1, 0x1

    invoke-virtual {p1, v1, v0}, Lcom/google/protobuf/CodedOutputStream;->writeEnum(II)V

    .line 5748
    :cond_0
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->hasMode()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x2

    .line 5749
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->getMode()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/google/protobuf/CodedOutputStream;->writeString(ILjava/lang/String;)V

    .line 5751
    :cond_1
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->hasAction()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 5752
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->getAction()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;->getNumber()I

    move-result v0

    const/4 v1, 0x3

    invoke-virtual {p1, v1, v0}, Lcom/google/protobuf/CodedOutputStream;->writeEnum(II)V

    .line 5754
    :cond_2
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->hasLabel()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 5755
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->getLabel()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorLabel;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorLabel;->getNumber()I

    move-result p0

    const/4 v0, 0x4

    invoke-virtual {p1, v0, p0}, Lcom/google/protobuf/CodedOutputStream;->writeEnum(II)V

    :cond_3
    return-void
.end method
