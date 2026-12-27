.class public final Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;
.super Lcom/google/protobuf/GeneratedMessageLite$Builder;
.source "CinemaPro.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/protobuf/GeneratedMessageLite$Builder<",
        "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;",
        "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;",
        ">;"
    }
.end annotation


# instance fields
.field private result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;


# direct methods
.method static bridge synthetic -$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;
    .locals 0

    invoke-direct {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;->buildParsed()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smcreate()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;
    .locals 1

    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;->create()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;

    move-result-object v0

    return-object v0
.end method

.method private constructor <init>()V
    .locals 0

    .line 6547
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;-><init>()V

    return-void
.end method

.method private buildParsed()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 6588
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 6592
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;->buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;

    move-result-object p0

    return-object p0

    .line 6589
    :cond_0
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;

    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;->newUninitializedMessageException(Lcom/google/protobuf/MessageLite;)Lcom/google/protobuf/UninitializedMessageException;

    move-result-object p0

    .line 6590
    invoke-virtual {p0}, Lcom/google/protobuf/UninitializedMessageException;->asInvalidProtocolBufferException()Lcom/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method private static create()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;
    .locals 3

    .line 6550
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;

    invoke-direct {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;-><init>()V

    .line 6551
    new-instance v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;-><init>(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification-IA;)V

    iput-object v1, v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;

    return-object v0
.end method


# virtual methods
.method public bridge synthetic build()Lcom/google/protobuf/MessageLite;
    .locals 0

    .line 6541
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;

    move-result-object p0

    return-object p0
.end method

.method public build()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;
    .locals 1

    .line 6580
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 6581
    :cond_0
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;

    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;->newUninitializedMessageException(Lcom/google/protobuf/MessageLite;)Lcom/google/protobuf/UninitializedMessageException;

    move-result-object p0

    throw p0

    .line 6583
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;->buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic buildPartial()Lcom/google/protobuf/MessageLite;
    .locals 0

    .line 6541
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;->buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;

    move-result-object p0

    return-object p0
.end method

.method public buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;
    .locals 2

    .line 6596
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 6601
    iput-object v1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;

    return-object v0

    .line 6597
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "build() has already been called on this Builder."

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public bridge synthetic clear()Lcom/google/protobuf/MessageLite$Builder;
    .locals 0

    .line 6541
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;->clear()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;

    move-result-object p0

    return-object p0
.end method

.method public clear()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;
    .locals 2

    .line 6560
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;

    if-eqz v0, :cond_0

    .line 6564
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;-><init>(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification-IA;)V

    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;

    return-object p0

    .line 6561
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Cannot call clear() after build()."

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public clearIsResumed()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;
    .locals 2

    .line 6710
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;->-$$Nest$fputhasIsResumed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;Z)V

    .line 6711
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;->-$$Nest$fputisResumed_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;Z)V

    return-object p0
.end method

.method public clearLaunchedBy()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;
    .locals 2

    .line 6671
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;->-$$Nest$fputhasLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;Z)V

    .line 6672
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;->HOME:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;->-$$Nest$fputlaunchedBy_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)V

    return-object p0
.end method

.method public clearMode()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;
    .locals 2

    .line 6692
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;->-$$Nest$fputhasMode(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;Z)V

    .line 6693
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;

    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;->getMode()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;->-$$Nest$fputmode_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;Ljava/lang/String;)V

    return-object p0
.end method

.method public bridge synthetic clone()Lcom/google/protobuf/AbstractMessageLite$Builder;
    .locals 0

    .line 6541
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic clone()Lcom/google/protobuf/GeneratedMessageLite$Builder;
    .locals 0

    .line 6541
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic clone()Lcom/google/protobuf/MessageLite$Builder;
    .locals 0

    .line 6541
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;

    move-result-object p0

    return-object p0
.end method

.method public clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;
    .locals 1

    .line 6569
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;->create()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;

    move-result-object v0

    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;->mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;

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

    .line 6541
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getDefaultInstanceForType()Lcom/google/protobuf/GeneratedMessageLite;
    .locals 0

    .line 6541
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;->getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getDefaultInstanceForType()Lcom/google/protobuf/MessageLite;
    .locals 0

    .line 6541
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;->getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;

    move-result-object p0

    return-object p0
.end method

.method public getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;
    .locals 0

    .line 6573
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;

    move-result-object p0

    return-object p0
.end method

.method public getIsResumed()Z
    .locals 0

    .line 6702
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;->getIsResumed()Z

    move-result p0

    return p0
.end method

.method public getLaunchedBy()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;
    .locals 0

    .line 6660
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;->getLaunchedBy()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    move-result-object p0

    return-object p0
.end method

.method public getMode()Ljava/lang/String;
    .locals 0

    .line 6681
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;->getMode()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public hasIsResumed()Z
    .locals 0

    .line 6699
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;->hasIsResumed()Z

    move-result p0

    return p0
.end method

.method public hasLaunchedBy()Z
    .locals 0

    .line 6657
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;->hasLaunchedBy()Z

    move-result p0

    return p0
.end method

.method public hasMode()Z
    .locals 0

    .line 6678
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;->hasMode()Z

    move-result p0

    return p0
.end method

.method protected bridge synthetic internalGetResult()Lcom/google/protobuf/GeneratedMessageLite;
    .locals 0

    .line 6541
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;->internalGetResult()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;

    move-result-object p0

    return-object p0
.end method

.method protected internalGetResult()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;
    .locals 0

    .line 6556
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;

    return-object p0
.end method

.method public isInitialized()Z
    .locals 0

    .line 6577
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;->isInitialized()Z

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

    .line 6541
    invoke-virtual {p0, p1, p2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;->mergeFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic mergeFrom(Lcom/google/protobuf/GeneratedMessageLite;)Lcom/google/protobuf/GeneratedMessageLite$Builder;
    .locals 0

    .line 6541
    check-cast p1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;

    invoke-virtual {p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;->mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;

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

    .line 6541
    invoke-virtual {p0, p1, p2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;->mergeFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;

    move-result-object p0

    return-object p0
.end method

.method public mergeFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 6624
    :cond_0
    :goto_0
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readTag()I

    move-result v0

    if-eqz v0, :cond_4

    const/16 v1, 0x8

    if-eq v0, v1, :cond_3

    const/16 v1, 0x12

    if-eq v0, v1, :cond_2

    const/16 v1, 0x18

    if-eq v0, v1, :cond_1

    .line 6629
    invoke-virtual {p0, p1, p2, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;->parseUnknownField(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;I)Z

    move-result v0

    if-nez v0, :cond_0

    return-object p0

    .line 6647
    :cond_1
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readBool()Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;->setIsResumed(Z)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;

    goto :goto_0

    .line 6643
    :cond_2
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;->setMode(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;

    goto :goto_0

    .line 6635
    :cond_3
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readEnum()I

    move-result v0

    .line 6636
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;->valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 6638
    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;->setLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;

    goto :goto_0

    :cond_4
    return-object p0
.end method

.method public mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;
    .locals 1

    .line 6606
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;

    move-result-object v0

    if-ne p1, v0, :cond_0

    return-object p0

    .line 6607
    :cond_0
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;->hasLaunchedBy()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 6608
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;->getLaunchedBy()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;->setLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;

    .line 6610
    :cond_1
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;->hasMode()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 6611
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;->getMode()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;->setMode(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;

    .line 6613
    :cond_2
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;->hasIsResumed()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 6614
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;->getIsResumed()Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;->setIsResumed(Z)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;

    :cond_3
    return-object p0
.end method

.method public setIsResumed(Z)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;
    .locals 2

    .line 6705
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;->-$$Nest$fputhasIsResumed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;Z)V

    .line 6706
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;->-$$Nest$fputisResumed_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;Z)V

    return-object p0
.end method

.method public setLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;
    .locals 2

    .line 6664
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6666
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;->-$$Nest$fputhasLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;Z)V

    .line 6667
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;->-$$Nest$fputlaunchedBy_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)V

    return-object p0
.end method

.method public setMode(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;
    .locals 2

    .line 6685
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6687
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;->-$$Nest$fputhasMode(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;Z)V

    .line 6688
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;->-$$Nest$fputmode_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;Ljava/lang/String;)V

    return-object p0
.end method
