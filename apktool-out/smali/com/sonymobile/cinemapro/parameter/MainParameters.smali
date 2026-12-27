.class public abstract Lcom/sonymobile/cinemapro/parameter/MainParameters;
.super Lcom/sonymobile/cinemapro/parameter/Parameters;
.source "MainParameters.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;)V
    .locals 0

    .line 16
    invoke-direct {p0, p2, p1, p3}, Lcom/sonymobile/cinemapro/parameter/Parameters;-><init>(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;Landroid/content/Context;Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;)V

    return-void
.end method


# virtual methods
.method public updateFocusParameters()V
    .locals 1

    .line 21
    iget-object v0, p0, Lcom/sonymobile/cinemapro/parameter/MainParameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mFocusMode:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/MainParameters;->capturingMode:Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    .line 22
    invoke-static {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;->getDefaultValue(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;

    move-result-object p0

    .line 21
    invoke-static {v0, p0}, Lcom/sonymobile/cinemapro/parameter/ParameterUtil;->applyCurrentValue(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    return-void
.end method
