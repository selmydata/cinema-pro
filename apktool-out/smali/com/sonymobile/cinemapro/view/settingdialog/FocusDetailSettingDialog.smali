.class public Lcom/sonymobile/cinemapro/view/settingdialog/FocusDetailSettingDialog;
.super Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;
.source "FocusDetailSettingDialog.java"


# static fields
.field protected static final KEY_FOCUS_RANGE:Ljava/lang/String; = "FocusRange"

.field private static final PICKER_ROW_COUNT:I = 0x3


# instance fields
.field private mIsInitialFocusLabelEnabled:Z

.field private mValues:[Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;-><init>()V

    return-void
.end method

.method private getValues()[Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;
    .locals 2

    .line 188
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusDetailSettingDialog;->mValues:[Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;

    if-nez v0, :cond_0

    .line 189
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_PULL_FOCUS_SPEED:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getOptions(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusDetailSettingDialog;->mValues:[Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;

    .line 191
    invoke-static {}, Ljava/util/Collections;->reverseOrder()Ljava/util/Comparator;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 193
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusDetailSettingDialog;->mValues:[Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;

    return-object p0
.end method


# virtual methods
.method protected getCustomView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 1

    const p0, 0x7f0c0044

    const/4 v0, 0x0

    .line 154
    invoke-virtual {p1, p0, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method protected getDefaultIndex()I
    .locals 4

    .line 199
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_PULL_FOCUS_SPEED:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;

    const/4 v1, 0x0

    move v2, v1

    .line 200
    :goto_0
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusDetailSettingDialog;->getValues()[Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;

    move-result-object v3

    array-length v3, v3

    if-ge v2, v3, :cond_1

    .line 201
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusDetailSettingDialog;->getValues()[Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;

    move-result-object v3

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
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 169
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 170
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusDetailSettingDialog;->getValues()[Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    aget-object v4, v1, v3

    .line 171
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v4}, Lcom/sonymobile/cinemapro/setting/parameters/CinemaSettingResource;->getShortStringResId(Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;)I

    move-result v4

    invoke-virtual {p0, v4}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusDetailSettingDialog;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const v5, 0x7f1001f7

    .line 172
    invoke-virtual {p0, v5}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusDetailSettingDialog;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 173
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method protected getEnabledItemList()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 180
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 181
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusDetailSettingDialog;->getValues()[Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, p0, v2

    const/4 v3, 0x1

    .line 182
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method protected getPositiveButtonId()I
    .locals 0

    const p0, 0x7f10024b

    return p0
.end method

.method protected getTitleId()I
    .locals 0

    const p0, 0x7f1001ed

    return p0
.end method

.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 5

    .line 63
    invoke-super {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->onActivityCreated(Landroid/os/Bundle;)V

    .line 64
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusDetailSettingDialog;->getView()Landroid/view/View;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 69
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusDetailSettingDialog;->getView()Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0900f1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 71
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusDetailSettingDialog;->getView()Landroid/view/View;

    move-result-object v2

    const v3, 0x7f0900f0

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    if-eqz v2, :cond_1

    if-eqz v0, :cond_1

    .line 73
    new-instance v3, Lcom/sonymobile/cinemapro/view/settingdialog/FocusDetailSettingDialog$1;

    invoke-direct {v3, p0, v2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusDetailSettingDialog$1;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/FocusDetailSettingDialog;Landroid/widget/TextView;)V

    invoke-virtual {v0, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_1
    const v0, 0x7f090177

    .line 91
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    const v2, 0x7f09023f

    .line 93
    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout$LayoutParams;

    .line 95
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout$LayoutParams;

    const v3, 0x7f0900f4

    .line 97
    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout$LayoutParams;

    .line 98
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusDetailSettingDialog;->getContext()Landroid/content/Context;

    move-result-object v3

    if-eqz v3, :cond_2

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusDetailSettingDialog;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->densityDpi:I

    const/16 v4, 0x1a4

    if-le v3, v4, :cond_2

    .line 100
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusDetailSettingDialog;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0700e3

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    iput v3, v0, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 102
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusDetailSettingDialog;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v3, 0x7f0700a5

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, v2, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 104
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusDetailSettingDialog;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f0700af

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, v1, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 106
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusDetailSettingDialog;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    iput p0, p1, Landroid/widget/LinearLayout$LayoutParams;->height:I

    goto :goto_0

    .line 109
    :cond_2
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusDetailSettingDialog;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0700e4

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    iput v3, v0, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 111
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusDetailSettingDialog;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v3, 0x7f0700a6

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, v2, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 113
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusDetailSettingDialog;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f0700b0

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, v1, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 115
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusDetailSettingDialog;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    iput p0, p1, Landroid/widget/LinearLayout$LayoutParams;->height:I

    :goto_0
    return-void
.end method

.method protected onCloseDialog()V
    .locals 5

    .line 216
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_FOCUS_LABEL_ENABLED:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 218
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object v1

    iget-boolean v2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusDetailSettingDialog;->mIsInitialFocusLabelEnabled:Z

    sget-object v3, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;->SET:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;

    sget-object v4, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->MENU:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

    invoke-virtual {v1, v2, v0, v3, v4}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendFocusMarkerChangeEvent(ZZLcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;)V

    .line 221
    invoke-super {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->onCloseDialog()V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 0

    .line 48
    invoke-super {p0, p1, p2, p3}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_0

    const p1, 0x7f0901e0

    .line 50
    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    const p1, 0x7f090140

    .line 51
    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundColor(I)V

    const p1, 0x7f0901b8

    .line 52
    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundColor(I)V

    const p1, 0x7f0900a4

    .line 53
    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundColor(I)V

    const p1, 0x7f090092

    .line 54
    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundColor(I)V

    const p1, 0x7f090177

    .line 55
    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;

    const/4 p2, 0x3

    .line 56
    invoke-virtual {p1, p2}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->setRowCount(I)V

    :cond_0
    return-object p0
.end method

.method protected onPickerValueChanged(I)V
    .locals 2

    .line 210
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_PULL_FOCUS_SPEED:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    .line 211
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusDetailSettingDialog;->getValues()[Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;

    move-result-object p0

    aget-object p0, p0, p1

    .line 210
    invoke-virtual {v0, v1, p0}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->set(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;Ljava/lang/Object;)V

    return-void
.end method

.method public onResume()V
    .locals 4

    .line 122
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_FOCUS_LABEL_ENABLED:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusDetailSettingDialog;->mIsInitialFocusLabelEnabled:Z

    .line 125
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusDetailSettingDialog;->getView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1

    const v1, 0x7f0900f0

    .line 127
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 128
    iget-boolean v2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusDetailSettingDialog;->mIsInitialFocusLabelEnabled:Z

    if-eqz v2, :cond_0

    const v2, 0x7f100230

    goto :goto_0

    :cond_0
    const v2, 0x7f10022f

    :goto_0
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    const v1, 0x7f090177

    .line 133
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const v2, 0x7f0900f1

    .line 134
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const v3, 0x7f090178

    .line 135
    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 136
    invoke-virtual {v2}, Landroid/view/View;->getId()I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/view/View;->setNextFocusUpId(I)V

    .line 137
    invoke-virtual {v0}, Landroid/view/View;->getId()I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/view/View;->setNextFocusDownId(I)V

    .line 138
    invoke-virtual {v1}, Landroid/view/View;->getId()I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/view/View;->setNextFocusLeftId(I)V

    .line 139
    invoke-virtual {v1}, Landroid/view/View;->getId()I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/view/View;->setNextFocusRightId(I)V

    .line 140
    invoke-virtual {v2}, Landroid/view/View;->getId()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/view/View;->setNextFocusUpId(I)V

    .line 141
    invoke-virtual {v1}, Landroid/view/View;->getId()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/view/View;->setNextFocusDownId(I)V

    .line 142
    invoke-virtual {v2}, Landroid/view/View;->getId()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/view/View;->setNextFocusLeftId(I)V

    .line 143
    invoke-virtual {v2}, Landroid/view/View;->getId()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/view/View;->setNextFocusRightId(I)V

    .line 144
    invoke-virtual {v1}, Landroid/view/View;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setNextFocusUpId(I)V

    .line 145
    invoke-virtual {v0}, Landroid/view/View;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setNextFocusDownId(I)V

    .line 146
    invoke-virtual {v0}, Landroid/view/View;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setNextFocusLeftId(I)V

    .line 147
    invoke-virtual {v0}, Landroid/view/View;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setNextFocusRightId(I)V

    .line 149
    :cond_1
    invoke-super {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->onResume()V

    return-void
.end method

.method public setPicker()V
    .locals 1

    .line 226
    invoke-super {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->setPicker()V

    .line 227
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusDetailSettingDialog;->getView()Landroid/view/View;

    move-result-object p0

    if-nez p0, :cond_0

    return-void

    :cond_0
    const v0, 0x7f090177

    .line 231
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;

    const/4 v0, 0x0

    .line 233
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->setOnCenterClickListener(Lcom/sonymobile/cinemapro/view/widget/DrumPicker$OnCenterClickListener;)V

    return-void
.end method
