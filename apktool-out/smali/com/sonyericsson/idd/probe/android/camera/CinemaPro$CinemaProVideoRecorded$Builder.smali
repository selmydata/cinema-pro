.class public final Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;
.super Lcom/google/protobuf/GeneratedMessageLite$Builder;
.source "CinemaPro.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/protobuf/GeneratedMessageLite$Builder<",
        "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;",
        "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;",
        ">;"
    }
.end annotation


# instance fields
.field private result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;


# direct methods
.method static bridge synthetic -$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;
    .locals 0

    invoke-direct {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->buildParsed()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smcreate()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;
    .locals 1

    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->create()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;

    move-result-object v0

    return-object v0
.end method

.method private constructor <init>()V
    .locals 0

    .line 4739
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;-><init>()V

    return-void
.end method

.method private buildParsed()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 4780
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 4784
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;

    move-result-object p0

    return-object p0

    .line 4781
    :cond_0
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;

    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->newUninitializedMessageException(Lcom/google/protobuf/MessageLite;)Lcom/google/protobuf/UninitializedMessageException;

    move-result-object p0

    .line 4782
    invoke-virtual {p0}, Lcom/google/protobuf/UninitializedMessageException;->asInvalidProtocolBufferException()Lcom/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method private static create()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;
    .locals 3

    .line 4742
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;

    invoke-direct {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;-><init>()V

    .line 4743
    new-instance v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;-><init>(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded-IA;)V

    iput-object v1, v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;

    return-object v0
.end method


# virtual methods
.method public bridge synthetic build()Lcom/google/protobuf/MessageLite;
    .locals 0

    .line 4733
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;

    move-result-object p0

    return-object p0
.end method

.method public build()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;
    .locals 1

    .line 4772
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 4773
    :cond_0
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;

    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->newUninitializedMessageException(Lcom/google/protobuf/MessageLite;)Lcom/google/protobuf/UninitializedMessageException;

    move-result-object p0

    throw p0

    .line 4775
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic buildPartial()Lcom/google/protobuf/MessageLite;
    .locals 0

    .line 4733
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;

    move-result-object p0

    return-object p0
.end method

.method public buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;
    .locals 2

    .line 4788
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 4793
    iput-object v1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;

    return-object v0

    .line 4789
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "build() has already been called on this Builder."

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public bridge synthetic clear()Lcom/google/protobuf/MessageLite$Builder;
    .locals 0

    .line 4733
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->clear()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;

    move-result-object p0

    return-object p0
.end method

.method public clear()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;
    .locals 2

    .line 4752
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;

    if-eqz v0, :cond_0

    .line 4756
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;-><init>(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded-IA;)V

    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;

    return-object p0

    .line 4753
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Cannot call clear() after build()."

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public clearEnvironment()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;
    .locals 2

    .line 4975
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;->-$$Nest$fputhasEnvironment(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;Z)V

    .line 4976
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;

    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;->-$$Nest$fputenvironment_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;)V

    return-object p0
.end method

.method public clearLaunchedBy()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;
    .locals 2

    .line 4880
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;->-$$Nest$fputhasLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;Z)V

    .line 4881
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;->HOME:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;->-$$Nest$fputlaunchedBy_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)V

    return-object p0
.end method

.method public clearMode()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;
    .locals 2

    .line 4901
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;->-$$Nest$fputhasMode(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;Z)V

    .line 4902
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;

    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;->getMode()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;->-$$Nest$fputmode_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;Ljava/lang/String;)V

    return-object p0
.end method

.method public clearSetting()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;
    .locals 2

    .line 4938
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;->-$$Nest$fputhasSetting(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;Z)V

    .line 4939
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;

    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;->-$$Nest$fputsetting_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;)V

    return-object p0
.end method

.method public bridge synthetic clone()Lcom/google/protobuf/AbstractMessageLite$Builder;
    .locals 0

    .line 4733
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic clone()Lcom/google/protobuf/GeneratedMessageLite$Builder;
    .locals 0

    .line 4733
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic clone()Lcom/google/protobuf/MessageLite$Builder;
    .locals 0

    .line 4733
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;

    move-result-object p0

    return-object p0
.end method

.method public clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;
    .locals 1

    .line 4761
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->create()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;

    move-result-object v0

    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;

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

    .line 4733
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getDefaultInstanceForType()Lcom/google/protobuf/GeneratedMessageLite;
    .locals 0

    .line 4733
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getDefaultInstanceForType()Lcom/google/protobuf/MessageLite;
    .locals 0

    .line 4733
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;

    move-result-object p0

    return-object p0
.end method

.method public getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;
    .locals 0

    .line 4765
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;

    move-result-object p0

    return-object p0
.end method

.method public getEnvironment()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;
    .locals 0

    .line 4948
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;->getEnvironment()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    move-result-object p0

    return-object p0
.end method

.method public getLaunchedBy()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;
    .locals 0

    .line 4869
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;->getLaunchedBy()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    move-result-object p0

    return-object p0
.end method

.method public getMode()Ljava/lang/String;
    .locals 0

    .line 4890
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;->getMode()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getSetting()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;
    .locals 0

    .line 4911
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;->getSetting()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    move-result-object p0

    return-object p0
.end method

.method public hasEnvironment()Z
    .locals 0

    .line 4945
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;->hasEnvironment()Z

    move-result p0

    return p0
.end method

.method public hasLaunchedBy()Z
    .locals 0

    .line 4866
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;->hasLaunchedBy()Z

    move-result p0

    return p0
.end method

.method public hasMode()Z
    .locals 0

    .line 4887
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;->hasMode()Z

    move-result p0

    return p0
.end method

.method public hasSetting()Z
    .locals 0

    .line 4908
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;->hasSetting()Z

    move-result p0

    return p0
.end method

.method protected bridge synthetic internalGetResult()Lcom/google/protobuf/GeneratedMessageLite;
    .locals 0

    .line 4733
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->internalGetResult()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;

    move-result-object p0

    return-object p0
.end method

.method protected internalGetResult()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;
    .locals 0

    .line 4748
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;

    return-object p0
.end method

.method public isInitialized()Z
    .locals 0

    .line 4769
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;->isInitialized()Z

    move-result p0

    return p0
.end method

.method public mergeEnvironment(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;
    .locals 2

    .line 4964
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;

    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;->hasEnvironment()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;

    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;->-$$Nest$fgetenvironment_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    move-result-object v0

    .line 4965
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    move-result-object v1

    if-eq v0, v1, :cond_0

    .line 4966
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;

    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;->-$$Nest$fgetenvironment_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    move-result-object v1

    .line 4967
    invoke-static {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->newBuilder(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;->-$$Nest$fputenvironment_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;)V

    goto :goto_0

    .line 4969
    :cond_0
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;->-$$Nest$fputenvironment_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;)V

    .line 4971
    :goto_0
    iget-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;->-$$Nest$fputhasEnvironment(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;Z)V

    return-object p0
.end method

.method public bridge synthetic mergeFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/google/protobuf/AbstractMessageLite$Builder;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 4733
    invoke-virtual {p0, p1, p2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->mergeFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic mergeFrom(Lcom/google/protobuf/GeneratedMessageLite;)Lcom/google/protobuf/GeneratedMessageLite$Builder;
    .locals 0

    .line 4733
    check-cast p1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;

    invoke-virtual {p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;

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

    .line 4733
    invoke-virtual {p0, p1, p2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->mergeFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;

    move-result-object p0

    return-object p0
.end method

.method public mergeFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 4819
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

    if-eq v0, v1, :cond_1

    .line 4824
    invoke-virtual {p0, p1, p2, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->parseUnknownField(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;I)Z

    move-result v0

    if-nez v0, :cond_0

    return-object p0

    .line 4851
    :cond_1
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    move-result-object v0

    .line 4852
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->hasEnvironment()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 4853
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->getEnvironment()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    .line 4855
    :cond_2
    invoke-virtual {p1, v0, p2}, Lcom/google/protobuf/CodedInputStream;->readMessage(Lcom/google/protobuf/MessageLite$Builder;Lcom/google/protobuf/ExtensionRegistryLite;)V

    .line 4856
    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->setEnvironment(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;

    goto :goto_0

    .line 4842
    :cond_3
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    move-result-object v0

    .line 4843
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->hasSetting()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 4844
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->getSetting()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    .line 4846
    :cond_4
    invoke-virtual {p1, v0, p2}, Lcom/google/protobuf/CodedInputStream;->readMessage(Lcom/google/protobuf/MessageLite$Builder;Lcom/google/protobuf/ExtensionRegistryLite;)V

    .line 4847
    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->setSetting(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;

    goto :goto_0

    .line 4838
    :cond_5
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->setMode(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;

    goto :goto_0

    .line 4830
    :cond_6
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readEnum()I

    move-result v0

    .line 4831
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;->valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 4833
    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->setLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;

    goto :goto_0

    :cond_7
    return-object p0
.end method

.method public mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;
    .locals 1

    .line 4798
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;

    move-result-object v0

    if-ne p1, v0, :cond_0

    return-object p0

    .line 4799
    :cond_0
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;->hasLaunchedBy()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 4800
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;->getLaunchedBy()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->setLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;

    .line 4802
    :cond_1
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;->hasMode()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 4803
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;->getMode()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->setMode(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;

    .line 4805
    :cond_2
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;->hasSetting()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 4806
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;->getSetting()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->mergeSetting(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;

    .line 4808
    :cond_3
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;->hasEnvironment()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 4809
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;->getEnvironment()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->mergeEnvironment(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;

    :cond_4
    return-object p0
.end method

.method public mergeSetting(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;
    .locals 2

    .line 4927
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;

    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;->hasSetting()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;

    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;->-$$Nest$fgetsetting_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    move-result-object v0

    .line 4928
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    move-result-object v1

    if-eq v0, v1, :cond_0

    .line 4929
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;

    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;->-$$Nest$fgetsetting_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    move-result-object v1

    .line 4930
    invoke-static {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->newBuilder(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;->-$$Nest$fputsetting_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;)V

    goto :goto_0

    .line 4932
    :cond_0
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;->-$$Nest$fputsetting_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;)V

    .line 4934
    :goto_0
    iget-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;->-$$Nest$fputhasSetting(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;Z)V

    return-object p0
.end method

.method public setEnvironment(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;
    .locals 2

    .line 4959
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;->-$$Nest$fputhasEnvironment(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;Z)V

    .line 4960
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;

    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;->-$$Nest$fputenvironment_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;)V

    return-object p0
.end method

.method public setEnvironment(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;
    .locals 2

    .line 4952
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4954
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;->-$$Nest$fputhasEnvironment(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;Z)V

    .line 4955
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;->-$$Nest$fputenvironment_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;)V

    return-object p0
.end method

.method public setLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;
    .locals 2

    .line 4873
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4875
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;->-$$Nest$fputhasLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;Z)V

    .line 4876
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;->-$$Nest$fputlaunchedBy_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)V

    return-object p0
.end method

.method public setMode(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;
    .locals 2

    .line 4894
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4896
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;->-$$Nest$fputhasMode(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;Z)V

    .line 4897
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;->-$$Nest$fputmode_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;Ljava/lang/String;)V

    return-object p0
.end method

.method public setSetting(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;
    .locals 2

    .line 4922
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;->-$$Nest$fputhasSetting(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;Z)V

    .line 4923
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;

    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;->-$$Nest$fputsetting_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;)V

    return-object p0
.end method

.method public setSetting(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;
    .locals 2

    .line 4915
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4917
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;->-$$Nest$fputhasSetting(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;Z)V

    .line 4918
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;->-$$Nest$fputsetting_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;)V

    return-object p0
.end method
