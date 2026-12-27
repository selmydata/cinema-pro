.class public final Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings$Companion;
.super Ljava/lang/Object;
.source "MrCameraSettings.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0010\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006H\u0007\u00a8\u0006\u0007"
    }
    d2 = {
        "Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings$Companion;",
        "",
        "()V",
        "createCurrentSettings",
        "Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;",
        "userSettings",
        "Lcom/sonymobile/cinemapro/setting/UserSettings;",
        "SomcCinemaPro_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final createCurrentSettings(Lcom/sonymobile/cinemapro/setting/UserSettings;)Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;
    .locals 24
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    move-object/from16 v0, p1

    const-string v1, "userSettings"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 38
    new-instance v1, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;

    move-object v2, v1

    const v22, 0x7ffff

    const/16 v23, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    invoke-direct/range {v2 .. v23}, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;-><init>(Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;Lcom/sonymobile/cinemapro/configuration/parameters/Fps;Lcom/sonymobile/cinemapro/configuration/parameters/Look;Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;Lcom/sonymobile/cinemapro/configuration/parameters/Lens;Lcom/sonymobile/cinemapro/configuration/parameters/Iso;Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;Ljava/lang/Integer;Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;Lcom/sonymobile/cinemapro/configuration/parameters/Iris;Ljava/lang/String;Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 39
    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->VIDEO_SIZE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v2

    const-string v3, "null cannot be cast to non-null type com.sonymobile.cinemapro.configuration.parameters.VideoSize"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    invoke-virtual {v1, v2}, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->setVideoSize(Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;)V

    .line 40
    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v2

    const-string v3, "null cannot be cast to non-null type com.sonymobile.cinemapro.configuration.parameters.Fps"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    invoke-virtual {v1, v2}, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->setFps(Lcom/sonymobile/cinemapro/configuration/parameters/Fps;)V

    .line 41
    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->LOOK:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v2

    const-string v3, "null cannot be cast to non-null type com.sonymobile.cinemapro.configuration.parameters.Look"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    invoke-virtual {v1, v2}, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->setLook(Lcom/sonymobile/cinemapro/configuration/parameters/Look;)V

    .line 42
    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->CAPTURE_FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v2

    const-string v3, "null cannot be cast to non-null type com.sonymobile.cinemapro.configuration.parameters.CaptureFps"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    invoke-virtual {v1, v2}, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->setCaptureFps(Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;)V

    .line 43
    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->LENS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v2

    const-string v3, "null cannot be cast to non-null type com.sonymobile.cinemapro.configuration.parameters.Lens"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    invoke-virtual {v1, v2}, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->setLens(Lcom/sonymobile/cinemapro/configuration/parameters/Lens;)V

    .line 44
    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ISO:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v2

    const-string v3, "null cannot be cast to non-null type com.sonymobile.cinemapro.configuration.parameters.Iso"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;

    invoke-virtual {v1, v2}, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->setIso(Lcom/sonymobile/cinemapro/configuration/parameters/Iso;)V

    .line 45
    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->WHITE_BALANCE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v2

    const-string v3, "null cannot be cast to non-null type com.sonymobile.cinemapro.configuration.parameters.WhiteBalance"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    invoke-virtual {v1, v2}, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->setWhiteBalance(Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;)V

    .line 46
    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->SHUTTER_SPEED:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v2

    const-string v3, "null cannot be cast to non-null type com.sonymobile.cinemapro.configuration.parameters.ShutterSpeed"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;

    invoke-virtual {v1, v2}, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->setShutterSpeed(Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;)V

    .line 47
    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->FOCUS_RANGE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v2

    const-string v3, "null cannot be cast to non-null type com.sonymobile.cinemapro.configuration.parameters.FocusRange"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    invoke-virtual {v1, v2}, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->setFocusRange(Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;)V

    .line 48
    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->FOCUS_RANGE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->getInt(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->setFocusProgress(Ljava/lang/Integer;)V

    .line 49
    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->VIDEO_MFHDR:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v2

    const-string v3, "null cannot be cast to non-null type com.sonymobile.cinemapro.configuration.parameters.MfHdrMode"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;

    invoke-virtual {v1, v2}, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->setMfHdrMode(Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;)V

    .line 50
    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->VIDEO_STABILIZER:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v2

    const-string v3, "null cannot be cast to non-null type com.sonymobile.cinemapro.configuration.parameters.VideoStabilizer"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;

    invoke-virtual {v1, v2}, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->setVideoStabilizer(Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;)V

    .line 51
    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->HISTOGRAM:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v2

    const-string v3, "null cannot be cast to non-null type com.sonymobile.cinemapro.configuration.parameters.Histogram"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;

    invoke-virtual {v1, v2}, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->setHistogram(Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;)V

    .line 52
    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->METERED_MANUAL:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v2

    const-string v3, "null cannot be cast to non-null type com.sonymobile.cinemapro.configuration.parameters.MeteredManual"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;

    invoke-virtual {v1, v2}, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->setMeteredManual(Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;)V

    .line 53
    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->IRIS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v2

    const-string v3, "null cannot be cast to non-null type com.sonymobile.cinemapro.configuration.parameters.Iris"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

    invoke-virtual {v1, v2}, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->setIris(Lcom/sonymobile/cinemapro/configuration/parameters/Iris;)V

    .line 55
    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->WHITE_BALANCE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 54
    invoke-interface {v0, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->getExtensionValue(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/ExtensionData;

    move-result-object v2

    const-string v3, "null cannot be cast to non-null type com.sonymobile.cinemapro.configuration.parameters.WbExtensionData"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;

    .line 55
    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;->serialize()Ljava/lang/String;

    move-result-object v2

    .line 54
    invoke-virtual {v1, v2}, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->setWbExtensionData(Ljava/lang/String;)V

    .line 56
    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->WB_MODE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v2

    const-string v3, "null cannot be cast to non-null type com.sonymobile.cinemapro.configuration.parameters.WbMode"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;

    invoke-virtual {v1, v2}, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->setWbMode(Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;)V

    .line 57
    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->PEAKING:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v2

    const-string v3, "null cannot be cast to non-null type com.sonymobile.cinemapro.configuration.parameters.Peaking"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

    invoke-virtual {v1, v2}, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->setPeaking(Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;)V

    .line 58
    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->PEAKING_COLOR:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    const-string v2, "null cannot be cast to non-null type com.sonymobile.cinemapro.configuration.parameters.PeakingColor"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;

    invoke-virtual {v1, v0}, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->setPeakingColor(Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;)V

    return-object v1
.end method
