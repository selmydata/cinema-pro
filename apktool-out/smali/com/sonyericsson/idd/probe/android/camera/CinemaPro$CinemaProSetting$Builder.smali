.class public final Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
.super Lcom/google/protobuf/GeneratedMessageLite$Builder;
.source "CinemaPro.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/protobuf/GeneratedMessageLite$Builder<",
        "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;",
        "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;",
        ">;"
    }
.end annotation


# instance fields
.field private result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;


# direct methods
.method static bridge synthetic -$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;
    .locals 0

    invoke-direct {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->buildParsed()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smcreate()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 1

    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->create()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    move-result-object v0

    return-object v0
.end method

.method private constructor <init>()V
    .locals 0

    .line 1865
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;-><init>()V

    return-void
.end method

.method private buildParsed()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 1906
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1910
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    move-result-object p0

    return-object p0

    .line 1907
    :cond_0
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->newUninitializedMessageException(Lcom/google/protobuf/MessageLite;)Lcom/google/protobuf/UninitializedMessageException;

    move-result-object p0

    .line 1908
    invoke-virtual {p0}, Lcom/google/protobuf/UninitializedMessageException;->asInvalidProtocolBufferException()Lcom/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method private static create()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 3

    .line 1868
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    invoke-direct {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;-><init>()V

    .line 1869
    new-instance v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;-><init>(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting-IA;)V

    iput-object v1, v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    return-object v0
.end method


# virtual methods
.method public bridge synthetic build()Lcom/google/protobuf/MessageLite;
    .locals 0

    .line 1859
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    move-result-object p0

    return-object p0
.end method

.method public build()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;
    .locals 1

    .line 1898
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1899
    :cond_0
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->newUninitializedMessageException(Lcom/google/protobuf/MessageLite;)Lcom/google/protobuf/UninitializedMessageException;

    move-result-object p0

    throw p0

    .line 1901
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic buildPartial()Lcom/google/protobuf/MessageLite;
    .locals 0

    .line 1859
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    move-result-object p0

    return-object p0
.end method

.method public buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;
    .locals 2

    .line 1914
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 1919
    iput-object v1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    return-object v0

    .line 1915
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "build() has already been called on this Builder."

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public bridge synthetic clear()Lcom/google/protobuf/MessageLite$Builder;
    .locals 0

    .line 1859
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->clear()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    move-result-object p0

    return-object p0
.end method

.method public clear()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 1878
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    if-eqz v0, :cond_0

    .line 1882
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;-><init>(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting-IA;)V

    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    return-object p0

    .line 1879
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Cannot call clear() after build()."

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public clearAudioLevel()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2314
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasAudioLevel(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2315
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$AudioLevel;->LEVEL_0:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$AudioLevel;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputaudioLevel_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$AudioLevel;)V

    return-object p0
.end method

.method public clearCameraKey()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2650
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasCameraKey(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2651
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$CameraKey;->CAMERAKEY_RECORDING:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$CameraKey;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputcameraKey_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$CameraKey;)V

    return-object p0
.end method

.method public clearDestinationToSave()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2713
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasDestinationToSave(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2714
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$DestinationToSave;->EMMC:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$DestinationToSave;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputdestinationToSave_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$DestinationToSave;)V

    return-object p0
.end method

.method public clearDisp()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 3004
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasDisp(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 3005
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->ON:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputdisp_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)V

    return-object p0
.end method

.method public clearFocusMarker()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2356
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasFocusMarker(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2357
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->ON:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputfocusMarker_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)V

    return-object p0
.end method

.method public clearFocusRange()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2377
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasFocusRange(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2378
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getFocusRange()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputfocusRange_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Ljava/lang/String;)V

    return-object p0
.end method

.method public clearFps()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2398
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasFps(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2399
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Fps;->FPS_24:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Fps;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputfps_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Fps;)V

    return-object p0
.end method

.method public clearFrameLine()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2335
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasFrameLine(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2336
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;->_2_39_1:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputframeLine_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;)V

    return-object p0
.end method

.method public clearGridLine()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2419
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasGridLine(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2420
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->ON:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputgridLine_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)V

    return-object p0
.end method

.method public clearHdrQuality()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2818
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasHdrQuality(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2819
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$HdrQuality;->HIGH:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$HdrQuality;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhdrQuality_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$HdrQuality;)V

    return-object p0
.end method

.method public clearHistogram()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2983
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasHistogram(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2984
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->ON:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhistogram_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)V

    return-object p0
.end method

.method public clearHorizontalLevelMeter()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2440
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasHorizontalLevelMeter(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2441
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->ON:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhorizontalLevelMeter_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)V

    return-object p0
.end method

.method public clearIris()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2776
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasIris(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2777
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iris;->F_1_6:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iris;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputiris_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iris;)V

    return-object p0
.end method

.method public clearIso()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2461
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasIso(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2462
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;->ISO_AUTO:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputiso_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;)V

    return-object p0
.end method

.method public clearLens()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2482
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasLens(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2483
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;->LENS_1:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputlens_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;)V

    return-object p0
.end method

.method public clearLook()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2503
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasLook(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2504
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Look;->LOOK_01:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Look;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputlook_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Look;)V

    return-object p0
.end method

.method public clearMeteredManual()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2524
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasMeteredManual(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2525
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->ON:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputmeteredManual_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)V

    return-object p0
.end method

.method public clearMic()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2734
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasMic(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2735
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;->INTERNAL:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputmic_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;)V

    return-object p0
.end method

.method public clearPeaking()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2920
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasPeaking(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2921
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->ON:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputpeaking_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)V

    return-object p0
.end method

.method public clearPeakingColor()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2941
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasPeakingColor(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2942
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;->WHITE:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputpeakingColor_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;)V

    return-object p0
.end method

.method public clearRecordButtonPosition()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2671
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasRecordButtonPosition(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2672
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;->LOWER:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputrecordButtonPosition_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;)V

    return-object p0
.end method

.method public clearRemainingMemory()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2755
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasRemainingMemory(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2756
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RemainingMemory;->FILE_SIZE:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RemainingMemory;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputremainingMemory_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RemainingMemory;)V

    return-object p0
.end method

.method public clearShutterSpeed()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2566
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasShutterSpeed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2567
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;->SHUTTERSPEED_AUTO:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputshutterSpeed_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;)V

    return-object p0
.end method

.method public clearTalkback()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2962
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasTalkback(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2963
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->ON:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputtalkback_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)V

    return-object p0
.end method

.method public clearTemperature()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2836
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasTemperature(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2837
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputtemperature_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;I)V

    return-object p0
.end method

.method public clearTips()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2797
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasTips(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2798
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getTips()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputtips_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Ljava/lang/String;)V

    return-object p0
.end method

.method public clearVideoSize()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2545
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasVideoSize(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2546
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VideoSize;->_3840_1644:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VideoSize;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputvideoSize_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VideoSize;)V

    return-object p0
.end method

.method public clearVideoStabilizer()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2587
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasVideoStabilizer(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2588
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->ON:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputvideoStabilizer_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)V

    return-object p0
.end method

.method public clearVolumeKey()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2692
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasVolumeKey(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2693
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;->VOLUMEKEY_RECORDING:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputvolumeKey_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;)V

    return-object p0
.end method

.method public clearWhiteBalance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2608
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasWhiteBalance(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2609
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->CUSTOM:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputwhiteBalance_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;)V

    return-object p0
.end method

.method public clearWhiteBalanceAb()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2878
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasWhiteBalanceAb(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2879
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getWhiteBalanceAb()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputwhiteBalanceAb_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Ljava/lang/String;)V

    return-object p0
.end method

.method public clearWhiteBalanceGm()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2899
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasWhiteBalanceGm(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2900
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getWhiteBalanceGm()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputwhiteBalanceGm_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Ljava/lang/String;)V

    return-object p0
.end method

.method public clearWhiteBalanceMode()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2857
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasWhiteBalanceMode(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2858
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalanceMode;->PRESET:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalanceMode;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputwhiteBalanceMode_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalanceMode;)V

    return-object p0
.end method

.method public clearWindNoiseReduction()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2629
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasWindNoiseReduction(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2630
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getWindNoiseReduction()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputwindNoiseReduction_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Ljava/lang/String;)V

    return-object p0
.end method

.method public bridge synthetic clone()Lcom/google/protobuf/AbstractMessageLite$Builder;
    .locals 0

    .line 1859
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic clone()Lcom/google/protobuf/GeneratedMessageLite$Builder;
    .locals 0

    .line 1859
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic clone()Lcom/google/protobuf/MessageLite$Builder;
    .locals 0

    .line 1859
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    move-result-object p0

    return-object p0
.end method

.method public clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 1

    .line 1887
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->create()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    move-result-object v0

    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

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

    .line 1859
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    move-result-object p0

    return-object p0
.end method

.method public getAudioLevel()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$AudioLevel;
    .locals 0

    .line 2303
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getAudioLevel()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$AudioLevel;

    move-result-object p0

    return-object p0
.end method

.method public getCameraKey()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$CameraKey;
    .locals 0

    .line 2639
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getCameraKey()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$CameraKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getDefaultInstanceForType()Lcom/google/protobuf/GeneratedMessageLite;
    .locals 0

    .line 1859
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getDefaultInstanceForType()Lcom/google/protobuf/MessageLite;
    .locals 0

    .line 1859
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    move-result-object p0

    return-object p0
.end method

.method public getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;
    .locals 0

    .line 1891
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    move-result-object p0

    return-object p0
.end method

.method public getDestinationToSave()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$DestinationToSave;
    .locals 0

    .line 2702
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getDestinationToSave()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$DestinationToSave;

    move-result-object p0

    return-object p0
.end method

.method public getDisp()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;
    .locals 0

    .line 2993
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getDisp()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    move-result-object p0

    return-object p0
.end method

.method public getFocusMarker()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;
    .locals 0

    .line 2345
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getFocusMarker()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    move-result-object p0

    return-object p0
.end method

.method public getFocusRange()Ljava/lang/String;
    .locals 0

    .line 2366
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getFocusRange()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getFps()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Fps;
    .locals 0

    .line 2387
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getFps()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Fps;

    move-result-object p0

    return-object p0
.end method

.method public getFrameLine()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;
    .locals 0

    .line 2324
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getFrameLine()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;

    move-result-object p0

    return-object p0
.end method

.method public getGridLine()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;
    .locals 0

    .line 2408
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getGridLine()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    move-result-object p0

    return-object p0
.end method

.method public getHdrQuality()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$HdrQuality;
    .locals 0

    .line 2807
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getHdrQuality()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$HdrQuality;

    move-result-object p0

    return-object p0
.end method

.method public getHistogram()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;
    .locals 0

    .line 2972
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getHistogram()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    move-result-object p0

    return-object p0
.end method

.method public getHorizontalLevelMeter()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;
    .locals 0

    .line 2429
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getHorizontalLevelMeter()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    move-result-object p0

    return-object p0
.end method

.method public getIris()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iris;
    .locals 0

    .line 2765
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getIris()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iris;

    move-result-object p0

    return-object p0
.end method

.method public getIso()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;
    .locals 0

    .line 2450
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getIso()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;

    move-result-object p0

    return-object p0
.end method

.method public getLens()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;
    .locals 0

    .line 2471
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getLens()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;

    move-result-object p0

    return-object p0
.end method

.method public getLook()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Look;
    .locals 0

    .line 2492
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getLook()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Look;

    move-result-object p0

    return-object p0
.end method

.method public getMeteredManual()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;
    .locals 0

    .line 2513
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getMeteredManual()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    move-result-object p0

    return-object p0
.end method

.method public getMic()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;
    .locals 0

    .line 2723
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getMic()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;

    move-result-object p0

    return-object p0
.end method

.method public getPeaking()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;
    .locals 0

    .line 2909
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getPeaking()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    move-result-object p0

    return-object p0
.end method

.method public getPeakingColor()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;
    .locals 0

    .line 2930
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getPeakingColor()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;

    move-result-object p0

    return-object p0
.end method

.method public getRecordButtonPosition()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;
    .locals 0

    .line 2660
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getRecordButtonPosition()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;

    move-result-object p0

    return-object p0
.end method

.method public getRemainingMemory()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RemainingMemory;
    .locals 0

    .line 2744
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getRemainingMemory()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RemainingMemory;

    move-result-object p0

    return-object p0
.end method

.method public getShutterSpeed()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;
    .locals 0

    .line 2555
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getShutterSpeed()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;

    move-result-object p0

    return-object p0
.end method

.method public getTalkback()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;
    .locals 0

    .line 2951
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getTalkback()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    move-result-object p0

    return-object p0
.end method

.method public getTemperature()I
    .locals 0

    .line 2828
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getTemperature()I

    move-result p0

    return p0
.end method

.method public getTips()Ljava/lang/String;
    .locals 0

    .line 2786
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getTips()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getVideoSize()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VideoSize;
    .locals 0

    .line 2534
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getVideoSize()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VideoSize;

    move-result-object p0

    return-object p0
.end method

.method public getVideoStabilizer()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;
    .locals 0

    .line 2576
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getVideoStabilizer()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    move-result-object p0

    return-object p0
.end method

.method public getVolumeKey()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;
    .locals 0

    .line 2681
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getVolumeKey()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;

    move-result-object p0

    return-object p0
.end method

.method public getWhiteBalance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;
    .locals 0

    .line 2597
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getWhiteBalance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    move-result-object p0

    return-object p0
.end method

.method public getWhiteBalanceAb()Ljava/lang/String;
    .locals 0

    .line 2867
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getWhiteBalanceAb()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getWhiteBalanceGm()Ljava/lang/String;
    .locals 0

    .line 2888
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getWhiteBalanceGm()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getWhiteBalanceMode()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalanceMode;
    .locals 0

    .line 2846
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getWhiteBalanceMode()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalanceMode;

    move-result-object p0

    return-object p0
.end method

.method public getWindNoiseReduction()Ljava/lang/String;
    .locals 0

    .line 2618
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getWindNoiseReduction()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public hasAudioLevel()Z
    .locals 0

    .line 2300
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasAudioLevel()Z

    move-result p0

    return p0
.end method

.method public hasCameraKey()Z
    .locals 0

    .line 2636
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasCameraKey()Z

    move-result p0

    return p0
.end method

.method public hasDestinationToSave()Z
    .locals 0

    .line 2699
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasDestinationToSave()Z

    move-result p0

    return p0
.end method

.method public hasDisp()Z
    .locals 0

    .line 2990
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasDisp()Z

    move-result p0

    return p0
.end method

.method public hasFocusMarker()Z
    .locals 0

    .line 2342
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasFocusMarker()Z

    move-result p0

    return p0
.end method

.method public hasFocusRange()Z
    .locals 0

    .line 2363
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasFocusRange()Z

    move-result p0

    return p0
.end method

.method public hasFps()Z
    .locals 0

    .line 2384
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasFps()Z

    move-result p0

    return p0
.end method

.method public hasFrameLine()Z
    .locals 0

    .line 2321
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasFrameLine()Z

    move-result p0

    return p0
.end method

.method public hasGridLine()Z
    .locals 0

    .line 2405
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasGridLine()Z

    move-result p0

    return p0
.end method

.method public hasHdrQuality()Z
    .locals 0

    .line 2804
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasHdrQuality()Z

    move-result p0

    return p0
.end method

.method public hasHistogram()Z
    .locals 0

    .line 2969
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasHistogram()Z

    move-result p0

    return p0
.end method

.method public hasHorizontalLevelMeter()Z
    .locals 0

    .line 2426
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasHorizontalLevelMeter()Z

    move-result p0

    return p0
.end method

.method public hasIris()Z
    .locals 0

    .line 2762
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasIris()Z

    move-result p0

    return p0
.end method

.method public hasIso()Z
    .locals 0

    .line 2447
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasIso()Z

    move-result p0

    return p0
.end method

.method public hasLens()Z
    .locals 0

    .line 2468
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasLens()Z

    move-result p0

    return p0
.end method

.method public hasLook()Z
    .locals 0

    .line 2489
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasLook()Z

    move-result p0

    return p0
.end method

.method public hasMeteredManual()Z
    .locals 0

    .line 2510
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasMeteredManual()Z

    move-result p0

    return p0
.end method

.method public hasMic()Z
    .locals 0

    .line 2720
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasMic()Z

    move-result p0

    return p0
.end method

.method public hasPeaking()Z
    .locals 0

    .line 2906
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasPeaking()Z

    move-result p0

    return p0
.end method

.method public hasPeakingColor()Z
    .locals 0

    .line 2927
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasPeakingColor()Z

    move-result p0

    return p0
.end method

.method public hasRecordButtonPosition()Z
    .locals 0

    .line 2657
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasRecordButtonPosition()Z

    move-result p0

    return p0
.end method

.method public hasRemainingMemory()Z
    .locals 0

    .line 2741
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasRemainingMemory()Z

    move-result p0

    return p0
.end method

.method public hasShutterSpeed()Z
    .locals 0

    .line 2552
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasShutterSpeed()Z

    move-result p0

    return p0
.end method

.method public hasTalkback()Z
    .locals 0

    .line 2948
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasTalkback()Z

    move-result p0

    return p0
.end method

.method public hasTemperature()Z
    .locals 0

    .line 2825
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasTemperature()Z

    move-result p0

    return p0
.end method

.method public hasTips()Z
    .locals 0

    .line 2783
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasTips()Z

    move-result p0

    return p0
.end method

.method public hasVideoSize()Z
    .locals 0

    .line 2531
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasVideoSize()Z

    move-result p0

    return p0
.end method

.method public hasVideoStabilizer()Z
    .locals 0

    .line 2573
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasVideoStabilizer()Z

    move-result p0

    return p0
.end method

.method public hasVolumeKey()Z
    .locals 0

    .line 2678
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasVolumeKey()Z

    move-result p0

    return p0
.end method

.method public hasWhiteBalance()Z
    .locals 0

    .line 2594
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasWhiteBalance()Z

    move-result p0

    return p0
.end method

.method public hasWhiteBalanceAb()Z
    .locals 0

    .line 2864
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasWhiteBalanceAb()Z

    move-result p0

    return p0
.end method

.method public hasWhiteBalanceGm()Z
    .locals 0

    .line 2885
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasWhiteBalanceGm()Z

    move-result p0

    return p0
.end method

.method public hasWhiteBalanceMode()Z
    .locals 0

    .line 2843
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasWhiteBalanceMode()Z

    move-result p0

    return p0
.end method

.method public hasWindNoiseReduction()Z
    .locals 0

    .line 2615
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasWindNoiseReduction()Z

    move-result p0

    return p0
.end method

.method protected bridge synthetic internalGetResult()Lcom/google/protobuf/GeneratedMessageLite;
    .locals 0

    .line 1859
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->internalGetResult()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    move-result-object p0

    return-object p0
.end method

.method protected internalGetResult()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;
    .locals 0

    .line 1874
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    return-object p0
.end method

.method public isInitialized()Z
    .locals 0

    .line 1895
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->isInitialized()Z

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

    .line 1859
    invoke-virtual {p0, p1, p2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->mergeFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic mergeFrom(Lcom/google/protobuf/GeneratedMessageLite;)Lcom/google/protobuf/GeneratedMessageLite$Builder;
    .locals 0

    .line 1859
    check-cast p1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-virtual {p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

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

    .line 1859
    invoke-virtual {p0, p1, p2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->mergeFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    move-result-object p0

    return-object p0
.end method

.method public mergeFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2035
    :cond_0
    :goto_0
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readTag()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    .line 2040
    invoke-virtual {p0, p1, p2, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->parseUnknownField(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;I)Z

    move-result v0

    if-nez v0, :cond_0

    return-object p0

    .line 2286
    :sswitch_0
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readEnum()I

    move-result v0

    .line 2287
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2289
    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setDisp(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto :goto_0

    .line 2278
    :sswitch_1
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readEnum()I

    move-result v0

    .line 2279
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2281
    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setHistogram(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto :goto_0

    .line 2270
    :sswitch_2
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readEnum()I

    move-result v0

    .line 2271
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2273
    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setTalkback(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto :goto_0

    .line 2262
    :sswitch_3
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readEnum()I

    move-result v0

    .line 2263
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;->valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2265
    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setPeakingColor(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto :goto_0

    .line 2254
    :sswitch_4
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readEnum()I

    move-result v0

    .line 2255
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2257
    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setPeaking(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto :goto_0

    .line 2250
    :sswitch_5
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setWhiteBalanceGm(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto :goto_0

    .line 2246
    :sswitch_6
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setWhiteBalanceAb(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto :goto_0

    .line 2238
    :sswitch_7
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readEnum()I

    move-result v0

    .line 2239
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalanceMode;->valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalanceMode;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2241
    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setWhiteBalanceMode(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalanceMode;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto :goto_0

    .line 2234
    :sswitch_8
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readUInt32()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setTemperature(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto :goto_0

    .line 2226
    :sswitch_9
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readEnum()I

    move-result v0

    .line 2227
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$HdrQuality;->valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$HdrQuality;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2229
    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setHdrQuality(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$HdrQuality;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto/16 :goto_0

    .line 2222
    :sswitch_a
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setTips(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto/16 :goto_0

    .line 2214
    :sswitch_b
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readEnum()I

    move-result v0

    .line 2215
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iris;->valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iris;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2217
    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setIris(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iris;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto/16 :goto_0

    .line 2206
    :sswitch_c
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readEnum()I

    move-result v0

    .line 2207
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RemainingMemory;->valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RemainingMemory;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2209
    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setRemainingMemory(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RemainingMemory;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto/16 :goto_0

    .line 2198
    :sswitch_d
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readEnum()I

    move-result v0

    .line 2199
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;->valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2201
    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setMic(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto/16 :goto_0

    .line 2190
    :sswitch_e
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readEnum()I

    move-result v0

    .line 2191
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$DestinationToSave;->valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$DestinationToSave;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2193
    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setDestinationToSave(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$DestinationToSave;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto/16 :goto_0

    .line 2182
    :sswitch_f
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readEnum()I

    move-result v0

    .line 2183
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;->valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2185
    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setVolumeKey(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto/16 :goto_0

    .line 2174
    :sswitch_10
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readEnum()I

    move-result v0

    .line 2175
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;->valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2177
    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setRecordButtonPosition(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto/16 :goto_0

    .line 2166
    :sswitch_11
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readEnum()I

    move-result v0

    .line 2167
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$CameraKey;->valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$CameraKey;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2169
    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setCameraKey(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$CameraKey;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto/16 :goto_0

    .line 2162
    :sswitch_12
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setWindNoiseReduction(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto/16 :goto_0

    .line 2154
    :sswitch_13
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readEnum()I

    move-result v0

    .line 2155
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2157
    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setWhiteBalance(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto/16 :goto_0

    .line 2146
    :sswitch_14
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readEnum()I

    move-result v0

    .line 2147
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2149
    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setVideoStabilizer(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto/16 :goto_0

    .line 2138
    :sswitch_15
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readEnum()I

    move-result v0

    .line 2139
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;->valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2141
    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setShutterSpeed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto/16 :goto_0

    .line 2130
    :sswitch_16
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readEnum()I

    move-result v0

    .line 2131
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VideoSize;->valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VideoSize;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2133
    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setVideoSize(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VideoSize;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto/16 :goto_0

    .line 2122
    :sswitch_17
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readEnum()I

    move-result v0

    .line 2123
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2125
    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setMeteredManual(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto/16 :goto_0

    .line 2114
    :sswitch_18
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readEnum()I

    move-result v0

    .line 2115
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Look;->valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Look;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2117
    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setLook(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Look;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto/16 :goto_0

    .line 2106
    :sswitch_19
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readEnum()I

    move-result v0

    .line 2107
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;->valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2109
    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setLens(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto/16 :goto_0

    .line 2098
    :sswitch_1a
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readEnum()I

    move-result v0

    .line 2099
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;->valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2101
    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setIso(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto/16 :goto_0

    .line 2090
    :sswitch_1b
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readEnum()I

    move-result v0

    .line 2091
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2093
    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setHorizontalLevelMeter(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto/16 :goto_0

    .line 2082
    :sswitch_1c
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readEnum()I

    move-result v0

    .line 2083
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2085
    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setGridLine(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto/16 :goto_0

    .line 2074
    :sswitch_1d
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readEnum()I

    move-result v0

    .line 2075
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Fps;->valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Fps;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2077
    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setFps(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Fps;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto/16 :goto_0

    .line 2070
    :sswitch_1e
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setFocusRange(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto/16 :goto_0

    .line 2062
    :sswitch_1f
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readEnum()I

    move-result v0

    .line 2063
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2065
    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setFocusMarker(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto/16 :goto_0

    .line 2054
    :sswitch_20
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readEnum()I

    move-result v0

    .line 2055
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;->valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2057
    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setFrameLine(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto/16 :goto_0

    .line 2046
    :sswitch_21
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readEnum()I

    move-result v0

    .line 2047
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$AudioLevel;->valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$AudioLevel;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2049
    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setAudioLevel(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$AudioLevel;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto/16 :goto_0

    :sswitch_22
    return-object p0

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_22
        0x8 -> :sswitch_21
        0x10 -> :sswitch_20
        0x18 -> :sswitch_1f
        0x22 -> :sswitch_1e
        0x28 -> :sswitch_1d
        0x30 -> :sswitch_1c
        0x38 -> :sswitch_1b
        0x40 -> :sswitch_1a
        0x48 -> :sswitch_19
        0x50 -> :sswitch_18
        0x58 -> :sswitch_17
        0x60 -> :sswitch_16
        0x68 -> :sswitch_15
        0x70 -> :sswitch_14
        0x78 -> :sswitch_13
        0x82 -> :sswitch_12
        0x88 -> :sswitch_11
        0x90 -> :sswitch_10
        0x98 -> :sswitch_f
        0xa0 -> :sswitch_e
        0xa8 -> :sswitch_d
        0xb0 -> :sswitch_c
        0xb8 -> :sswitch_b
        0xc2 -> :sswitch_a
        0xc8 -> :sswitch_9
        0xd0 -> :sswitch_8
        0xd8 -> :sswitch_7
        0xe2 -> :sswitch_6
        0xea -> :sswitch_5
        0xf0 -> :sswitch_4
        0xf8 -> :sswitch_3
        0x100 -> :sswitch_2
        0x108 -> :sswitch_1
        0x110 -> :sswitch_0
    .end sparse-switch
.end method

.method public mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 1

    .line 1924
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    move-result-object v0

    if-ne p1, v0, :cond_0

    return-object p0

    .line 1925
    :cond_0
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasAudioLevel()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1926
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getAudioLevel()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$AudioLevel;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setAudioLevel(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$AudioLevel;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    .line 1928
    :cond_1
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasFrameLine()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1929
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getFrameLine()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setFrameLine(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    .line 1931
    :cond_2
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasFocusMarker()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1932
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getFocusMarker()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setFocusMarker(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    .line 1934
    :cond_3
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasFocusRange()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 1935
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getFocusRange()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setFocusRange(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    .line 1937
    :cond_4
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasFps()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 1938
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getFps()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Fps;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setFps(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Fps;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    .line 1940
    :cond_5
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasGridLine()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 1941
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getGridLine()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setGridLine(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    .line 1943
    :cond_6
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasHorizontalLevelMeter()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 1944
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getHorizontalLevelMeter()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setHorizontalLevelMeter(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    .line 1946
    :cond_7
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasIso()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 1947
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getIso()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setIso(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    .line 1949
    :cond_8
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasLens()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 1950
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getLens()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setLens(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    .line 1952
    :cond_9
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasLook()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 1953
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getLook()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Look;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setLook(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Look;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    .line 1955
    :cond_a
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasMeteredManual()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 1956
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getMeteredManual()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setMeteredManual(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    .line 1958
    :cond_b
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasVideoSize()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 1959
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getVideoSize()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VideoSize;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setVideoSize(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VideoSize;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    .line 1961
    :cond_c
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasShutterSpeed()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 1962
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getShutterSpeed()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setShutterSpeed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    .line 1964
    :cond_d
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasVideoStabilizer()Z

    move-result v0

    if-eqz v0, :cond_e

    .line 1965
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getVideoStabilizer()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setVideoStabilizer(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    .line 1967
    :cond_e
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasWhiteBalance()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 1968
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getWhiteBalance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setWhiteBalance(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    .line 1970
    :cond_f
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasWindNoiseReduction()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 1971
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getWindNoiseReduction()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setWindNoiseReduction(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    .line 1973
    :cond_10
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasCameraKey()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 1974
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getCameraKey()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$CameraKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setCameraKey(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$CameraKey;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    .line 1976
    :cond_11
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasRecordButtonPosition()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 1977
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getRecordButtonPosition()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setRecordButtonPosition(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    .line 1979
    :cond_12
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasVolumeKey()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 1980
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getVolumeKey()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setVolumeKey(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    .line 1982
    :cond_13
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasDestinationToSave()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 1983
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getDestinationToSave()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$DestinationToSave;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setDestinationToSave(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$DestinationToSave;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    .line 1985
    :cond_14
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasMic()Z

    move-result v0

    if-eqz v0, :cond_15

    .line 1986
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getMic()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setMic(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    .line 1988
    :cond_15
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasRemainingMemory()Z

    move-result v0

    if-eqz v0, :cond_16

    .line 1989
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getRemainingMemory()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RemainingMemory;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setRemainingMemory(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RemainingMemory;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    .line 1991
    :cond_16
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasIris()Z

    move-result v0

    if-eqz v0, :cond_17

    .line 1992
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getIris()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iris;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setIris(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iris;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    .line 1994
    :cond_17
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasTips()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 1995
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getTips()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setTips(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    .line 1997
    :cond_18
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasHdrQuality()Z

    move-result v0

    if-eqz v0, :cond_19

    .line 1998
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getHdrQuality()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$HdrQuality;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setHdrQuality(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$HdrQuality;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    .line 2000
    :cond_19
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasTemperature()Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 2001
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getTemperature()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setTemperature(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    .line 2003
    :cond_1a
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasWhiteBalanceMode()Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 2004
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getWhiteBalanceMode()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalanceMode;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setWhiteBalanceMode(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalanceMode;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    .line 2006
    :cond_1b
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasWhiteBalanceAb()Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 2007
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getWhiteBalanceAb()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setWhiteBalanceAb(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    .line 2009
    :cond_1c
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasWhiteBalanceGm()Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 2010
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getWhiteBalanceGm()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setWhiteBalanceGm(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    .line 2012
    :cond_1d
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasPeaking()Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 2013
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getPeaking()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setPeaking(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    .line 2015
    :cond_1e
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasPeakingColor()Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 2016
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getPeakingColor()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setPeakingColor(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    .line 2018
    :cond_1f
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasTalkback()Z

    move-result v0

    if-eqz v0, :cond_20

    .line 2019
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getTalkback()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setTalkback(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    .line 2021
    :cond_20
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasHistogram()Z

    move-result v0

    if-eqz v0, :cond_21

    .line 2022
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getHistogram()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setHistogram(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    .line 2024
    :cond_21
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasDisp()Z

    move-result v0

    if-eqz v0, :cond_22

    .line 2025
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getDisp()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setDisp(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    :cond_22
    return-object p0
.end method

.method public setAudioLevel(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$AudioLevel;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2307
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2309
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasAudioLevel(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2310
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputaudioLevel_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$AudioLevel;)V

    return-object p0
.end method

.method public setCameraKey(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$CameraKey;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2643
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2645
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasCameraKey(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2646
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputcameraKey_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$CameraKey;)V

    return-object p0
.end method

.method public setDestinationToSave(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$DestinationToSave;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2706
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2708
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasDestinationToSave(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2709
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputdestinationToSave_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$DestinationToSave;)V

    return-object p0
.end method

.method public setDisp(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2997
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2999
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasDisp(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 3000
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputdisp_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)V

    return-object p0
.end method

.method public setFocusMarker(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2349
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2351
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasFocusMarker(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2352
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputfocusMarker_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)V

    return-object p0
.end method

.method public setFocusRange(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2370
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2372
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasFocusRange(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2373
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputfocusRange_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Ljava/lang/String;)V

    return-object p0
.end method

.method public setFps(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Fps;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2391
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2393
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasFps(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2394
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputfps_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Fps;)V

    return-object p0
.end method

.method public setFrameLine(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2328
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2330
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasFrameLine(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2331
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputframeLine_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;)V

    return-object p0
.end method

.method public setGridLine(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2412
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2414
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasGridLine(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2415
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputgridLine_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)V

    return-object p0
.end method

.method public setHdrQuality(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$HdrQuality;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2811
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2813
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasHdrQuality(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2814
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhdrQuality_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$HdrQuality;)V

    return-object p0
.end method

.method public setHistogram(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2976
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2978
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasHistogram(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2979
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhistogram_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)V

    return-object p0
.end method

.method public setHorizontalLevelMeter(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2433
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2435
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasHorizontalLevelMeter(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2436
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhorizontalLevelMeter_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)V

    return-object p0
.end method

.method public setIris(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iris;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2769
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2771
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasIris(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2772
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputiris_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iris;)V

    return-object p0
.end method

.method public setIso(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2454
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2456
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasIso(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2457
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputiso_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;)V

    return-object p0
.end method

.method public setLens(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2475
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2477
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasLens(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2478
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputlens_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;)V

    return-object p0
.end method

.method public setLook(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Look;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2496
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2498
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasLook(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2499
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputlook_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Look;)V

    return-object p0
.end method

.method public setMeteredManual(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2517
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2519
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasMeteredManual(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2520
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputmeteredManual_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)V

    return-object p0
.end method

.method public setMic(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2727
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2729
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasMic(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2730
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputmic_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;)V

    return-object p0
.end method

.method public setPeaking(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2913
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2915
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasPeaking(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2916
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputpeaking_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)V

    return-object p0
.end method

.method public setPeakingColor(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2934
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2936
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasPeakingColor(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2937
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputpeakingColor_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;)V

    return-object p0
.end method

.method public setRecordButtonPosition(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2664
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2666
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasRecordButtonPosition(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2667
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputrecordButtonPosition_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;)V

    return-object p0
.end method

.method public setRemainingMemory(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RemainingMemory;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2748
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2750
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasRemainingMemory(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2751
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputremainingMemory_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RemainingMemory;)V

    return-object p0
.end method

.method public setShutterSpeed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2559
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2561
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasShutterSpeed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2562
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputshutterSpeed_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;)V

    return-object p0
.end method

.method public setTalkback(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2955
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2957
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasTalkback(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2958
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputtalkback_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)V

    return-object p0
.end method

.method public setTemperature(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2831
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasTemperature(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2832
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputtemperature_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;I)V

    return-object p0
.end method

.method public setTips(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2790
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2792
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasTips(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2793
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputtips_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Ljava/lang/String;)V

    return-object p0
.end method

.method public setVideoSize(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VideoSize;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2538
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2540
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasVideoSize(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2541
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputvideoSize_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VideoSize;)V

    return-object p0
.end method

.method public setVideoStabilizer(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2580
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2582
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasVideoStabilizer(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2583
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputvideoStabilizer_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)V

    return-object p0
.end method

.method public setVolumeKey(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2685
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2687
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasVolumeKey(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2688
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputvolumeKey_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;)V

    return-object p0
.end method

.method public setWhiteBalance(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2601
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2603
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasWhiteBalance(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2604
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputwhiteBalance_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;)V

    return-object p0
.end method

.method public setWhiteBalanceAb(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2871
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2873
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasWhiteBalanceAb(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2874
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputwhiteBalanceAb_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Ljava/lang/String;)V

    return-object p0
.end method

.method public setWhiteBalanceGm(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2892
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2894
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasWhiteBalanceGm(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2895
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputwhiteBalanceGm_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Ljava/lang/String;)V

    return-object p0
.end method

.method public setWhiteBalanceMode(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalanceMode;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2850
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2852
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasWhiteBalanceMode(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2853
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputwhiteBalanceMode_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalanceMode;)V

    return-object p0
.end method

.method public setWindNoiseReduction(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 2

    .line 2622
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2624
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputhasWindNoiseReduction(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V

    .line 2625
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->-$$Nest$fputwindNoiseReduction_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Ljava/lang/String;)V

    return-object p0
.end method
