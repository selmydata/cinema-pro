.class public final Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;
.super Lcom/google/protobuf/GeneratedMessageLite;
.source "CinemaProArchive.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "CinemaArchivePlayerClosed"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;,
        Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;
    }
.end annotation


# static fields
.field public static final CLOSED_BY_FIELD_NUMBER:I = 0x2

.field public static final CONTENT_TYPE_FIELD_NUMBER:I = 0x1

.field private static final defaultInstance:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;


# instance fields
.field private closedBy_:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;

.field private contentType_:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;

.field private hasClosedBy:Z

.field private hasContentType:Z

.field private memoizedSerializedSize:I


# direct methods
.method static bridge synthetic -$$Nest$fputclosedBy_(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;)V
    .locals 0

    iput-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;->closedBy_:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputcontentType_(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;)V
    .locals 0

    iput-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;->contentType_:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhasClosedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;->hasClosedBy:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhasContentType(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;->hasContentType:Z

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 4064
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;-><init>(Z)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;->defaultInstance:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;

    .line 4065
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive;->internalForceInit()V

    .line 4066
    invoke-direct {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;->initFields()V

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 3729
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    const/4 v0, -0x1

    .line 3815
    iput v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;->memoizedSerializedSize:I

    .line 3730
    invoke-direct {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;->initFields()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;-><init>()V

    return-void
.end method

.method private constructor <init>(Z)V
    .locals 0

    .line 3732
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    const/4 p1, -0x1

    .line 3815
    iput p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;->memoizedSerializedSize:I

    return-void
.end method

.method public static getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;
    .locals 1

    .line 3736
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;->defaultInstance:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;

    return-object v0
.end method

.method private initFields()V
    .locals 1

    .line 3797
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;->CLIP:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;

    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;->contentType_:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;

    .line 3798
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;->SWIPE:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;

    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;->closedBy_:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;

    return-void
.end method

.method public static newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;
    .locals 1

    .line 3900
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;->-$$Nest$smcreate()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;

    move-result-object v0

    return-object v0
.end method

.method public static newBuilder(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;
    .locals 1

    .line 3903
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;->mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;

    move-result-object p0

    return-object p0
.end method

.method public static parseDelimitedFrom(Ljava/io/InputStream;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3869
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;

    move-result-object v0

    .line 3870
    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;->mergeDelimitedFrom(Ljava/io/InputStream;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 3871
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static parseDelimitedFrom(Ljava/io/InputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3880
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;

    move-result-object v0

    .line 3881
    invoke-virtual {v0, p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;->mergeDelimitedFrom(Ljava/io/InputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 3882
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static parseFrom(Lcom/google/protobuf/ByteString;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 3836
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;->mergeFrom(Lcom/google/protobuf/ByteString;)Lcom/google/protobuf/AbstractMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;

    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;

    move-result-object p0

    return-object p0
.end method

.method public static parseFrom(Lcom/google/protobuf/ByteString;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 3842
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;->mergeFrom(Lcom/google/protobuf/ByteString;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/google/protobuf/AbstractMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;

    .line 3843
    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;

    move-result-object p0

    return-object p0
.end method

.method public static parseFrom(Lcom/google/protobuf/CodedInputStream;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3890
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;->mergeFrom(Lcom/google/protobuf/CodedInputStream;)Lcom/google/protobuf/AbstractMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;

    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;

    move-result-object p0

    return-object p0
.end method

.method public static parseFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3896
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;->mergeFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;

    move-result-object p0

    .line 3897
    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;

    move-result-object p0

    return-object p0
.end method

.method public static parseFrom(Ljava/io/InputStream;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3858
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;->mergeFrom(Ljava/io/InputStream;)Lcom/google/protobuf/AbstractMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;

    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;

    move-result-object p0

    return-object p0
.end method

.method public static parseFrom(Ljava/io/InputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3864
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;->mergeFrom(Ljava/io/InputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/google/protobuf/AbstractMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;

    .line 3865
    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;

    move-result-object p0

    return-object p0
.end method

.method public static parseFrom([B)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 3847
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;->mergeFrom([B)Lcom/google/protobuf/AbstractMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;

    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;

    move-result-object p0

    return-object p0
.end method

.method public static parseFrom([BLcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 3853
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;->mergeFrom([BLcom/google/protobuf/ExtensionRegistryLite;)Lcom/google/protobuf/AbstractMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;

    .line 3854
    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getClosedBy()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;
    .locals 0

    .line 3794
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;->closedBy_:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;

    return-object p0
.end method

.method public getContentType()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;
    .locals 0

    .line 3787
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;->contentType_:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;

    return-object p0
.end method

.method public bridge synthetic getDefaultInstanceForType()Lcom/google/protobuf/MessageLite;
    .locals 0

    .line 3726
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;->getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;

    move-result-object p0

    return-object p0
.end method

.method public getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;
    .locals 0

    .line 3740
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;->defaultInstance:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;

    return-object p0
.end method

.method public getSerializedSize()I
    .locals 3

    .line 3817
    iget v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;->memoizedSerializedSize:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    return v0

    .line 3821
    :cond_0
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;->hasContentType()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 3823
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;->getContentType()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;->getNumber()I

    move-result v0

    const/4 v1, 0x1

    invoke-static {v1, v0}, Lcom/google/protobuf/CodedOutputStream;->computeEnumSize(II)I

    move-result v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 3825
    :goto_0
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;->hasClosedBy()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 3827
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;->getClosedBy()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;->getNumber()I

    move-result v1

    const/4 v2, 0x2

    invoke-static {v2, v1}, Lcom/google/protobuf/CodedOutputStream;->computeEnumSize(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 3829
    :cond_2
    iput v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;->memoizedSerializedSize:I

    return v0
.end method

.method public hasClosedBy()Z
    .locals 0

    .line 3793
    iget-boolean p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;->hasClosedBy:Z

    return p0
.end method

.method public hasContentType()Z
    .locals 0

    .line 3786
    iget-boolean p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;->hasContentType:Z

    return p0
.end method

.method public final isInitialized()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public bridge synthetic newBuilderForType()Lcom/google/protobuf/MessageLite$Builder;
    .locals 0

    .line 3726
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;->newBuilderForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;

    move-result-object p0

    return-object p0
.end method

.method public newBuilderForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;
    .locals 0

    .line 3901
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic toBuilder()Lcom/google/protobuf/MessageLite$Builder;
    .locals 0

    .line 3726
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;->toBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;

    move-result-object p0

    return-object p0
.end method

.method public toBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;
    .locals 0

    .line 3905
    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;->newBuilder(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$Builder;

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

    .line 3806
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;->getSerializedSize()I

    .line 3807
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;->hasContentType()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3808
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;->getContentType()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;->getNumber()I

    move-result v0

    const/4 v1, 0x1

    invoke-virtual {p1, v1, v0}, Lcom/google/protobuf/CodedOutputStream;->writeEnum(II)V

    .line 3810
    :cond_0
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;->hasClosedBy()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 3811
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;->getClosedBy()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;->getNumber()I

    move-result p0

    const/4 v0, 0x2

    invoke-virtual {p1, v0, p0}, Lcom/google/protobuf/CodedOutputStream;->writeEnum(II)V

    :cond_1
    return-void
.end method
