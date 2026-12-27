.class public Lcom/sonymobile/cinemapro/setting/parameters/CinemaSettingResource;
.super Ljava/lang/Object;
.source "CinemaSettingResource.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getShortStringResId(Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;)I
    .locals 1

    .line 42
    sget-object v0, Lcom/sonymobile/cinemapro/setting/parameters/CinemaSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$AudioLevel:[I

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;->ordinal()I

    move-result p0

    aget p0, v0, p0

    packed-switch p0, :pswitch_data_0

    const/4 p0, -0x1

    return p0

    :pswitch_0
    const p0, 0x7f10021a

    return p0

    :pswitch_1
    const p0, 0x7f100223

    return p0

    :pswitch_2
    const p0, 0x7f100222

    return p0

    :pswitch_3
    const p0, 0x7f100221

    return p0

    :pswitch_4
    const p0, 0x7f100220

    return p0

    :pswitch_5
    const p0, 0x7f10021f

    return p0

    :pswitch_6
    const p0, 0x7f10021e

    return p0

    :pswitch_7
    const p0, 0x7f10021d

    return p0

    :pswitch_8
    const p0, 0x7f10021c

    return p0

    :pswitch_9
    const p0, 0x7f10021b

    return p0

    :pswitch_a
    const p0, 0x7f100219

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x1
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

.method public static getShortStringResId(Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;)I
    .locals 1

    .line 166
    sget-object v0, Lcom/sonymobile/cinemapro/setting/parameters/CinemaSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$CameraKey:[I

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;->ordinal()I

    move-result p0

    aget p0, v0, p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_2

    const/4 v0, 0x2

    if-eq p0, v0, :cond_1

    const/4 v0, 0x3

    if-eq p0, v0, :cond_0

    const/4 p0, -0x1

    return p0

    :cond_0
    const p0, 0x7f100192

    return p0

    :cond_1
    const p0, 0x7f100191

    return p0

    :cond_2
    const p0, 0x7f100193

    return p0
.end method

.method public static getShortStringResId(Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;)I
    .locals 1

    .line 120
    sget-object v0, Lcom/sonymobile/cinemapro/setting/parameters/CinemaSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$FocusSpeed:[I

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;->ordinal()I

    move-result p0

    aget p0, v0, p0

    packed-switch p0, :pswitch_data_0

    const/4 p0, -0x1

    return p0

    :pswitch_0
    const p0, 0x7f1001f6

    return p0

    :pswitch_1
    const p0, 0x7f1001f5

    return p0

    :pswitch_2
    const p0, 0x7f1001f4

    return p0

    :pswitch_3
    const p0, 0x7f1001f3

    return p0

    :pswitch_4
    const p0, 0x7f1001f2

    return p0

    :pswitch_5
    const p0, 0x7f1001f1

    return p0

    :pswitch_6
    const p0, 0x7f1001f0

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static getShortStringResId(Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;)I
    .locals 1

    .line 78
    sget-object v0, Lcom/sonymobile/cinemapro/setting/parameters/CinemaSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$FrameLine:[I

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;->ordinal()I

    move-result p0

    aget p0, v0, p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_4

    const/4 v0, 0x2

    if-eq p0, v0, :cond_3

    const/4 v0, 0x3

    if-eq p0, v0, :cond_2

    const/4 v0, 0x4

    if-eq p0, v0, :cond_1

    const/4 v0, 0x5

    if-eq p0, v0, :cond_0

    const/4 p0, -0x1

    return p0

    :cond_0
    const p0, 0x7f10022f

    return p0

    :cond_1
    const p0, 0x7f100151

    return p0

    :cond_2
    const p0, 0x7f10014e

    return p0

    :cond_3
    const p0, 0x7f10014f

    return p0

    :cond_4
    const p0, 0x7f100150

    return p0
.end method

.method public static getShortStringResId(Lcom/sonymobile/cinemapro/setting/parameters/GridLine;)I
    .locals 1

    .line 102
    sget-object v0, Lcom/sonymobile/cinemapro/setting/parameters/CinemaSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$GridLine:[I

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/setting/parameters/GridLine;->ordinal()I

    move-result p0

    aget p0, v0, p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_1

    const/4 v0, 0x2

    if-eq p0, v0, :cond_0

    const/4 p0, -0x1

    return p0

    :cond_0
    const p0, 0x7f10022f

    return p0

    :cond_1
    const p0, 0x7f100230

    return p0
.end method

.method public static getShortStringResId(Lcom/sonymobile/cinemapro/setting/parameters/Mic;)I
    .locals 1

    .line 148
    sget-object v0, Lcom/sonymobile/cinemapro/setting/parameters/CinemaSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$Mic:[I

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/setting/parameters/Mic;->ordinal()I

    move-result p0

    aget p0, v0, p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_1

    const/4 v0, 0x2

    if-eq p0, v0, :cond_0

    const/4 p0, -0x1

    return p0

    :cond_0
    const p0, 0x7f100217

    return p0

    :cond_1
    const p0, 0x7f100218

    return p0
.end method

.method public static getShortStringResId(Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;)I
    .locals 1

    .line 24
    sget-object v0, Lcom/sonymobile/cinemapro/setting/parameters/CinemaSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$RecordButtonPosition:[I

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;->ordinal()I

    move-result p0

    aget p0, v0, p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_1

    const/4 v0, 0x2

    if-eq p0, v0, :cond_0

    const/4 p0, -0x1

    return p0

    :cond_0
    const p0, 0x7f10019f

    return p0

    :cond_1
    const p0, 0x7f10019c

    return p0
.end method

.method public static getShortStringResId(Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;)I
    .locals 1

    .line 210
    sget-object v0, Lcom/sonymobile/cinemapro/setting/parameters/CinemaSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$RemainingMemoryFormat:[I

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;->ordinal()I

    move-result p0

    aget p0, v0, p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_1

    const/4 v0, 0x2

    if-eq p0, v0, :cond_0

    const/4 p0, -0x1

    return p0

    :cond_0
    const p0, 0x7f1001a1

    return p0

    :cond_1
    const p0, 0x7f1001a0

    return p0
.end method

.method public static getShortStringResId(Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;)I
    .locals 1

    .line 186
    sget-object v0, Lcom/sonymobile/cinemapro/setting/parameters/CinemaSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$VolumeKey:[I

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;->ordinal()I

    move-result p0

    aget p0, v0, p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_4

    const/4 v0, 0x2

    if-eq p0, v0, :cond_3

    const/4 v0, 0x3

    if-eq p0, v0, :cond_2

    const/4 v0, 0x4

    if-eq p0, v0, :cond_1

    const/4 v0, 0x5

    if-eq p0, v0, :cond_0

    const/4 p0, -0x1

    return p0

    :cond_0
    const p0, 0x7f100196

    return p0

    :cond_1
    const p0, 0x7f10019a

    return p0

    :cond_2
    const p0, 0x7f100195

    return p0

    :cond_3
    const p0, 0x7f100199

    return p0

    :cond_4
    const p0, 0x7f100197

    return p0
.end method
