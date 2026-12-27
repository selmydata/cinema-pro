.class public Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource;
.super Ljava/lang/Object;
.source "UserSettingResource.java"


# static fields
.field private static final FONT_SCALE_HUGE:F = 1.3f

.field private static final FONT_SCALE_LARGE:F = 1.15f

.field private static final FONT_SCALE_NORMAL:F = 1.0f

.field private static final FONT_SCALE_SMALL:F = 0.85f


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getContentDescriptionResId(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)I
    .locals 3

    const/4 v0, -0x1

    if-nez p0, :cond_0

    return v0

    .line 580
    :cond_0
    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey:[I

    invoke-interface {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;->getKey()Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ordinal()I

    move-result v2

    aget v1, v1, v2

    const/4 v2, 0x6

    if-eq v1, v2, :cond_4

    const/16 v2, 0xd

    if-eq v1, v2, :cond_1

    goto :goto_0

    .line 615
    :cond_1
    instance-of v1, p0, Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;

    if-eqz v1, :cond_5

    .line 616
    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$WbMode:[I

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;->ordinal()I

    move-result p0

    aget p0, v1, p0

    const/4 v1, 0x1

    if-eq p0, v1, :cond_3

    const/4 v1, 0x2

    if-eq p0, v1, :cond_2

    goto :goto_0

    :cond_2
    const p0, 0x7f1001a8

    return p0

    :cond_3
    const p0, 0x7f100209

    return p0

    .line 582
    :cond_4
    instance-of v1, p0, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    if-eqz v1, :cond_5

    .line 583
    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$WhiteBalance:[I

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->ordinal()I

    move-result p0

    aget p0, v1, p0

    packed-switch p0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    const p0, 0x7f100207

    return p0

    :pswitch_1
    const p0, 0x7f100206

    return p0

    :pswitch_2
    const p0, 0x7f100205

    return p0

    :pswitch_3
    const p0, 0x7f1002e5

    return p0

    :pswitch_4
    const p0, 0x7f1002e4

    return p0

    :pswitch_5
    const p0, 0x7f1002e3

    return p0

    :pswitch_6
    const p0, 0x7f1001ba

    return p0

    :pswitch_7
    const p0, 0x7f1001e8

    return p0

    :pswitch_8
    const p0, 0x7f1001e4

    return p0

    :pswitch_9
    const p0, 0x7f1001e6

    return p0

    :pswitch_a
    const p0, 0x7f1001e7

    return p0

    :pswitch_b
    const p0, 0x7f1001e9

    return p0

    :cond_5
    :goto_0
    return v0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static getIsoIntValueStringId(Lcom/sonymobile/cinemapro/configuration/parameters/Iso;)I
    .locals 1

    .line 682
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Iso:[I

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;->ordinal()I

    move-result p0

    aget p0, v0, p0

    packed-switch p0, :pswitch_data_0

    const/4 p0, -0x1

    return p0

    :pswitch_0
    const p0, 0x7f1002bd

    return p0

    :pswitch_1
    const p0, 0x7f1002ba

    return p0

    :pswitch_2
    const p0, 0x7f1002b8

    return p0

    :pswitch_3
    const p0, 0x7f1002b6

    return p0

    :pswitch_4
    const p0, 0x7f1002b4

    return p0

    :pswitch_5
    const p0, 0x7f1002b2

    return p0

    :pswitch_6
    const p0, 0x7f1002c6

    return p0

    :pswitch_7
    const p0, 0x7f1002c4

    return p0

    :pswitch_8
    const p0, 0x7f1002c2

    return p0

    :pswitch_9
    const p0, 0x7f1002c0

    return p0

    :pswitch_a
    const p0, 0x7f1002be

    return p0

    :pswitch_b
    const p0, 0x7f1002bb

    return p0

    :pswitch_c
    const p0, 0x7f1002b9

    return p0

    :pswitch_d
    const p0, 0x7f1002b7

    return p0

    :pswitch_e
    const p0, 0x7f1002b5

    return p0

    :pswitch_f
    const p0, 0x7f1002b3

    return p0

    :pswitch_10
    const p0, 0x7f1002c7

    return p0

    :pswitch_11
    const p0, 0x7f1002c5

    return p0

    :pswitch_12
    const p0, 0x7f1002c3

    return p0

    :pswitch_13
    const p0, 0x7f1002c1

    return p0

    :pswitch_14
    const p0, 0x7f1002bf

    return p0

    :pswitch_15
    const p0, 0x7f1002bc

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static getKeyTitleResId(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)I
    .locals 1

    .line 640
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey:[I

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ordinal()I

    move-result p0

    aget p0, v0, p0

    packed-switch p0, :pswitch_data_0

    :pswitch_0
    const/4 p0, -0x1

    return p0

    :pswitch_1
    const p0, 0x7f1001b9

    return p0

    :pswitch_2
    const p0, 0x7f100125

    return p0

    :pswitch_3
    const p0, 0x7f100128

    return p0

    :pswitch_4
    const p0, 0x7f10018b

    return p0

    :pswitch_5
    const p0, 0x7f10018f

    return p0

    :pswitch_6
    const p0, 0x7f1001b3

    return p0

    :pswitch_7
    const p0, 0x7f1001a7

    return p0

    :pswitch_8
    const p0, 0x7f1001af

    return p0

    :pswitch_9
    const p0, 0x7f10018a

    return p0

    :pswitch_a
    const p0, 0x7f100131

    return p0

    :pswitch_b
    const p0, 0x7f1001b2

    return p0

    :pswitch_c
    const p0, 0x7f1001bc

    return p0

    :pswitch_d
    const p0, 0x7f1001b0

    return p0

    :pswitch_e
    const p0, 0x7f100138

    return p0

    :pswitch_f
    const p0, 0x7f1001b6

    return p0

    :pswitch_10
    const p0, 0x7f1001b4

    return p0

    :pswitch_11
    const p0, 0x7f1001b5

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_0
        :pswitch_0
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public static getLongStringResId(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)I
    .locals 3

    const/4 v0, -0x1

    if-nez p0, :cond_0

    return v0

    .line 36
    :cond_0
    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey:[I

    invoke-interface {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;->getKey()Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ordinal()I

    move-result v2

    aget v1, v1, v2

    const/4 v2, 0x1

    if-eq v1, v2, :cond_1

    goto :goto_0

    .line 38
    :cond_1
    instance-of v1, p0, Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    if-eqz v1, :cond_2

    .line 39
    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Look:[I

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/Look;->ordinal()I

    move-result p0

    aget p0, v1, p0

    packed-switch p0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    const p0, 0x7f100173

    return p0

    :pswitch_1
    const p0, 0x7f100172

    return p0

    :pswitch_2
    const p0, 0x7f100170

    return p0

    :pswitch_3
    const p0, 0x7f10016e

    return p0

    :pswitch_4
    const p0, 0x7f10016c

    return p0

    :pswitch_5
    const p0, 0x7f10016a

    return p0

    :pswitch_6
    const p0, 0x7f100168

    return p0

    :pswitch_7
    const p0, 0x7f100166

    return p0

    :pswitch_8
    const p0, 0x7f100164

    return p0

    :cond_2
    :goto_0
    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static getMiddleStringResId(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)I
    .locals 5

    const/4 v0, -0x1

    if-nez p0, :cond_0

    return v0

    .line 81
    :cond_0
    invoke-static {}, Lcom/sonymobile/cinemapro/CinemaProApplication;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 83
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    iget v2, v2, Landroid/content/res/Configuration;->fontScale:F

    .line 84
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->densityDpi:I

    const/high16 v3, 0x3f800000    # 1.0f

    cmpl-float v3, v2, v3

    const/4 v4, 0x1

    if-lez v3, :cond_1

    .line 85
    sget v3, Landroid/util/DisplayMetrics;->DENSITY_DEVICE_STABLE:I

    if-gt v1, v3, :cond_2

    :cond_1
    const v1, 0x3fa66666    # 1.3f

    cmpl-float v1, v2, v1

    if-nez v1, :cond_3

    :cond_2
    move v1, v4

    goto :goto_0

    :cond_3
    const/4 v1, 0x0

    .line 90
    :goto_0
    sget-object v2, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey:[I

    invoke-interface {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;->getKey()Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ordinal()I

    move-result v3

    aget v2, v2, v3

    packed-switch v2, :pswitch_data_0

    goto/16 :goto_1

    .line 229
    :pswitch_0
    instance-of v1, p0, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

    if-eqz v1, :cond_a

    .line 230
    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Iris:[I

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;->ordinal()I

    move-result p0

    aget p0, v1, p0

    packed-switch p0, :pswitch_data_1

    goto/16 :goto_1

    :pswitch_1
    const p0, 0x7f100159

    return p0

    :pswitch_2
    const p0, 0x7f100158

    return p0

    :pswitch_3
    const p0, 0x7f100157

    return p0

    :pswitch_4
    const p0, 0x7f100156

    return p0

    :pswitch_5
    const p0, 0x7f100155

    return p0

    :pswitch_6
    const p0, 0x7f100154

    return p0

    :pswitch_7
    const p0, 0x7f100153

    return p0

    :pswitch_8
    const p0, 0x7f100152

    return p0

    .line 223
    :pswitch_9
    instance-of v1, p0, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;

    if-eqz v1, :cond_a

    .line 224
    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource;->getIsoIntValueStringId(Lcom/sonymobile/cinemapro/configuration/parameters/Iso;)I

    move-result p0

    return p0

    .line 190
    :pswitch_a
    instance-of v1, p0, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    if-eqz v1, :cond_a

    .line 191
    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$WhiteBalance:[I

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->ordinal()I

    move-result p0

    aget p0, v1, p0

    packed-switch p0, :pswitch_data_2

    goto/16 :goto_1

    :pswitch_b
    const p0, 0x7f1002e8

    return p0

    :pswitch_c
    const p0, 0x7f1002e7

    return p0

    :pswitch_d
    const p0, 0x7f1002e6

    return p0

    :pswitch_e
    const p0, 0x7f1002e5

    return p0

    :pswitch_f
    const p0, 0x7f1002e4

    return p0

    :pswitch_10
    const p0, 0x7f1002e3

    return p0

    :pswitch_11
    const p0, 0x7f1001ba

    return p0

    :pswitch_12
    const p0, 0x7f1001e8

    return p0

    :pswitch_13
    const p0, 0x7f1001e4

    return p0

    :pswitch_14
    const p0, 0x7f1001e6

    return p0

    :pswitch_15
    const p0, 0x7f1001e7

    return p0

    :pswitch_16
    const p0, 0x7f1001e9

    return p0

    .line 169
    :pswitch_17
    instance-of v1, p0, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    if-eqz v1, :cond_a

    .line 170
    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$CaptureFps:[I

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->ordinal()I

    move-result p0

    aget p0, v1, p0

    packed-switch p0, :pswitch_data_3

    goto/16 :goto_1

    :pswitch_18
    const p0, 0x7f1001be

    return p0

    :pswitch_19
    const p0, 0x7f1001bd

    return p0

    :pswitch_1a
    const p0, 0x7f1001c2

    return p0

    :pswitch_1b
    const p0, 0x7f1001c1

    return p0

    :pswitch_1c
    const p0, 0x7f1001c0

    return p0

    :pswitch_1d
    const p0, 0x7f1001bf

    return p0

    .line 150
    :pswitch_1e
    instance-of v1, p0, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    if-eqz v1, :cond_a

    .line 151
    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Fps:[I

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->ordinal()I

    move-result p0

    aget p0, v1, p0

    if-eq p0, v4, :cond_8

    const/4 v1, 0x2

    if-eq p0, v1, :cond_7

    const/4 v1, 0x3

    if-eq p0, v1, :cond_6

    const/4 v1, 0x4

    if-eq p0, v1, :cond_5

    const/4 v1, 0x5

    if-eq p0, v1, :cond_4

    goto/16 :goto_1

    :cond_4
    const p0, 0x7f1001c3

    return p0

    :cond_5
    const p0, 0x7f1001c7

    return p0

    :cond_6
    const p0, 0x7f1001c6

    return p0

    :cond_7
    const p0, 0x7f1001c5

    return p0

    :cond_8
    const p0, 0x7f1001c4

    return p0

    .line 98
    :pswitch_1f
    instance-of v1, p0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    if-eqz v1, :cond_a

    .line 99
    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$VideoSize:[I

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->ordinal()I

    move-result p0

    aget p0, v1, p0

    packed-switch p0, :pswitch_data_4

    goto :goto_1

    :pswitch_20
    const p0, 0x7f1002ef

    return p0

    :pswitch_21
    const p0, 0x7f100179

    return p0

    :pswitch_22
    const p0, 0x7f1001e0

    return p0

    :pswitch_23
    const p0, 0x7f1001e1

    return p0

    .line 92
    :pswitch_24
    instance-of v1, p0, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    if-eqz v1, :cond_a

    .line 93
    invoke-interface {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;->getTextId()I

    move-result p0

    return p0

    :pswitch_25
    if-eqz v1, :cond_9

    .line 120
    invoke-static {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource;->getShortStringResId(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)I

    move-result p0

    return p0

    .line 122
    :cond_9
    instance-of v1, p0, Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    if-eqz v1, :cond_a

    .line 123
    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Look:[I

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/Look;->ordinal()I

    move-result p0

    aget p0, v1, p0

    packed-switch p0, :pswitch_data_5

    goto :goto_1

    :pswitch_26
    const p0, 0x7f1001df

    return p0

    :pswitch_27
    const p0, 0x7f1001de

    return p0

    :pswitch_28
    const p0, 0x7f1001dd

    return p0

    :pswitch_29
    const p0, 0x7f1001dc

    return p0

    :pswitch_2a
    const p0, 0x7f1001db

    return p0

    :pswitch_2b
    const p0, 0x7f1001da

    return p0

    :pswitch_2c
    const p0, 0x7f1001d9

    return p0

    :pswitch_2d
    const p0, 0x7f1001d8

    return p0

    :pswitch_2e
    const p0, 0x7f1001d7

    return p0

    :cond_a
    :goto_1
    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_25
        :pswitch_24
        :pswitch_1f
        :pswitch_1e
        :pswitch_17
        :pswitch_a
        :pswitch_9
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x1
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x1
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
    .end packed-switch

    :pswitch_data_3
    .packed-switch 0x1
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
    .end packed-switch

    :pswitch_data_4
    .packed-switch 0x1
        :pswitch_23
        :pswitch_23
        :pswitch_22
        :pswitch_22
        :pswitch_21
        :pswitch_20
    .end packed-switch

    :pswitch_data_5
    .packed-switch 0x1
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_26
    .end packed-switch
.end method

.method public static getShortStringResId(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)I
    .locals 7

    .line 266
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey:[I

    invoke-interface {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;->getKey()Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x4

    const/4 v2, 0x3

    const v3, 0x7f100230

    const v4, 0x7f10022f

    const/4 v5, 0x2

    const/4 v6, 0x1

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_0

    .line 553
    :pswitch_0
    instance-of v0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;

    if-eqz v0, :cond_1b

    .line 554
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$PeakingColor:[I

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;->ordinal()I

    move-result p0

    aget p0, v0, p0

    if-eq p0, v6, :cond_3

    if-eq p0, v5, :cond_2

    if-eq p0, v2, :cond_1

    if-eq p0, v1, :cond_0

    goto/16 :goto_0

    :cond_0
    const p0, 0x7f100123

    return p0

    :cond_1
    const p0, 0x7f100127

    return p0

    :cond_2
    const p0, 0x7f100124

    return p0

    :cond_3
    const p0, 0x7f100126

    return p0

    .line 540
    :pswitch_1
    instance-of v0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

    if-eqz v0, :cond_1b

    .line 541
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Peaking:[I

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;->ordinal()I

    move-result p0

    aget p0, v0, p0

    if-eq p0, v6, :cond_5

    if-eq p0, v5, :cond_4

    goto/16 :goto_0

    :cond_4
    return v4

    :cond_5
    return v3

    .line 502
    :pswitch_2
    instance-of v0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;

    if-eqz v0, :cond_1b

    .line 503
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Histogram:[I

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;->ordinal()I

    move-result p0

    aget p0, v0, p0

    if-eq p0, v6, :cond_7

    if-eq p0, v5, :cond_6

    goto/16 :goto_0

    :cond_6
    return v4

    :cond_7
    return v3

    .line 489
    :pswitch_3
    instance-of v0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;

    if-eqz v0, :cond_1b

    .line 490
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$MeteredManual:[I

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;->ordinal()I

    move-result p0

    aget p0, v0, p0

    if-eq p0, v6, :cond_9

    if-eq p0, v5, :cond_8

    goto/16 :goto_0

    :cond_8
    return v4

    :cond_9
    return v3

    .line 476
    :pswitch_4
    instance-of v0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;

    if-eqz v0, :cond_1b

    .line 477
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$VideoStabilizer:[I

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;->ordinal()I

    move-result p0

    aget p0, v0, p0

    if-eq p0, v6, :cond_b

    if-eq p0, v5, :cond_a

    goto/16 :goto_0

    :cond_a
    return v4

    :cond_b
    return v3

    .line 459
    :pswitch_5
    instance-of v0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;

    if-eqz v0, :cond_1b

    .line 460
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$AwbLock:[I

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;->ordinal()I

    move-result p0

    aget p0, v0, p0

    if-eq p0, v6, :cond_c

    goto/16 :goto_0

    :cond_c
    const p0, 0x7f10017f

    return p0

    .line 446
    :pswitch_6
    instance-of v0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;

    if-eqz v0, :cond_1b

    .line 447
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$WbMode:[I

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;->ordinal()I

    move-result p0

    aget p0, v0, p0

    if-eq p0, v6, :cond_e

    if-eq p0, v5, :cond_d

    goto/16 :goto_0

    :cond_d
    const p0, 0x7f1001a8

    return p0

    :cond_e
    const p0, 0x7f1001a9

    return p0

    .line 305
    :pswitch_7
    instance-of v0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    if-eqz v0, :cond_1b

    .line 306
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$FocusRange:[I

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->ordinal()I

    move-result p0

    aget p0, v0, p0

    if-eq p0, v6, :cond_10

    if-eq p0, v5, :cond_f

    if-eq p0, v2, :cond_f

    goto/16 :goto_0

    :cond_f
    const p0, 0x7f100146

    return p0

    :cond_10
    const p0, 0x7f100144

    return p0

    .line 292
    :pswitch_8
    instance-of v0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;

    if-eqz v0, :cond_1b

    .line 293
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$MfHdrMode:[I

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;->ordinal()I

    move-result p0

    aget p0, v0, p0

    if-eq p0, v6, :cond_12

    if-eq p0, v5, :cond_11

    goto/16 :goto_0

    :cond_11
    const p0, 0x7f100189

    return p0

    :cond_12
    const p0, 0x7f100188

    return p0

    .line 279
    :pswitch_9
    instance-of v0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;

    if-eqz v0, :cond_1b

    .line 280
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$VideoHdr:[I

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;->ordinal()I

    move-result p0

    aget p0, v0, p0

    if-eq p0, v6, :cond_14

    if-eq p0, v5, :cond_13

    goto/16 :goto_0

    :cond_13
    return v4

    :cond_14
    const p0, 0x7f1002b1

    return p0

    .line 268
    :pswitch_a
    instance-of v0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;

    if-eqz v0, :cond_1b

    .line 269
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$VideoCodec:[I

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;->ordinal()I

    move-result p0

    aget p0, v0, p0

    if-eq p0, v6, :cond_15

    goto/16 :goto_0

    :cond_15
    const p0, 0x7f100147

    return p0

    .line 515
    :pswitch_b
    instance-of v0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

    if-eqz v0, :cond_1b

    .line 516
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Iris:[I

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;->ordinal()I

    move-result p0

    aget p0, v0, p0

    packed-switch p0, :pswitch_data_1

    goto/16 :goto_0

    :pswitch_c
    const p0, 0x7f100159

    return p0

    :pswitch_d
    const p0, 0x7f100158

    return p0

    :pswitch_e
    const p0, 0x7f100157

    return p0

    :pswitch_f
    const p0, 0x7f100156

    return p0

    :pswitch_10
    const p0, 0x7f100155

    return p0

    :pswitch_11
    const p0, 0x7f100154

    return p0

    :pswitch_12
    const p0, 0x7f100153

    return p0

    :pswitch_13
    const p0, 0x7f100152

    return p0

    .line 470
    :pswitch_14
    instance-of v0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;

    if-eqz v0, :cond_1b

    .line 471
    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource;->getIsoIntValueStringId(Lcom/sonymobile/cinemapro/configuration/parameters/Iso;)I

    move-result p0

    return p0

    .line 413
    :pswitch_15
    instance-of v0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    if-eqz v0, :cond_1b

    .line 414
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$WhiteBalance:[I

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->ordinal()I

    move-result p0

    aget p0, v0, p0

    packed-switch p0, :pswitch_data_2

    goto/16 :goto_0

    :pswitch_16
    const p0, 0x7f1002e8

    return p0

    :pswitch_17
    const p0, 0x7f1002e7

    return p0

    :pswitch_18
    const p0, 0x7f1002e6

    return p0

    :pswitch_19
    const p0, 0x7f1002e5

    return p0

    :pswitch_1a
    const p0, 0x7f1002e4

    return p0

    :pswitch_1b
    const p0, 0x7f1002e3

    return p0

    :pswitch_1c
    const p0, 0x7f10017a

    return p0

    :pswitch_1d
    const p0, 0x7f100180

    return p0

    :pswitch_1e
    const p0, 0x7f10017b

    return p0

    :pswitch_1f
    const p0, 0x7f10017d

    return p0

    :pswitch_20
    const p0, 0x7f10017e

    return p0

    :pswitch_21
    const p0, 0x7f100181

    return p0

    .line 392
    :pswitch_22
    instance-of v0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    if-eqz v0, :cond_1b

    .line 393
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$CaptureFps:[I

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->ordinal()I

    move-result p0

    aget p0, v0, p0

    packed-switch p0, :pswitch_data_3

    goto/16 :goto_0

    :pswitch_23
    const p0, 0x7f10013f

    return p0

    :pswitch_24
    const p0, 0x7f10013e

    return p0

    :pswitch_25
    const p0, 0x7f100143

    return p0

    :pswitch_26
    const p0, 0x7f100142

    return p0

    :pswitch_27
    const p0, 0x7f100141

    return p0

    :pswitch_28
    const p0, 0x7f100140

    return p0

    .line 373
    :pswitch_29
    instance-of v0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    if-eqz v0, :cond_1b

    .line 374
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Fps:[I

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->ordinal()I

    move-result p0

    aget p0, v0, p0

    if-eq p0, v6, :cond_1a

    if-eq p0, v5, :cond_19

    if-eq p0, v2, :cond_18

    if-eq p0, v1, :cond_17

    const/4 v0, 0x5

    if-eq p0, v0, :cond_16

    goto :goto_0

    :cond_16
    const p0, 0x7f100148

    return p0

    :cond_17
    const p0, 0x7f10014d

    return p0

    :cond_18
    const p0, 0x7f10014c

    return p0

    :cond_19
    const p0, 0x7f10014b

    return p0

    :cond_1a
    const p0, 0x7f10014a

    return p0

    .line 326
    :pswitch_2a
    instance-of v0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    if-eqz v0, :cond_1b

    .line 327
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$VideoSize:[I

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->ordinal()I

    move-result p0

    aget p0, v0, p0

    const v0, 0x7f100179

    packed-switch p0, :pswitch_data_4

    goto :goto_0

    :pswitch_2b
    const p0, 0x7f1002ef

    return p0

    :pswitch_2c
    return v0

    :pswitch_2d
    const p0, 0x7f100178

    return p0

    :pswitch_2e
    return v0

    .line 320
    :pswitch_2f
    instance-of v0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    if-eqz v0, :cond_1b

    .line 321
    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getFocalLengthResId()I

    move-result p0

    return p0

    .line 346
    :pswitch_30
    instance-of v0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    if-eqz v0, :cond_1b

    .line 347
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Look:[I

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/Look;->ordinal()I

    move-result p0

    aget p0, v0, p0

    packed-switch p0, :pswitch_data_5

    goto :goto_0

    :pswitch_31
    const p0, 0x7f100173

    return p0

    :pswitch_32
    const p0, 0x7f100171

    return p0

    :pswitch_33
    const p0, 0x7f10016f

    return p0

    :pswitch_34
    const p0, 0x7f10016d

    return p0

    :pswitch_35
    const p0, 0x7f10016b

    return p0

    :pswitch_36
    const p0, 0x7f100169

    return p0

    :pswitch_37
    const p0, 0x7f100167

    return p0

    :pswitch_38
    const p0, 0x7f100165

    return p0

    :pswitch_39
    const p0, 0x7f100164

    return p0

    :cond_1b
    :goto_0
    const/4 p0, -0x1

    return p0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_30
        :pswitch_2f
        :pswitch_2a
        :pswitch_29
        :pswitch_22
        :pswitch_15
        :pswitch_14
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x1
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x1
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
    .end packed-switch

    :pswitch_data_3
    .packed-switch 0x1
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
    .end packed-switch

    :pswitch_data_4
    .packed-switch 0x1
        :pswitch_2e
        :pswitch_2e
        :pswitch_2d
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
    .end packed-switch

    :pswitch_data_5
    .packed-switch 0x1
        :pswitch_39
        :pswitch_38
        :pswitch_37
        :pswitch_36
        :pswitch_35
        :pswitch_34
        :pswitch_33
        :pswitch_32
        :pswitch_31
    .end packed-switch
.end method
