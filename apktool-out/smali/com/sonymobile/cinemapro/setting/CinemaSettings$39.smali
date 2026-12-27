.class Lcom/sonymobile/cinemapro/setting/CinemaSettings$39;
.super Ljava/lang/Object;
.source "CinemaSettings.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/setting/CinemaSettings$SetCommand;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/setting/CinemaSettings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 315
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public setValue(Lcom/sonymobile/cinemapro/preference/CinemaProPreferences;Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/sonymobile/cinemapro/preference/CinemaProPreferences;",
            "Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key<",
            "TT;>;TT;)V"
        }
    .end annotation

    .line 318
    check-cast p3, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    invoke-virtual {p3}, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;->getAudioLevelValue()D

    move-result-wide v0

    .line 319
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Lcom/sonymobile/cinemapro/preference/CinemaProPreferences;->setString(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
