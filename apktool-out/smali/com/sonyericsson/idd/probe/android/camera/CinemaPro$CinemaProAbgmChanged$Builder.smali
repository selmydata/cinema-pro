.class public final Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;
.super Lcom/google/protobuf/GeneratedMessageLite$Builder;
.source "CinemaPro.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/protobuf/GeneratedMessageLite$Builder<",
        "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;",
        "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;",
        ">;"
    }
.end annotation


# instance fields
.field private result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;


# direct methods
.method static bridge synthetic -$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;
    .locals 0

    invoke-direct {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->buildParsed()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smcreate()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;
    .locals 1

    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->create()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;

    move-result-object v0

    return-object v0
.end method

.method private constructor <init>()V
    .locals 0

    .line 7521
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;-><init>()V

    return-void
.end method

.method private buildParsed()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 7562
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 7566
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;

    move-result-object p0

    return-object p0

    .line 7563
    :cond_0
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;

    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->newUninitializedMessageException(Lcom/google/protobuf/MessageLite;)Lcom/google/protobuf/UninitializedMessageException;

    move-result-object p0

    .line 7564
    invoke-virtual {p0}, Lcom/google/protobuf/UninitializedMessageException;->asInvalidProtocolBufferException()Lcom/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method private static create()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;
    .locals 3

    .line 7524
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;

    invoke-direct {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;-><init>()V

    .line 7525
    new-instance v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;-><init>(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged-IA;)V

    iput-object v1, v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;

    return-object v0
.end method


# virtual methods
.method public bridge synthetic build()Lcom/google/protobuf/MessageLite;
    .locals 0

    .line 7515
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;

    move-result-object p0

    return-object p0
.end method

.method public build()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;
    .locals 1

    .line 7554
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 7555
    :cond_0
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;

    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->newUninitializedMessageException(Lcom/google/protobuf/MessageLite;)Lcom/google/protobuf/UninitializedMessageException;

    move-result-object p0

    throw p0

    .line 7557
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic buildPartial()Lcom/google/protobuf/MessageLite;
    .locals 0

    .line 7515
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;

    move-result-object p0

    return-object p0
.end method

.method public buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;
    .locals 2

    .line 7570
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 7575
    iput-object v1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;

    return-object v0

    .line 7571
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "build() has already been called on this Builder."

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public bridge synthetic clear()Lcom/google/protobuf/MessageLite$Builder;
    .locals 0

    .line 7515
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->clear()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;

    move-result-object p0

    return-object p0
.end method

.method public clear()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;
    .locals 2

    .line 7534
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;

    if-eqz v0, :cond_0

    .line 7538
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;-><init>(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged-IA;)V

    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;

    return-object p0

    .line 7535
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Cannot call clear() after build()."

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public clearAb()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;
    .locals 2

    .line 7705
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;->-$$Nest$fputhasAb(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;Z)V

    .line 7706
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;

    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;->getAb()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;->-$$Nest$fputab_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;Ljava/lang/String;)V

    return-object p0
.end method

.method public clearGm()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;
    .locals 2

    .line 7726
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;->-$$Nest$fputhasGm(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;Z)V

    .line 7727
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;

    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;->getGm()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;->-$$Nest$fputgm_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;Ljava/lang/String;)V

    return-object p0
.end method

.method public clearLaunchedBy()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;
    .locals 2

    .line 7663
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;->-$$Nest$fputhasLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;Z)V

    .line 7664
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;->HOME:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;->-$$Nest$fputlaunchedBy_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)V

    return-object p0
.end method

.method public clearMode()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;
    .locals 2

    .line 7684
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;->-$$Nest$fputhasMode(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;Z)V

    .line 7685
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;

    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;->getMode()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;->-$$Nest$fputmode_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;Ljava/lang/String;)V

    return-object p0
.end method

.method public clearTarget()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;
    .locals 2

    .line 7747
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;->-$$Nest$fputhasTarget(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;Z)V

    .line 7748
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->CUSTOM:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;->-$$Nest$fputtarget_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;)V

    return-object p0
.end method

.method public bridge synthetic clone()Lcom/google/protobuf/AbstractMessageLite$Builder;
    .locals 0

    .line 7515
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic clone()Lcom/google/protobuf/GeneratedMessageLite$Builder;
    .locals 0

    .line 7515
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic clone()Lcom/google/protobuf/MessageLite$Builder;
    .locals 0

    .line 7515
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;

    move-result-object p0

    return-object p0
.end method

.method public clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;
    .locals 1

    .line 7543
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->create()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;

    move-result-object v0

    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;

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

    .line 7515
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;

    move-result-object p0

    return-object p0
.end method

.method public getAb()Ljava/lang/String;
    .locals 0

    .line 7694
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;->getAb()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getDefaultInstanceForType()Lcom/google/protobuf/GeneratedMessageLite;
    .locals 0

    .line 7515
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getDefaultInstanceForType()Lcom/google/protobuf/MessageLite;
    .locals 0

    .line 7515
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;

    move-result-object p0

    return-object p0
.end method

.method public getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;
    .locals 0

    .line 7547
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;

    move-result-object p0

    return-object p0
.end method

.method public getGm()Ljava/lang/String;
    .locals 0

    .line 7715
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;->getGm()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getLaunchedBy()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;
    .locals 0

    .line 7652
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;->getLaunchedBy()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    move-result-object p0

    return-object p0
.end method

.method public getMode()Ljava/lang/String;
    .locals 0

    .line 7673
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;->getMode()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getTarget()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;
    .locals 0

    .line 7736
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;->getTarget()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    move-result-object p0

    return-object p0
.end method

.method public hasAb()Z
    .locals 0

    .line 7691
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;->hasAb()Z

    move-result p0

    return p0
.end method

.method public hasGm()Z
    .locals 0

    .line 7712
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;->hasGm()Z

    move-result p0

    return p0
.end method

.method public hasLaunchedBy()Z
    .locals 0

    .line 7649
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;->hasLaunchedBy()Z

    move-result p0

    return p0
.end method

.method public hasMode()Z
    .locals 0

    .line 7670
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;->hasMode()Z

    move-result p0

    return p0
.end method

.method public hasTarget()Z
    .locals 0

    .line 7733
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;->hasTarget()Z

    move-result p0

    return p0
.end method

.method protected bridge synthetic internalGetResult()Lcom/google/protobuf/GeneratedMessageLite;
    .locals 0

    .line 7515
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->internalGetResult()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;

    move-result-object p0

    return-object p0
.end method

.method protected internalGetResult()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;
    .locals 0

    .line 7530
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;

    return-object p0
.end method

.method public isInitialized()Z
    .locals 0

    .line 7551
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;->isInitialized()Z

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

    .line 7515
    invoke-virtual {p0, p1, p2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->mergeFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic mergeFrom(Lcom/google/protobuf/GeneratedMessageLite;)Lcom/google/protobuf/GeneratedMessageLite$Builder;
    .locals 0

    .line 7515
    check-cast p1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;

    invoke-virtual {p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;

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

    .line 7515
    invoke-virtual {p0, p1, p2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->mergeFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;

    move-result-object p0

    return-object p0
.end method

.method public mergeFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 7604
    :cond_0
    :goto_0
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readTag()I

    move-result v0

    if-eqz v0, :cond_6

    const/16 v1, 0x8

    if-eq v0, v1, :cond_5

    const/16 v1, 0x12

    if-eq v0, v1, :cond_4

    const/16 v1, 0x1a

    if-eq v0, v1, :cond_3

    const/16 v1, 0x22

    if-eq v0, v1, :cond_2

    const/16 v1, 0x28

    if-eq v0, v1, :cond_1

    .line 7609
    invoke-virtual {p0, p1, p2, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->parseUnknownField(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;I)Z

    move-result v0

    if-nez v0, :cond_0

    return-object p0

    .line 7635
    :cond_1
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readEnum()I

    move-result v0

    .line 7636
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 7638
    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->setTarget(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;

    goto :goto_0

    .line 7631
    :cond_2
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->setGm(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;

    goto :goto_0

    .line 7627
    :cond_3
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->setAb(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;

    goto :goto_0

    .line 7623
    :cond_4
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->setMode(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;

    goto :goto_0

    .line 7615
    :cond_5
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readEnum()I

    move-result v0

    .line 7616
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;->valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 7618
    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->setLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;

    goto :goto_0

    :cond_6
    return-object p0
.end method

.method public mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;
    .locals 1

    .line 7580
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;

    move-result-object v0

    if-ne p1, v0, :cond_0

    return-object p0

    .line 7581
    :cond_0
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;->hasLaunchedBy()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 7582
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;->getLaunchedBy()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->setLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;

    .line 7584
    :cond_1
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;->hasMode()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 7585
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;->getMode()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->setMode(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;

    .line 7587
    :cond_2
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;->hasAb()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 7588
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;->getAb()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->setAb(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;

    .line 7590
    :cond_3
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;->hasGm()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 7591
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;->getGm()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->setGm(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;

    .line 7593
    :cond_4
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;->hasTarget()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 7594
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;->getTarget()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->setTarget(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;

    :cond_5
    return-object p0
.end method

.method public setAb(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;
    .locals 2

    .line 7698
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 7700
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;->-$$Nest$fputhasAb(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;Z)V

    .line 7701
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;->-$$Nest$fputab_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;Ljava/lang/String;)V

    return-object p0
.end method

.method public setGm(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;
    .locals 2

    .line 7719
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 7721
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;->-$$Nest$fputhasGm(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;Z)V

    .line 7722
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;->-$$Nest$fputgm_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;Ljava/lang/String;)V

    return-object p0
.end method

.method public setLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;
    .locals 2

    .line 7656
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 7658
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;->-$$Nest$fputhasLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;Z)V

    .line 7659
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;->-$$Nest$fputlaunchedBy_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)V

    return-object p0
.end method

.method public setMode(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;
    .locals 2

    .line 7677
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 7679
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;->-$$Nest$fputhasMode(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;Z)V

    .line 7680
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;->-$$Nest$fputmode_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;Ljava/lang/String;)V

    return-object p0
.end method

.method public setTarget(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;
    .locals 2

    .line 7740
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 7742
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;->-$$Nest$fputhasTarget(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;Z)V

    .line 7743
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;->-$$Nest$fputtarget_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;)V

    return-object p0
.end method
