.class public final Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;
.super Lcom/google/protobuf/GeneratedMessageLite$Builder;
.source "CinemaPro.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/protobuf/GeneratedMessageLite$Builder<",
        "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;",
        "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;",
        ">;"
    }
.end annotation


# instance fields
.field private result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;


# direct methods
.method static bridge synthetic -$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;
    .locals 0

    invoke-direct {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->buildParsed()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smcreate()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;
    .locals 1

    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->create()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;

    move-result-object v0

    return-object v0
.end method

.method private constructor <init>()V
    .locals 0

    .line 8341
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;-><init>()V

    return-void
.end method

.method private buildParsed()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 8382
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 8386
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;

    move-result-object p0

    return-object p0

    .line 8383
    :cond_0
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;

    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->newUninitializedMessageException(Lcom/google/protobuf/MessageLite;)Lcom/google/protobuf/UninitializedMessageException;

    move-result-object p0

    .line 8384
    invoke-virtual {p0}, Lcom/google/protobuf/UninitializedMessageException;->asInvalidProtocolBufferException()Lcom/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method private static create()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;
    .locals 3

    .line 8344
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;

    invoke-direct {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;-><init>()V

    .line 8345
    new-instance v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;-><init>(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset-IA;)V

    iput-object v1, v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;

    return-object v0
.end method


# virtual methods
.method public bridge synthetic build()Lcom/google/protobuf/MessageLite;
    .locals 0

    .line 8335
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;

    move-result-object p0

    return-object p0
.end method

.method public build()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;
    .locals 1

    .line 8374
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 8375
    :cond_0
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;

    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->newUninitializedMessageException(Lcom/google/protobuf/MessageLite;)Lcom/google/protobuf/UninitializedMessageException;

    move-result-object p0

    throw p0

    .line 8377
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic buildPartial()Lcom/google/protobuf/MessageLite;
    .locals 0

    .line 8335
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;

    move-result-object p0

    return-object p0
.end method

.method public buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;
    .locals 2

    .line 8390
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 8395
    iput-object v1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;

    return-object v0

    .line 8391
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "build() has already been called on this Builder."

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public bridge synthetic clear()Lcom/google/protobuf/MessageLite$Builder;
    .locals 0

    .line 8335
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->clear()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;

    move-result-object p0

    return-object p0
.end method

.method public clear()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;
    .locals 2

    .line 8354
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;

    if-eqz v0, :cond_0

    .line 8358
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;-><init>(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset-IA;)V

    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;

    return-object p0

    .line 8355
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Cannot call clear() after build()."

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public clearLaunchedBy()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;
    .locals 2

    .line 8458
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->-$$Nest$fputhasLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;Z)V

    .line 8459
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;->HOME:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->-$$Nest$fputlaunchedBy_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)V

    return-object p0
.end method

.method public clearMode()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;
    .locals 2

    .line 8479
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->-$$Nest$fputhasMode(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;Z)V

    .line 8480
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;

    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->getMode()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->-$$Nest$fputmode_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;Ljava/lang/String;)V

    return-object p0
.end method

.method public bridge synthetic clone()Lcom/google/protobuf/AbstractMessageLite$Builder;
    .locals 0

    .line 8335
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic clone()Lcom/google/protobuf/GeneratedMessageLite$Builder;
    .locals 0

    .line 8335
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic clone()Lcom/google/protobuf/MessageLite$Builder;
    .locals 0

    .line 8335
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;

    move-result-object p0

    return-object p0
.end method

.method public clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;
    .locals 1

    .line 8363
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->create()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;

    move-result-object v0

    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;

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

    .line 8335
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getDefaultInstanceForType()Lcom/google/protobuf/GeneratedMessageLite;
    .locals 0

    .line 8335
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getDefaultInstanceForType()Lcom/google/protobuf/MessageLite;
    .locals 0

    .line 8335
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;

    move-result-object p0

    return-object p0
.end method

.method public getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;
    .locals 0

    .line 8367
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;

    move-result-object p0

    return-object p0
.end method

.method public getLaunchedBy()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;
    .locals 0

    .line 8447
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->getLaunchedBy()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    move-result-object p0

    return-object p0
.end method

.method public getMode()Ljava/lang/String;
    .locals 0

    .line 8468
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->getMode()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public hasLaunchedBy()Z
    .locals 0

    .line 8444
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->hasLaunchedBy()Z

    move-result p0

    return p0
.end method

.method public hasMode()Z
    .locals 0

    .line 8465
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->hasMode()Z

    move-result p0

    return p0
.end method

.method protected bridge synthetic internalGetResult()Lcom/google/protobuf/GeneratedMessageLite;
    .locals 0

    .line 8335
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->internalGetResult()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;

    move-result-object p0

    return-object p0
.end method

.method protected internalGetResult()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;
    .locals 0

    .line 8350
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;

    return-object p0
.end method

.method public isInitialized()Z
    .locals 0

    .line 8371
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->isInitialized()Z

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

    .line 8335
    invoke-virtual {p0, p1, p2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->mergeFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic mergeFrom(Lcom/google/protobuf/GeneratedMessageLite;)Lcom/google/protobuf/GeneratedMessageLite$Builder;
    .locals 0

    .line 8335
    check-cast p1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;

    invoke-virtual {p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;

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

    .line 8335
    invoke-virtual {p0, p1, p2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->mergeFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;

    move-result-object p0

    return-object p0
.end method

.method public mergeFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 8415
    :cond_0
    :goto_0
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readTag()I

    move-result v0

    if-eqz v0, :cond_3

    const/16 v1, 0x8

    if-eq v0, v1, :cond_2

    const/16 v1, 0x12

    if-eq v0, v1, :cond_1

    .line 8420
    invoke-virtual {p0, p1, p2, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->parseUnknownField(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;I)Z

    move-result v0

    if-nez v0, :cond_0

    return-object p0

    .line 8434
    :cond_1
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->setMode(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;

    goto :goto_0

    .line 8426
    :cond_2
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readEnum()I

    move-result v0

    .line 8427
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;->valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 8429
    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->setLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;

    goto :goto_0

    :cond_3
    return-object p0
.end method

.method public mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;
    .locals 1

    .line 8400
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;

    move-result-object v0

    if-ne p1, v0, :cond_0

    return-object p0

    .line 8401
    :cond_0
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->hasLaunchedBy()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 8402
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->getLaunchedBy()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->setLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;

    .line 8404
    :cond_1
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->hasMode()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 8405
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->getMode()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->setMode(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;

    :cond_2
    return-object p0
.end method

.method public setLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;
    .locals 2

    .line 8451
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8453
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->-$$Nest$fputhasLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;Z)V

    .line 8454
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->-$$Nest$fputlaunchedBy_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)V

    return-object p0
.end method

.method public setMode(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;
    .locals 2

    .line 8472
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8474
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->-$$Nest$fputhasMode(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;Z)V

    .line 8475
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->-$$Nest$fputmode_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;Ljava/lang/String;)V

    return-object p0
.end method
