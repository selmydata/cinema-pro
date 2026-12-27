.class public final Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;
.super Lcom/google/protobuf/GeneratedMessageLite$Builder;
.source "CinemaProArchive.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/protobuf/GeneratedMessageLite$Builder<",
        "Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched;",
        "Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;",
        ">;"
    }
.end annotation


# instance fields
.field private result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched;


# direct methods
.method static bridge synthetic -$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched;
    .locals 0

    invoke-direct {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;->buildParsed()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smcreate()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;
    .locals 1

    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;->create()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;

    move-result-object v0

    return-object v0
.end method

.method private constructor <init>()V
    .locals 0

    .line 3055
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;-><init>()V

    return-void
.end method

.method private buildParsed()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 3096
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3100
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;->buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched;

    move-result-object p0

    return-object p0

    .line 3097
    :cond_0
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched;

    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;->newUninitializedMessageException(Lcom/google/protobuf/MessageLite;)Lcom/google/protobuf/UninitializedMessageException;

    move-result-object p0

    .line 3098
    invoke-virtual {p0}, Lcom/google/protobuf/UninitializedMessageException;->asInvalidProtocolBufferException()Lcom/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method private static create()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;
    .locals 3

    .line 3058
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;

    invoke-direct {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;-><init>()V

    .line 3059
    new-instance v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched;-><init>(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched-IA;)V

    iput-object v1, v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched;

    return-object v0
.end method


# virtual methods
.method public bridge synthetic build()Lcom/google/protobuf/MessageLite;
    .locals 0

    .line 3049
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched;

    move-result-object p0

    return-object p0
.end method

.method public build()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched;
    .locals 1

    .line 3088
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 3089
    :cond_0
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched;

    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;->newUninitializedMessageException(Lcom/google/protobuf/MessageLite;)Lcom/google/protobuf/UninitializedMessageException;

    move-result-object p0

    throw p0

    .line 3091
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;->buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic buildPartial()Lcom/google/protobuf/MessageLite;
    .locals 0

    .line 3049
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;->buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched;

    move-result-object p0

    return-object p0
.end method

.method public buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched;
    .locals 2

    .line 3104
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 3109
    iput-object v1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched;

    return-object v0

    .line 3105
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "build() has already been called on this Builder."

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public bridge synthetic clear()Lcom/google/protobuf/MessageLite$Builder;
    .locals 0

    .line 3049
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;->clear()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;

    move-result-object p0

    return-object p0
.end method

.method public clear()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;
    .locals 2

    .line 3068
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched;

    if-eqz v0, :cond_0

    .line 3072
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched;-><init>(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched-IA;)V

    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched;

    return-object p0

    .line 3069
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Cannot call clear() after build()."

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public clearIsFirstTrim()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;
    .locals 2

    .line 3158
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched;->-$$Nest$fputhasIsFirstTrim(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched;Z)V

    .line 3159
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched;->-$$Nest$fputisFirstTrim_(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched;Z)V

    return-object p0
.end method

.method public bridge synthetic clone()Lcom/google/protobuf/AbstractMessageLite$Builder;
    .locals 0

    .line 3049
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic clone()Lcom/google/protobuf/GeneratedMessageLite$Builder;
    .locals 0

    .line 3049
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic clone()Lcom/google/protobuf/MessageLite$Builder;
    .locals 0

    .line 3049
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;

    move-result-object p0

    return-object p0
.end method

.method public clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;
    .locals 1

    .line 3077
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;->create()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;

    move-result-object v0

    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched;

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;->mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;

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

    .line 3049
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getDefaultInstanceForType()Lcom/google/protobuf/GeneratedMessageLite;
    .locals 0

    .line 3049
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;->getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getDefaultInstanceForType()Lcom/google/protobuf/MessageLite;
    .locals 0

    .line 3049
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;->getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched;

    move-result-object p0

    return-object p0
.end method

.method public getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched;
    .locals 0

    .line 3081
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched;

    move-result-object p0

    return-object p0
.end method

.method public getIsFirstTrim()Z
    .locals 0

    .line 3150
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched;->getIsFirstTrim()Z

    move-result p0

    return p0
.end method

.method public hasIsFirstTrim()Z
    .locals 0

    .line 3147
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched;->hasIsFirstTrim()Z

    move-result p0

    return p0
.end method

.method protected bridge synthetic internalGetResult()Lcom/google/protobuf/GeneratedMessageLite;
    .locals 0

    .line 3049
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;->internalGetResult()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched;

    move-result-object p0

    return-object p0
.end method

.method protected internalGetResult()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched;
    .locals 0

    .line 3064
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched;

    return-object p0
.end method

.method public isInitialized()Z
    .locals 0

    .line 3085
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched;->isInitialized()Z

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

    .line 3049
    invoke-virtual {p0, p1, p2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;->mergeFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic mergeFrom(Lcom/google/protobuf/GeneratedMessageLite;)Lcom/google/protobuf/GeneratedMessageLite$Builder;
    .locals 0

    .line 3049
    check-cast p1, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched;

    invoke-virtual {p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;->mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;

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

    .line 3049
    invoke-virtual {p0, p1, p2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;->mergeFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;

    move-result-object p0

    return-object p0
.end method

.method public mergeFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3126
    :cond_0
    :goto_0
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readTag()I

    move-result v0

    if-eqz v0, :cond_2

    const/16 v1, 0x8

    if-eq v0, v1, :cond_1

    .line 3131
    invoke-virtual {p0, p1, p2, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;->parseUnknownField(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;I)Z

    move-result v0

    if-nez v0, :cond_0

    return-object p0

    .line 3137
    :cond_1
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readBool()Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;->setIsFirstTrim(Z)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;

    goto :goto_0

    :cond_2
    return-object p0
.end method

.method public mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;
    .locals 1

    .line 3114
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched;

    move-result-object v0

    if-ne p1, v0, :cond_0

    return-object p0

    .line 3115
    :cond_0
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched;->hasIsFirstTrim()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 3116
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched;->getIsFirstTrim()Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;->setIsFirstTrim(Z)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;

    :cond_1
    return-object p0
.end method

.method public setIsFirstTrim(Z)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;
    .locals 2

    .line 3153
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched;->-$$Nest$fputhasIsFirstTrim(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched;Z)V

    .line 3154
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched;->-$$Nest$fputisFirstTrim_(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveEditorLaunched;Z)V

    return-object p0
.end method
