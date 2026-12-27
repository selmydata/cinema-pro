.class Lcom/sonymobile/cinemapro/setting/CinemaSettings$4;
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

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getValue(Lcom/sonymobile/cinemapro/setting/CinemaSettings;Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;
    .locals 2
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

    .line 66
    invoke-static {p1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->-$$Nest$fgetmPreferences(Lcom/sonymobile/cinemapro/setting/CinemaSettings;)Lcom/sonymobile/cinemapro/preference/CinemaProPreferences;

    move-result-object p0

    .line 67
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;->getName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, -0x1

    invoke-virtual {p0, v0, v1}, Lcom/sonymobile/cinemapro/preference/CinemaProPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    .line 66
    invoke-static {p1, p2, p0}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->-$$Nest$mcorrectToValidFocusLabelPosition(Lcom/sonymobile/cinemapro/setting/CinemaSettings;Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method
