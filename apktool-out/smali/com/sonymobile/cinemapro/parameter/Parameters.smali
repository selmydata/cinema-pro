.class public abstract Lcom/sonymobile/cinemapro/parameter/Parameters;
.super Ljava/lang/Object;
.source "Parameters.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingApplicable;


# static fields
.field public static final TAG:Ljava/lang/String; = "Parameters"


# instance fields
.field public final capturingMode:Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

.field protected mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

.field protected final mContext:Landroid/content/Context;

.field protected final mHolders:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/sonymobile/cinemapro/configuration/UserSettingKey;",
            "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder<",
            "*>;>;"
        }
    .end annotation
.end field

.field protected final mIndependentParams:Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;


# direct methods
.method public constructor <init>(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;Landroid/content/Context;Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;)V
    .locals 0

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 79
    iput-object p1, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->capturingMode:Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    .line 80
    iput-object p2, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mContext:Landroid/content/Context;

    .line 81
    iput-object p3, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mIndependentParams:Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;

    .line 82
    new-instance p1, Ljava/util/EnumMap;

    const-class p2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-direct {p1, p2}, Ljava/util/EnumMap;-><init>(Ljava/lang/Class;)V

    iput-object p1, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mHolders:Ljava/util/Map;

    return-void
.end method

.method public static create(Landroid/content/Context;Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;)Lcom/sonymobile/cinemapro/parameter/Parameters;
    .locals 1

    .line 57
    new-instance v0, Lcom/sonymobile/cinemapro/parameter/VideoParameters;

    invoke-direct {v0, p0, p1, p2}, Lcom/sonymobile/cinemapro/parameter/VideoParameters;-><init>(Landroid/content/Context;Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;)V

    return-object v0
.end method

.method private static createStringMap(Ljava/util/List;)Ljava/util/Map;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder<",
            "*>;>;)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 208
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 210
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    .line 211
    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->get()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v2

    invoke-interface {v2}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;->getKey()Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    move-result-object v2

    .line 212
    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->createValueString()Ljava/lang/String;

    move-result-object v1

    .line 213
    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 214
    sget-boolean v3, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "writeSharedPrefs: key: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", value: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private static parseStringMap(Ljava/util/List;Ljava/util/Map;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder<",
            "*>;>;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 223
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    .line 224
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->get()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v1

    invoke-interface {v1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;->getKey()Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    move-result-object v1

    .line 225
    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_0

    .line 227
    invoke-virtual {v0, v2}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->parseValueString(Ljava/lang/String;)V

    .line 228
    sget-boolean v2, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "readSharedPrefs: key: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", value: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 229
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->get()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    .line 228
    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    return-void
.end method


# virtual methods
.method public clearHolder()V
    .locals 0

    .line 162
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mHolders:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method public commit()V
    .locals 3

    .line 465
    iget-object v0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mHolders:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 466
    iget-object v2, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mHolders:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->hasChanged()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 467
    iget-object v2, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mHolders:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->onApplied()V

    goto :goto_0

    :cond_1
    return-void
.end method

.method copy(Landroid/content/Context;Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/parameter/Parameters;
    .locals 2

    .line 98
    iget-object v0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mIndependentParams:Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;

    invoke-static {p1, p2, v0}, Lcom/sonymobile/cinemapro/parameter/Parameters;->create(Landroid/content/Context;Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;)Lcom/sonymobile/cinemapro/parameter/Parameters;

    move-result-object p1

    .line 99
    new-instance v0, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    invoke-direct {v0, p2, v1}, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;-><init>(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;)V

    iput-object v0, p1, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    .line 100
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->resolveSettings()V

    .line 101
    iget-object p2, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mIndependentParams:Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;

    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;->init()V

    .line 102
    iget-object p2, p1, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->values()Ljava/util/List;

    move-result-object p2

    .line 103
    iget-object v0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mIndependentParams:Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;->values()Ljava/util/List;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 104
    invoke-virtual {p1, p2}, Lcom/sonymobile/cinemapro/parameter/Parameters;->putHolders(Ljava/util/List;)V

    .line 105
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mHolders:Ljava/util/Map;

    iget-object p2, p1, Lcom/sonymobile/cinemapro/parameter/Parameters;->mHolders:Ljava/util/Map;

    invoke-static {p0, p2}, Lcom/sonymobile/cinemapro/parameter/ParameterUtil;->copy(Ljava/util/Map;Ljava/util/Map;)V

    return-object p1
.end method

.method public copy(Landroid/content/Context;Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;Z)Lcom/sonymobile/cinemapro/parameter/Parameters;
    .locals 0

    .line 88
    invoke-static {p1, p2, p3}, Lcom/sonymobile/cinemapro/parameter/Parameters;->create(Landroid/content/Context;Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;)Lcom/sonymobile/cinemapro/parameter/Parameters;

    move-result-object p1

    const/4 p2, 0x0

    .line 89
    invoke-virtual {p1, p2}, Lcom/sonymobile/cinemapro/parameter/Parameters;->prepareHolder(Lcom/sonymobile/cinemapro/setting/SharedPreferencesAccessor;)V

    .line 90
    iget-object p2, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mHolders:Ljava/util/Map;

    iget-object p3, p1, Lcom/sonymobile/cinemapro/parameter/Parameters;->mHolders:Ljava/util/Map;

    invoke-static {p2, p3}, Lcom/sonymobile/cinemapro/parameter/ParameterUtil;->copy(Ljava/util/Map;Ljava/util/Map;)V

    if-eqz p4, :cond_0

    .line 92
    iget-object p2, p1, Lcom/sonymobile/cinemapro/parameter/Parameters;->mIndependentParams:Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mIndependentParams:Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;

    invoke-virtual {p2, p0}, Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;->setValues(Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;)V

    :cond_0
    return-object p1
.end method

.method get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;
    .locals 1

    .line 473
    sget-object v0, Lcom/sonymobile/cinemapro/parameter/Parameters$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey:[I

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ordinal()I

    move-result p1

    aget p1, v0, p1

    packed-switch p1, :pswitch_data_0

    const/4 p0, 0x0

    return-object p0

    .line 519
    :pswitch_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mPeakingColor:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->get()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p0

    return-object p0

    .line 517
    :pswitch_1
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mPeaking:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->get()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p0

    return-object p0

    .line 515
    :pswitch_2
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mZoomRatio:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->get()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p0

    return-object p0

    .line 513
    :pswitch_3
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mIris:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->get()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p0

    return-object p0

    .line 511
    :pswitch_4
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mHistogram:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->get()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p0

    return-object p0

    .line 509
    :pswitch_5
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mMeteredManual:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->get()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p0

    return-object p0

    .line 507
    :pswitch_6
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mLook:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->get()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p0

    return-object p0

    .line 505
    :pswitch_7
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mIndependentParams:Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;->mLens:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->get()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p0

    return-object p0

    .line 503
    :pswitch_8
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mCaptureFps:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->get()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p0

    return-object p0

    .line 501
    :pswitch_9
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mFps:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->get()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p0

    return-object p0

    .line 499
    :pswitch_a
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/parameter/Parameters;->getFocusRange()Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    move-result-object p0

    return-object p0

    .line 497
    :pswitch_b
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/parameter/Parameters;->getShutterSpeed()Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;

    move-result-object p0

    return-object p0

    .line 495
    :pswitch_c
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/parameter/Parameters;->getVideoCodec()Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;

    move-result-object p0

    return-object p0

    .line 493
    :pswitch_d
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mAwbLock:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->get()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p0

    return-object p0

    .line 491
    :pswitch_e
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/parameter/Parameters;->getWbMode()Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;

    move-result-object p0

    return-object p0

    .line 489
    :pswitch_f
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/parameter/Parameters;->getWhiteBalance()Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    move-result-object p0

    return-object p0

    .line 487
    :pswitch_10
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/parameter/Parameters;->getVideoMfHdr()Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;

    move-result-object p0

    return-object p0

    .line 485
    :pswitch_11
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/parameter/Parameters;->getVideoHdr()Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;

    move-result-object p0

    return-object p0

    .line 483
    :pswitch_12
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/parameter/Parameters;->getVideoSize()Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    move-result-object p0

    return-object p0

    .line 481
    :pswitch_13
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/parameter/Parameters;->getVideoStabilizer()Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;

    move-result-object p0

    return-object p0

    .line 479
    :pswitch_14
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/parameter/Parameters;->getIso()Lcom/sonymobile/cinemapro/configuration/parameters/Iso;

    move-result-object p0

    return-object p0

    .line 477
    :pswitch_15
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/parameter/Parameters;->getFocusMode()Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;

    move-result-object p0

    return-object p0

    .line 475
    :pswitch_16
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->capturingMode:Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    return-object p0

    :pswitch_data_0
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

.method public getChangedValues()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;",
            ">;"
        }
    .end annotation

    .line 257
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 258
    iget-object v1, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mHolders:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 259
    iget-object v3, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mHolders:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->hasChanged()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 260
    iget-object v3, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mHolders:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->get()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public getExtensionValue(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/ExtensionData;
    .locals 0

    .line 604
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->getExtensionValue(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/ExtensionData;

    move-result-object p0

    return-object p0
.end method

.method public getFloat(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)F
    .locals 0

    .line 584
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->getFloat(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)F

    move-result p0

    return p0
.end method

.method public getFocusMode()Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;
    .locals 0

    .line 526
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mFocusMode:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->get()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;

    return-object p0
.end method

.method public getFocusRange()Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;
    .locals 0

    .line 566
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mFocusRange:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->get()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    return-object p0
.end method

.method public getHolder()Ljava/util/Map;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Lcom/sonymobile/cinemapro/configuration/UserSettingKey;",
            "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder<",
            "*>;>;"
        }
    .end annotation

    .line 170
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mHolders:Ljava/util/Map;

    invoke-static {p0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method public getInt(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)I
    .locals 0

    .line 575
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->getInt(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)I

    move-result p0

    return p0
.end method

.method public getIso()Lcom/sonymobile/cinemapro/configuration/parameters/Iso;
    .locals 0

    .line 530
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mIso:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->get()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;

    return-object p0
.end method

.method public getOptions(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;
    .locals 1

    .line 267
    iget-object v0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mHolders:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 268
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mHolders:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->getOptions()[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    .line 270
    new-array p0, p0, [Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    return-object p0
.end method

.method public getShutterSpeed()Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;
    .locals 0

    .line 562
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mShutterSpeed:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->get()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;

    return-object p0
.end method

.method public abstract getTargetParameters()Ljava/util/EnumMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/EnumMap<",
            "Lcom/sonymobile/cinemapro/configuration/UserSettingKey;",
            "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;",
            ">;"
        }
    .end annotation
.end method

.method public getVideoCodec()Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;
    .locals 0

    .line 558
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mVideoCodec:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->get()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;

    return-object p0
.end method

.method public getVideoHdr()Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;
    .locals 0

    .line 542
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mVideoHdr:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->get()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;

    return-object p0
.end method

.method public getVideoMfHdr()Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;
    .locals 0

    .line 546
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mVideoMfHdr:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->get()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;

    return-object p0
.end method

.method public getVideoSize()Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;
    .locals 0

    .line 538
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mVideoSize:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->get()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    return-object p0
.end method

.method public getVideoStabilizer()Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;
    .locals 0

    .line 534
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mVideoStabilizer:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->get()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;

    return-object p0
.end method

.method public getWbMode()Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;
    .locals 0

    .line 554
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mWbMode:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->get()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;

    return-object p0
.end method

.method public getWhiteBalance()Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;
    .locals 0

    .line 550
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mWhiteBalance:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->get()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    return-object p0
.end method

.method protected abstract prepare()V
.end method

.method public prepareHolder(Lcom/sonymobile/cinemapro/setting/SharedPreferencesAccessor;)V
    .locals 2

    .line 120
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "init: mode: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->capturingMode:Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 122
    :cond_0
    :try_start_0
    new-instance v0, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->capturingMode:Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    invoke-direct {v0, v1}, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;-><init>(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    .line 123
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->resolveSettings()V

    .line 124
    iget-object v0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mIndependentParams:Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;->init()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 126
    :catchall_0
    const-string v0, "could not prepare"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    .line 130
    :goto_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->values()Ljava/util/List;

    move-result-object v0

    .line 131
    iget-object v1, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mIndependentParams:Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;->values()Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 132
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/parameter/Parameters;->putHolders(Ljava/util/List;)V

    .line 134
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/parameter/Parameters;->prepare()V

    if-eqz p1, :cond_1

    .line 137
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/ParameterCategory;->CAPTURING_MODE:Lcom/sonymobile/cinemapro/configuration/ParameterCategory;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->capturingMode:Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    const-string v1, ""

    invoke-static {v0, p0, v1}, Lcom/sonymobile/cinemapro/setting/SharedPreferencesAccessor;->createPrefix(Lcom/sonymobile/cinemapro/configuration/ParameterCategory;Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/sonymobile/cinemapro/setting/SharedPreferencesAccessor;->registerKey(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method protected putHolders(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder<",
            "*>;>;)V"
        }
    .end annotation

    .line 143
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    .line 144
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->get()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v1

    invoke-interface {v1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;->getKey()Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    move-result-object v1

    .line 145
    iget-object v2, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mHolders:Ljava/util/Map;

    invoke-interface {v2, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 146
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "put: Param has been put: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public readSharedPrefs(Lcom/sonymobile/cinemapro/setting/SharedPreferencesAccessor;)V
    .locals 3

    .line 181
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/ParameterCategory;->CAPTURING_MODE:Lcom/sonymobile/cinemapro/configuration/ParameterCategory;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->capturingMode:Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    const-string v2, ""

    invoke-static {v0, v1, v2}, Lcom/sonymobile/cinemapro/setting/SharedPreferencesAccessor;->createPrefix(Lcom/sonymobile/cinemapro/configuration/ParameterCategory;Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 184
    invoke-virtual {p1, v0}, Lcom/sonymobile/cinemapro/setting/SharedPreferencesAccessor;->getStringMap(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    .line 185
    iget-object v0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->values()Ljava/util/List;

    move-result-object v0

    .line 186
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mIndependentParams:Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;->values()Ljava/util/List;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 187
    invoke-static {v0, p1}, Lcom/sonymobile/cinemapro/parameter/Parameters;->parseStringMap(Ljava/util/List;Ljava/util/Map;)V

    return-void
.end method

.method public resetTempParameters()V
    .locals 3

    .line 278
    iget-object v0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->values()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    .line 279
    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->get()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v1

    invoke-interface {v1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;->getKey()Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    move-result-object v1

    .line 280
    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->isSaved()Z

    move-result v2

    if-nez v2, :cond_0

    iget-object v2, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mHolders:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 281
    iget-object v2, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mHolders:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->reset()Z

    .line 282
    iget-object v2, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mHolders:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->setDefaultValue()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v1

    invoke-interface {v1, p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;->apply(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingApplicable;)V

    goto :goto_0

    .line 285
    :cond_1
    iget-object v0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mIndependentParams:Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;->values()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    .line 286
    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->get()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v1

    invoke-interface {v1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;->getKey()Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    move-result-object v1

    .line 287
    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->isSaved()Z

    move-result v2

    if-nez v2, :cond_2

    iget-object v2, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mHolders:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 288
    iget-object v2, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mHolders:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->reset()Z

    .line 289
    iget-object v2, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mHolders:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->setDefaultValue()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v1

    invoke-interface {v1, p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;->apply(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingApplicable;)V

    goto :goto_1

    .line 292
    :cond_3
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/parameter/Parameters;->commit()V

    return-void
.end method

.method public set(Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;)V
    .locals 0

    .line 316
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mAwbLock:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    return-void
.end method

.method public set(Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;)V
    .locals 1

    .line 394
    iget-object v0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mCaptureFps:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 397
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object p1, p0, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mShutterSpeed:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->resolveSetting(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;)V

    return-void
.end method

.method public set(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)V
    .locals 0

    return-void
.end method

.method public set(Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;)V
    .locals 0

    .line 321
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mFocusMode:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    return-void
.end method

.method public set(Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;)V
    .locals 1

    .line 371
    iget-object v0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mFocusRange:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 372
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->MF:Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    if-ne v0, p1, :cond_0

    .line 374
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mFocusRange:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->canChanged()V

    :cond_0
    return-void
.end method

.method public set(Lcom/sonymobile/cinemapro/configuration/parameters/Fps;)V
    .locals 1

    .line 385
    iget-object v0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mFps:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 388
    iget-object p1, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object v0, p1, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mCaptureFps:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {p1, v0}, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->resolveSetting(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;)V

    .line 389
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object p1, p0, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mShutterSpeed:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->resolveSetting(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;)V

    return-void
.end method

.method public set(Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;)V
    .locals 0

    .line 420
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mHistogram:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    return-void
.end method

.method public set(Lcom/sonymobile/cinemapro/configuration/parameters/Iris;)V
    .locals 0

    .line 425
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mIris:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    return-void
.end method

.method public set(Lcom/sonymobile/cinemapro/configuration/parameters/Iso;)V
    .locals 0

    .line 326
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mIso:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    return-void
.end method

.method public set(Lcom/sonymobile/cinemapro/configuration/parameters/Lens;)V
    .locals 1

    .line 402
    iget-object v0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mIndependentParams:Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;->mLens:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 403
    iget-object p1, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mIndependentParams:Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;

    iget-object p1, p1, Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;->mLens:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->hasChanged()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 404
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mAwbLock:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;->getDefaultValue()Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    :cond_0
    return-void
.end method

.method public set(Lcom/sonymobile/cinemapro/configuration/parameters/Look;)V
    .locals 0

    .line 410
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mLook:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    return-void
.end method

.method public set(Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;)V
    .locals 0

    .line 415
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mMeteredManual:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    return-void
.end method

.method public set(Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;)V
    .locals 1

    .line 353
    iget-object v0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mVideoMfHdr:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 356
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object p1, p0, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mShutterSpeed:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->resolveSetting(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;)V

    return-void
.end method

.method public set(Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;)V
    .locals 0

    .line 437
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mPeaking:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    return-void
.end method

.method public set(Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;)V
    .locals 0

    .line 442
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mPeakingColor:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    return-void
.end method

.method public set(Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;)V
    .locals 0

    .line 380
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mShutterSpeed:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    return-void
.end method

.method public set(Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;)V
    .locals 0

    .line 366
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mVideoCodec:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    return-void
.end method

.method public set(Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;)V
    .locals 1

    .line 345
    iget-object v0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mVideoHdr:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 348
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object p1, p0, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mShutterSpeed:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->resolveSetting(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;)V

    return-void
.end method

.method public set(Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;)V
    .locals 1

    .line 332
    iget-object v0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mVideoSize:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 333
    iget-object p1, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object p1, p1, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mVideoSize:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->hasChanged()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 334
    iget-object p1, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object p1, p1, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mAwbLock:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;->getDefaultValue()Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 337
    iget-object p1, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object v0, p1, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mFps:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {p1, v0}, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->resolveSetting(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;)V

    .line 338
    iget-object p1, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object v0, p1, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mCaptureFps:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {p1, v0}, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->resolveSetting(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;)V

    .line 339
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object p1, p0, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mShutterSpeed:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->resolveSetting(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;)V

    :cond_0
    return-void
.end method

.method public set(Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;)V
    .locals 0

    .line 361
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mVideoStabilizer:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    return-void
.end method

.method public set(Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;)V
    .locals 1

    .line 309
    iget-object v0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mWbMode:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 311
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object p1, p0, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mWhiteBalance:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->resolveSetting(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;)V

    return-void
.end method

.method public set(Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;)V
    .locals 1

    .line 302
    iget-object v0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mWhiteBalance:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 304
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mWhiteBalance:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->canChanged()V

    return-void
.end method

.method public set(Lcom/sonymobile/cinemapro/configuration/parameters/ZoomRatio;)V
    .locals 1

    .line 430
    iget-object v0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mZoomRatio:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 432
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mZoomRatio:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->canChanged()V

    return-void
.end method

.method public setExtensionValue(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;Lcom/sonymobile/cinemapro/configuration/parameters/ExtensionData;)V
    .locals 0

    .line 594
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->setExtensionValue(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;Lcom/sonymobile/cinemapro/configuration/parameters/ExtensionData;)V

    return-void
.end method

.method public setFloat(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;F)V
    .locals 0

    .line 456
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->setFloat(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;F)V

    return-void
.end method

.method public setInt(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;I)V
    .locals 0

    .line 449
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->setInt(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;I)V

    return-void
.end method

.method protected abstract updateFocusParameters()V
.end method

.method protected abstract updateSelectability()V
.end method

.method protected writeSharedPrefs(Lcom/sonymobile/cinemapro/setting/SharedPreferencesAccessor;)V
    .locals 3

    .line 198
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/ParameterCategory;->CAPTURING_MODE:Lcom/sonymobile/cinemapro/configuration/ParameterCategory;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->capturingMode:Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    const-string v2, ""

    invoke-static {v0, v1, v2}, Lcom/sonymobile/cinemapro/setting/SharedPreferencesAccessor;->createPrefix(Lcom/sonymobile/cinemapro/configuration/ParameterCategory;Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 201
    iget-object v1, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->values()Ljava/util/List;

    move-result-object v1

    .line 202
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mIndependentParams:Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;->values()Ljava/util/List;

    move-result-object p0

    invoke-interface {v1, p0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 203
    invoke-static {v1}, Lcom/sonymobile/cinemapro/parameter/Parameters;->createStringMap(Ljava/util/List;)Ljava/util/Map;

    move-result-object p0

    .line 204
    invoke-virtual {p1, v0, p0}, Lcom/sonymobile/cinemapro/setting/SharedPreferencesAccessor;->setStringMap(Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method protected writeSharedPrefs(Lcom/sonymobile/cinemapro/setting/SharedPreferencesAccessor;Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)V
    .locals 3

    .line 241
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->isSaved()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 242
    iget-object v0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mHolders:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->createValueString()Ljava/lang/String;

    move-result-object v0

    .line 244
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->getCategory()Lcom/sonymobile/cinemapro/configuration/ParameterCategory;

    move-result-object v1

    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->capturingMode:Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    const-string v2, ""

    .line 243
    invoke-static {v1, p0, v2}, Lcom/sonymobile/cinemapro/setting/SharedPreferencesAccessor;->createPrefix(Lcom/sonymobile/cinemapro/configuration/ParameterCategory;Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 245
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 p2, 0x1

    invoke-virtual {p1, p0, v0, p2}, Lcom/sonymobile/cinemapro/setting/SharedPreferencesAccessor;->writeString(Ljava/lang/String;Ljava/lang/String;Z)V

    :cond_0
    return-void
.end method
