.class public final Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;
.super Lcom/google/protobuf/GeneratedMessageLite$Builder;
.source "CinemaPro.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/protobuf/GeneratedMessageLite$Builder<",
        "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;",
        "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;",
        ">;"
    }
.end annotation


# instance fields
.field private result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;


# direct methods
.method static bridge synthetic -$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;
    .locals 0

    invoke-direct {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->buildParsed()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smcreate()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;
    .locals 1

    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->create()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;

    move-result-object v0

    return-object v0
.end method

.method private constructor <init>()V
    .locals 0

    .line 5865
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;-><init>()V

    return-void
.end method

.method private buildParsed()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 5906
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 5910
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    move-result-object p0

    return-object p0

    .line 5907
    :cond_0
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->newUninitializedMessageException(Lcom/google/protobuf/MessageLite;)Lcom/google/protobuf/UninitializedMessageException;

    move-result-object p0

    .line 5908
    invoke-virtual {p0}, Lcom/google/protobuf/UninitializedMessageException;->asInvalidProtocolBufferException()Lcom/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method private static create()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;
    .locals 3

    .line 5868
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;

    invoke-direct {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;-><init>()V

    .line 5869
    new-instance v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;-><init>(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError-IA;)V

    iput-object v1, v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    return-object v0
.end method


# virtual methods
.method public bridge synthetic build()Lcom/google/protobuf/MessageLite;
    .locals 0

    .line 5859
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    move-result-object p0

    return-object p0
.end method

.method public build()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;
    .locals 1

    .line 5898
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 5899
    :cond_0
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->newUninitializedMessageException(Lcom/google/protobuf/MessageLite;)Lcom/google/protobuf/UninitializedMessageException;

    move-result-object p0

    throw p0

    .line 5901
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic buildPartial()Lcom/google/protobuf/MessageLite;
    .locals 0

    .line 5859
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    move-result-object p0

    return-object p0
.end method

.method public buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;
    .locals 2

    .line 5914
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 5919
    iput-object v1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    return-object v0

    .line 5915
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "build() has already been called on this Builder."

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public bridge synthetic clear()Lcom/google/protobuf/MessageLite$Builder;
    .locals 0

    .line 5859
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->clear()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;

    move-result-object p0

    return-object p0
.end method

.method public clear()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;
    .locals 2

    .line 5878
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    if-eqz v0, :cond_0

    .line 5882
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;-><init>(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError-IA;)V

    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    return-object p0

    .line 5879
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Cannot call clear() after build()."

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public clearAction()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;
    .locals 2

    .line 6046
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->-$$Nest$fputhasAction(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;Z)V

    .line 6047
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;->FAIL_TO_START:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->-$$Nest$fputaction_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;)V

    return-object p0
.end method

.method public clearLabel()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;
    .locals 2

    .line 6067
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->-$$Nest$fputhasLabel(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;Z)V

    .line 6068
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorLabel;->DURING_PREVIEW:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorLabel;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->-$$Nest$fputlabel_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorLabel;)V

    return-object p0
.end method

.method public clearLaunchedBy()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;
    .locals 2

    .line 6004
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->-$$Nest$fputhasLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;Z)V

    .line 6005
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;->HOME:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->-$$Nest$fputlaunchedBy_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)V

    return-object p0
.end method

.method public clearMode()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;
    .locals 2

    .line 6025
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->-$$Nest$fputhasMode(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;Z)V

    .line 6026
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->getMode()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->-$$Nest$fputmode_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;Ljava/lang/String;)V

    return-object p0
.end method

.method public bridge synthetic clone()Lcom/google/protobuf/AbstractMessageLite$Builder;
    .locals 0

    .line 5859
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic clone()Lcom/google/protobuf/GeneratedMessageLite$Builder;
    .locals 0

    .line 5859
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic clone()Lcom/google/protobuf/MessageLite$Builder;
    .locals 0

    .line 5859
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;

    move-result-object p0

    return-object p0
.end method

.method public clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;
    .locals 1

    .line 5887
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->create()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;

    move-result-object v0

    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;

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

    .line 5859
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;

    move-result-object p0

    return-object p0
.end method

.method public getAction()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;
    .locals 0

    .line 6035
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->getAction()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getDefaultInstanceForType()Lcom/google/protobuf/GeneratedMessageLite;
    .locals 0

    .line 5859
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getDefaultInstanceForType()Lcom/google/protobuf/MessageLite;
    .locals 0

    .line 5859
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    move-result-object p0

    return-object p0
.end method

.method public getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;
    .locals 0

    .line 5891
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    move-result-object p0

    return-object p0
.end method

.method public getLabel()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorLabel;
    .locals 0

    .line 6056
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->getLabel()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorLabel;

    move-result-object p0

    return-object p0
.end method

.method public getLaunchedBy()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;
    .locals 0

    .line 5993
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->getLaunchedBy()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    move-result-object p0

    return-object p0
.end method

.method public getMode()Ljava/lang/String;
    .locals 0

    .line 6014
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->getMode()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public hasAction()Z
    .locals 0

    .line 6032
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->hasAction()Z

    move-result p0

    return p0
.end method

.method public hasLabel()Z
    .locals 0

    .line 6053
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->hasLabel()Z

    move-result p0

    return p0
.end method

.method public hasLaunchedBy()Z
    .locals 0

    .line 5990
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->hasLaunchedBy()Z

    move-result p0

    return p0
.end method

.method public hasMode()Z
    .locals 0

    .line 6011
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->hasMode()Z

    move-result p0

    return p0
.end method

.method protected bridge synthetic internalGetResult()Lcom/google/protobuf/GeneratedMessageLite;
    .locals 0

    .line 5859
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->internalGetResult()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    move-result-object p0

    return-object p0
.end method

.method protected internalGetResult()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;
    .locals 0

    .line 5874
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    return-object p0
.end method

.method public isInitialized()Z
    .locals 0

    .line 5895
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->isInitialized()Z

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

    .line 5859
    invoke-virtual {p0, p1, p2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->mergeFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic mergeFrom(Lcom/google/protobuf/GeneratedMessageLite;)Lcom/google/protobuf/GeneratedMessageLite$Builder;
    .locals 0

    .line 5859
    check-cast p1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    invoke-virtual {p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;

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

    .line 5859
    invoke-virtual {p0, p1, p2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->mergeFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;

    move-result-object p0

    return-object p0
.end method

.method public mergeFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 5945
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

    .line 5950
    invoke-virtual {p0, p1, p2, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->parseUnknownField(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;I)Z

    move-result v0

    if-nez v0, :cond_0

    return-object p0

    .line 5976
    :cond_1
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readEnum()I

    move-result v0

    .line 5977
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorLabel;->valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorLabel;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 5979
    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->setLabel(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorLabel;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;

    goto :goto_0

    .line 5968
    :cond_2
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readEnum()I

    move-result v0

    .line 5969
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;->valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 5971
    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->setAction(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;

    goto :goto_0

    .line 5964
    :cond_3
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->setMode(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;

    goto :goto_0

    .line 5956
    :cond_4
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readEnum()I

    move-result v0

    .line 5957
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;->valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 5959
    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->setLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;

    goto :goto_0

    :cond_5
    return-object p0
.end method

.method public mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;
    .locals 1

    .line 5924
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    move-result-object v0

    if-ne p1, v0, :cond_0

    return-object p0

    .line 5925
    :cond_0
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->hasLaunchedBy()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 5926
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->getLaunchedBy()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->setLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;

    .line 5928
    :cond_1
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->hasMode()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 5929
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->getMode()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->setMode(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;

    .line 5931
    :cond_2
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->hasAction()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 5932
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->getAction()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->setAction(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;

    .line 5934
    :cond_3
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->hasLabel()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 5935
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->getLabel()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorLabel;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->setLabel(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorLabel;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;

    :cond_4
    return-object p0
.end method

.method public setAction(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;
    .locals 2

    .line 6039
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6041
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->-$$Nest$fputhasAction(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;Z)V

    .line 6042
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->-$$Nest$fputaction_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;)V

    return-object p0
.end method

.method public setLabel(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorLabel;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;
    .locals 2

    .line 6060
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6062
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->-$$Nest$fputhasLabel(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;Z)V

    .line 6063
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->-$$Nest$fputlabel_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorLabel;)V

    return-object p0
.end method

.method public setLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;
    .locals 2

    .line 5997
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5999
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->-$$Nest$fputhasLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;Z)V

    .line 6000
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->-$$Nest$fputlaunchedBy_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)V

    return-object p0
.end method

.method public setMode(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;
    .locals 2

    .line 6018
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6020
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->-$$Nest$fputhasMode(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;Z)V

    .line 6021
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->-$$Nest$fputmode_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;Ljava/lang/String;)V

    return-object p0
.end method
