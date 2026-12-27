.class Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$3;
.super Ljava/lang/Object;
.source "IsoSettingView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->onFinishInflate()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;)V
    .locals 0

    .line 158
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$3;->this$0:Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 161
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$3;->this$0:Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->-$$Nest$fgetmCameraAccessor(Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;)Lcom/sonymobile/cinemapro/CameraAccessor;

    move-result-object p1

    invoke-interface {p1}, Lcom/sonymobile/cinemapro/CameraAccessor;->getUserSettings()Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->LENS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {p1, v0}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    .line 162
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getCapturingMode()Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object p1

    .line 165
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$3;->this$0:Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->-$$Nest$fgetmProperExposureGap(Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;)I

    move-result v0

    invoke-static {p1}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getMinExposureCompensation(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 166
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$3;->this$0:Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;

    iget-object p1, p1, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->mListener:Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$IsoSettingViewListener;

    if-eqz p1, :cond_2

    .line 167
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$3;->this$0:Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->mListener:Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$IsoSettingViewListener;

    sget-object p1, Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;->PROPER_EXPOSURE_GAP_TOO_DARK:Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;

    invoke-interface {p0, p1}, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$IsoSettingViewListener;->onRequestShowToast(Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;)V

    goto :goto_0

    .line 170
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$3;->this$0:Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->-$$Nest$fgetmProperExposureGap(Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;)I

    move-result v0

    .line 171
    invoke-static {p1}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getMaxExposureCompensation(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)I

    move-result p1

    if-le v0, p1, :cond_1

    .line 172
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$3;->this$0:Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;

    iget-object p1, p1, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->mListener:Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$IsoSettingViewListener;

    if-eqz p1, :cond_2

    .line 173
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$3;->this$0:Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->mListener:Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$IsoSettingViewListener;

    sget-object p1, Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;->PROPER_EXPOSURE_GAP_TOO_BRIGHT:Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;

    invoke-interface {p0, p1}, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$IsoSettingViewListener;->onRequestShowToast(Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;)V

    goto :goto_0

    .line 177
    :cond_1
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$3;->this$0:Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->-$$Nest$fputmIsAutoPressed(Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;Z)V

    .line 178
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$3;->this$0:Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ISO:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 179
    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$3;->this$0:Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->-$$Nest$fgetmProperExposureGap(Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;)I

    move-result v1

    .line 178
    invoke-virtual {p1, v0, v1}, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->getProperIsoIndex(Lcom/sonymobile/cinemapro/configuration/parameters/Iso;I)I

    move-result p1

    .line 181
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$3;->this$0:Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->-$$Nest$fgetmPicker(Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;)Lcom/sonymobile/cinemapro/view/widget/DrumPicker;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->setPosition(I)V

    .line 182
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$3;->this$0:Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->-$$Nest$fgetmPicker(Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;)Lcom/sonymobile/cinemapro/view/widget/DrumPicker;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->requestItemFocus(I)V

    :cond_2
    :goto_0
    return-void
.end method
