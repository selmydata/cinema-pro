.class public final Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;
.super Lcom/google/protobuf/GeneratedMessageLite$Builder;
.source "CinemaProArchive.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/protobuf/GeneratedMessageLite$Builder<",
        "Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;",
        "Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;",
        ">;"
    }
.end annotation


# instance fields
.field private result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;


# direct methods
.method static bridge synthetic -$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;
    .locals 0

    invoke-direct {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->buildParsed()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smcreate()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;
    .locals 1

    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->create()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;

    move-result-object v0

    return-object v0
.end method

.method private constructor <init>()V
    .locals 0

    .line 540
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;-><init>()V

    return-void
.end method

.method private buildParsed()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 581
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 585
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;

    move-result-object p0

    return-object p0

    .line 582
    :cond_0
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;

    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->newUninitializedMessageException(Lcom/google/protobuf/MessageLite;)Lcom/google/protobuf/UninitializedMessageException;

    move-result-object p0

    .line 583
    invoke-virtual {p0}, Lcom/google/protobuf/UninitializedMessageException;->asInvalidProtocolBufferException()Lcom/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method private static create()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;
    .locals 3

    .line 543
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;

    invoke-direct {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;-><init>()V

    .line 544
    new-instance v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;-><init>(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched-IA;)V

    iput-object v1, v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;

    return-object v0
.end method


# virtual methods
.method public bridge synthetic build()Lcom/google/protobuf/MessageLite;
    .locals 0

    .line 534
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;

    move-result-object p0

    return-object p0
.end method

.method public build()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;
    .locals 1

    .line 573
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 574
    :cond_0
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;

    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->newUninitializedMessageException(Lcom/google/protobuf/MessageLite;)Lcom/google/protobuf/UninitializedMessageException;

    move-result-object p0

    throw p0

    .line 576
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic buildPartial()Lcom/google/protobuf/MessageLite;
    .locals 0

    .line 534
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;

    move-result-object p0

    return-object p0
.end method

.method public buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;
    .locals 2

    .line 589
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 594
    iput-object v1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;

    return-object v0

    .line 590
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "build() has already been called on this Builder."

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public bridge synthetic clear()Lcom/google/protobuf/MessageLite$Builder;
    .locals 0

    .line 534
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->clear()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;

    move-result-object p0

    return-object p0
.end method

.method public clear()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;
    .locals 2

    .line 553
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;

    if-eqz v0, :cond_0

    .line 557
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;-><init>(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched-IA;)V

    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;

    return-object p0

    .line 554
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Cannot call clear() after build()."

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public clearLaunchedFrom()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;
    .locals 2

    .line 664
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;->-$$Nest$fputhasLaunchedFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;Z)V

    .line 665
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;->CAMERA:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;->-$$Nest$fputlaunchedFrom_(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;)V

    return-object p0
.end method

.method public clearNumberOfFinalFilms()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;
    .locals 2

    .line 682
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;->-$$Nest$fputhasNumberOfFinalFilms(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;Z)V

    .line 683
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;->-$$Nest$fputnumberOfFinalFilms_(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;I)V

    return-object p0
.end method

.method public clearNumberOfProjects()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;
    .locals 2

    .line 700
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;->-$$Nest$fputhasNumberOfProjects(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;Z)V

    .line 701
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;->-$$Nest$fputnumberOfProjects_(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;I)V

    return-object p0
.end method

.method public bridge synthetic clone()Lcom/google/protobuf/AbstractMessageLite$Builder;
    .locals 0

    .line 534
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic clone()Lcom/google/protobuf/GeneratedMessageLite$Builder;
    .locals 0

    .line 534
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic clone()Lcom/google/protobuf/MessageLite$Builder;
    .locals 0

    .line 534
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;

    move-result-object p0

    return-object p0
.end method

.method public clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;
    .locals 1

    .line 562
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->create()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;

    move-result-object v0

    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;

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

    .line 534
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getDefaultInstanceForType()Lcom/google/protobuf/GeneratedMessageLite;
    .locals 0

    .line 534
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getDefaultInstanceForType()Lcom/google/protobuf/MessageLite;
    .locals 0

    .line 534
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;

    move-result-object p0

    return-object p0
.end method

.method public getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;
    .locals 0

    .line 566
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;

    move-result-object p0

    return-object p0
.end method

.method public getLaunchedFrom()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;
    .locals 0

    .line 653
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;->getLaunchedFrom()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;

    move-result-object p0

    return-object p0
.end method

.method public getNumberOfFinalFilms()I
    .locals 0

    .line 674
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;->getNumberOfFinalFilms()I

    move-result p0

    return p0
.end method

.method public getNumberOfProjects()I
    .locals 0

    .line 692
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;->getNumberOfProjects()I

    move-result p0

    return p0
.end method

.method public hasLaunchedFrom()Z
    .locals 0

    .line 650
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;->hasLaunchedFrom()Z

    move-result p0

    return p0
.end method

.method public hasNumberOfFinalFilms()Z
    .locals 0

    .line 671
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;->hasNumberOfFinalFilms()Z

    move-result p0

    return p0
.end method

.method public hasNumberOfProjects()Z
    .locals 0

    .line 689
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;->hasNumberOfProjects()Z

    move-result p0

    return p0
.end method

.method protected bridge synthetic internalGetResult()Lcom/google/protobuf/GeneratedMessageLite;
    .locals 0

    .line 534
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->internalGetResult()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;

    move-result-object p0

    return-object p0
.end method

.method protected internalGetResult()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;
    .locals 0

    .line 549
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;

    return-object p0
.end method

.method public isInitialized()Z
    .locals 0

    .line 570
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;->isInitialized()Z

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

    .line 534
    invoke-virtual {p0, p1, p2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->mergeFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic mergeFrom(Lcom/google/protobuf/GeneratedMessageLite;)Lcom/google/protobuf/GeneratedMessageLite$Builder;
    .locals 0

    .line 534
    check-cast p1, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;

    invoke-virtual {p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;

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

    .line 534
    invoke-virtual {p0, p1, p2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->mergeFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;

    move-result-object p0

    return-object p0
.end method

.method public mergeFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 617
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

    .line 622
    invoke-virtual {p0, p1, p2, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->parseUnknownField(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;I)Z

    move-result v0

    if-nez v0, :cond_0

    return-object p0

    .line 640
    :cond_1
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readInt32()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->setNumberOfProjects(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;

    goto :goto_0

    .line 636
    :cond_2
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readInt32()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->setNumberOfFinalFilms(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;

    goto :goto_0

    .line 628
    :cond_3
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readEnum()I

    move-result v0

    .line 629
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;->valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 631
    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->setLaunchedFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;

    goto :goto_0

    :cond_4
    return-object p0
.end method

.method public mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;
    .locals 1

    .line 599
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;

    move-result-object v0

    if-ne p1, v0, :cond_0

    return-object p0

    .line 600
    :cond_0
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;->hasLaunchedFrom()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 601
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;->getLaunchedFrom()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->setLaunchedFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;

    .line 603
    :cond_1
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;->hasNumberOfFinalFilms()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 604
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;->getNumberOfFinalFilms()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->setNumberOfFinalFilms(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;

    .line 606
    :cond_2
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;->hasNumberOfProjects()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 607
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;->getNumberOfProjects()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->setNumberOfProjects(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;

    :cond_3
    return-object p0
.end method

.method public setLaunchedFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;
    .locals 2

    .line 657
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 659
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;->-$$Nest$fputhasLaunchedFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;Z)V

    .line 660
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;->-$$Nest$fputlaunchedFrom_(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ScreenName;)V

    return-object p0
.end method

.method public setNumberOfFinalFilms(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;
    .locals 2

    .line 677
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;->-$$Nest$fputhasNumberOfFinalFilms(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;Z)V

    .line 678
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;->-$$Nest$fputnumberOfFinalFilms_(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;I)V

    return-object p0
.end method

.method public setNumberOfProjects(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;
    .locals 2

    .line 695
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;->-$$Nest$fputhasNumberOfProjects(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;Z)V

    .line 696
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;->-$$Nest$fputnumberOfProjects_(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveLaunched;I)V

    return-object p0
.end method
