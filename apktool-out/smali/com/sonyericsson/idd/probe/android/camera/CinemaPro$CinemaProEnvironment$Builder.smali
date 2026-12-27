.class public final Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;
.super Lcom/google/protobuf/GeneratedMessageLite$Builder;
.source "CinemaPro.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/protobuf/GeneratedMessageLite$Builder<",
        "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;",
        "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;",
        ">;"
    }
.end annotation


# instance fields
.field private result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;


# direct methods
.method static bridge synthetic -$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;
    .locals 0

    invoke-direct {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->buildParsed()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smcreate()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;
    .locals 1

    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->create()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    move-result-object v0

    return-object v0
.end method

.method private constructor <init>()V
    .locals 0

    .line 3376
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;-><init>()V

    return-void
.end method

.method private buildParsed()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 3417
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3421
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    move-result-object p0

    return-object p0

    .line 3418
    :cond_0
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->newUninitializedMessageException(Lcom/google/protobuf/MessageLite;)Lcom/google/protobuf/UninitializedMessageException;

    move-result-object p0

    .line 3419
    invoke-virtual {p0}, Lcom/google/protobuf/UninitializedMessageException;->asInvalidProtocolBufferException()Lcom/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method private static create()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;
    .locals 3

    .line 3379
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    invoke-direct {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;-><init>()V

    .line 3380
    new-instance v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;-><init>(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment-IA;)V

    iput-object v1, v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    return-object v0
.end method


# virtual methods
.method public bridge synthetic build()Lcom/google/protobuf/MessageLite;
    .locals 0

    .line 3370
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    move-result-object p0

    return-object p0
.end method

.method public build()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;
    .locals 1

    .line 3409
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 3410
    :cond_0
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->newUninitializedMessageException(Lcom/google/protobuf/MessageLite;)Lcom/google/protobuf/UninitializedMessageException;

    move-result-object p0

    throw p0

    .line 3412
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic buildPartial()Lcom/google/protobuf/MessageLite;
    .locals 0

    .line 3370
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    move-result-object p0

    return-object p0
.end method

.method public buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;
    .locals 2

    .line 3425
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 3430
    iput-object v1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    return-object v0

    .line 3426
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "build() has already been called on this Builder."

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public bridge synthetic clear()Lcom/google/protobuf/MessageLite$Builder;
    .locals 0

    .line 3370
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->clear()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    move-result-object p0

    return-object p0
.end method

.method public clear()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;
    .locals 2

    .line 3389
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    if-eqz v0, :cond_0

    .line 3393
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;-><init>(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment-IA;)V

    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    return-object p0

    .line 3390
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Cannot call clear() after build()."

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public clearAwbLock()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;
    .locals 2

    .line 3564
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->-$$Nest$fputhasAwbLock(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;Z)V

    .line 3565
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->ON:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->-$$Nest$fputawbLock_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)V

    return-object p0
.end method

.method public clearCaptureTrigger()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;
    .locals 2

    .line 3702
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->-$$Nest$fputhasCaptureTrigger(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;Z)V

    .line 3703
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;->SW_BUTTON:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->-$$Nest$fputcaptureTrigger_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;)V

    return-object p0
.end method

.method public clearHistogram()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;
    .locals 2

    .line 3585
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->-$$Nest$fputhasHistogram(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;Z)V

    .line 3586
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->getHistogram()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->-$$Nest$fputhistogram_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;Ljava/lang/String;)V

    return-object p0
.end method

.method public clearIsDialogShown()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;
    .locals 2

    .line 3720
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->-$$Nest$fputhasIsDialogShown(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;Z)V

    .line 3721
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->-$$Nest$fputisDialogShown_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;Z)V

    return-object p0
.end method

.method public clearIsFavorite()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;
    .locals 2

    .line 3624
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->-$$Nest$fputhasIsFavorite(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;Z)V

    .line 3625
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->-$$Nest$fputisFavorite_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;Z)V

    return-object p0
.end method

.method public clearLongFrames()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;
    .locals 2

    .line 3606
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->-$$Nest$fputhasLongFrames(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;Z)V

    .line 3607
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->getLongFrames()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->-$$Nest$fputlongFrames_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;Ljava/lang/String;)V

    return-object p0
.end method

.method public clearPullFocus()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;
    .locals 2

    .line 3642
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->-$$Nest$fputhasPullFocus(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;Z)V

    .line 3643
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->-$$Nest$fputpullFocus_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;I)V

    return-object p0
.end method

.method public clearRecTime()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;
    .locals 2

    .line 3660
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->-$$Nest$fputhasRecTime(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;Z)V

    .line 3661
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->-$$Nest$fputrecTime_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;I)V

    return-object p0
.end method

.method public clearStopFactor()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;
    .locals 2

    .line 3681
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->-$$Nest$fputhasStopFactor(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;Z)V

    .line 3682
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;->USER_STOP:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->-$$Nest$fputstopFactor_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;)V

    return-object p0
.end method

.method public clearZoom()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;
    .locals 2

    .line 3741
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->-$$Nest$fputhasZoom(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;Z)V

    .line 3742
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->getZoom()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->-$$Nest$fputzoom_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;Ljava/lang/String;)V

    return-object p0
.end method

.method public clearZoomTimes()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;
    .locals 2

    .line 3759
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->-$$Nest$fputhasZoomTimes(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;Z)V

    .line 3760
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->-$$Nest$fputzoomTimes_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;I)V

    return-object p0
.end method

.method public bridge synthetic clone()Lcom/google/protobuf/AbstractMessageLite$Builder;
    .locals 0

    .line 3370
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic clone()Lcom/google/protobuf/GeneratedMessageLite$Builder;
    .locals 0

    .line 3370
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic clone()Lcom/google/protobuf/MessageLite$Builder;
    .locals 0

    .line 3370
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    move-result-object p0

    return-object p0
.end method

.method public clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;
    .locals 1

    .line 3398
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->create()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    move-result-object v0

    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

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

    .line 3370
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    move-result-object p0

    return-object p0
.end method

.method public getAwbLock()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;
    .locals 0

    .line 3553
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->getAwbLock()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    move-result-object p0

    return-object p0
.end method

.method public getCaptureTrigger()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;
    .locals 0

    .line 3691
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->getCaptureTrigger()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getDefaultInstanceForType()Lcom/google/protobuf/GeneratedMessageLite;
    .locals 0

    .line 3370
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getDefaultInstanceForType()Lcom/google/protobuf/MessageLite;
    .locals 0

    .line 3370
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    move-result-object p0

    return-object p0
.end method

.method public getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;
    .locals 0

    .line 3402
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    move-result-object p0

    return-object p0
.end method

.method public getHistogram()Ljava/lang/String;
    .locals 0

    .line 3574
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->getHistogram()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getIsDialogShown()Z
    .locals 0

    .line 3712
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->getIsDialogShown()Z

    move-result p0

    return p0
.end method

.method public getIsFavorite()Z
    .locals 0

    .line 3616
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->getIsFavorite()Z

    move-result p0

    return p0
.end method

.method public getLongFrames()Ljava/lang/String;
    .locals 0

    .line 3595
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->getLongFrames()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getPullFocus()I
    .locals 0

    .line 3634
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->getPullFocus()I

    move-result p0

    return p0
.end method

.method public getRecTime()I
    .locals 0

    .line 3652
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->getRecTime()I

    move-result p0

    return p0
.end method

.method public getStopFactor()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;
    .locals 0

    .line 3670
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->getStopFactor()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;

    move-result-object p0

    return-object p0
.end method

.method public getZoom()Ljava/lang/String;
    .locals 0

    .line 3730
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->getZoom()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getZoomTimes()I
    .locals 0

    .line 3751
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->getZoomTimes()I

    move-result p0

    return p0
.end method

.method public hasAwbLock()Z
    .locals 0

    .line 3550
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasAwbLock()Z

    move-result p0

    return p0
.end method

.method public hasCaptureTrigger()Z
    .locals 0

    .line 3688
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasCaptureTrigger()Z

    move-result p0

    return p0
.end method

.method public hasHistogram()Z
    .locals 0

    .line 3571
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasHistogram()Z

    move-result p0

    return p0
.end method

.method public hasIsDialogShown()Z
    .locals 0

    .line 3709
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasIsDialogShown()Z

    move-result p0

    return p0
.end method

.method public hasIsFavorite()Z
    .locals 0

    .line 3613
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasIsFavorite()Z

    move-result p0

    return p0
.end method

.method public hasLongFrames()Z
    .locals 0

    .line 3592
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasLongFrames()Z

    move-result p0

    return p0
.end method

.method public hasPullFocus()Z
    .locals 0

    .line 3631
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasPullFocus()Z

    move-result p0

    return p0
.end method

.method public hasRecTime()Z
    .locals 0

    .line 3649
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasRecTime()Z

    move-result p0

    return p0
.end method

.method public hasStopFactor()Z
    .locals 0

    .line 3667
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasStopFactor()Z

    move-result p0

    return p0
.end method

.method public hasZoom()Z
    .locals 0

    .line 3727
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasZoom()Z

    move-result p0

    return p0
.end method

.method public hasZoomTimes()Z
    .locals 0

    .line 3748
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasZoomTimes()Z

    move-result p0

    return p0
.end method

.method protected bridge synthetic internalGetResult()Lcom/google/protobuf/GeneratedMessageLite;
    .locals 0

    .line 3370
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->internalGetResult()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    move-result-object p0

    return-object p0
.end method

.method protected internalGetResult()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;
    .locals 0

    .line 3385
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    return-object p0
.end method

.method public isInitialized()Z
    .locals 0

    .line 3406
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->isInitialized()Z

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

    .line 3370
    invoke-virtual {p0, p1, p2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->mergeFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic mergeFrom(Lcom/google/protobuf/GeneratedMessageLite;)Lcom/google/protobuf/GeneratedMessageLite$Builder;
    .locals 0

    .line 3370
    check-cast p1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    invoke-virtual {p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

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

    .line 3370
    invoke-virtual {p0, p1, p2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->mergeFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    move-result-object p0

    return-object p0
.end method

.method public mergeFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3477
    :cond_0
    :goto_0
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readTag()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    .line 3482
    invoke-virtual {p0, p1, p2, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->parseUnknownField(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;I)Z

    move-result v0

    if-nez v0, :cond_0

    return-object p0

    .line 3540
    :sswitch_0
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readInt32()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->setZoomTimes(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    goto :goto_0

    .line 3536
    :sswitch_1
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->setZoom(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    goto :goto_0

    .line 3532
    :sswitch_2
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readBool()Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->setIsDialogShown(Z)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    goto :goto_0

    .line 3524
    :sswitch_3
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readEnum()I

    move-result v0

    .line 3525
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;->valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 3527
    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->setCaptureTrigger(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    goto :goto_0

    .line 3516
    :sswitch_4
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readEnum()I

    move-result v0

    .line 3517
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;->valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 3519
    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->setStopFactor(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    goto :goto_0

    .line 3512
    :sswitch_5
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readInt32()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->setRecTime(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    goto :goto_0

    .line 3508
    :sswitch_6
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readInt32()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->setPullFocus(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    goto :goto_0

    .line 3504
    :sswitch_7
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readBool()Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->setIsFavorite(Z)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    goto :goto_0

    .line 3500
    :sswitch_8
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->setLongFrames(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    goto :goto_0

    .line 3496
    :sswitch_9
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->setHistogram(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    goto :goto_0

    .line 3488
    :sswitch_a
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readEnum()I

    move-result v0

    .line 3489
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 3491
    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->setAwbLock(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    goto :goto_0

    :sswitch_b
    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_b
        0x8 -> :sswitch_a
        0x12 -> :sswitch_9
        0x1a -> :sswitch_8
        0x20 -> :sswitch_7
        0x28 -> :sswitch_6
        0x30 -> :sswitch_5
        0x38 -> :sswitch_4
        0x40 -> :sswitch_3
        0x48 -> :sswitch_2
        0x52 -> :sswitch_1
        0x58 -> :sswitch_0
    .end sparse-switch
.end method

.method public mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;
    .locals 1

    .line 3435
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    move-result-object v0

    if-ne p1, v0, :cond_0

    return-object p0

    .line 3436
    :cond_0
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasAwbLock()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 3437
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->getAwbLock()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->setAwbLock(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    .line 3439
    :cond_1
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasHistogram()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 3440
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->getHistogram()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->setHistogram(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    .line 3442
    :cond_2
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasLongFrames()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 3443
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->getLongFrames()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->setLongFrames(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    .line 3445
    :cond_3
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasIsFavorite()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 3446
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->getIsFavorite()Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->setIsFavorite(Z)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    .line 3448
    :cond_4
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasPullFocus()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 3449
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->getPullFocus()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->setPullFocus(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    .line 3451
    :cond_5
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasRecTime()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 3452
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->getRecTime()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->setRecTime(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    .line 3454
    :cond_6
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasStopFactor()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 3455
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->getStopFactor()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->setStopFactor(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    .line 3457
    :cond_7
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasCaptureTrigger()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 3458
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->getCaptureTrigger()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->setCaptureTrigger(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    .line 3460
    :cond_8
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasIsDialogShown()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 3461
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->getIsDialogShown()Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->setIsDialogShown(Z)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    .line 3463
    :cond_9
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasZoom()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 3464
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->getZoom()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->setZoom(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    .line 3466
    :cond_a
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->hasZoomTimes()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 3467
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->getZoomTimes()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->setZoomTimes(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    :cond_b
    return-object p0
.end method

.method public setAwbLock(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;
    .locals 2

    .line 3557
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 3559
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->-$$Nest$fputhasAwbLock(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;Z)V

    .line 3560
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->-$$Nest$fputawbLock_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)V

    return-object p0
.end method

.method public setCaptureTrigger(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;
    .locals 2

    .line 3695
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 3697
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->-$$Nest$fputhasCaptureTrigger(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;Z)V

    .line 3698
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->-$$Nest$fputcaptureTrigger_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;)V

    return-object p0
.end method

.method public setHistogram(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;
    .locals 2

    .line 3578
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 3580
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->-$$Nest$fputhasHistogram(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;Z)V

    .line 3581
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->-$$Nest$fputhistogram_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;Ljava/lang/String;)V

    return-object p0
.end method

.method public setIsDialogShown(Z)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;
    .locals 2

    .line 3715
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->-$$Nest$fputhasIsDialogShown(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;Z)V

    .line 3716
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->-$$Nest$fputisDialogShown_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;Z)V

    return-object p0
.end method

.method public setIsFavorite(Z)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;
    .locals 2

    .line 3619
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->-$$Nest$fputhasIsFavorite(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;Z)V

    .line 3620
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->-$$Nest$fputisFavorite_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;Z)V

    return-object p0
.end method

.method public setLongFrames(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;
    .locals 2

    .line 3599
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 3601
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->-$$Nest$fputhasLongFrames(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;Z)V

    .line 3602
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->-$$Nest$fputlongFrames_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;Ljava/lang/String;)V

    return-object p0
.end method

.method public setPullFocus(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;
    .locals 2

    .line 3637
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->-$$Nest$fputhasPullFocus(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;Z)V

    .line 3638
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->-$$Nest$fputpullFocus_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;I)V

    return-object p0
.end method

.method public setRecTime(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;
    .locals 2

    .line 3655
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->-$$Nest$fputhasRecTime(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;Z)V

    .line 3656
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->-$$Nest$fputrecTime_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;I)V

    return-object p0
.end method

.method public setStopFactor(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;
    .locals 2

    .line 3674
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 3676
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->-$$Nest$fputhasStopFactor(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;Z)V

    .line 3677
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->-$$Nest$fputstopFactor_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;)V

    return-object p0
.end method

.method public setZoom(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;
    .locals 2

    .line 3734
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 3736
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->-$$Nest$fputhasZoom(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;Z)V

    .line 3737
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->-$$Nest$fputzoom_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;Ljava/lang/String;)V

    return-object p0
.end method

.method public setZoomTimes(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;
    .locals 2

    .line 3754
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->-$$Nest$fputhasZoomTimes(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;Z)V

    .line 3755
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->-$$Nest$fputzoomTimes_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;I)V

    return-object p0
.end method
