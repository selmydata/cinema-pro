.class public final Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;
.super Lcom/google/protobuf/GeneratedMessageLite$Builder;
.source "CinemaPro.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/protobuf/GeneratedMessageLite$Builder<",
        "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;",
        "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;",
        ">;"
    }
.end annotation


# instance fields
.field private result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;


# direct methods
.method static bridge synthetic -$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;
    .locals 0

    invoke-direct {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->buildParsed()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smcreate()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;
    .locals 1

    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->create()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;

    move-result-object v0

    return-object v0
.end method

.method private constructor <init>()V
    .locals 0

    .line 7941
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;-><init>()V

    return-void
.end method

.method private buildParsed()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 7982
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 7986
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;

    move-result-object p0

    return-object p0

    .line 7983
    :cond_0
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;

    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->newUninitializedMessageException(Lcom/google/protobuf/MessageLite;)Lcom/google/protobuf/UninitializedMessageException;

    move-result-object p0

    .line 7984
    invoke-virtual {p0}, Lcom/google/protobuf/UninitializedMessageException;->asInvalidProtocolBufferException()Lcom/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method private static create()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;
    .locals 3

    .line 7944
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;

    invoke-direct {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;-><init>()V

    .line 7945
    new-instance v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;-><init>(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed-IA;)V

    iput-object v1, v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;

    return-object v0
.end method


# virtual methods
.method public bridge synthetic build()Lcom/google/protobuf/MessageLite;
    .locals 0

    .line 7935
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;

    move-result-object p0

    return-object p0
.end method

.method public build()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;
    .locals 1

    .line 7974
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 7975
    :cond_0
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;

    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->newUninitializedMessageException(Lcom/google/protobuf/MessageLite;)Lcom/google/protobuf/UninitializedMessageException;

    move-result-object p0

    throw p0

    .line 7977
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic buildPartial()Lcom/google/protobuf/MessageLite;
    .locals 0

    .line 7935
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;

    move-result-object p0

    return-object p0
.end method

.method public buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;
    .locals 2

    .line 7990
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 7995
    iput-object v1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;

    return-object v0

    .line 7991
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "build() has already been called on this Builder."

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public bridge synthetic clear()Lcom/google/protobuf/MessageLite$Builder;
    .locals 0

    .line 7935
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->clear()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;

    move-result-object p0

    return-object p0
.end method

.method public clear()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;
    .locals 2

    .line 7954
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;

    if-eqz v0, :cond_0

    .line 7958
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;-><init>(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed-IA;)V

    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;

    return-object p0

    .line 7955
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Cannot call clear() after build()."

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public clearEnvironment()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;
    .locals 2

    .line 8177
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;->-$$Nest$fputhasEnvironment(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;Z)V

    .line 8178
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;

    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;->-$$Nest$fputenvironment_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;)V

    return-object p0
.end method

.method public clearLaunchedBy()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;
    .locals 2

    .line 8082
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;->-$$Nest$fputhasLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;Z)V

    .line 8083
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;->HOME:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;->-$$Nest$fputlaunchedBy_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)V

    return-object p0
.end method

.method public clearMode()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;
    .locals 2

    .line 8103
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;->-$$Nest$fputhasMode(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;Z)V

    .line 8104
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;

    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;->getMode()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;->-$$Nest$fputmode_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;Ljava/lang/String;)V

    return-object p0
.end method

.method public clearSetting()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;
    .locals 2

    .line 8140
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;->-$$Nest$fputhasSetting(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;Z)V

    .line 8141
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;

    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;->-$$Nest$fputsetting_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;)V

    return-object p0
.end method

.method public bridge synthetic clone()Lcom/google/protobuf/AbstractMessageLite$Builder;
    .locals 0

    .line 7935
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic clone()Lcom/google/protobuf/GeneratedMessageLite$Builder;
    .locals 0

    .line 7935
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic clone()Lcom/google/protobuf/MessageLite$Builder;
    .locals 0

    .line 7935
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;

    move-result-object p0

    return-object p0
.end method

.method public clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;
    .locals 1

    .line 7963
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->create()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;

    move-result-object v0

    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;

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

    .line 7935
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getDefaultInstanceForType()Lcom/google/protobuf/GeneratedMessageLite;
    .locals 0

    .line 7935
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getDefaultInstanceForType()Lcom/google/protobuf/MessageLite;
    .locals 0

    .line 7935
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;

    move-result-object p0

    return-object p0
.end method

.method public getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;
    .locals 0

    .line 7967
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;

    move-result-object p0

    return-object p0
.end method

.method public getEnvironment()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;
    .locals 0

    .line 8150
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;->getEnvironment()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    move-result-object p0

    return-object p0
.end method

.method public getLaunchedBy()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;
    .locals 0

    .line 8071
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;->getLaunchedBy()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    move-result-object p0

    return-object p0
.end method

.method public getMode()Ljava/lang/String;
    .locals 0

    .line 8092
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;->getMode()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getSetting()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;
    .locals 0

    .line 8113
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;->getSetting()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    move-result-object p0

    return-object p0
.end method

.method public hasEnvironment()Z
    .locals 0

    .line 8147
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;->hasEnvironment()Z

    move-result p0

    return p0
.end method

.method public hasLaunchedBy()Z
    .locals 0

    .line 8068
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;->hasLaunchedBy()Z

    move-result p0

    return p0
.end method

.method public hasMode()Z
    .locals 0

    .line 8089
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;->hasMode()Z

    move-result p0

    return p0
.end method

.method public hasSetting()Z
    .locals 0

    .line 8110
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;->hasSetting()Z

    move-result p0

    return p0
.end method

.method protected bridge synthetic internalGetResult()Lcom/google/protobuf/GeneratedMessageLite;
    .locals 0

    .line 7935
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->internalGetResult()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;

    move-result-object p0

    return-object p0
.end method

.method protected internalGetResult()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;
    .locals 0

    .line 7950
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;

    return-object p0
.end method

.method public isInitialized()Z
    .locals 0

    .line 7971
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;->isInitialized()Z

    move-result p0

    return p0
.end method

.method public mergeEnvironment(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;
    .locals 2

    .line 8166
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;

    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;->hasEnvironment()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;

    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;->-$$Nest$fgetenvironment_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    move-result-object v0

    .line 8167
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    move-result-object v1

    if-eq v0, v1, :cond_0

    .line 8168
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;

    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;->-$$Nest$fgetenvironment_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    move-result-object v1

    .line 8169
    invoke-static {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->newBuilder(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;->-$$Nest$fputenvironment_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;)V

    goto :goto_0

    .line 8171
    :cond_0
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;->-$$Nest$fputenvironment_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;)V

    .line 8173
    :goto_0
    iget-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;->-$$Nest$fputhasEnvironment(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;Z)V

    return-object p0
.end method

.method public bridge synthetic mergeFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/google/protobuf/AbstractMessageLite$Builder;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 7935
    invoke-virtual {p0, p1, p2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->mergeFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic mergeFrom(Lcom/google/protobuf/GeneratedMessageLite;)Lcom/google/protobuf/GeneratedMessageLite$Builder;
    .locals 0

    .line 7935
    check-cast p1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;

    invoke-virtual {p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;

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

    .line 7935
    invoke-virtual {p0, p1, p2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->mergeFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;

    move-result-object p0

    return-object p0
.end method

.method public mergeFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 8021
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

    .line 8026
    invoke-virtual {p0, p1, p2, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->parseUnknownField(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;I)Z

    move-result v0

    if-nez v0, :cond_0

    return-object p0

    .line 8053
    :cond_1
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    move-result-object v0

    .line 8054
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->hasEnvironment()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 8055
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->getEnvironment()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    .line 8057
    :cond_2
    invoke-virtual {p1, v0, p2}, Lcom/google/protobuf/CodedInputStream;->readMessage(Lcom/google/protobuf/MessageLite$Builder;Lcom/google/protobuf/ExtensionRegistryLite;)V

    .line 8058
    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->setEnvironment(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;

    goto :goto_0

    .line 8044
    :cond_3
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    move-result-object v0

    .line 8045
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->hasSetting()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 8046
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->getSetting()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    .line 8048
    :cond_4
    invoke-virtual {p1, v0, p2}, Lcom/google/protobuf/CodedInputStream;->readMessage(Lcom/google/protobuf/MessageLite$Builder;Lcom/google/protobuf/ExtensionRegistryLite;)V

    .line 8049
    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->setSetting(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;

    goto :goto_0

    .line 8040
    :cond_5
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->setMode(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;

    goto :goto_0

    .line 8032
    :cond_6
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readEnum()I

    move-result v0

    .line 8033
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;->valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 8035
    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->setLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;

    goto :goto_0

    :cond_7
    return-object p0
.end method

.method public mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;
    .locals 1

    .line 8000
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;

    move-result-object v0

    if-ne p1, v0, :cond_0

    return-object p0

    .line 8001
    :cond_0
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;->hasLaunchedBy()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 8002
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;->getLaunchedBy()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->setLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;

    .line 8004
    :cond_1
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;->hasMode()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 8005
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;->getMode()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->setMode(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;

    .line 8007
    :cond_2
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;->hasSetting()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 8008
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;->getSetting()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->mergeSetting(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;

    .line 8010
    :cond_3
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;->hasEnvironment()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 8011
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;->getEnvironment()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->mergeEnvironment(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;

    :cond_4
    return-object p0
.end method

.method public mergeSetting(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;
    .locals 2

    .line 8129
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;

    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;->hasSetting()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;

    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;->-$$Nest$fgetsetting_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    move-result-object v0

    .line 8130
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    move-result-object v1

    if-eq v0, v1, :cond_0

    .line 8131
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;

    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;->-$$Nest$fgetsetting_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    move-result-object v1

    .line 8132
    invoke-static {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->newBuilder(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;->-$$Nest$fputsetting_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;)V

    goto :goto_0

    .line 8134
    :cond_0
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;->-$$Nest$fputsetting_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;)V

    .line 8136
    :goto_0
    iget-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;->-$$Nest$fputhasSetting(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;Z)V

    return-object p0
.end method

.method public setEnvironment(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;
    .locals 2

    .line 8161
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;->-$$Nest$fputhasEnvironment(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;Z)V

    .line 8162
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;

    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;->-$$Nest$fputenvironment_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;)V

    return-object p0
.end method

.method public setEnvironment(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;
    .locals 2

    .line 8154
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8156
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;->-$$Nest$fputhasEnvironment(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;Z)V

    .line 8157
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;->-$$Nest$fputenvironment_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;)V

    return-object p0
.end method

.method public setLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;
    .locals 2

    .line 8075
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8077
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;->-$$Nest$fputhasLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;Z)V

    .line 8078
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;->-$$Nest$fputlaunchedBy_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)V

    return-object p0
.end method

.method public setMode(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;
    .locals 2

    .line 8096
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8098
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;->-$$Nest$fputhasMode(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;Z)V

    .line 8099
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;->-$$Nest$fputmode_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;Ljava/lang/String;)V

    return-object p0
.end method

.method public setSetting(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;
    .locals 2

    .line 8124
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;->-$$Nest$fputhasSetting(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;Z)V

    .line 8125
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;

    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;->-$$Nest$fputsetting_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;)V

    return-object p0
.end method

.method public setSetting(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;
    .locals 2

    .line 8117
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8119
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;->-$$Nest$fputhasSetting(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;Z)V

    .line 8120
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;->-$$Nest$fputsetting_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;)V

    return-object p0
.end method
