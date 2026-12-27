.class public final Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;
.super Lcom/google/protobuf/GeneratedMessageLite$Builder;
.source "CinemaProArchive.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/protobuf/GeneratedMessageLite$Builder<",
        "Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;",
        "Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;",
        ">;"
    }
.end annotation


# instance fields
.field private result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;


# direct methods
.method static bridge synthetic -$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;
    .locals 0

    invoke-direct {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->buildParsed()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smcreate()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;
    .locals 1

    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->create()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;

    move-result-object v0

    return-object v0
.end method

.method private constructor <init>()V
    .locals 0

    .line 1915
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;-><init>()V

    return-void
.end method

.method private buildParsed()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 1956
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1960
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;

    move-result-object p0

    return-object p0

    .line 1957
    :cond_0
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;

    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->newUninitializedMessageException(Lcom/google/protobuf/MessageLite;)Lcom/google/protobuf/UninitializedMessageException;

    move-result-object p0

    .line 1958
    invoke-virtual {p0}, Lcom/google/protobuf/UninitializedMessageException;->asInvalidProtocolBufferException()Lcom/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method private static create()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;
    .locals 3

    .line 1918
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;

    invoke-direct {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;-><init>()V

    .line 1919
    new-instance v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;-><init>(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted-IA;)V

    iput-object v1, v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;

    return-object v0
.end method


# virtual methods
.method public bridge synthetic build()Lcom/google/protobuf/MessageLite;
    .locals 0

    .line 1909
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;

    move-result-object p0

    return-object p0
.end method

.method public build()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;
    .locals 1

    .line 1948
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1949
    :cond_0
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;

    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->newUninitializedMessageException(Lcom/google/protobuf/MessageLite;)Lcom/google/protobuf/UninitializedMessageException;

    move-result-object p0

    throw p0

    .line 1951
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic buildPartial()Lcom/google/protobuf/MessageLite;
    .locals 0

    .line 1909
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;

    move-result-object p0

    return-object p0
.end method

.method public buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;
    .locals 2

    .line 1964
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 1969
    iput-object v1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;

    return-object v0

    .line 1965
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "build() has already been called on this Builder."

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public bridge synthetic clear()Lcom/google/protobuf/MessageLite$Builder;
    .locals 0

    .line 1909
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->clear()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;

    move-result-object p0

    return-object p0
.end method

.method public clear()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;
    .locals 2

    .line 1928
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;

    if-eqz v0, :cond_0

    .line 1932
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;-><init>(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted-IA;)V

    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;

    return-object p0

    .line 1929
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Cannot call clear() after build()."

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public clearContentType()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;
    .locals 2

    .line 2082
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;->-$$Nest$fputhasContentType(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;Z)V

    .line 2083
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;->CLIP:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;->-$$Nest$fputcontentType_(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;)V

    return-object p0
.end method

.method public clearNumberOfContents()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;
    .locals 2

    .line 2061
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;->-$$Nest$fputhasNumberOfContents(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;Z)V

    .line 2062
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;->-$$Nest$fputnumberOfContents_(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;I)V

    return-object p0
.end method

.method public clearScreen()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;
    .locals 2

    .line 2043
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;->-$$Nest$fputhasScreen(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;Z)V

    .line 2044
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;->CAMERA:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;->-$$Nest$fputscreen_(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;)V

    return-object p0
.end method

.method public bridge synthetic clone()Lcom/google/protobuf/AbstractMessageLite$Builder;
    .locals 0

    .line 1909
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic clone()Lcom/google/protobuf/GeneratedMessageLite$Builder;
    .locals 0

    .line 1909
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic clone()Lcom/google/protobuf/MessageLite$Builder;
    .locals 0

    .line 1909
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;

    move-result-object p0

    return-object p0
.end method

.method public clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;
    .locals 1

    .line 1937
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->create()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;

    move-result-object v0

    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 1909
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;

    move-result-object p0

    return-object p0
.end method

.method public getContentType()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;
    .locals 0

    .line 2071
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;->getContentType()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getDefaultInstanceForType()Lcom/google/protobuf/GeneratedMessageLite;
    .locals 0

    .line 1909
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getDefaultInstanceForType()Lcom/google/protobuf/MessageLite;
    .locals 0

    .line 1909
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;

    move-result-object p0

    return-object p0
.end method

.method public getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;
    .locals 0

    .line 1941
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;

    move-result-object p0

    return-object p0
.end method

.method public getNumberOfContents()I
    .locals 0

    .line 2053
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;->getNumberOfContents()I

    move-result p0

    return p0
.end method

.method public getScreen()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;
    .locals 0

    .line 2032
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;->getScreen()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;

    move-result-object p0

    return-object p0
.end method

.method public hasContentType()Z
    .locals 0

    .line 2068
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;->hasContentType()Z

    move-result p0

    return p0
.end method

.method public hasNumberOfContents()Z
    .locals 0

    .line 2050
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;->hasNumberOfContents()Z

    move-result p0

    return p0
.end method

.method public hasScreen()Z
    .locals 0

    .line 2029
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;->hasScreen()Z

    move-result p0

    return p0
.end method

.method protected bridge synthetic internalGetResult()Lcom/google/protobuf/GeneratedMessageLite;
    .locals 0

    .line 1909
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->internalGetResult()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;

    move-result-object p0

    return-object p0
.end method

.method protected internalGetResult()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;
    .locals 0

    .line 1924
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;

    return-object p0
.end method

.method public isInitialized()Z
    .locals 0

    .line 1945
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;->isInitialized()Z

    move-result p0

    return p0
.end method

.method public bridge synthetic mergeFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/google/protobuf/AbstractMessageLite$Builder;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1909
    invoke-virtual {p0, p1, p2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->mergeFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic mergeFrom(Lcom/google/protobuf/GeneratedMessageLite;)Lcom/google/protobuf/GeneratedMessageLite$Builder;
    .locals 0

    .line 1909
    check-cast p1, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;

    invoke-virtual {p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic mergeFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/google/protobuf/MessageLite$Builder;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1909
    invoke-virtual {p0, p1, p2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->mergeFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;

    move-result-object p0

    return-object p0
.end method

.method public mergeFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1992
    :cond_0
    :goto_0
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readTag()I

    move-result v0

    if-eqz v0, :cond_4

    const/16 v1, 0x8

    if-eq v0, v1, :cond_3

    const/16 v1, 0x10

    if-eq v0, v1, :cond_2

    const/16 v1, 0x18

    if-eq v0, v1, :cond_1

    .line 1997
    invoke-virtual {p0, p1, p2, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->parseUnknownField(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;I)Z

    move-result v0

    if-nez v0, :cond_0

    return-object p0

    .line 2015
    :cond_1
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readEnum()I

    move-result v0

    .line 2016
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;->valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2018
    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->setContentType(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;

    goto :goto_0

    .line 2011
    :cond_2
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readInt32()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->setNumberOfContents(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;

    goto :goto_0

    .line 2003
    :cond_3
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readEnum()I

    move-result v0

    .line 2004
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;->valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2006
    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->setScreen(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;

    goto :goto_0

    :cond_4
    return-object p0
.end method

.method public mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;
    .locals 1

    .line 1974
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;

    move-result-object v0

    if-ne p1, v0, :cond_0

    return-object p0

    .line 1975
    :cond_0
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;->hasScreen()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1976
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;->getScreen()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->setScreen(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;

    .line 1978
    :cond_1
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;->hasNumberOfContents()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1979
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;->getNumberOfContents()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->setNumberOfContents(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;

    .line 1981
    :cond_2
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;->hasContentType()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1982
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;->getContentType()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->setContentType(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;

    :cond_3
    return-object p0
.end method

.method public setContentType(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;
    .locals 2

    .line 2075
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2077
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;->-$$Nest$fputhasContentType(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;Z)V

    .line 2078
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;->-$$Nest$fputcontentType_(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;)V

    return-object p0
.end method

.method public setNumberOfContents(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;
    .locals 2

    .line 2056
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;->-$$Nest$fputhasNumberOfContents(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;Z)V

    .line 2057
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;->-$$Nest$fputnumberOfContents_(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;I)V

    return-object p0
.end method

.method public setScreen(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;
    .locals 2

    .line 2036
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2038
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;->-$$Nest$fputhasScreen(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;Z)V

    .line 2039
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;->-$$Nest$fputscreen_(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsDeleted;Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;)V

    return-object p0
.end method
