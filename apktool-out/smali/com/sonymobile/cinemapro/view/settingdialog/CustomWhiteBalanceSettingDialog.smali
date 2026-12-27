.class public Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;
.super Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;
.source "CustomWhiteBalanceSettingDialog.java"


# instance fields
.field protected mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

.field private final mWbCustomStateChangedListener:Lcom/sonymobile/cinemapro/CameraAccessor$WbCustomStateChangedListener;


# direct methods
.method static bridge synthetic -$$Nest$mcloseCustomWbDialog(Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;->closeCustomWbDialog(I)V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 35
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;-><init>()V

    .line 39
    new-instance v0, Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog$1;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog$1;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;->mWbCustomStateChangedListener:Lcom/sonymobile/cinemapro/CameraAccessor$WbCustomStateChangedListener;

    return-void
.end method

.method private static calculateCustomWbFrameSize(Landroid/content/Context;I)I
    .locals 1

    .line 192
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0a000b

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    div-int/2addr p1, p0

    mul-int/lit8 p1, p1, 0x2

    return p1
.end method

.method private closeCustomWbDialog(I)V
    .locals 3

    .line 181
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;->getTargetFragment()Landroidx/fragment/app/Fragment;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 185
    :cond_0
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    .line 186
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;->getTargetRequestCode()I

    move-result v2

    invoke-virtual {v0, v2, p1, v1}, Landroidx/fragment/app/Fragment;->onActivityResult(IILandroid/content/Intent;)V

    .line 188
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;->onClickOk()V

    return-void
.end method


# virtual methods
.method protected getCustomView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 1

    const p0, 0x7f0c0042

    const/4 v0, 0x0

    .line 177
    invoke-virtual {p1, p0, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method protected getTitleId()I
    .locals 0

    const p0, 0x7f1002d0

    return p0
.end method

.method public isRecordingEnabled()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 4

    .line 123
    invoke-super {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->onActivityCreated(Landroid/os/Bundle;)V

    .line 124
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    if-eqz p1, :cond_0

    .line 125
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    invoke-interface {p1}, Lcom/sonymobile/cinemapro/CameraAccessor;->getUserSettings()Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    .line 127
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;->getView()Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_1

    const v0, 0x7f090288

    .line 129
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 130
    invoke-virtual {v0}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 131
    invoke-virtual {p1}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object p1

    const v2, 0x7f090273

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout;

    .line 132
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v3

    invoke-static {v2, v3}, Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;->calculateCustomWbFrameSize(Landroid/content/Context;I)I

    move-result v2

    iput v2, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 133
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getHeight()I

    move-result p1

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;->calculateCustomWbFrameSize(Landroid/content/Context;I)I

    move-result p0

    iput p0, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 134
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 p0, 0x0

    .line 135
    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    .line 89
    invoke-super {p0, p1, p2, p3}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;

    move-result-object p1

    .line 90
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;->getActivity()Landroidx/fragment/app/FragmentActivity;

    const p2, 0x7f090178

    .line 91
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    .line 92
    new-instance p3, Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog$2;

    invoke-direct {p3, p0}, Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog$2;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;)V

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p3, 0x7f09005b

    .line 99
    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    const/4 v0, 0x0

    .line 100
    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 101
    new-instance v0, Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog$3;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog$3;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;)V

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 109
    invoke-virtual {p2}, Landroid/widget/TextView;->getId()I

    move-result p0

    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setNextFocusUpId(I)V

    .line 110
    invoke-virtual {p2}, Landroid/widget/TextView;->getId()I

    move-result p0

    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setNextFocusDownId(I)V

    .line 111
    invoke-virtual {p3}, Landroid/widget/TextView;->getId()I

    move-result p0

    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setNextFocusLeftId(I)V

    .line 112
    invoke-virtual {p2}, Landroid/widget/TextView;->getId()I

    move-result p0

    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setNextFocusRightId(I)V

    .line 113
    invoke-virtual {p3}, Landroid/widget/TextView;->getId()I

    move-result p0

    invoke-virtual {p3, p0}, Landroid/widget/TextView;->setNextFocusUpId(I)V

    .line 114
    invoke-virtual {p3}, Landroid/widget/TextView;->getId()I

    move-result p0

    invoke-virtual {p3, p0}, Landroid/widget/TextView;->setNextFocusDownId(I)V

    .line 115
    invoke-virtual {p3}, Landroid/widget/TextView;->getId()I

    move-result p0

    invoke-virtual {p3, p0}, Landroid/widget/TextView;->setNextFocusLeftId(I)V

    .line 116
    invoke-virtual {p2}, Landroid/widget/TextView;->getId()I

    move-result p0

    invoke-virtual {p3, p0}, Landroid/widget/TextView;->setNextFocusRightId(I)V

    return-object p1
.end method

.method public onPause()V
    .locals 0

    .line 166
    invoke-super {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->onPause()V

    .line 167
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    invoke-interface {p0}, Lcom/sonymobile/cinemapro/CameraAccessor;->requestStopWbCustom()V

    return-void
.end method

.method public onResume()V
    .locals 1

    .line 159
    invoke-super {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->onResume()V

    .line 160
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    invoke-interface {v0}, Lcom/sonymobile/cinemapro/CameraAccessor;->requestPrepareWbCustom()V

    .line 161
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;->getView()Landroid/view/View;

    move-result-object p0

    const v0, 0x7f090178

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    return-void
.end method

.method public onStart()V
    .locals 1

    .line 141
    invoke-super {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->onStart()V

    .line 142
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    if-eqz v0, :cond_0

    .line 143
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;->mWbCustomStateChangedListener:Lcom/sonymobile/cinemapro/CameraAccessor$WbCustomStateChangedListener;

    invoke-interface {v0, p0}, Lcom/sonymobile/cinemapro/CameraAccessor;->registerWbCustomStateChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$WbCustomStateChangedListener;)V

    :cond_0
    return-void
.end method

.method public onStop()V
    .locals 2

    .line 149
    invoke-super {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->onStop()V

    .line 150
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    if-eqz v0, :cond_0

    .line 151
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;->mWbCustomStateChangedListener:Lcom/sonymobile/cinemapro/CameraAccessor$WbCustomStateChangedListener;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/CameraAccessor;->unregisterWbCustomStateChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$WbCustomStateChangedListener;)V

    .line 153
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;->getView()Landroid/view/View;

    move-result-object p0

    const v0, 0x7f090288

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/ImageView;

    const/4 v0, 0x4

    .line 154
    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method
