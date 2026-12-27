.class public final Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;
.super Lcom/google/protobuf/GeneratedMessageLite$Builder;
.source "CinemaProArchive.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/protobuf/GeneratedMessageLite$Builder<",
        "Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited;",
        "Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;",
        ">;"
    }
.end annotation


# instance fields
.field private result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited;


# direct methods
.method static bridge synthetic -$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited;
    .locals 0

    invoke-direct {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;->buildParsed()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smcreate()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;
    .locals 1

    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;->create()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;

    move-result-object v0

    return-object v0
.end method

.method private constructor <init>()V
    .locals 0

    .line 3606
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;-><init>()V

    return-void
.end method

.method private buildParsed()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 3647
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3651
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;->buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited;

    move-result-object p0

    return-object p0

    .line 3648
    :cond_0
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited;

    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;->newUninitializedMessageException(Lcom/google/protobuf/MessageLite;)Lcom/google/protobuf/UninitializedMessageException;

    move-result-object p0

    .line 3649
    invoke-virtual {p0}, Lcom/google/protobuf/UninitializedMessageException;->asInvalidProtocolBufferException()Lcom/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method private static create()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;
    .locals 3

    .line 3609
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;

    invoke-direct {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;-><init>()V

    .line 3610
    new-instance v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited;-><init>(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited-IA;)V

    iput-object v1, v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited;

    return-object v0
.end method


# virtual methods
.method public bridge synthetic build()Lcom/google/protobuf/MessageLite;
    .locals 0

    .line 3600
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited;

    move-result-object p0

    return-object p0
.end method

.method public build()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited;
    .locals 1

    .line 3639
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 3640
    :cond_0
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited;

    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;->newUninitializedMessageException(Lcom/google/protobuf/MessageLite;)Lcom/google/protobuf/UninitializedMessageException;

    move-result-object p0

    throw p0

    .line 3642
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;->buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic buildPartial()Lcom/google/protobuf/MessageLite;
    .locals 0

    .line 3600
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;->buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited;

    move-result-object p0

    return-object p0
.end method

.method public buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited;
    .locals 2

    .line 3655
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 3660
    iput-object v1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited;

    return-object v0

    .line 3656
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "build() has already been called on this Builder."

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public bridge synthetic clear()Lcom/google/protobuf/MessageLite$Builder;
    .locals 0

    .line 3600
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;->clear()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;

    move-result-object p0

    return-object p0
.end method

.method public clear()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;
    .locals 2

    .line 3619
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited;

    if-eqz v0, :cond_0

    .line 3623
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited;-><init>(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited-IA;)V

    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited;

    return-object p0

    .line 3620
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Cannot call clear() after build()."

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public clearIsEditCompleted()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;
    .locals 2

    .line 3709
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited;->-$$Nest$fputhasIsEditCompleted(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited;Z)V

    .line 3710
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited;->-$$Nest$fputisEditCompleted_(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited;Z)V

    return-object p0
.end method

.method public bridge synthetic clone()Lcom/google/protobuf/AbstractMessageLite$Builder;
    .locals 0

    .line 3600
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic clone()Lcom/google/protobuf/GeneratedMessageLite$Builder;
    .locals 0

    .line 3600
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic clone()Lcom/google/protobuf/MessageLite$Builder;
    .locals 0

    .line 3600
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;

    move-result-object p0

    return-object p0
.end method

.method public clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;
    .locals 1

    .line 3628
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;->create()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;

    move-result-object v0

    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited;

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;->mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;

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

    .line 3600
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getDefaultInstanceForType()Lcom/google/protobuf/GeneratedMessageLite;
    .locals 0

    .line 3600
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;->getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getDefaultInstanceForType()Lcom/google/protobuf/MessageLite;
    .locals 0

    .line 3600
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;->getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited;

    move-result-object p0

    return-object p0
.end method

.method public getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited;
    .locals 0

    .line 3632
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited;

    move-result-object p0

    return-object p0
.end method

.method public getIsEditCompleted()Z
    .locals 0

    .line 3701
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited;->getIsEditCompleted()Z

    move-result p0

    return p0
.end method

.method public hasIsEditCompleted()Z
    .locals 0

    .line 3698
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited;->hasIsEditCompleted()Z

    move-result p0

    return p0
.end method

.method protected bridge synthetic internalGetResult()Lcom/google/protobuf/GeneratedMessageLite;
    .locals 0

    .line 3600
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;->internalGetResult()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited;

    move-result-object p0

    return-object p0
.end method

.method protected internalGetResult()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited;
    .locals 0

    .line 3615
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited;

    return-object p0
.end method

.method public isInitialized()Z
    .locals 0

    .line 3636
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited;->isInitialized()Z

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

    .line 3600
    invoke-virtual {p0, p1, p2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;->mergeFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic mergeFrom(Lcom/google/protobuf/GeneratedMessageLite;)Lcom/google/protobuf/GeneratedMessageLite$Builder;
    .locals 0

    .line 3600
    check-cast p1, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited;

    invoke-virtual {p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;->mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;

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

    .line 3600
    invoke-virtual {p0, p1, p2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;->mergeFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;

    move-result-object p0

    return-object p0
.end method

.method public mergeFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3677
    :cond_0
    :goto_0
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readTag()I

    move-result v0

    if-eqz v0, :cond_2

    const/16 v1, 0x8

    if-eq v0, v1, :cond_1

    .line 3682
    invoke-virtual {p0, p1, p2, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;->parseUnknownField(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;I)Z

    move-result v0

    if-nez v0, :cond_0

    return-object p0

    .line 3688
    :cond_1
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readBool()Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;->setIsEditCompleted(Z)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;

    goto :goto_0

    :cond_2
    return-object p0
.end method

.method public mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;
    .locals 1

    .line 3665
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited;

    move-result-object v0

    if-ne p1, v0, :cond_0

    return-object p0

    .line 3666
    :cond_0
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited;->hasIsEditCompleted()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 3667
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited;->getIsEditCompleted()Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;->setIsEditCompleted(Z)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;

    :cond_1
    return-object p0
.end method

.method public setIsEditCompleted(Z)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;
    .locals 2

    .line 3704
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited;->-$$Nest$fputhasIsEditCompleted(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited;Z)V

    .line 3705
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited;->-$$Nest$fputisEditCompleted_(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveProjectTitleEdited;Z)V

    return-object p0
.end method
