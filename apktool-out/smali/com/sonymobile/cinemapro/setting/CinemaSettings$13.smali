.class Lcom/sonymobile/cinemapro/setting/CinemaSettings$13;
.super Ljava/lang/Object;
.source "CinemaSettings.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/setting/CinemaSettings$GetCommand;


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

    .line 132
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getValue(Lcom/sonymobile/cinemapro/setting/CinemaSettings;Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/sonymobile/cinemapro/setting/CinemaSettings;",
            "Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 136
    new-instance p0, Ljava/lang/Float;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->-$$Nest$fgetmPreferences(Lcom/sonymobile/cinemapro/setting/CinemaSettings;)Lcom/sonymobile/cinemapro/preference/CinemaProPreferences;

    move-result-object p1

    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;->getName()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Lcom/sonymobile/cinemapro/preference/CinemaProPreferences;->getFloat(Ljava/lang/String;F)F

    move-result p1

    invoke-direct {p0, p1}, Ljava/lang/Float;-><init>(F)V

    return-object p0
.end method
