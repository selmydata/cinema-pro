.class public final Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;
.super Lcom/google/protobuf/GeneratedMessageLite$Builder;
.source "CinemaPro.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/protobuf/GeneratedMessageLite$Builder<",
        "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;",
        "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;",
        ">;"
    }
.end annotation


# instance fields
.field private result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;


# direct methods
.method static bridge synthetic -$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;
    .locals 0

    invoke-direct {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->buildParsed()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smcreate()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;
    .locals 1

    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->create()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;

    move-result-object v0

    return-object v0
.end method

.method private constructor <init>()V
    .locals 0

    .line 9062
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;-><init>()V

    return-void
.end method

.method private buildParsed()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 9103
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 9107
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;

    move-result-object p0

    return-object p0

    .line 9104
    :cond_0
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;

    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->newUninitializedMessageException(Lcom/google/protobuf/MessageLite;)Lcom/google/protobuf/UninitializedMessageException;

    move-result-object p0

    .line 9105
    invoke-virtual {p0}, Lcom/google/protobuf/UninitializedMessageException;->asInvalidProtocolBufferException()Lcom/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method private static create()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;
    .locals 3

    .line 9065
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;

    invoke-direct {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;-><init>()V

    .line 9066
    new-instance v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;-><init>(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged-IA;)V

    iput-object v1, v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;

    return-object v0
.end method


# virtual methods
.method public bridge synthetic build()Lcom/google/protobuf/MessageLite;
    .locals 0

    .line 9056
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;

    move-result-object p0

    return-object p0
.end method

.method public build()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;
    .locals 1

    .line 9095
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 9096
    :cond_0
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;

    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->newUninitializedMessageException(Lcom/google/protobuf/MessageLite;)Lcom/google/protobuf/UninitializedMessageException;

    move-result-object p0

    throw p0

    .line 9098
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic buildPartial()Lcom/google/protobuf/MessageLite;
    .locals 0

    .line 9056
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;

    move-result-object p0

    return-object p0
.end method

.method public buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;
    .locals 2

    .line 9111
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 9116
    iput-object v1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;

    return-object v0

    .line 9112
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "build() has already been called on this Builder."

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public bridge synthetic clear()Lcom/google/protobuf/MessageLite$Builder;
    .locals 0

    .line 9056
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->clear()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;

    move-result-object p0

    return-object p0
.end method

.method public clear()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;
    .locals 2

    .line 9075
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;

    if-eqz v0, :cond_0

    .line 9079
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;-><init>(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged-IA;)V

    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;

    return-object p0

    .line 9076
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Cannot call clear() after build()."

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public clearAfKey()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;
    .locals 2

    .line 9239
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;->-$$Nest$fputhasAfKey(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;Z)V

    .line 9240
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;->POS_A:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;->-$$Nest$fputafKey_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;)V

    return-object p0
.end method

.method public clearIsRecording()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;
    .locals 2

    .line 9257
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;->-$$Nest$fputhasIsRecording(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;Z)V

    .line 9258
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;->-$$Nest$fputisRecording_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;Z)V

    return-object p0
.end method

.method public clearLaunchedBy()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;
    .locals 2

    .line 9197
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;->-$$Nest$fputhasLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;Z)V

    .line 9198
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;->HOME:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;->-$$Nest$fputlaunchedBy_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)V

    return-object p0
.end method

.method public clearMode()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;
    .locals 2

    .line 9218
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;->-$$Nest$fputhasMode(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;Z)V

    .line 9219
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;

    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;->getMode()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;->-$$Nest$fputmode_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;Ljava/lang/String;)V

    return-object p0
.end method

.method public bridge synthetic clone()Lcom/google/protobuf/AbstractMessageLite$Builder;
    .locals 0

    .line 9056
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic clone()Lcom/google/protobuf/GeneratedMessageLite$Builder;
    .locals 0

    .line 9056
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic clone()Lcom/google/protobuf/MessageLite$Builder;
    .locals 0

    .line 9056
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;

    move-result-object p0

    return-object p0
.end method

.method public clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;
    .locals 1

    .line 9084
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->create()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;

    move-result-object v0

    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;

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

    .line 9056
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;

    move-result-object p0

    return-object p0
.end method

.method public getAfKey()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;
    .locals 0

    .line 9228
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;->getAfKey()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getDefaultInstanceForType()Lcom/google/protobuf/GeneratedMessageLite;
    .locals 0

    .line 9056
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getDefaultInstanceForType()Lcom/google/protobuf/MessageLite;
    .locals 0

    .line 9056
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;

    move-result-object p0

    return-object p0
.end method

.method public getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;
    .locals 0

    .line 9088
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;

    move-result-object p0

    return-object p0
.end method

.method public getIsRecording()Z
    .locals 0

    .line 9249
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;->getIsRecording()Z

    move-result p0

    return p0
.end method

.method public getLaunchedBy()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;
    .locals 0

    .line 9186
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;->getLaunchedBy()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    move-result-object p0

    return-object p0
.end method

.method public getMode()Ljava/lang/String;
    .locals 0

    .line 9207
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;->getMode()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public hasAfKey()Z
    .locals 0

    .line 9225
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;->hasAfKey()Z

    move-result p0

    return p0
.end method

.method public hasIsRecording()Z
    .locals 0

    .line 9246
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;->hasIsRecording()Z

    move-result p0

    return p0
.end method

.method public hasLaunchedBy()Z
    .locals 0

    .line 9183
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;->hasLaunchedBy()Z

    move-result p0

    return p0
.end method

.method public hasMode()Z
    .locals 0

    .line 9204
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;->hasMode()Z

    move-result p0

    return p0
.end method

.method protected bridge synthetic internalGetResult()Lcom/google/protobuf/GeneratedMessageLite;
    .locals 0

    .line 9056
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->internalGetResult()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;

    move-result-object p0

    return-object p0
.end method

.method protected internalGetResult()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;
    .locals 0

    .line 9071
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;

    return-object p0
.end method

.method public isInitialized()Z
    .locals 0

    .line 9092
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;->isInitialized()Z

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

    .line 9056
    invoke-virtual {p0, p1, p2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->mergeFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic mergeFrom(Lcom/google/protobuf/GeneratedMessageLite;)Lcom/google/protobuf/GeneratedMessageLite$Builder;
    .locals 0

    .line 9056
    check-cast p1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;

    invoke-virtual {p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;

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

    .line 9056
    invoke-virtual {p0, p1, p2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->mergeFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;

    move-result-object p0

    return-object p0
.end method

.method public mergeFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 9142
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

    .line 9147
    invoke-virtual {p0, p1, p2, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->parseUnknownField(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;I)Z

    move-result v0

    if-nez v0, :cond_0

    return-object p0

    .line 9173
    :cond_1
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readBool()Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->setIsRecording(Z)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;

    goto :goto_0

    .line 9165
    :cond_2
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readEnum()I

    move-result v0

    .line 9166
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;->valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 9168
    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->setAfKey(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;

    goto :goto_0

    .line 9161
    :cond_3
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->setMode(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;

    goto :goto_0

    .line 9153
    :cond_4
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readEnum()I

    move-result v0

    .line 9154
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;->valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 9156
    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->setLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;

    goto :goto_0

    :cond_5
    return-object p0
.end method

.method public mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;
    .locals 1

    .line 9121
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;

    move-result-object v0

    if-ne p1, v0, :cond_0

    return-object p0

    .line 9122
    :cond_0
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;->hasLaunchedBy()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 9123
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;->getLaunchedBy()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->setLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;

    .line 9125
    :cond_1
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;->hasMode()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 9126
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;->getMode()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->setMode(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;

    .line 9128
    :cond_2
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;->hasAfKey()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 9129
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;->getAfKey()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->setAfKey(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;

    .line 9131
    :cond_3
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;->hasIsRecording()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 9132
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;->getIsRecording()Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->setIsRecording(Z)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;

    :cond_4
    return-object p0
.end method

.method public setAfKey(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;
    .locals 2

    .line 9232
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 9234
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;->-$$Nest$fputhasAfKey(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;Z)V

    .line 9235
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;->-$$Nest$fputafKey_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;)V

    return-object p0
.end method

.method public setIsRecording(Z)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;
    .locals 2

    .line 9252
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;->-$$Nest$fputhasIsRecording(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;Z)V

    .line 9253
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;->-$$Nest$fputisRecording_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;Z)V

    return-object p0
.end method

.method public setLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;
    .locals 2

    .line 9190
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 9192
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;->-$$Nest$fputhasLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;Z)V

    .line 9193
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;->-$$Nest$fputlaunchedBy_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)V

    return-object p0
.end method

.method public setMode(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;
    .locals 2

    .line 9211
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 9213
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;->-$$Nest$fputhasMode(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;Z)V

    .line 9214
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;->-$$Nest$fputmode_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;Ljava/lang/String;)V

    return-object p0
.end method
