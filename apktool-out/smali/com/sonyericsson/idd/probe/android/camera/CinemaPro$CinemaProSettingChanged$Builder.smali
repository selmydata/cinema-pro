.class public final Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;
.super Lcom/google/protobuf/GeneratedMessageLite$Builder;
.source "CinemaPro.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/protobuf/GeneratedMessageLite$Builder<",
        "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;",
        "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;",
        ">;"
    }
.end annotation


# instance fields
.field private result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;


# direct methods
.method static bridge synthetic -$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;
    .locals 0

    invoke-direct {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->buildParsed()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smcreate()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;
    .locals 1

    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->create()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;

    move-result-object v0

    return-object v0
.end method

.method private constructor <init>()V
    .locals 0

    .line 5299
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;-><init>()V

    return-void
.end method

.method private buildParsed()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 5340
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 5344
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    move-result-object p0

    return-object p0

    .line 5341
    :cond_0
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->newUninitializedMessageException(Lcom/google/protobuf/MessageLite;)Lcom/google/protobuf/UninitializedMessageException;

    move-result-object p0

    .line 5342
    invoke-virtual {p0}, Lcom/google/protobuf/UninitializedMessageException;->asInvalidProtocolBufferException()Lcom/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method private static create()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;
    .locals 3

    .line 5302
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;

    invoke-direct {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;-><init>()V

    .line 5303
    new-instance v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;-><init>(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged-IA;)V

    iput-object v1, v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    return-object v0
.end method


# virtual methods
.method public bridge synthetic build()Lcom/google/protobuf/MessageLite;
    .locals 0

    .line 5293
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    move-result-object p0

    return-object p0
.end method

.method public build()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;
    .locals 1

    .line 5332
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 5333
    :cond_0
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->newUninitializedMessageException(Lcom/google/protobuf/MessageLite;)Lcom/google/protobuf/UninitializedMessageException;

    move-result-object p0

    throw p0

    .line 5335
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic buildPartial()Lcom/google/protobuf/MessageLite;
    .locals 0

    .line 5293
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    move-result-object p0

    return-object p0
.end method

.method public buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;
    .locals 2

    .line 5348
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 5353
    iput-object v1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    return-object v0

    .line 5349
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "build() has already been called on this Builder."

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public bridge synthetic clear()Lcom/google/protobuf/MessageLite$Builder;
    .locals 0

    .line 5293
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->clear()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;

    move-result-object p0

    return-object p0
.end method

.method public clear()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;
    .locals 2

    .line 5312
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    if-eqz v0, :cond_0

    .line 5316
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;-><init>(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged-IA;)V

    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    return-object p0

    .line 5313
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Cannot call clear() after build()."

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public clearAction()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;
    .locals 2

    .line 5564
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->-$$Nest$fputhasAction(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;Z)V

    .line 5565
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeSettingAction;->SET:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeSettingAction;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->-$$Nest$fputaction_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeSettingAction;)V

    return-object p0
.end method

.method public clearAfter()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;
    .locals 2

    .line 5543
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->-$$Nest$fputhasAfter(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;Z)V

    .line 5544
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->getAfter()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->-$$Nest$fputafter_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;Ljava/lang/String;)V

    return-object p0
.end method

.method public clearBefore()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;
    .locals 2

    .line 5522
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->-$$Nest$fputhasBefore(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;Z)V

    .line 5523
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->getBefore()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->-$$Nest$fputbefore_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;Ljava/lang/String;)V

    return-object p0
.end method

.method public clearChangeLocation()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;
    .locals 2

    .line 5585
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->-$$Nest$fputhasChangeLocation(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;Z)V

    .line 5586
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;->MENU:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->-$$Nest$fputchangeLocation_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;)V

    return-object p0
.end method

.method public clearLaunchedBy()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;
    .locals 2

    .line 5459
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->-$$Nest$fputhasLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;Z)V

    .line 5460
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;->HOME:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->-$$Nest$fputlaunchedBy_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)V

    return-object p0
.end method

.method public clearMode()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;
    .locals 2

    .line 5480
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->-$$Nest$fputhasMode(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;Z)V

    .line 5481
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->getMode()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->-$$Nest$fputmode_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;Ljava/lang/String;)V

    return-object p0
.end method

.method public clearSetting()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;
    .locals 2

    .line 5501
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->-$$Nest$fputhasSetting(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;Z)V

    .line 5502
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->getSetting()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->-$$Nest$fputsetting_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;Ljava/lang/String;)V

    return-object p0
.end method

.method public bridge synthetic clone()Lcom/google/protobuf/AbstractMessageLite$Builder;
    .locals 0

    .line 5293
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic clone()Lcom/google/protobuf/GeneratedMessageLite$Builder;
    .locals 0

    .line 5293
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic clone()Lcom/google/protobuf/MessageLite$Builder;
    .locals 0

    .line 5293
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;

    move-result-object p0

    return-object p0
.end method

.method public clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;
    .locals 1

    .line 5321
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->create()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;

    move-result-object v0

    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;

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

    .line 5293
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;

    move-result-object p0

    return-object p0
.end method

.method public getAction()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeSettingAction;
    .locals 0

    .line 5553
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->getAction()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeSettingAction;

    move-result-object p0

    return-object p0
.end method

.method public getAfter()Ljava/lang/String;
    .locals 0

    .line 5532
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->getAfter()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getBefore()Ljava/lang/String;
    .locals 0

    .line 5511
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->getBefore()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getChangeLocation()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;
    .locals 0

    .line 5574
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->getChangeLocation()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getDefaultInstanceForType()Lcom/google/protobuf/GeneratedMessageLite;
    .locals 0

    .line 5293
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getDefaultInstanceForType()Lcom/google/protobuf/MessageLite;
    .locals 0

    .line 5293
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    move-result-object p0

    return-object p0
.end method

.method public getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;
    .locals 0

    .line 5325
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    move-result-object p0

    return-object p0
.end method

.method public getLaunchedBy()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;
    .locals 0

    .line 5448
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->getLaunchedBy()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    move-result-object p0

    return-object p0
.end method

.method public getMode()Ljava/lang/String;
    .locals 0

    .line 5469
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->getMode()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getSetting()Ljava/lang/String;
    .locals 0

    .line 5490
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->getSetting()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public hasAction()Z
    .locals 0

    .line 5550
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->hasAction()Z

    move-result p0

    return p0
.end method

.method public hasAfter()Z
    .locals 0

    .line 5529
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->hasAfter()Z

    move-result p0

    return p0
.end method

.method public hasBefore()Z
    .locals 0

    .line 5508
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->hasBefore()Z

    move-result p0

    return p0
.end method

.method public hasChangeLocation()Z
    .locals 0

    .line 5571
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->hasChangeLocation()Z

    move-result p0

    return p0
.end method

.method public hasLaunchedBy()Z
    .locals 0

    .line 5445
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->hasLaunchedBy()Z

    move-result p0

    return p0
.end method

.method public hasMode()Z
    .locals 0

    .line 5466
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->hasMode()Z

    move-result p0

    return p0
.end method

.method public hasSetting()Z
    .locals 0

    .line 5487
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->hasSetting()Z

    move-result p0

    return p0
.end method

.method protected bridge synthetic internalGetResult()Lcom/google/protobuf/GeneratedMessageLite;
    .locals 0

    .line 5293
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->internalGetResult()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    move-result-object p0

    return-object p0
.end method

.method protected internalGetResult()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;
    .locals 0

    .line 5308
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    return-object p0
.end method

.method public isInitialized()Z
    .locals 0

    .line 5329
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->isInitialized()Z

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

    .line 5293
    invoke-virtual {p0, p1, p2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->mergeFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic mergeFrom(Lcom/google/protobuf/GeneratedMessageLite;)Lcom/google/protobuf/GeneratedMessageLite$Builder;
    .locals 0

    .line 5293
    check-cast p1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    invoke-virtual {p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;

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

    .line 5293
    invoke-virtual {p0, p1, p2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->mergeFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;

    move-result-object p0

    return-object p0
.end method

.method public mergeFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 5388
    :cond_0
    :goto_0
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readTag()I

    move-result v0

    if-eqz v0, :cond_8

    const/16 v1, 0x8

    if-eq v0, v1, :cond_7

    const/16 v1, 0x12

    if-eq v0, v1, :cond_6

    const/16 v1, 0x1a

    if-eq v0, v1, :cond_5

    const/16 v1, 0x22

    if-eq v0, v1, :cond_4

    const/16 v1, 0x2a

    if-eq v0, v1, :cond_3

    const/16 v1, 0x30

    if-eq v0, v1, :cond_2

    const/16 v1, 0x38

    if-eq v0, v1, :cond_1

    .line 5393
    invoke-virtual {p0, p1, p2, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->parseUnknownField(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;I)Z

    move-result v0

    if-nez v0, :cond_0

    return-object p0

    .line 5431
    :cond_1
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readEnum()I

    move-result v0

    .line 5432
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;->valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 5434
    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->setChangeLocation(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;

    goto :goto_0

    .line 5423
    :cond_2
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readEnum()I

    move-result v0

    .line 5424
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeSettingAction;->valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeSettingAction;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 5426
    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->setAction(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeSettingAction;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;

    goto :goto_0

    .line 5419
    :cond_3
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->setAfter(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;

    goto :goto_0

    .line 5415
    :cond_4
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->setBefore(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;

    goto :goto_0

    .line 5411
    :cond_5
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->setSetting(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;

    goto :goto_0

    .line 5407
    :cond_6
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->setMode(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;

    goto :goto_0

    .line 5399
    :cond_7
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readEnum()I

    move-result v0

    .line 5400
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;->valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 5402
    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->setLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;

    goto :goto_0

    :cond_8
    return-object p0
.end method

.method public mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;
    .locals 1

    .line 5358
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    move-result-object v0

    if-ne p1, v0, :cond_0

    return-object p0

    .line 5359
    :cond_0
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->hasLaunchedBy()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 5360
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->getLaunchedBy()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->setLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;

    .line 5362
    :cond_1
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->hasMode()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 5363
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->getMode()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->setMode(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;

    .line 5365
    :cond_2
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->hasSetting()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 5366
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->getSetting()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->setSetting(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;

    .line 5368
    :cond_3
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->hasBefore()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 5369
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->getBefore()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->setBefore(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;

    .line 5371
    :cond_4
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->hasAfter()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 5372
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->getAfter()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->setAfter(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;

    .line 5374
    :cond_5
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->hasAction()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 5375
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->getAction()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeSettingAction;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->setAction(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeSettingAction;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;

    .line 5377
    :cond_6
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->hasChangeLocation()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 5378
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->getChangeLocation()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->setChangeLocation(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;

    :cond_7
    return-object p0
.end method

.method public setAction(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeSettingAction;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;
    .locals 2

    .line 5557
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5559
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->-$$Nest$fputhasAction(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;Z)V

    .line 5560
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->-$$Nest$fputaction_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeSettingAction;)V

    return-object p0
.end method

.method public setAfter(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;
    .locals 2

    .line 5536
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5538
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->-$$Nest$fputhasAfter(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;Z)V

    .line 5539
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->-$$Nest$fputafter_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;Ljava/lang/String;)V

    return-object p0
.end method

.method public setBefore(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;
    .locals 2

    .line 5515
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5517
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->-$$Nest$fputhasBefore(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;Z)V

    .line 5518
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->-$$Nest$fputbefore_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;Ljava/lang/String;)V

    return-object p0
.end method

.method public setChangeLocation(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;
    .locals 2

    .line 5578
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5580
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->-$$Nest$fputhasChangeLocation(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;Z)V

    .line 5581
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->-$$Nest$fputchangeLocation_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;)V

    return-object p0
.end method

.method public setLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;
    .locals 2

    .line 5452
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5454
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->-$$Nest$fputhasLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;Z)V

    .line 5455
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->-$$Nest$fputlaunchedBy_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)V

    return-object p0
.end method

.method public setMode(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;
    .locals 2

    .line 5473
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5475
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->-$$Nest$fputhasMode(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;Z)V

    .line 5476
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->-$$Nest$fputmode_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;Ljava/lang/String;)V

    return-object p0
.end method

.method public setSetting(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;
    .locals 2

    .line 5494
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5496
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->-$$Nest$fputhasSetting(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;Z)V

    .line 5497
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->-$$Nest$fputsetting_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;Ljava/lang/String;)V

    return-object p0
.end method
