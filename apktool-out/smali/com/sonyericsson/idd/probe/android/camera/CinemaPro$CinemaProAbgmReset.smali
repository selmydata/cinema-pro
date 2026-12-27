.class public final Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;
.super Lcom/google/protobuf/GeneratedMessageLite;
.source "CinemaPro.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonyericsson/idd/probe/android/camera/CinemaPro;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "CinemaProAbgmReset"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;
    }
.end annotation


# static fields
.field public static final LAUNCHED_BY_FIELD_NUMBER:I = 0x1

.field public static final MODE_FIELD_NUMBER:I = 0x2

.field private static final defaultInstance:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;


# instance fields
.field private hasLaunchedBy:Z

.field private hasMode:Z

.field private launchedBy_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

.field private memoizedSerializedSize:I

.field private mode_:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$fputhasLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->hasLaunchedBy:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhasMode(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->hasMode:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputlaunchedBy_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)V
    .locals 0

    iput-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->launchedBy_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmode_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->mode_:Ljava/lang/String;

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 8488
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;-><init>(Z)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->defaultInstance:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;

    .line 8489
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro;->internalForceInit()V

    .line 8490
    invoke-direct {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->initFields()V

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 8197
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 8221
    const-string v0, ""

    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->mode_:Ljava/lang/String;

    const/4 v0, -0x1

    .line 8243
    iput v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->memoizedSerializedSize:I

    .line 8198
    invoke-direct {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->initFields()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;-><init>()V

    return-void
.end method

.method private constructor <init>(Z)V
    .locals 0

    .line 8200
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 8221
    const-string p1, ""

    iput-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->mode_:Ljava/lang/String;

    const/4 p1, -0x1

    .line 8243
    iput p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->memoizedSerializedSize:I

    return-void
.end method

.method public static getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;
    .locals 1

    .line 8204
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->defaultInstance:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;

    return-object v0
.end method

.method private initFields()V
    .locals 1

    .line 8226
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;->HOME:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->launchedBy_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    return-void
.end method

.method public static newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;
    .locals 1

    .line 8328
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->-$$Nest$smcreate()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;

    move-result-object v0

    return-object v0
.end method

.method public static newBuilder(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;
    .locals 1

    .line 8331
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;

    move-result-object p0

    return-object p0
.end method

.method public static parseDelimitedFrom(Ljava/io/InputStream;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 8297
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;

    move-result-object v0

    .line 8298
    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->mergeDelimitedFrom(Ljava/io/InputStream;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 8299
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static parseDelimitedFrom(Ljava/io/InputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 8308
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;

    move-result-object v0

    .line 8309
    invoke-virtual {v0, p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->mergeDelimitedFrom(Ljava/io/InputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 8310
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static parseFrom(Lcom/google/protobuf/ByteString;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 8264
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->mergeFrom(Lcom/google/protobuf/ByteString;)Lcom/google/protobuf/AbstractMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;

    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;

    move-result-object p0

    return-object p0
.end method

.method public static parseFrom(Lcom/google/protobuf/ByteString;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 8270
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->mergeFrom(Lcom/google/protobuf/ByteString;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/google/protobuf/AbstractMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;

    .line 8271
    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;

    move-result-object p0

    return-object p0
.end method

.method public static parseFrom(Lcom/google/protobuf/CodedInputStream;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 8318
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->mergeFrom(Lcom/google/protobuf/CodedInputStream;)Lcom/google/protobuf/AbstractMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;

    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;

    move-result-object p0

    return-object p0
.end method

.method public static parseFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 8324
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->mergeFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;

    move-result-object p0

    .line 8325
    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;

    move-result-object p0

    return-object p0
.end method

.method public static parseFrom(Ljava/io/InputStream;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 8286
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->mergeFrom(Ljava/io/InputStream;)Lcom/google/protobuf/AbstractMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;

    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;

    move-result-object p0

    return-object p0
.end method

.method public static parseFrom(Ljava/io/InputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 8292
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->mergeFrom(Ljava/io/InputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/google/protobuf/AbstractMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;

    .line 8293
    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;

    move-result-object p0

    return-object p0
.end method

.method public static parseFrom([B)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 8275
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->mergeFrom([B)Lcom/google/protobuf/AbstractMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;

    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;

    move-result-object p0

    return-object p0
.end method

.method public static parseFrom([BLcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 8281
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->mergeFrom([BLcom/google/protobuf/ExtensionRegistryLite;)Lcom/google/protobuf/AbstractMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;

    .line 8282
    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public bridge synthetic getDefaultInstanceForType()Lcom/google/protobuf/MessageLite;
    .locals 0

    .line 8194
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;

    move-result-object p0

    return-object p0
.end method

.method public getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;
    .locals 0

    .line 8208
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->defaultInstance:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;

    return-object p0
.end method

.method public getLaunchedBy()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;
    .locals 0

    .line 8216
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->launchedBy_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    return-object p0
.end method

.method public getMode()Ljava/lang/String;
    .locals 0

    .line 8223
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->mode_:Ljava/lang/String;

    return-object p0
.end method

.method public getSerializedSize()I
    .locals 3

    .line 8245
    iget v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->memoizedSerializedSize:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    return v0

    .line 8249
    :cond_0
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->hasLaunchedBy()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 8251
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->getLaunchedBy()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;->getNumber()I

    move-result v0

    const/4 v1, 0x1

    invoke-static {v1, v0}, Lcom/google/protobuf/CodedOutputStream;->computeEnumSize(II)I

    move-result v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 8253
    :goto_0
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->hasMode()Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v1, 0x2

    .line 8255
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->getMode()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/google/protobuf/CodedOutputStream;->computeStringSize(ILjava/lang/String;)I

    move-result v1

    add-int/2addr v0, v1

    .line 8257
    :cond_2
    iput v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->memoizedSerializedSize:I

    return v0
.end method

.method public hasLaunchedBy()Z
    .locals 0

    .line 8215
    iget-boolean p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->hasLaunchedBy:Z

    return p0
.end method

.method public hasMode()Z
    .locals 0

    .line 8222
    iget-boolean p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->hasMode:Z

    return p0
.end method

.method public final isInitialized()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public bridge synthetic newBuilderForType()Lcom/google/protobuf/MessageLite$Builder;
    .locals 0

    .line 8194
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->newBuilderForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;

    move-result-object p0

    return-object p0
.end method

.method public newBuilderForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;
    .locals 0

    .line 8329
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic toBuilder()Lcom/google/protobuf/MessageLite$Builder;
    .locals 0

    .line 8194
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->toBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;

    move-result-object p0

    return-object p0
.end method

.method public toBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;
    .locals 0

    .line 8333
    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->newBuilder(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;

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

    .line 8234
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->getSerializedSize()I

    .line 8235
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->hasLaunchedBy()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 8236
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->getLaunchedBy()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;->getNumber()I

    move-result v0

    const/4 v1, 0x1

    invoke-virtual {p1, v1, v0}, Lcom/google/protobuf/CodedOutputStream;->writeEnum(II)V

    .line 8238
    :cond_0
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->hasMode()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x2

    .line 8239
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->getMode()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, v0, p0}, Lcom/google/protobuf/CodedOutputStream;->writeString(ILjava/lang/String;)V

    :cond_1
    return-void
.end method
