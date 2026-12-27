.class public final Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;
.super Lcom/google/protobuf/GeneratedMessageLite;
.source "CinemaProArchive.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "CinemaArchiveFilmCreated"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;,
        Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;
    }
.end annotation


# static fields
.field public static final EVENT_TYPE_FIELD_NUMBER:I = 0x2

.field public static final NUMBER_OF_CONTENTS_FIELD_NUMBER:I = 0x1

.field private static final defaultInstance:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;


# instance fields
.field private eventType_:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;

.field private hasEventType:Z

.field private hasNumberOfContents:Z

.field private memoizedSerializedSize:I

.field private numberOfContents_:I


# direct methods
.method static bridge synthetic -$$Nest$fputeventType_(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;)V
    .locals 0

    iput-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;->eventType_:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhasEventType(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;->hasEventType:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhasNumberOfContents(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;->hasNumberOfContents:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputnumberOfContents_(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;I)V
    .locals 0

    iput p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;->numberOfContents_:I

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 1399
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;-><init>(Z)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;->defaultInstance:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;

    .line 1400
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive;->internalForceInit()V

    .line 1401
    invoke-direct {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;->initFields()V

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 1066
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    const/4 v0, 0x0

    .line 1128
    iput v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;->numberOfContents_:I

    const/4 v0, -0x1

    .line 1157
    iput v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;->memoizedSerializedSize:I

    .line 1067
    invoke-direct {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;->initFields()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;-><init>()V

    return-void
.end method

.method private constructor <init>(Z)V
    .locals 0

    .line 1069
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    const/4 p1, 0x0

    .line 1128
    iput p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;->numberOfContents_:I

    const/4 p1, -0x1

    .line 1157
    iput p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;->memoizedSerializedSize:I

    return-void
.end method

.method public static getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;
    .locals 1

    .line 1073
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;->defaultInstance:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;

    return-object v0
.end method

.method private initFields()V
    .locals 1

    .line 1140
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;->START:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;

    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;->eventType_:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;

    return-void
.end method

.method public static newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;
    .locals 1

    .line 1242
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;->-$$Nest$smcreate()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;

    move-result-object v0

    return-object v0
.end method

.method public static newBuilder(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;
    .locals 1

    .line 1245
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;->mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;

    move-result-object p0

    return-object p0
.end method

.method public static parseDelimitedFrom(Ljava/io/InputStream;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1211
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;

    move-result-object v0

    .line 1212
    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;->mergeDelimitedFrom(Ljava/io/InputStream;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 1213
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static parseDelimitedFrom(Ljava/io/InputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1222
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;

    move-result-object v0

    .line 1223
    invoke-virtual {v0, p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;->mergeDelimitedFrom(Ljava/io/InputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 1224
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static parseFrom(Lcom/google/protobuf/ByteString;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 1178
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;->mergeFrom(Lcom/google/protobuf/ByteString;)Lcom/google/protobuf/AbstractMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;

    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;

    move-result-object p0

    return-object p0
.end method

.method public static parseFrom(Lcom/google/protobuf/ByteString;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 1184
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;->mergeFrom(Lcom/google/protobuf/ByteString;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/google/protobuf/AbstractMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;

    .line 1185
    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;

    move-result-object p0

    return-object p0
.end method

.method public static parseFrom(Lcom/google/protobuf/CodedInputStream;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1232
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;->mergeFrom(Lcom/google/protobuf/CodedInputStream;)Lcom/google/protobuf/AbstractMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;

    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;

    move-result-object p0

    return-object p0
.end method

.method public static parseFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1238
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;->mergeFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;

    move-result-object p0

    .line 1239
    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;

    move-result-object p0

    return-object p0
.end method

.method public static parseFrom(Ljava/io/InputStream;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1200
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;->mergeFrom(Ljava/io/InputStream;)Lcom/google/protobuf/AbstractMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;

    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;

    move-result-object p0

    return-object p0
.end method

.method public static parseFrom(Ljava/io/InputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1206
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;->mergeFrom(Ljava/io/InputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/google/protobuf/AbstractMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;

    .line 1207
    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;

    move-result-object p0

    return-object p0
.end method

.method public static parseFrom([B)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 1189
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;->mergeFrom([B)Lcom/google/protobuf/AbstractMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;

    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;

    move-result-object p0

    return-object p0
.end method

.method public static parseFrom([BLcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 1195
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;->mergeFrom([BLcom/google/protobuf/ExtensionRegistryLite;)Lcom/google/protobuf/AbstractMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;

    .line 1196
    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public bridge synthetic getDefaultInstanceForType()Lcom/google/protobuf/MessageLite;
    .locals 0

    .line 1063
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;->getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;

    move-result-object p0

    return-object p0
.end method

.method public getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;
    .locals 0

    .line 1077
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;->defaultInstance:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;

    return-object p0
.end method

.method public getEventType()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;
    .locals 0

    .line 1137
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;->eventType_:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;

    return-object p0
.end method

.method public getNumberOfContents()I
    .locals 0

    .line 1130
    iget p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;->numberOfContents_:I

    return p0
.end method

.method public getSerializedSize()I
    .locals 3

    .line 1159
    iget v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;->memoizedSerializedSize:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    return v0

    .line 1163
    :cond_0
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;->hasNumberOfContents()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    .line 1165
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;->getNumberOfContents()I

    move-result v1

    invoke-static {v0, v1}, Lcom/google/protobuf/CodedOutputStream;->computeInt32Size(II)I

    move-result v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 1167
    :goto_0
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;->hasEventType()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1169
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;->getEventType()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;->getNumber()I

    move-result v1

    const/4 v2, 0x2

    invoke-static {v2, v1}, Lcom/google/protobuf/CodedOutputStream;->computeEnumSize(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 1171
    :cond_2
    iput v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;->memoizedSerializedSize:I

    return v0
.end method

.method public hasEventType()Z
    .locals 0

    .line 1136
    iget-boolean p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;->hasEventType:Z

    return p0
.end method

.method public hasNumberOfContents()Z
    .locals 0

    .line 1129
    iget-boolean p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;->hasNumberOfContents:Z

    return p0
.end method

.method public final isInitialized()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public bridge synthetic newBuilderForType()Lcom/google/protobuf/MessageLite$Builder;
    .locals 0

    .line 1063
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;->newBuilderForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;

    move-result-object p0

    return-object p0
.end method

.method public newBuilderForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;
    .locals 0

    .line 1243
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic toBuilder()Lcom/google/protobuf/MessageLite$Builder;
    .locals 0

    .line 1063
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;->toBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;

    move-result-object p0

    return-object p0
.end method

.method public toBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;
    .locals 0

    .line 1247
    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;->newBuilder(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$Builder;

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

    .line 1148
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;->getSerializedSize()I

    .line 1149
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;->hasNumberOfContents()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 1150
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;->getNumberOfContents()I

    move-result v1

    invoke-virtual {p1, v0, v1}, Lcom/google/protobuf/CodedOutputStream;->writeInt32(II)V

    .line 1152
    :cond_0
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;->hasEventType()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1153
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;->getEventType()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;->getNumber()I

    move-result p0

    const/4 v0, 0x2

    invoke-virtual {p1, v0, p0}, Lcom/google/protobuf/CodedOutputStream;->writeEnum(II)V

    :cond_1
    return-void
.end method
