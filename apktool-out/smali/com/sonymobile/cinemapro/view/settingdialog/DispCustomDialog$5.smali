.class synthetic Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog$5;
.super Ljava/lang/Object;
.source "DispCustomDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Histogram:[I

.field static final synthetic $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$MeteredManual:[I

.field static final synthetic $SwitchMap$com$sonymobile$cinemapro$setting$parameters$FrameLine:[I

.field static final synthetic $SwitchMap$com$sonymobile$cinemapro$setting$parameters$GridLine:[I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 247
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;->values()[Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog$5;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$MeteredManual:[I

    const/4 v1, 0x1

    :try_start_0
    sget-object v2, Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;->ON:Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;->ordinal()I

    move-result v2

    aput v1, v0, v2
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const/4 v0, 0x2

    :try_start_1
    sget-object v2, Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog$5;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$MeteredManual:[I

    sget-object v3, Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;->OFF:Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;->ordinal()I

    move-result v3

    aput v0, v2, v3
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    .line 236
    :catch_1
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;->values()[Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;

    move-result-object v2

    array-length v2, v2

    new-array v2, v2, [I

    sput-object v2, Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog$5;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Histogram:[I

    :try_start_2
    sget-object v3, Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;->LUMINANCE:Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;->ordinal()I

    move-result v3

    aput v1, v2, v3
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    :try_start_3
    sget-object v2, Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog$5;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Histogram:[I

    sget-object v3, Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;->OFF:Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;->ordinal()I

    move-result v3

    aput v0, v2, v3
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_3

    .line 225
    :catch_3
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/parameters/GridLine;->values()[Lcom/sonymobile/cinemapro/setting/parameters/GridLine;

    move-result-object v2

    array-length v2, v2

    new-array v2, v2, [I

    sput-object v2, Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog$5;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$GridLine:[I

    :try_start_4
    sget-object v3, Lcom/sonymobile/cinemapro/setting/parameters/GridLine;->ON:Lcom/sonymobile/cinemapro/setting/parameters/GridLine;

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/setting/parameters/GridLine;->ordinal()I

    move-result v3

    aput v1, v2, v3
    :try_end_4
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4 .. :try_end_4} :catch_4

    :catch_4
    :try_start_5
    sget-object v2, Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog$5;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$GridLine:[I

    sget-object v3, Lcom/sonymobile/cinemapro/setting/parameters/GridLine;->OFF:Lcom/sonymobile/cinemapro/setting/parameters/GridLine;

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/setting/parameters/GridLine;->ordinal()I

    move-result v3

    aput v0, v2, v3
    :try_end_5
    .catch Ljava/lang/NoSuchFieldError; {:try_start_5 .. :try_end_5} :catch_5

    .line 208
    :catch_5
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;->values()[Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;

    move-result-object v2

    array-length v2, v2

    new-array v2, v2, [I

    sput-object v2, Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog$5;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$FrameLine:[I

    :try_start_6
    sget-object v3, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;->_2_39_1:Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;->ordinal()I

    move-result v3

    aput v1, v2, v3
    :try_end_6
    .catch Ljava/lang/NoSuchFieldError; {:try_start_6 .. :try_end_6} :catch_6

    :catch_6
    :try_start_7
    sget-object v1, Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog$5;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$FrameLine:[I

    sget-object v2, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;->_2_00_1:Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;->ordinal()I

    move-result v2

    aput v0, v1, v2
    :try_end_7
    .catch Ljava/lang/NoSuchFieldError; {:try_start_7 .. :try_end_7} :catch_7

    :catch_7
    :try_start_8
    sget-object v0, Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog$5;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$FrameLine:[I

    sget-object v1, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;->_16_9:Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_8
    .catch Ljava/lang/NoSuchFieldError; {:try_start_8 .. :try_end_8} :catch_8

    :catch_8
    :try_start_9
    sget-object v0, Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog$5;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$FrameLine:[I

    sget-object v1, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;->_4_3:Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_9
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_9} :catch_9

    :catch_9
    :try_start_a
    sget-object v0, Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog$5;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$FrameLine:[I

    sget-object v1, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;->OFF:Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_a
    .catch Ljava/lang/NoSuchFieldError; {:try_start_a .. :try_end_a} :catch_a

    :catch_a
    return-void
.end method
