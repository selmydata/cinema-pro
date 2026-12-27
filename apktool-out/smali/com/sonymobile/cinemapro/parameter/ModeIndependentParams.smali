.class public Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;
.super Ljava/lang/Object;
.source "ModeIndependentParams.java"


# static fields
.field public static final TAG:Ljava/lang/String; = "ModeIndependentParams"


# instance fields
.field mLens:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder<",
            "Lcom/sonymobile/cinemapro/configuration/parameters/Lens;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getDefaultValue()Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;-><init>(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;->mLens:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    return-void
.end method


# virtual methods
.method public clear()V
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;->mLens:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->setDefaultValue()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    return-void
.end method

.method public init()V
    .locals 1

    .line 31
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;->mLens:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getOptions()[Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->setOptions([Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    return-void
.end method

.method public setValues(Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;)V
    .locals 0

    .line 55
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;->mLens:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    iget-object p1, p1, Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;->mLens:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->get()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    return-void
.end method

.method public values()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder<",
            "*>;>;"
        }
    .end annotation

    .line 48
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 49
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;->mLens:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method
