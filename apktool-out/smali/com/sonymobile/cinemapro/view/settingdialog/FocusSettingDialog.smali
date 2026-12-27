.class public Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;
.super Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;
.source "FocusSettingDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$OnSeekBarChangeListener;
    }
.end annotation


# instance fields
.field private mCinemaSettingChangedListener:Lcom/sonymobile/cinemapro/setting/CinemaSettings$CinemaSettingChangedListener;

.field private mFocusButtonFar:Lcom/sonymobile/cinemapro/view/widget/PressButton;

.field private mFocusButtonNear:Lcom/sonymobile/cinemapro/view/widget/PressButton;

.field private mFocusInfoCallback:Lcom/sonymobile/cinemapro/CameraAccessor$FocusInfoCallback;

.field private mFocusModeButton:Landroid/widget/TextView;

.field private mFocusMovingControlListener:Lcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingControlListener;

.field private mFocusMovingController:Lcom/sonymobile/cinemapro/controller/FocusMovingController;

.field private mFocusSeekBar:Lcom/sonymobile/cinemapro/view/widget/SliderView;

.field private mFragmentLifecycleCallbacks:Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;

.field private final mHandler:Landroid/os/Handler;

.field private mInitialFocusRange:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

.field private mInitialFocusRangeValue:I

.field private mIsFocusingByVolumeKey:Z

.field private mLabelPointerSeekBar1st:Landroid/widget/SeekBar;

.field private mLabelPointerSeekBar2nd:Landroid/widget/SeekBar;

.field private mLabelSeekBar1st:Lcom/sonymobile/cinemapro/view/widget/SliderView;

.field private mLabelSeekBar2nd:Lcom/sonymobile/cinemapro/view/widget/SliderView;

.field private mOkButton:Landroid/widget/TextView;

.field private mPullFocusButton1st:Landroid/widget/Button;

.field private mPullFocusButton2nd:Landroid/widget/Button;

.field private mSettingButton:Landroid/view/View;

.field private mSettingListener:Lcom/sonymobile/cinemapro/CameraAccessor$SettingValueChangedListener;

.field private mSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;


# direct methods
.method static bridge synthetic -$$Nest$fgetmFocusButtonFar(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/PressButton;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFocusButtonFar:Lcom/sonymobile/cinemapro/view/widget/PressButton;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmFocusModeButton(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFocusModeButton:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmFocusMovingControlListener(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingControlListener;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFocusMovingControlListener:Lcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingControlListener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmFocusMovingController(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/controller/FocusMovingController;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFocusMovingController:Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmFocusSeekBar(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/SliderView;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFocusSeekBar:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsFocusingByVolumeKey(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mIsFocusingByVolumeKey:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmLabelPointerSeekBar1st(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Landroid/widget/SeekBar;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mLabelPointerSeekBar1st:Landroid/widget/SeekBar;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLabelPointerSeekBar2nd(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Landroid/widget/SeekBar;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mLabelPointerSeekBar2nd:Landroid/widget/SeekBar;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLabelSeekBar1st(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/SliderView;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mLabelSeekBar1st:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLabelSeekBar2nd(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/SliderView;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mLabelSeekBar2nd:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPullFocusButton1st(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Landroid/widget/Button;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mPullFocusButton1st:Landroid/widget/Button;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSettingButton(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mSettingButton:Landroid/view/View;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSettings(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/setting/UserSettings;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mcancelTouchFocus(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->cancelTouchFocus()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mchangeDisplay(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->changeDisplay(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetFocusLabelPosition1st(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)I
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->getFocusLabelPosition1st()I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mgetFocusLabelPosition2nd(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)I
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->getFocusLabelPosition2nd()I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mgetFocusSpeed(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)F
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->getFocusSpeed()F

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$msetFocusLabelPosition1st(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->setFocusLabelPosition1st(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetFocusLabelPosition2nd(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->setFocusLabelPosition2nd(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetTouchFocus(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->setTouchFocus(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 54
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;-><init>()V

    .line 56
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mHandler:Landroid/os/Handler;

    .line 94
    new-instance v0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$1;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$1;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFocusInfoCallback:Lcom/sonymobile/cinemapro/CameraAccessor$FocusInfoCallback;

    .line 120
    new-instance v0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$2;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$2;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFragmentLifecycleCallbacks:Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;

    .line 973
    new-instance v0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$20;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$20;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mSettingListener:Lcom/sonymobile/cinemapro/CameraAccessor$SettingValueChangedListener;

    .line 983
    new-instance v0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$21;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$21;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mCinemaSettingChangedListener:Lcom/sonymobile/cinemapro/setting/CinemaSettings$CinemaSettingChangedListener;

    return-void
.end method

.method private bindInitialSettings()V
    .locals 3

    .line 863
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mInitialFocusRange:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->changeDisplay(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 864
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->FOCUS_RANGE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->AF:Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    if-ne v0, v1, :cond_0

    .line 865
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFocusModeButton:Landroid/widget/TextView;

    const v1, 0x7f100285

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    goto :goto_0

    .line 867
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFocusModeButton:Landroid/widget/TextView;

    const v1, 0x7f100224

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 869
    :goto_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFocusSeekBar:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    const/16 v1, 0x3e7

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->setMax(I)V

    .line 870
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFocusSeekBar:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    iget v2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mInitialFocusRangeValue:I

    invoke-virtual {v0, v2}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->setProgress(I)V

    .line 871
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mLabelSeekBar1st:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->setMax(I)V

    .line 872
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mLabelSeekBar1st:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->getFocusLabelPosition1st()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->setProgress(I)V

    .line 873
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mLabelPointerSeekBar1st:Landroid/widget/SeekBar;

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setMax(I)V

    .line 874
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mLabelPointerSeekBar1st:Landroid/widget/SeekBar;

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->getFocusLabelPosition1st()I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 875
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mLabelSeekBar2nd:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->setMax(I)V

    .line 876
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mLabelSeekBar2nd:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->getFocusLabelPosition2nd()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->setProgress(I)V

    .line 877
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mLabelPointerSeekBar2nd:Landroid/widget/SeekBar;

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setMax(I)V

    .line 878
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mLabelPointerSeekBar2nd:Landroid/widget/SeekBar;

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->getFocusLabelPosition2nd()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 879
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mInitialFocusRange:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->setTouchFocus(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    return-void
.end method

.method private bindListeners()V
    .locals 2

    .line 680
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mSettingButton:Landroid/view/View;

    new-instance v1, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$10;

    invoke-direct {v1, p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$10;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 688
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFocusModeButton:Landroid/widget/TextView;

    new-instance v1, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$11;

    invoke-direct {v1, p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$11;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 702
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mLabelSeekBar1st:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    new-instance v1, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$12;

    invoke-direct {v1, p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$12;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)V

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 722
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mLabelSeekBar2nd:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    new-instance v1, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$13;

    invoke-direct {v1, p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$13;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)V

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 742
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mPullFocusButton1st:Landroid/widget/Button;

    new-instance v1, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$14;

    invoke-direct {v1, p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$14;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 754
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mPullFocusButton2nd:Landroid/widget/Button;

    new-instance v1, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$15;

    invoke-direct {v1, p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$15;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 766
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFocusButtonFar:Lcom/sonymobile/cinemapro/view/widget/PressButton;

    new-instance v1, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$16;

    invoke-direct {v1, p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$16;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)V

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/widget/PressButton;->setOnPressButtonEventListener(Lcom/sonymobile/cinemapro/view/widget/PressButton$OnPressButtonEventListener;)V

    .line 795
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFocusButtonNear:Lcom/sonymobile/cinemapro/view/widget/PressButton;

    new-instance v1, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$17;

    invoke-direct {v1, p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$17;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)V

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/widget/PressButton;->setOnPressButtonEventListener(Lcom/sonymobile/cinemapro/view/widget/PressButton$OnPressButtonEventListener;)V

    .line 824
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFocusSeekBar:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    new-instance v1, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$18;

    invoke-direct {v1, p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$18;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)V

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    return-void
.end method

.method private cancelTouchFocus()V
    .locals 1

    .line 847
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    const-string v0, "cancel touch focus"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 848
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    invoke-interface {v0}, Lcom/sonymobile/cinemapro/CameraAccessor;->requestClearFocus()V

    .line 849
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->getView()Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_1

    const v0, 0x7f090241

    .line 851
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;

    .line 852
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;->removeChild()V

    :cond_1
    return-void
.end method

.method private changeDisplay(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V
    .locals 4

    .line 929
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->AF:Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    const/4 v1, 0x0

    if-eq p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    move p1, v1

    :goto_0
    const/4 v0, 0x4

    if-eqz p1, :cond_1

    move v2, v1

    goto :goto_1

    :cond_1
    move v2, v0

    .line 931
    :goto_1
    iget-object v3, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFocusSeekBar:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    invoke-virtual {v3, p1}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->setEnabled(Z)V

    .line 932
    iget-object v3, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFocusButtonFar:Lcom/sonymobile/cinemapro/view/widget/PressButton;

    invoke-virtual {v3, v2}, Lcom/sonymobile/cinemapro/view/widget/PressButton;->setVisibility(I)V

    .line 933
    iget-object v3, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFocusButtonNear:Lcom/sonymobile/cinemapro/view/widget/PressButton;

    invoke-virtual {v3, v2}, Lcom/sonymobile/cinemapro/view/widget/PressButton;->setVisibility(I)V

    .line 934
    iget-object v3, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mSettingButton:Landroid/view/View;

    invoke-virtual {v3, v2}, Landroid/view/View;->setVisibility(I)V

    if-eqz p1, :cond_2

    .line 936
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->getFocusLabelEnabled()Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_2

    :cond_2
    move v1, v0

    .line 938
    :goto_2
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mLabelSeekBar1st:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    invoke-virtual {p1, v1}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->setVisibility(I)V

    .line 939
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mLabelPointerSeekBar1st:Landroid/widget/SeekBar;

    invoke-virtual {p1, v1}, Landroid/widget/SeekBar;->setVisibility(I)V

    .line 940
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mPullFocusButton1st:Landroid/widget/Button;

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 941
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mLabelSeekBar2nd:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    invoke-virtual {p1, v1}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->setVisibility(I)V

    .line 942
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mLabelPointerSeekBar2nd:Landroid/widget/SeekBar;

    invoke-virtual {p1, v1}, Landroid/widget/SeekBar;->setVisibility(I)V

    .line 943
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mPullFocusButton2nd:Landroid/widget/Button;

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 945
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->setNextFocus()V

    return-void
.end method

.method private consumeKeyManualFocus(Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;Landroid/view/KeyEvent;)Z
    .locals 3

    .line 1014
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->FOCUS_RANGE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->AF:Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    const/4 v2, 0x1

    if-ne v0, v1, :cond_0

    return v2

    .line 1019
    :cond_0
    sget-object v0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$22;->$SwitchMap$com$sonymobile$cinemapro$keytranslator$KeyEventTranslator$TranslatedKeyCode:[I

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->ordinal()I

    move-result p1

    aget p1, v0, p1

    if-eq p1, v2, :cond_1

    .line 1025
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFocusButtonNear:Lcom/sonymobile/cinemapro/view/widget/PressButton;

    goto :goto_0

    .line 1021
    :cond_1
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFocusButtonFar:Lcom/sonymobile/cinemapro/view/widget/PressButton;

    :goto_0
    if-eqz p1, :cond_3

    .line 1030
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_2

    .line 1031
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p2

    if-nez p2, :cond_3

    .line 1032
    iput-boolean v2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mIsFocusingByVolumeKey:Z

    .line 1033
    invoke-virtual {p1, v2}, Lcom/sonymobile/cinemapro/view/widget/PressButton;->setPressed(Z)V

    goto :goto_1

    :cond_2
    const/4 p2, 0x0

    .line 1036
    iput-boolean p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mIsFocusingByVolumeKey:Z

    .line 1037
    invoke-virtual {p1, p2}, Lcom/sonymobile/cinemapro/view/widget/PressButton;->setPressed(Z)V

    :cond_3
    :goto_1
    return v2
.end method

.method private disableTouchFocus()V
    .locals 1

    .line 913
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->getView()Landroid/view/View;

    move-result-object p0

    if-nez p0, :cond_0

    return-void

    :cond_0
    const v0, 0x7f090241

    .line 917
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;

    const/16 v0, 0x8

    .line 918
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;->setVisibility(I)V

    .line 919
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;->removeChild()V

    const/4 v0, 0x0

    .line 920
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;->setCallback(Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView$PreviewTouchListener;)V

    return-void
.end method

.method private enableTouchFocus()V
    .locals 2

    .line 891
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->getView()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const v1, 0x7f090241

    .line 895
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;

    const/4 v1, 0x0

    .line 896
    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;->setVisibility(I)V

    const/4 v1, 0x0

    .line 897
    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;->setCallback(Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView$PreviewTouchListener;)V

    .line 898
    new-instance v1, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$19;

    invoke-direct {v1, p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$19;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)V

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;->setCallback(Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView$PreviewTouchListener;)V

    return-void
.end method

.method private getFocusLabelEnabled()Z
    .locals 1

    .line 949
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object p0

    sget-object v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_FOCUS_LABEL_ENABLED:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method private getFocusLabelPosition1st()I
    .locals 1

    .line 953
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object p0

    sget-object v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_FOCUS_LABEL_POSITION_1ST:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method private getFocusLabelPosition2nd()I
    .locals 1

    .line 957
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object p0

    sget-object v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_FOCUS_LABEL_POSITION_2ND:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method private getFocusSpeed()F
    .locals 1

    .line 961
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object p0

    sget-object v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_PULL_FOCUS_SPEED:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;

    .line 962
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;->getFocusSpeedValue()F

    move-result p0

    return p0
.end method

.method private loadSettings()V
    .locals 2

    .line 857
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->FOCUS_RANGE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mInitialFocusRange:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    .line 858
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->FOCUS_RANGE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->getInt(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)I

    move-result v0

    iput v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mInitialFocusRangeValue:I

    .line 859
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->bindInitialSettings()V

    return-void
.end method

.method public static newInstance()Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;
    .locals 1

    .line 149
    new-instance v0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-direct {v0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;-><init>()V

    return-object v0
.end method

.method private setFocusLabelPosition1st(I)V
    .locals 1

    .line 966
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object p0

    sget-object v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_FOCUS_LABEL_POSITION_1ST:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->set(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;Ljava/lang/Object;)V

    return-void
.end method

.method private setFocusLabelPosition2nd(I)V
    .locals 1

    .line 970
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object p0

    sget-object v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_FOCUS_LABEL_POSITION_2ND:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->set(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;Ljava/lang/Object;)V

    return-void
.end method

.method private setNextFocus()V
    .locals 2

    .line 533
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mPullFocusButton1st:Landroid/widget/Button;

    invoke-virtual {v0}, Landroid/widget/Button;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setNextFocusUpId(I)V

    .line 534
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mPullFocusButton1st:Landroid/widget/Button;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mPullFocusButton2nd:Landroid/widget/Button;

    invoke-virtual {v1}, Landroid/widget/Button;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setNextFocusDownId(I)V

    .line 535
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mPullFocusButton1st:Landroid/widget/Button;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mLabelSeekBar2nd:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setNextFocusLeftId(I)V

    .line 536
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mPullFocusButton1st:Landroid/widget/Button;

    invoke-virtual {v0}, Landroid/widget/Button;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setNextFocusRightId(I)V

    .line 538
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mPullFocusButton2nd:Landroid/widget/Button;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mPullFocusButton1st:Landroid/widget/Button;

    invoke-virtual {v1}, Landroid/widget/Button;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setNextFocusUpId(I)V

    .line 539
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mPullFocusButton2nd:Landroid/widget/Button;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFocusButtonFar:Lcom/sonymobile/cinemapro/view/widget/PressButton;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/view/widget/PressButton;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setNextFocusDownId(I)V

    .line 540
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mPullFocusButton2nd:Landroid/widget/Button;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mLabelSeekBar2nd:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setNextFocusLeftId(I)V

    .line 541
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mPullFocusButton2nd:Landroid/widget/Button;

    invoke-virtual {v0}, Landroid/widget/Button;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setNextFocusRightId(I)V

    .line 543
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFocusButtonFar:Lcom/sonymobile/cinemapro/view/widget/PressButton;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFocusButtonNear:Lcom/sonymobile/cinemapro/view/widget/PressButton;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/view/widget/PressButton;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/widget/PressButton;->setNextFocusDownId(I)V

    .line 544
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFocusButtonFar:Lcom/sonymobile/cinemapro/view/widget/PressButton;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/view/widget/PressButton;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/widget/PressButton;->setNextFocusRightId(I)V

    .line 545
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mPullFocusButton2nd:Landroid/widget/Button;

    invoke-virtual {v0}, Landroid/widget/Button;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    .line 546
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFocusButtonFar:Lcom/sonymobile/cinemapro/view/widget/PressButton;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mPullFocusButton2nd:Landroid/widget/Button;

    invoke-virtual {v1}, Landroid/widget/Button;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/widget/PressButton;->setNextFocusUpId(I)V

    goto :goto_0

    .line 548
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFocusButtonFar:Lcom/sonymobile/cinemapro/view/widget/PressButton;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/view/widget/PressButton;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/widget/PressButton;->setNextFocusUpId(I)V

    .line 550
    :goto_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mLabelSeekBar2nd:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1

    .line 551
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFocusButtonFar:Lcom/sonymobile/cinemapro/view/widget/PressButton;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mLabelSeekBar2nd:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/widget/PressButton;->setNextFocusLeftId(I)V

    goto :goto_1

    .line 553
    :cond_1
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFocusButtonFar:Lcom/sonymobile/cinemapro/view/widget/PressButton;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFocusSeekBar:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/widget/PressButton;->setNextFocusLeftId(I)V

    .line 556
    :goto_1
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFocusButtonNear:Lcom/sonymobile/cinemapro/view/widget/PressButton;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFocusButtonFar:Lcom/sonymobile/cinemapro/view/widget/PressButton;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/view/widget/PressButton;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/widget/PressButton;->setNextFocusUpId(I)V

    .line 557
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFocusButtonNear:Lcom/sonymobile/cinemapro/view/widget/PressButton;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mSettingButton:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/widget/PressButton;->setNextFocusDownId(I)V

    .line 558
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFocusButtonNear:Lcom/sonymobile/cinemapro/view/widget/PressButton;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/view/widget/PressButton;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/widget/PressButton;->setNextFocusRightId(I)V

    .line 559
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mLabelSeekBar2nd:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_2

    .line 560
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFocusButtonNear:Lcom/sonymobile/cinemapro/view/widget/PressButton;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mLabelSeekBar2nd:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/widget/PressButton;->setNextFocusLeftId(I)V

    goto :goto_2

    .line 562
    :cond_2
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFocusButtonNear:Lcom/sonymobile/cinemapro/view/widget/PressButton;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFocusSeekBar:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/widget/PressButton;->setNextFocusLeftId(I)V

    .line 565
    :goto_2
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mSettingButton:Landroid/view/View;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFocusButtonNear:Lcom/sonymobile/cinemapro/view/widget/PressButton;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/view/widget/PressButton;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setNextFocusUpId(I)V

    .line 566
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mSettingButton:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setNextFocusDownId(I)V

    .line 567
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mSettingButton:Landroid/view/View;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFocusModeButton:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setNextFocusRightId(I)V

    .line 568
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mSettingButton:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setNextFocusLeftId(I)V

    .line 570
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFocusModeButton:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setNextFocusDownId(I)V

    .line 571
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFocusModeButton:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mOkButton:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setNextFocusRightId(I)V

    .line 572
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFocusButtonNear:Lcom/sonymobile/cinemapro/view/widget/PressButton;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/view/widget/PressButton;->getVisibility()I

    move-result v0

    if-nez v0, :cond_3

    .line 573
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFocusModeButton:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFocusButtonNear:Lcom/sonymobile/cinemapro/view/widget/PressButton;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/view/widget/PressButton;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setNextFocusUpId(I)V

    goto :goto_3

    .line 575
    :cond_3
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFocusModeButton:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setNextFocusUpId(I)V

    .line 577
    :goto_3
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mSettingButton:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_4

    .line 578
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFocusModeButton:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mSettingButton:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setNextFocusLeftId(I)V

    goto :goto_4

    .line 580
    :cond_4
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFocusModeButton:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setNextFocusLeftId(I)V

    .line 583
    :goto_4
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mOkButton:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setNextFocusDownId(I)V

    .line 584
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mOkButton:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFocusModeButton:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setNextFocusLeftId(I)V

    .line 585
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mOkButton:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setNextFocusRightId(I)V

    .line 586
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFocusButtonNear:Lcom/sonymobile/cinemapro/view/widget/PressButton;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/view/widget/PressButton;->getVisibility()I

    move-result v0

    if-nez v0, :cond_5

    .line 587
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mOkButton:Landroid/widget/TextView;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFocusButtonNear:Lcom/sonymobile/cinemapro/view/widget/PressButton;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/PressButton;->getId()I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setNextFocusUpId(I)V

    goto :goto_5

    .line 589
    :cond_5
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mOkButton:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/TextView;->getId()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setNextFocusUpId(I)V

    :goto_5
    return-void
.end method

.method private setOnKeyListener()V
    .locals 2

    .line 257
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFocusSeekBar:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    new-instance v1, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$7;

    invoke-direct {v1, p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$7;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)V

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 337
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mLabelSeekBar1st:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    new-instance v1, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$8;

    invoke-direct {v1, p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$8;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)V

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 434
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mLabelSeekBar2nd:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    new-instance v1, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$9;

    invoke-direct {v1, p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$9;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)V

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    return-void
.end method

.method private setTouchFocus(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V
    .locals 1

    .line 883
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->AF:Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    if-ne p1, v0, :cond_0

    .line 884
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->disableTouchFocus()V

    goto :goto_0

    .line 886
    :cond_0
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->enableTouchFocus()V

    :goto_0
    return-void
.end method


# virtual methods
.method protected getCustomView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 1

    const p0, 0x7f0c0045

    const/4 v0, 0x0

    .line 651
    invoke-virtual {p1, p0, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method protected getInitialFocusView()Landroid/view/View;
    .locals 0

    .line 1056
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFocusSeekBar:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    return-object p0
.end method

.method protected getPositiveButtonId()I
    .locals 0

    const p0, 0x7f10024b

    return p0
.end method

.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 0

    .line 595
    invoke-super {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->onActivityCreated(Landroid/os/Bundle;)V

    .line 596
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    invoke-interface {p1}, Lcom/sonymobile/cinemapro/CameraAccessor;->getUserSettings()Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    return-void
.end method

.method public onAttach(Landroid/content/Context;)V
    .locals 0

    .line 154
    invoke-super {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->onAttach(Landroid/content/Context;)V

    .line 155
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/CameraAccessor;

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    return-void
.end method

.method protected onClickBack()Z
    .locals 0

    .line 665
    invoke-super {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->onClickBack()Z

    move-result p0

    return p0
.end method

.method protected onCloseDialog()V
    .locals 7

    .line 656
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mInitialFocusRange:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v3, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->FOCUS_RANGE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 657
    invoke-interface {v2, v3}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v2

    iget v3, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mInitialFocusRangeValue:I

    iget-object v4, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v5, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->FOCUS_RANGE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 658
    invoke-interface {v4, v5}, Lcom/sonymobile/cinemapro/setting/UserSettings;->getInt(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)I

    move-result v4

    sget-object v5, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;->SET:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;

    sget-object v6, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->MENU:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

    .line 656
    invoke-virtual/range {v0 .. v6}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->setFocusRange(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;IILcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;)V

    .line 660
    invoke-super {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->onCloseDialog()V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 4

    .line 162
    invoke-super {p0, p1, p2, p3}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;

    move-result-object p1

    const/4 p2, 0x0

    if-eqz p1, :cond_0

    const p3, 0x7f09011d

    .line 164
    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    const/16 v0, 0x8

    invoke-virtual {p3, v0}, Landroid/view/View;->setVisibility(I)V

    .line 165
    invoke-virtual {p1, p2}, Landroid/view/View;->setClickable(Z)V

    .line 167
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->getActivity()Landroidx/fragment/app/FragmentActivity;

    const p3, 0x7f09005b

    .line 169
    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    iput-object p3, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFocusModeButton:Landroid/widget/TextView;

    .line 170
    invoke-virtual {p3, p2}, Landroid/widget/TextView;->setVisibility(I)V

    const p3, 0x7f090178

    .line 171
    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    iput-object p3, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mOkButton:Landroid/widget/TextView;

    const p3, 0x7f0901db

    .line 172
    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    iput-object p3, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mSettingButton:Landroid/view/View;

    .line 173
    invoke-virtual {p3, p2}, Landroid/view/View;->setVisibility(I)V

    const p3, 0x7f0901d4

    .line 174
    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Lcom/sonymobile/cinemapro/view/widget/SliderView;

    iput-object p3, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mLabelSeekBar1st:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    const p3, 0x7f0901d5

    .line 175
    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Lcom/sonymobile/cinemapro/view/widget/SliderView;

    iput-object p3, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mLabelSeekBar2nd:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    const p3, 0x7f0901d3

    .line 176
    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Lcom/sonymobile/cinemapro/view/widget/SliderView;

    iput-object p3, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFocusSeekBar:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    const p3, 0x7f0901d6

    .line 177
    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/SeekBar;

    iput-object p3, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mLabelPointerSeekBar1st:Landroid/widget/SeekBar;

    .line 178
    invoke-virtual {p3, p2}, Landroid/widget/SeekBar;->setEnabled(Z)V

    const p3, 0x7f0901d7

    .line 179
    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/SeekBar;

    iput-object p3, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mLabelPointerSeekBar2nd:Landroid/widget/SeekBar;

    .line 180
    invoke-virtual {p3, p2}, Landroid/widget/SeekBar;->setEnabled(Z)V

    const p3, 0x7f0900f5

    .line 181
    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/Button;

    iput-object p3, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mPullFocusButton1st:Landroid/widget/Button;

    .line 183
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 184
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f10027d

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const v2, 0x7f100201

    .line 183
    invoke-virtual {v0, v2, v1}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 182
    invoke-virtual {p3, v0}, Landroid/widget/Button;->setContentDescription(Ljava/lang/CharSequence;)V

    const p3, 0x7f0900f6

    .line 186
    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/Button;

    iput-object p3, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mPullFocusButton2nd:Landroid/widget/Button;

    .line 188
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 189
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x7f10027e

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 188
    invoke-virtual {v0, v2, v1}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 187
    invoke-virtual {p3, v0}, Landroid/widget/Button;->setContentDescription(Ljava/lang/CharSequence;)V

    const p3, 0x7f090098

    .line 191
    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Lcom/sonymobile/cinemapro/view/widget/PressButton;

    iput-object p3, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFocusButtonFar:Lcom/sonymobile/cinemapro/view/widget/PressButton;

    const p3, 0x7f090099

    .line 192
    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Lcom/sonymobile/cinemapro/view/widget/PressButton;

    iput-object p3, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFocusButtonNear:Lcom/sonymobile/cinemapro/view/widget/PressButton;

    const p3, 0x7f090241

    .line 194
    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;

    .line 195
    invoke-virtual {p3, p2}, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;->setVisibility(I)V

    .line 197
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->setOnKeyListener()V

    .line 198
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->setNextFocus()V

    const p3, 0x7f0900a4

    .line 200
    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    new-instance v0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$3;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$3;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)V

    invoke-virtual {p3, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p3, 0x7f090092

    .line 207
    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    new-instance v0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$4;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$4;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)V

    invoke-virtual {p3, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p3, 0x7f0900dc

    .line 214
    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    const/4 v0, 0x0

    invoke-virtual {p3, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    const p3, 0x7f09016d

    .line 216
    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    .line 217
    invoke-virtual {p3}, Landroid/widget/TextView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    new-instance v1, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$5;

    invoke-direct {v1, p0, p3}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$5;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;Landroid/widget/TextView;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 236
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->getFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p3

    if-eqz p3, :cond_1

    .line 237
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->getFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p3

    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFragmentLifecycleCallbacks:Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;

    invoke-virtual {p3, v0, p2}, Landroidx/fragment/app/FragmentManager;->registerFragmentLifecycleCallbacks(Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;Z)V

    .line 241
    :cond_1
    new-instance p2, Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    invoke-direct {p2}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;-><init>()V

    iput-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFocusMovingController:Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    .line 242
    new-instance p2, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$6;

    invoke-direct {p2, p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$6;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)V

    iput-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFocusMovingControlListener:Lcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingControlListener;

    return-object p1
.end method

.method public onDestroyView()V
    .locals 2

    const/4 v0, 0x0

    .line 641
    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    .line 642
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->getFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 643
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->getFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFragmentLifecycleCallbacks:Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentManager;->unregisterFragmentLifecycleCallbacks(Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;)V

    .line 646
    :cond_0
    invoke-super {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->onDestroyView()V

    return-void
.end method

.method protected onKeyEvent(Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;Landroid/view/KeyEvent;)Z
    .locals 1

    .line 1046
    sget-object v0, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->MANUAL_FOCUS_UP:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    if-eq p1, v0, :cond_1

    sget-object v0, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->MANUAL_FOCUS_DOWN:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    if-ne p1, v0, :cond_0

    goto :goto_0

    .line 1051
    :cond_0
    invoke-super {p0, p1, p2}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->onKeyEvent(Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;Landroid/view/KeyEvent;)Z

    move-result p0

    return p0

    .line 1048
    :cond_1
    :goto_0
    invoke-direct {p0, p1, p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->consumeKeyManualFocus(Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;Landroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public onPause()V
    .locals 2

    .line 619
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFocusMovingController:Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->cancel()V

    .line 620
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    invoke-interface {v0}, Lcom/sonymobile/cinemapro/setting/UserSettings;->commit()V

    .line 622
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->FOCUS_RANGE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->MF:Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    if-ne v0, v1, :cond_0

    .line 623
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->cancelTouchFocus()V

    .line 624
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->MF:Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 626
    :cond_0
    invoke-super {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->onPause()V

    return-void
.end method

.method public onResume()V
    .locals 0

    .line 611
    invoke-super {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->onResume()V

    .line 613
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->loadSettings()V

    .line 614
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->bindListeners()V

    return-void
.end method

.method public onStart()V
    .locals 2

    .line 601
    invoke-super {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->onStart()V

    .line 603
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mSettingListener:Lcom/sonymobile/cinemapro/CameraAccessor$SettingValueChangedListener;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/CameraAccessor;->registerSettingValueChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$SettingValueChangedListener;)V

    .line 604
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFocusInfoCallback:Lcom/sonymobile/cinemapro/CameraAccessor$FocusInfoCallback;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/CameraAccessor;->registerFocusInfoCallback(Lcom/sonymobile/cinemapro/CameraAccessor$FocusInfoCallback;)V

    .line 605
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mCinemaSettingChangedListener:Lcom/sonymobile/cinemapro/setting/CinemaSettings$CinemaSettingChangedListener;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1, p0}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->registerCinemaSettingChangedListener(Lcom/sonymobile/cinemapro/setting/CinemaSettings$CinemaSettingChangedListener;Landroid/os/Handler;)V

    return-void
.end method

.method public onStop()V
    .locals 2

    .line 631
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mSettingListener:Lcom/sonymobile/cinemapro/CameraAccessor$SettingValueChangedListener;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/CameraAccessor;->unregisterSettingValueChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$SettingValueChangedListener;)V

    .line 632
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFocusInfoCallback:Lcom/sonymobile/cinemapro/CameraAccessor$FocusInfoCallback;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/CameraAccessor;->unregisterFocusInfoCallback(Lcom/sonymobile/cinemapro/CameraAccessor$FocusInfoCallback;)V

    .line 633
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mCinemaSettingChangedListener:Lcom/sonymobile/cinemapro/setting/CinemaSettings$CinemaSettingChangedListener;

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->unregisterCinemaSettingChangedListener(Lcom/sonymobile/cinemapro/setting/CinemaSettings$CinemaSettingChangedListener;)V

    .line 636
    invoke-super {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->onStop()V

    return-void
.end method

.method protected requestFocus()V
    .locals 3

    .line 670
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->FOCUS_RANGE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->MF:Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    const/4 v2, 0x1

    if-ne v0, v1, :cond_0

    .line 671
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFocusSeekBar:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    invoke-virtual {v0, v2}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->setFocusableInTouchMode(Z)V

    .line 672
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFocusSeekBar:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->requestFocus()Z

    goto :goto_0

    .line 674
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFocusModeButton:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setFocusableInTouchMode(Z)V

    .line 675
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mFocusModeButton:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/TextView;->requestFocus()Z

    :goto_0
    return-void
.end method
