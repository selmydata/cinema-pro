.class public final Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;
.super Lcom/google/protobuf/GeneratedMessageLite$Builder;
.source "CinemaPro.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/protobuf/GeneratedMessageLite$Builder<",
        "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;",
        "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;",
        ">;"
    }
.end annotation


# instance fields
.field private result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;


# direct methods
.method static bridge synthetic -$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;
    .locals 0

    invoke-direct {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->buildParsed()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smcreate()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;
    .locals 1

    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->create()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;

    move-result-object v0

    return-object v0
.end method

.method private constructor <init>()V
    .locals 0

    .line 4343
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;-><init>()V

    return-void
.end method

.method private buildParsed()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 4384
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 4388
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;

    move-result-object p0

    return-object p0

    .line 4385
    :cond_0
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;

    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->newUninitializedMessageException(Lcom/google/protobuf/MessageLite;)Lcom/google/protobuf/UninitializedMessageException;

    move-result-object p0

    .line 4386
    invoke-virtual {p0}, Lcom/google/protobuf/UninitializedMessageException;->asInvalidProtocolBufferException()Lcom/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method private static create()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;
    .locals 3

    .line 4346
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;

    invoke-direct {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;-><init>()V

    .line 4347
    new-instance v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;-><init>(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated-IA;)V

    iput-object v1, v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;

    return-object v0
.end method


# virtual methods
.method public bridge synthetic build()Lcom/google/protobuf/MessageLite;
    .locals 0

    .line 4337
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;

    move-result-object p0

    return-object p0
.end method

.method public build()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;
    .locals 1

    .line 4376
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 4377
    :cond_0
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;

    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->newUninitializedMessageException(Lcom/google/protobuf/MessageLite;)Lcom/google/protobuf/UninitializedMessageException;

    move-result-object p0

    throw p0

    .line 4379
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic buildPartial()Lcom/google/protobuf/MessageLite;
    .locals 0

    .line 4337
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;

    move-result-object p0

    return-object p0
.end method

.method public buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;
    .locals 2

    .line 4392
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 4397
    iput-object v1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;

    return-object v0

    .line 4393
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "build() has already been called on this Builder."

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public bridge synthetic clear()Lcom/google/protobuf/MessageLite$Builder;
    .locals 0

    .line 4337
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->clear()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;

    move-result-object p0

    return-object p0
.end method

.method public clear()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;
    .locals 2

    .line 4356
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;

    if-eqz v0, :cond_0

    .line 4360
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;-><init>(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated-IA;)V

    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;

    return-object p0

    .line 4357
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Cannot call clear() after build()."

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public clearAction()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;
    .locals 2

    .line 4524
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;->-$$Nest$fputhasAction(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;Z)V

    .line 4525
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;->CREATE:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;->-$$Nest$fputaction_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;)V

    return-object p0
.end method

.method public clearDestinationToSave()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;
    .locals 2

    .line 4545
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;->-$$Nest$fputhasDestinationToSave(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;Z)V

    .line 4546
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$DestinationToSave;->EMMC:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$DestinationToSave;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;->-$$Nest$fputdestinationToSave_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$DestinationToSave;)V

    return-object p0
.end method

.method public clearLaunchedBy()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;
    .locals 2

    .line 4482
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;->-$$Nest$fputhasLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;Z)V

    .line 4483
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;->HOME:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;->-$$Nest$fputlaunchedBy_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)V

    return-object p0
.end method

.method public clearMode()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;
    .locals 2

    .line 4503
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;->-$$Nest$fputhasMode(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;Z)V

    .line 4504
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;

    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;->getMode()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;->-$$Nest$fputmode_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;Ljava/lang/String;)V

    return-object p0
.end method

.method public bridge synthetic clone()Lcom/google/protobuf/AbstractMessageLite$Builder;
    .locals 0

    .line 4337
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic clone()Lcom/google/protobuf/GeneratedMessageLite$Builder;
    .locals 0

    .line 4337
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic clone()Lcom/google/protobuf/MessageLite$Builder;
    .locals 0

    .line 4337
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;

    move-result-object p0

    return-object p0
.end method

.method public clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;
    .locals 1

    .line 4365
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->create()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;

    move-result-object v0

    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;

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

    .line 4337
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;

    move-result-object p0

    return-object p0
.end method

.method public getAction()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;
    .locals 0

    .line 4513
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;->getAction()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getDefaultInstanceForType()Lcom/google/protobuf/GeneratedMessageLite;
    .locals 0

    .line 4337
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getDefaultInstanceForType()Lcom/google/protobuf/MessageLite;
    .locals 0

    .line 4337
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;

    move-result-object p0

    return-object p0
.end method

.method public getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;
    .locals 0

    .line 4369
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;

    move-result-object p0

    return-object p0
.end method

.method public getDestinationToSave()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$DestinationToSave;
    .locals 0

    .line 4534
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;->getDestinationToSave()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$DestinationToSave;

    move-result-object p0

    return-object p0
.end method

.method public getLaunchedBy()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;
    .locals 0

    .line 4471
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;->getLaunchedBy()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    move-result-object p0

    return-object p0
.end method

.method public getMode()Ljava/lang/String;
    .locals 0

    .line 4492
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;->getMode()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public hasAction()Z
    .locals 0

    .line 4510
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;->hasAction()Z

    move-result p0

    return p0
.end method

.method public hasDestinationToSave()Z
    .locals 0

    .line 4531
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;->hasDestinationToSave()Z

    move-result p0

    return p0
.end method

.method public hasLaunchedBy()Z
    .locals 0

    .line 4468
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;->hasLaunchedBy()Z

    move-result p0

    return p0
.end method

.method public hasMode()Z
    .locals 0

    .line 4489
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;->hasMode()Z

    move-result p0

    return p0
.end method

.method protected bridge synthetic internalGetResult()Lcom/google/protobuf/GeneratedMessageLite;
    .locals 0

    .line 4337
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->internalGetResult()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;

    move-result-object p0

    return-object p0
.end method

.method protected internalGetResult()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;
    .locals 0

    .line 4352
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;

    return-object p0
.end method

.method public isInitialized()Z
    .locals 0

    .line 4373
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;->isInitialized()Z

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

    .line 4337
    invoke-virtual {p0, p1, p2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->mergeFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic mergeFrom(Lcom/google/protobuf/GeneratedMessageLite;)Lcom/google/protobuf/GeneratedMessageLite$Builder;
    .locals 0

    .line 4337
    check-cast p1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;

    invoke-virtual {p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;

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

    .line 4337
    invoke-virtual {p0, p1, p2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->mergeFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;

    move-result-object p0

    return-object p0
.end method

.method public mergeFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 4423
    :cond_0
    :goto_0
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readTag()I

    move-result v0

    if-eqz v0, :cond_5

    const/16 v1, 0x8

    if-eq v0, v1, :cond_4

    const/16 v1, 0x12

    if-eq v0, v1, :cond_3

    const/16 v1, 0x18

    if-eq v0, v1, :cond_2

    const/16 v1, 0x20

    if-eq v0, v1, :cond_1

    .line 4428
    invoke-virtual {p0, p1, p2, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->parseUnknownField(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;I)Z

    move-result v0

    if-nez v0, :cond_0

    return-object p0

    .line 4454
    :cond_1
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readEnum()I

    move-result v0

    .line 4455
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$DestinationToSave;->valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$DestinationToSave;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 4457
    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->setDestinationToSave(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$DestinationToSave;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;

    goto :goto_0

    .line 4446
    :cond_2
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readEnum()I

    move-result v0

    .line 4447
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;->valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 4449
    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->setAction(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;

    goto :goto_0

    .line 4442
    :cond_3
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->setMode(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;

    goto :goto_0

    .line 4434
    :cond_4
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readEnum()I

    move-result v0

    .line 4435
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;->valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 4437
    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->setLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;

    goto :goto_0

    :cond_5
    return-object p0
.end method

.method public mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;
    .locals 1

    .line 4402
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;

    move-result-object v0

    if-ne p1, v0, :cond_0

    return-object p0

    .line 4403
    :cond_0
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;->hasLaunchedBy()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 4404
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;->getLaunchedBy()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->setLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;

    .line 4406
    :cond_1
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;->hasMode()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 4407
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;->getMode()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->setMode(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;

    .line 4409
    :cond_2
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;->hasAction()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 4410
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;->getAction()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->setAction(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;

    .line 4412
    :cond_3
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;->hasDestinationToSave()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 4413
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;->getDestinationToSave()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$DestinationToSave;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->setDestinationToSave(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$DestinationToSave;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;

    :cond_4
    return-object p0
.end method

.method public setAction(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;
    .locals 2

    .line 4517
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4519
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;->-$$Nest$fputhasAction(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;Z)V

    .line 4520
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;->-$$Nest$fputaction_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;)V

    return-object p0
.end method

.method public setDestinationToSave(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$DestinationToSave;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;
    .locals 2

    .line 4538
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4540
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;->-$$Nest$fputhasDestinationToSave(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;Z)V

    .line 4541
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;->-$$Nest$fputdestinationToSave_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$DestinationToSave;)V

    return-object p0
.end method

.method public setLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;
    .locals 2

    .line 4475
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4477
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;->-$$Nest$fputhasLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;Z)V

    .line 4478
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;->-$$Nest$fputlaunchedBy_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)V

    return-object p0
.end method

.method public setMode(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;
    .locals 2

    .line 4496
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4498
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;->-$$Nest$fputhasMode(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;Z)V

    .line 4499
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;->-$$Nest$fputmode_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;Ljava/lang/String;)V

    return-object p0
.end method
