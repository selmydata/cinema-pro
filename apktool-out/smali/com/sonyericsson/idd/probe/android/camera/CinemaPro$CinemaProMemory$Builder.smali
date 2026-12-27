.class public final Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;
.super Lcom/google/protobuf/GeneratedMessageLite$Builder;
.source "CinemaPro.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/protobuf/GeneratedMessageLite$Builder<",
        "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;",
        "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;",
        ">;"
    }
.end annotation


# instance fields
.field private result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;


# direct methods
.method static bridge synthetic -$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;
    .locals 0

    invoke-direct {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->buildParsed()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smcreate()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;
    .locals 1

    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->create()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;

    move-result-object v0

    return-object v0
.end method

.method private constructor <init>()V
    .locals 0

    .line 9464
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;-><init>()V

    return-void
.end method

.method private buildParsed()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 9505
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 9509
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    move-result-object p0

    return-object p0

    .line 9506
    :cond_0
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->newUninitializedMessageException(Lcom/google/protobuf/MessageLite;)Lcom/google/protobuf/UninitializedMessageException;

    move-result-object p0

    .line 9507
    invoke-virtual {p0}, Lcom/google/protobuf/UninitializedMessageException;->asInvalidProtocolBufferException()Lcom/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method private static create()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;
    .locals 3

    .line 9467
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;

    invoke-direct {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;-><init>()V

    .line 9468
    new-instance v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;-><init>(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory-IA;)V

    iput-object v1, v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    return-object v0
.end method


# virtual methods
.method public bridge synthetic build()Lcom/google/protobuf/MessageLite;
    .locals 0

    .line 9458
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    move-result-object p0

    return-object p0
.end method

.method public build()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;
    .locals 1

    .line 9497
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 9498
    :cond_0
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->newUninitializedMessageException(Lcom/google/protobuf/MessageLite;)Lcom/google/protobuf/UninitializedMessageException;

    move-result-object p0

    throw p0

    .line 9500
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic buildPartial()Lcom/google/protobuf/MessageLite;
    .locals 0

    .line 9458
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    move-result-object p0

    return-object p0
.end method

.method public buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;
    .locals 2

    .line 9513
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 9518
    iput-object v1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    return-object v0

    .line 9514
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "build() has already been called on this Builder."

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public bridge synthetic clear()Lcom/google/protobuf/MessageLite$Builder;
    .locals 0

    .line 9458
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->clear()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;

    move-result-object p0

    return-object p0
.end method

.method public clear()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;
    .locals 2

    .line 9477
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    if-eqz v0, :cond_0

    .line 9481
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;-><init>(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory-IA;)V

    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    return-object p0

    .line 9478
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Cannot call clear() after build()."

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public clearAction()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;
    .locals 2

    .line 9686
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;->-$$Nest$fputhasAction(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;Z)V

    .line 9687
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;->-$$Nest$fputaction_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;Ljava/lang/String;)V

    return-object p0
.end method

.method public clearLaunchedBy()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;
    .locals 2

    .line 9607
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;->-$$Nest$fputhasLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;Z)V

    .line 9608
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;->HOME:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;->-$$Nest$fputlaunchedBy_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)V

    return-object p0
.end method

.method public clearMemoryOrRecall()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;
    .locals 2

    .line 9707
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;->-$$Nest$fputhasMemoryOrRecall(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;Z)V

    .line 9708
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;->getMemoryOrRecall()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;->-$$Nest$fputmemoryOrRecall_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;Ljava/lang/String;)V

    return-object p0
.end method

.method public clearMode()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;
    .locals 2

    .line 9628
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;->-$$Nest$fputhasMode(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;Z)V

    .line 9629
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;->getMode()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;->-$$Nest$fputmode_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;Ljava/lang/String;)V

    return-object p0
.end method

.method public clearSetting()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;
    .locals 2

    .line 9665
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;->-$$Nest$fputhasSetting(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;Z)V

    .line 9666
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;->-$$Nest$fputsetting_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;)V

    return-object p0
.end method

.method public bridge synthetic clone()Lcom/google/protobuf/AbstractMessageLite$Builder;
    .locals 0

    .line 9458
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic clone()Lcom/google/protobuf/GeneratedMessageLite$Builder;
    .locals 0

    .line 9458
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic clone()Lcom/google/protobuf/MessageLite$Builder;
    .locals 0

    .line 9458
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;

    move-result-object p0

    return-object p0
.end method

.method public clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;
    .locals 1

    .line 9486
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->create()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;

    move-result-object v0

    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;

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

    .line 9458
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;

    move-result-object p0

    return-object p0
.end method

.method public getAction()Ljava/lang/String;
    .locals 0

    .line 9675
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;->getAction()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getDefaultInstanceForType()Lcom/google/protobuf/GeneratedMessageLite;
    .locals 0

    .line 9458
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getDefaultInstanceForType()Lcom/google/protobuf/MessageLite;
    .locals 0

    .line 9458
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    move-result-object p0

    return-object p0
.end method

.method public getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;
    .locals 0

    .line 9490
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    move-result-object p0

    return-object p0
.end method

.method public getLaunchedBy()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;
    .locals 0

    .line 9596
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;->getLaunchedBy()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    move-result-object p0

    return-object p0
.end method

.method public getMemoryOrRecall()Ljava/lang/String;
    .locals 0

    .line 9696
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;->getMemoryOrRecall()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getMode()Ljava/lang/String;
    .locals 0

    .line 9617
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;->getMode()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getSetting()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;
    .locals 0

    .line 9638
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;->getSetting()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    move-result-object p0

    return-object p0
.end method

.method public hasAction()Z
    .locals 0

    .line 9672
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;->hasAction()Z

    move-result p0

    return p0
.end method

.method public hasLaunchedBy()Z
    .locals 0

    .line 9593
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;->hasLaunchedBy()Z

    move-result p0

    return p0
.end method

.method public hasMemoryOrRecall()Z
    .locals 0

    .line 9693
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;->hasMemoryOrRecall()Z

    move-result p0

    return p0
.end method

.method public hasMode()Z
    .locals 0

    .line 9614
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;->hasMode()Z

    move-result p0

    return p0
.end method

.method public hasSetting()Z
    .locals 0

    .line 9635
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;->hasSetting()Z

    move-result p0

    return p0
.end method

.method protected bridge synthetic internalGetResult()Lcom/google/protobuf/GeneratedMessageLite;
    .locals 0

    .line 9458
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->internalGetResult()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    move-result-object p0

    return-object p0
.end method

.method protected internalGetResult()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;
    .locals 0

    .line 9473
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    return-object p0
.end method

.method public isInitialized()Z
    .locals 0

    .line 9494
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;->isInitialized()Z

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

    .line 9458
    invoke-virtual {p0, p1, p2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->mergeFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic mergeFrom(Lcom/google/protobuf/GeneratedMessageLite;)Lcom/google/protobuf/GeneratedMessageLite$Builder;
    .locals 0

    .line 9458
    check-cast p1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    invoke-virtual {p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;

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

    .line 9458
    invoke-virtual {p0, p1, p2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->mergeFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;

    move-result-object p0

    return-object p0
.end method

.method public mergeFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 9547
    :cond_0
    :goto_0
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readTag()I

    move-result v0

    if-eqz v0, :cond_7

    const/16 v1, 0x8

    if-eq v0, v1, :cond_6

    const/16 v1, 0x12

    if-eq v0, v1, :cond_5

    const/16 v1, 0x1a

    if-eq v0, v1, :cond_3

    const/16 v1, 0x22

    if-eq v0, v1, :cond_2

    const/16 v1, 0x2a

    if-eq v0, v1, :cond_1

    .line 9552
    invoke-virtual {p0, p1, p2, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->parseUnknownField(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;I)Z

    move-result v0

    if-nez v0, :cond_0

    return-object p0

    .line 9583
    :cond_1
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->setMemoryOrRecall(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;

    goto :goto_0

    .line 9579
    :cond_2
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->setAction(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;

    goto :goto_0

    .line 9570
    :cond_3
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    move-result-object v0

    .line 9571
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->hasSetting()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 9572
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->getSetting()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    .line 9574
    :cond_4
    invoke-virtual {p1, v0, p2}, Lcom/google/protobuf/CodedInputStream;->readMessage(Lcom/google/protobuf/MessageLite$Builder;Lcom/google/protobuf/ExtensionRegistryLite;)V

    .line 9575
    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->setSetting(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;

    goto :goto_0

    .line 9566
    :cond_5
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->setMode(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;

    goto :goto_0

    .line 9558
    :cond_6
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readEnum()I

    move-result v0

    .line 9559
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;->valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 9561
    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->setLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;

    goto :goto_0

    :cond_7
    return-object p0
.end method

.method public mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;
    .locals 1

    .line 9523
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    move-result-object v0

    if-ne p1, v0, :cond_0

    return-object p0

    .line 9524
    :cond_0
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;->hasLaunchedBy()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 9525
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;->getLaunchedBy()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->setLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;

    .line 9527
    :cond_1
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;->hasMode()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 9528
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;->getMode()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->setMode(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;

    .line 9530
    :cond_2
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;->hasSetting()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 9531
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;->getSetting()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->mergeSetting(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;

    .line 9533
    :cond_3
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;->hasAction()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 9534
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->setAction(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;

    .line 9536
    :cond_4
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;->hasMemoryOrRecall()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 9537
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;->getMemoryOrRecall()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->setMemoryOrRecall(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;

    :cond_5
    return-object p0
.end method

.method public mergeSetting(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;
    .locals 2

    .line 9654
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;->hasSetting()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;->-$$Nest$fgetsetting_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    move-result-object v0

    .line 9655
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    move-result-object v1

    if-eq v0, v1, :cond_0

    .line 9656
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;->-$$Nest$fgetsetting_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    move-result-object v1

    .line 9657
    invoke-static {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->newBuilder(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;->-$$Nest$fputsetting_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;)V

    goto :goto_0

    .line 9659
    :cond_0
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;->-$$Nest$fputsetting_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;)V

    .line 9661
    :goto_0
    iget-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;->-$$Nest$fputhasSetting(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;Z)V

    return-object p0
.end method

.method public setAction(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;
    .locals 2

    .line 9679
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 9681
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;->-$$Nest$fputhasAction(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;Z)V

    .line 9682
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;->-$$Nest$fputaction_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;Ljava/lang/String;)V

    return-object p0
.end method

.method public setLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;
    .locals 2

    .line 9600
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 9602
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;->-$$Nest$fputhasLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;Z)V

    .line 9603
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;->-$$Nest$fputlaunchedBy_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)V

    return-object p0
.end method

.method public setMemoryOrRecall(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;
    .locals 2

    .line 9700
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 9702
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;->-$$Nest$fputhasMemoryOrRecall(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;Z)V

    .line 9703
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;->-$$Nest$fputmemoryOrRecall_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;Ljava/lang/String;)V

    return-object p0
.end method

.method public setMode(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;
    .locals 2

    .line 9621
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 9623
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;->-$$Nest$fputhasMode(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;Z)V

    .line 9624
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;->-$$Nest$fputmode_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;Ljava/lang/String;)V

    return-object p0
.end method

.method public setSetting(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;
    .locals 2

    .line 9649
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;->-$$Nest$fputhasSetting(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;Z)V

    .line 9650
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;->-$$Nest$fputsetting_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;)V

    return-object p0
.end method

.method public setSetting(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;
    .locals 2

    .line 9642
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 9644
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;->-$$Nest$fputhasSetting(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;Z)V

    .line 9645
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;->-$$Nest$fputsetting_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;)V

    return-object p0
.end method
