.class public Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;
.super Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;
.source "PickerSettingDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog$NotifyScrollStateChangedTask;
    }
.end annotation


# static fields
.field protected static final PICKER_INVALID_POSITION:I = -0x1

.field protected static final STORAGE_TYPE:Ljava/lang/String; = "StorageType"

.field protected static final USER_SETTING_KEY:Ljava/lang/String; = "UserSettingKey"

.field private static final WAIT_SCROLL_STATE_STABLED_TIME_MILLIS:I = 0x64


# instance fields
.field private mNotifyScrollStateChangedTask:Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog$NotifyScrollStateChangedTask;

.field protected mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

.field protected mValues:[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;


# direct methods
.method static bridge synthetic -$$Nest$fgetmNotifyScrollStateChangedTask(Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;)Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog$NotifyScrollStateChangedTask;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->mNotifyScrollStateChangedTask:Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog$NotifyScrollStateChangedTask;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmNotifyScrollStateChangedTask(Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog$NotifyScrollStateChangedTask;)V
    .locals 0

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->mNotifyScrollStateChangedTask:Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog$NotifyScrollStateChangedTask;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 41
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;-><init>()V

    return-void
.end method

.method public static newInstance(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;
    .locals 2

    .line 75
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 76
    const-string v1, "UserSettingKey"

    invoke-virtual {v0, v1, p0}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    .line 77
    new-instance p0, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;-><init>()V

    .line 78
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->setArguments(Landroid/os/Bundle;)V

    return-object p0
.end method


# virtual methods
.method protected changeEnabled(Z)V
    .locals 1

    .line 191
    invoke-super {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->changeEnabled(Z)V

    .line 192
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->getView()Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_0

    const v0, 0x7f090177

    .line 194
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;

    .line 195
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->setEnabled(Z)V

    :cond_0
    return-void
.end method

.method protected getContentDescriptionValues()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 243
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->getUserSettingKey()Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 245
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->getPickerValues(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v1

    iput-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->mValues:[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    .line 246
    invoke-virtual {p0, v1, v0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->getContentDescriptionValuesInternal([Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 248
    :cond_0
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method protected getContentDescriptionValuesInternal([Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;",
            "Lcom/sonymobile/cinemapro/configuration/UserSettingKey;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 314
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 315
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p1, v1

    .line 316
    invoke-static {v2}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource;->getContentDescriptionResId(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    .line 318
    invoke-virtual {p0, v2}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p2, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object p2
.end method

.method protected getCustomView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 2

    const v0, 0x7f0c004b

    const/4 v1, 0x0

    .line 136
    invoke-virtual {p1, v0, p2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const p2, 0x7f090177

    .line 138
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    check-cast p2, Landroid/widget/FrameLayout$LayoutParams;

    .line 139
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->densityDpi:I

    const/16 v1, 0x1a4

    if-le v0, v1, :cond_0

    .line 141
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0700ca

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    iput p0, p2, Landroid/widget/FrameLayout$LayoutParams;->height:I

    goto :goto_0

    .line 144
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0700cb

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    iput p0, p2, Landroid/widget/FrameLayout$LayoutParams;->height:I

    :goto_0
    return-object p1
.end method

.method protected getDefaultIndex()I
    .locals 5

    .line 221
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->getUserSettingKey()Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 223
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    invoke-interface {v2, v0}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    move v2, v1

    .line 224
    :goto_0
    iget-object v3, p0, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->mValues:[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    array-length v4, v3

    if-ge v2, v4, :cond_1

    .line 225
    aget-object v3, v3, v2

    if-ne v0, v3, :cond_0

    return v2

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method protected getDisplayValues()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 234
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->getUserSettingKey()Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 236
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->getPickerValues(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v1

    iput-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->mValues:[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    .line 237
    invoke-virtual {p0, v1, v0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->getDisplayValuesInternal([Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 239
    :cond_0
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method protected getDisplayValuesInternal([Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;",
            "Lcom/sonymobile/cinemapro/configuration/UserSettingKey;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 305
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 306
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-object v2, p1, v1

    .line 307
    invoke-static {v2}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource;->getMiddleStringResId(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p2, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object p2
.end method

.method protected getEnabledItemList()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 252
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->getUserSettingKey()Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 254
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->getPickerValues(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v1

    iput-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->mValues:[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    .line 255
    invoke-virtual {p0, v1, v0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->getEnabledItemListInternal([Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 257
    :cond_0
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method protected getEnabledItemListInternal([Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;",
            "Lcom/sonymobile/cinemapro/configuration/UserSettingKey;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 326
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 327
    array-length p2, p1

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p2, :cond_0

    aget-object v1, p1, v0

    const/4 v1, 0x1

    .line 328
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {p0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-object p0
.end method

.method protected getMarkedPosition()I
    .locals 1

    .line 290
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->getView()Landroid/view/View;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, -0x1

    return p0

    :cond_0
    const v0, 0x7f090177

    .line 294
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;

    .line 295
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getMarkedPosition()I

    move-result p0

    return p0
.end method

.method protected getPickerValues(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;
    .locals 0

    .line 299
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    invoke-interface {p0, p1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->getOptions(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p0

    return-object p0
.end method

.method protected getStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;
    .locals 2

    .line 181
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->getArguments()Landroid/os/Bundle;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 185
    :cond_0
    const-string v1, "StorageType"

    invoke-virtual {p0, v1}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object p0

    if-nez p0, :cond_1

    goto :goto_0

    .line 186
    :cond_1
    move-object v0, p0

    check-cast v0, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    :goto_0
    return-object v0
.end method

.method protected getTitleId()I
    .locals 1

    .line 152
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->getUserSettingKey()Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 154
    invoke-static {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource;->getKeyTitleResId(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)I

    move-result p0

    return p0

    .line 156
    :cond_0
    invoke-super {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->getTitleId()I

    move-result p0

    return p0
.end method

.method protected getUserSettingKey()Lcom/sonymobile/cinemapro/configuration/UserSettingKey;
    .locals 2

    .line 172
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->getArguments()Landroid/os/Bundle;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 176
    :cond_0
    const-string v1, "UserSettingKey"

    invoke-virtual {p0, v1}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object p0

    if-nez p0, :cond_1

    goto :goto_0

    .line 177
    :cond_1
    move-object v0, p0

    check-cast v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    :goto_0
    return-object v0
.end method

.method public isEnabled()Z
    .locals 2

    .line 201
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->getView()Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    .line 205
    :cond_0
    invoke-super {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->isEnabled()Z

    move-result p0

    if-eqz p0, :cond_1

    const p0, 0x7f090177

    invoke-virtual {v0, p0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method protected isEnabledItem(I)Z
    .locals 1

    .line 399
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->getView()Landroid/view/View;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const v0, 0x7f090177

    .line 403
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;

    .line 404
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->isEnabledItem(I)Z

    move-result p0

    return p0
.end method

.method public isRecordingEnabled()Z
    .locals 3

    .line 389
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->getView()Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    :cond_0
    const v2, 0x7f090177

    .line 393
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;

    .line 394
    invoke-super {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->isRecordingEnabled()Z

    move-result p0

    if-eqz p0, :cond_1

    .line 395
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getScrollState()I

    move-result p0

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 0

    .line 84
    invoke-super {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->onActivityCreated(Landroid/os/Bundle;)V

    .line 85
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    if-eqz p1, :cond_0

    .line 86
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    invoke-interface {p1}, Lcom/sonymobile/cinemapro/CameraAccessor;->getUserSettings()Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    :cond_0
    return-void
.end method

.method protected onCloseDialog()V
    .locals 5

    .line 161
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->getUserSettingKey()Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    move-result-object v0

    .line 162
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->getMarkedPosition()I

    move-result v1

    if-eqz v0, :cond_0

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    .line 164
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object v2

    iget-object v3, p0, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->mValues:[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    aget-object v1, v3, v1

    iget-object v3, p0, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    .line 165
    invoke-interface {v3, v0}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    sget-object v3, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;->SET:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;

    sget-object v4, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->MENU:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

    invoke-virtual {v2, v1, v0, v3, v4}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->setSettingsValue(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;)V

    .line 168
    :cond_0
    invoke-super {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->onCloseDialog()V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 0

    .line 94
    invoke-super {p0, p1, p2, p3}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_1

    const p1, 0x7f0901e0

    .line 96
    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    const p1, 0x7f090177

    .line 97
    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;

    const p2, 0x7f09023c

    .line 98
    invoke-virtual {p0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    if-eqz p1, :cond_0

    .line 102
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getId()I

    move-result p3

    invoke-virtual {p1, p3}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->setNextFocusLeftId(I)V

    .line 103
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getId()I

    move-result p3

    invoke-virtual {p1, p3}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->setNextFocusRightId(I)V

    .line 104
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getId()I

    move-result p3

    invoke-virtual {p1, p3}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->setNextFocusUpId(I)V

    .line 105
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getId()I

    move-result p3

    invoke-virtual {p1, p3}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->setNextFocusDownId(I)V

    .line 106
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->requestFocus()Z

    :cond_0
    if-eqz p2, :cond_1

    .line 109
    invoke-virtual {p2}, Landroid/view/View;->getId()I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/view/View;->setNextFocusLeftId(I)V

    .line 110
    invoke-virtual {p2}, Landroid/view/View;->getId()I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/view/View;->setNextFocusRightId(I)V

    .line 111
    invoke-virtual {p2}, Landroid/view/View;->getId()I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/view/View;->setNextFocusUpId(I)V

    if-eqz p1, :cond_1

    .line 113
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getId()I

    move-result p1

    invoke-virtual {p2, p1}, Landroid/view/View;->setNextFocusDownId(I)V

    :cond_1
    return-object p0
.end method

.method public onPause()V
    .locals 1

    .line 129
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    invoke-interface {v0}, Lcom/sonymobile/cinemapro/setting/UserSettings;->commit()V

    .line 130
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->apply()V

    .line 131
    invoke-super {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->onPause()V

    return-void
.end method

.method protected onPickerScrollEnd()V
    .locals 0

    return-void
.end method

.method protected onPickerScrollStart()V
    .locals 0

    return-void
.end method

.method protected onPickerValueChanged(I)V
    .locals 1

    .line 209
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->mValues:[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    aget-object p0, p0, p1

    invoke-interface {v0, p0}, Lcom/sonymobile/cinemapro/setting/UserSettings;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    return-void
.end method

.method public onResume()V
    .locals 0

    .line 122
    invoke-super {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->onResume()V

    .line 124
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->setPicker()V

    return-void
.end method

.method protected remove([Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;
    .locals 0

    .line 334
    new-instance p0, Ljava/util/ArrayList;

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 335
    invoke-interface {p0, p2}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    const/4 p1, 0x0

    .line 336
    new-array p1, p1, [Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    invoke-interface {p0, p1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    return-object p0
.end method

.method protected setPicker()V
    .locals 5

    .line 340
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->getView()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const v1, 0x7f090177

    .line 344
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;

    .line 345
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->getDisplayValues()Ljava/util/List;

    move-result-object v1

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->getContentDescriptionValues()Ljava/util/List;

    move-result-object v2

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->getEnabledItemList()Ljava/util/List;

    move-result-object v3

    .line 346
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->getDefaultIndex()I

    move-result v4

    .line 345
    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->setItems(Ljava/util/List;Ljava/util/List;Ljava/util/List;I)V

    .line 347
    new-instance v1, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog$1;

    invoke-direct {v1, p0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog$1;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;)V

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->setOnValueChangedListener(Lcom/sonymobile/cinemapro/view/widget/DrumPicker$OnValueChangedListener;)V

    .line 353
    new-instance v1, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog$2;

    invoke-direct {v1, p0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog$2;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;)V

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->setOnCenterClickListener(Lcom/sonymobile/cinemapro/view/widget/DrumPicker$OnCenterClickListener;)V

    .line 359
    new-instance v1, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog$3;

    invoke-direct {v1, p0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog$3;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;)V

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->addOnScrollListener(Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;)V

    const/high16 p0, 0x40000

    .line 383
    invoke-virtual {v0, p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->setDescendantFocusability(I)V

    .line 384
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->requestFocus()Z

    return-void
.end method

.method protected setRightHeader(ZIILandroid/view/View$OnClickListener;)V
    .locals 4

    .line 262
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->getView()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, -0x1

    const v2, 0x7f09023d

    if-ne p2, v1, :cond_1

    .line 267
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    const/16 v1, 0x8

    invoke-virtual {p2, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 269
    :cond_1
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    .line 270
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setText(I)V

    .line 272
    :goto_0
    invoke-virtual {p0, v0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->updateRightHeaderVisibility(Landroid/view/View;Z)V

    .line 273
    invoke-virtual {p0, v0, p3}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->updateRightHeaderValue(Landroid/view/View;I)V

    const p0, 0x7f09023c

    .line 274
    invoke-virtual {v0, p0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0, p4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method protected updateRightHeaderValue(Landroid/view/View;I)V
    .locals 0

    const p0, 0x7f09023e

    .line 286
    invoke-virtual {p1, p0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/TextView;

    invoke-virtual {p0, p2}, Landroid/widget/TextView;->setText(I)V

    return-void
.end method

.method protected updateRightHeaderVisibility(Landroid/view/View;Z)V
    .locals 2

    const p0, 0x7f09023c

    .line 278
    invoke-virtual {p1, p0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz p2, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    const/4 v1, 0x4

    :goto_0
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f090177

    .line 281
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    if-eqz p2, :cond_1

    goto :goto_1

    :cond_1
    move p0, v0

    :goto_1
    invoke-virtual {p1, p0}, Landroid/view/View;->setNextFocusUpId(I)V

    return-void
.end method
