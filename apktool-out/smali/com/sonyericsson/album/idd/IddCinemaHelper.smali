.class public Lcom/sonyericsson/album/idd/IddCinemaHelper;
.super Ljava/lang/Object;
.source "IddCinemaHelper.java"


# static fields
.field private static final CINEMA_DCIM_DIR:Ljava/lang/String;

.field public static final CINEMA_PRO_PACKAGE:Ljava/lang/String; = "com.sonymobile.cinemapro"

.field private static final PROJECT_DIR:Ljava/lang/String; = "/PROJECTS"

.field private static final SCREEN_GRAB_DIR:Ljava/lang/String; = "/SCREEN_GRABS"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 19
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/Constants;->CINEMA_DCIM_PATH:Ljava/lang/String;

    sput-object v0, Lcom/sonyericsson/album/idd/IddCinemaHelper;->CINEMA_DCIM_DIR:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getContentTypes(Ljava/lang/String;)Landroid/util/Pair;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Landroid/util/Pair<",
            "Lcom/sonyericsson/album/idd/IddCinemaScreenName;",
            "Lcom/sonyericsson/album/idd/IddCinemaContentType;",
            ">;"
        }
    .end annotation

    if-eqz p0, :cond_4

    .line 30
    sget-object v0, Lcom/sonyericsson/album/idd/IddCinemaHelper;->CINEMA_DCIM_DIR:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 33
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/PROJECTS"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const-string v1, "/SCREEN_GRABS"

    if-eqz v0, :cond_2

    .line 34
    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 35
    sget-object p0, Lcom/sonyericsson/album/idd/IddCinemaScreenName;->CLIP_SCREEN_GRAB_PLAYER:Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    sget-object v0, Lcom/sonyericsson/album/idd/IddCinemaContentType;->CLIP_SCREEN_GRAB:Lcom/sonyericsson/album/idd/IddCinemaContentType;

    invoke-static {p0, v0}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p0

    return-object p0

    .line 38
    :cond_1
    sget-object p0, Lcom/sonyericsson/album/idd/IddCinemaScreenName;->CLIP_PLAYER:Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    sget-object v0, Lcom/sonyericsson/album/idd/IddCinemaContentType;->CLIP:Lcom/sonyericsson/album/idd/IddCinemaContentType;

    invoke-static {p0, v0}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p0

    return-object p0

    .line 41
    :cond_2
    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_3

    .line 42
    sget-object p0, Lcom/sonyericsson/album/idd/IddCinemaScreenName;->FINAL_FILM_SCREEN_GRAB_PLAYER:Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    sget-object v0, Lcom/sonyericsson/album/idd/IddCinemaContentType;->FINAL_FILM_SCREEN_GRAB:Lcom/sonyericsson/album/idd/IddCinemaContentType;

    invoke-static {p0, v0}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p0

    return-object p0

    .line 45
    :cond_3
    sget-object p0, Lcom/sonyericsson/album/idd/IddCinemaScreenName;->FINAL_FILM_PLAYER:Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    sget-object v0, Lcom/sonyericsson/album/idd/IddCinemaContentType;->FINAL_FILM:Lcom/sonyericsson/album/idd/IddCinemaContentType;

    invoke-static {p0, v0}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p0

    return-object p0

    :cond_4
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static getLaunchAppName(Landroid/net/Uri;)Lcom/sonyericsson/album/idd/IddCinemaLaunchAppName;
    .locals 1

    .line 52
    invoke-static {p0}, Lcom/sonyericsson/album/video/common/VideoTypeChecker;->isPhotosUri(Landroid/net/Uri;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 53
    sget-object p0, Lcom/sonyericsson/album/idd/IddCinemaLaunchAppName;->PHOTOS:Lcom/sonyericsson/album/idd/IddCinemaLaunchAppName;

    return-object p0

    .line 54
    :cond_0
    invoke-static {p0}, Lcom/sonyericsson/album/video/common/VideoTypeChecker;->isOfflinePhotosUri(Landroid/net/Uri;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 55
    sget-object p0, Lcom/sonyericsson/album/idd/IddCinemaLaunchAppName;->OFFLINE_PHOTOS:Lcom/sonyericsson/album/idd/IddCinemaLaunchAppName;

    return-object p0

    .line 57
    :cond_1
    sget-object p0, Lcom/sonyericsson/album/idd/IddCinemaLaunchAppName;->CINEMA:Lcom/sonyericsson/album/idd/IddCinemaLaunchAppName;

    return-object p0
.end method

.method public static toString(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;TT;)",
            "Ljava/lang/String;"
        }
    .end annotation

    if-eqz p0, :cond_0

    .line 156
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public static trackDeleteEventIfNeeded(Ljava/lang/String;)Z
    .locals 2

    .line 74
    invoke-static {p0}, Lcom/sonyericsson/album/idd/IddCinemaHelper;->getContentTypes(Ljava/lang/String;)Landroid/util/Pair;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 76
    invoke-static {}, Lcom/sonyericsson/album/idd/IddCinemaDeleteActionEvent;->create()Lcom/sonyericsson/album/idd/IddCinemaDeleteActionEvent;

    move-result-object v0

    iget-object v1, p0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    .line 77
    invoke-virtual {v0, v1}, Lcom/sonyericsson/album/idd/IddCinemaDeleteActionEvent;->from(Lcom/sonyericsson/album/idd/IddCinemaScreenName;)Lcom/sonyericsson/album/idd/IddCinemaDeleteActionEvent;

    move-result-object v0

    iget-object p0, p0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p0, Lcom/sonyericsson/album/idd/IddCinemaContentType;

    const/4 v1, 0x1

    .line 78
    invoke-virtual {v0, p0, v1}, Lcom/sonyericsson/album/idd/IddCinemaDeleteActionEvent;->contents(Lcom/sonyericsson/album/idd/IddCinemaContentType;I)Lcom/sonyericsson/album/idd/IddCinemaDeleteActionEvent;

    move-result-object p0

    .line 79
    invoke-virtual {p0}, Lcom/sonyericsson/album/idd/IddCinemaDeleteActionEvent;->trackEvent()V

    return v1

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static trackFavoriteEventIfNeeded(Ljava/lang/String;Z)Z
    .locals 2

    .line 62
    invoke-static {p0}, Lcom/sonyericsson/album/idd/IddCinemaHelper;->getContentTypes(Ljava/lang/String;)Landroid/util/Pair;

    move-result-object p0

    if-eqz p0, :cond_1

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    .line 65
    invoke-static {}, Lcom/sonyericsson/album/idd/IddCinemaFavoriteActionEvent;->create()Lcom/sonyericsson/album/idd/IddCinemaFavoriteActionEvent;

    move-result-object p1

    iget-object v1, p0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    invoke-virtual {p1, v1}, Lcom/sonyericsson/album/idd/IddCinemaFavoriteActionEvent;->from(Lcom/sonyericsson/album/idd/IddCinemaScreenName;)Lcom/sonyericsson/album/idd/IddCinemaFavoriteActionEvent;

    move-result-object p1

    iget-object p0, p0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p0, Lcom/sonyericsson/album/idd/IddCinemaContentType;

    invoke-virtual {p1, p0, v0}, Lcom/sonyericsson/album/idd/IddCinemaFavoriteActionEvent;->contents(Lcom/sonyericsson/album/idd/IddCinemaContentType;I)Lcom/sonyericsson/album/idd/IddCinemaFavoriteActionEvent;

    move-result-object p0

    .line 66
    invoke-virtual {p0}, Lcom/sonyericsson/album/idd/IddCinemaFavoriteActionEvent;->trackEvent()V

    :cond_0
    return v0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public static trackPlayEventIfNeeded(Ljava/lang/String;Landroid/net/Uri;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Z)Z
    .locals 1

    .line 101
    invoke-static {p0}, Lcom/sonyericsson/album/idd/IddCinemaHelper;->getContentTypes(Ljava/lang/String;)Landroid/util/Pair;

    move-result-object p0

    .line 102
    invoke-static {p1}, Lcom/sonyericsson/album/idd/IddCinemaHelper;->getLaunchAppName(Landroid/net/Uri;)Lcom/sonyericsson/album/idd/IddCinemaLaunchAppName;

    move-result-object p1

    if-eqz p0, :cond_0

    .line 105
    invoke-static {}, Lcom/sonyericsson/album/idd/IddCinemaPlayEvent;->create()Lcom/sonyericsson/album/idd/IddCinemaPlayEvent;

    move-result-object v0

    iget-object p0, p0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p0, Lcom/sonyericsson/album/idd/IddCinemaContentType;

    .line 106
    invoke-virtual {v0, p0}, Lcom/sonyericsson/album/idd/IddCinemaPlayEvent;->contentType(Lcom/sonyericsson/album/idd/IddCinemaContentType;)Lcom/sonyericsson/album/idd/IddCinemaPlayEvent;

    move-result-object p0

    .line 107
    invoke-virtual {p0, p1}, Lcom/sonyericsson/album/idd/IddCinemaPlayEvent;->from(Lcom/sonyericsson/album/idd/IddCinemaLaunchAppName;)Lcom/sonyericsson/album/idd/IddCinemaPlayEvent;

    move-result-object p0

    .line 108
    invoke-virtual {p0, p2}, Lcom/sonyericsson/album/idd/IddCinemaPlayEvent;->destinationToSave(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Lcom/sonyericsson/album/idd/IddCinemaPlayEvent;

    move-result-object p0

    .line 109
    invoke-virtual {p0, p3}, Lcom/sonyericsson/album/idd/IddCinemaPlayEvent;->setIsHighRefreshRateChanged(Z)Lcom/sonyericsson/album/idd/IddCinemaPlayEvent;

    move-result-object p0

    .line 110
    invoke-virtual {p0}, Lcom/sonyericsson/album/idd/IddCinemaPlayEvent;->trackEvent()V

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static trackPlayerClosedEventIfNeeded(Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon$ClosedBy;)Z
    .locals 1

    .line 143
    invoke-static {p0}, Lcom/sonyericsson/album/idd/IddCinemaHelper;->getContentTypes(Ljava/lang/String;)Landroid/util/Pair;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 146
    invoke-static {}, Lcom/sonyericsson/album/idd/IddPlayerClosedEvent;->create()Lcom/sonyericsson/album/idd/IddPlayerClosedEvent;

    move-result-object v0

    iget-object p0, p0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p0, Lcom/sonyericsson/album/idd/IddCinemaContentType;

    .line 147
    invoke-virtual {v0, p0}, Lcom/sonyericsson/album/idd/IddPlayerClosedEvent;->contentType(Lcom/sonyericsson/album/idd/IddCinemaContentType;)Lcom/sonyericsson/album/idd/IddPlayerClosedEvent;

    move-result-object p0

    .line 148
    invoke-virtual {p0, p1}, Lcom/sonyericsson/album/idd/IddPlayerClosedEvent;->closedBy(Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon$ClosedBy;)Lcom/sonyericsson/album/idd/IddPlayerClosedEvent;

    move-result-object p0

    .line 149
    invoke-virtual {p0}, Lcom/sonyericsson/album/idd/IddPlayerClosedEvent;->trackEvent()V

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static trackScreenGrabEventIfNeeded(Ljava/lang/String;)Z
    .locals 3

    .line 117
    invoke-static {p0}, Lcom/sonyericsson/album/idd/IddCinemaHelper;->getContentTypes(Ljava/lang/String;)Landroid/util/Pair;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 121
    :cond_0
    sget-object v1, Lcom/sonyericsson/album/idd/IddCinemaHelper$1;->$SwitchMap$com$sonyericsson$album$idd$IddCinemaScreenName:[I

    iget-object p0, p0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p0, Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    invoke-virtual {p0}, Lcom/sonyericsson/album/idd/IddCinemaScreenName;->ordinal()I

    move-result p0

    aget p0, v1, p0

    const/4 v1, 0x1

    if-eq p0, v1, :cond_2

    const/4 v2, 0x2

    if-eq p0, v2, :cond_1

    return v0

    .line 131
    :cond_1
    invoke-static {}, Lcom/sonyericsson/album/idd/IddCinemaScreenEvent;->create()Lcom/sonyericsson/album/idd/IddCinemaScreenEvent;

    move-result-object p0

    sget-object v0, Lcom/sonyericsson/album/idd/IddCinemaScreenName;->FINAL_FILM_EDITOR:Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    .line 132
    invoke-virtual {p0, v0}, Lcom/sonyericsson/album/idd/IddCinemaScreenEvent;->to(Lcom/sonyericsson/album/idd/IddCinemaScreenName;)Lcom/sonyericsson/album/idd/IddCinemaScreenEvent;

    move-result-object p0

    .line 133
    invoke-virtual {p0}, Lcom/sonyericsson/album/idd/IddCinemaScreenEvent;->trackEvent()V

    return v1

    .line 124
    :cond_2
    invoke-static {}, Lcom/sonyericsson/album/idd/IddCinemaScreenEvent;->create()Lcom/sonyericsson/album/idd/IddCinemaScreenEvent;

    move-result-object p0

    sget-object v0, Lcom/sonyericsson/album/idd/IddCinemaScreenName;->CLIP_EDITOR:Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    .line 125
    invoke-virtual {p0, v0}, Lcom/sonyericsson/album/idd/IddCinemaScreenEvent;->to(Lcom/sonyericsson/album/idd/IddCinemaScreenName;)Lcom/sonyericsson/album/idd/IddCinemaScreenEvent;

    move-result-object p0

    .line 126
    invoke-virtual {p0}, Lcom/sonyericsson/album/idd/IddCinemaScreenEvent;->trackEvent()V

    return v1
.end method

.method public static trackShareEventIfNeeded(Ljava/lang/String;Landroid/content/ComponentName;)Z
    .locals 2

    .line 87
    invoke-static {p0}, Lcom/sonyericsson/album/idd/IddCinemaHelper;->getContentTypes(Ljava/lang/String;)Landroid/util/Pair;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 89
    invoke-static {}, Lcom/sonyericsson/album/idd/IddCinemaShareActionEvent;->create()Lcom/sonyericsson/album/idd/IddCinemaShareActionEvent;

    move-result-object v0

    iget-object v1, p0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    .line 90
    invoke-virtual {v0, v1}, Lcom/sonyericsson/album/idd/IddCinemaShareActionEvent;->from(Lcom/sonyericsson/album/idd/IddCinemaScreenName;)Lcom/sonyericsson/album/idd/IddCinemaShareActionEvent;

    move-result-object v0

    .line 91
    invoke-virtual {v0, p1}, Lcom/sonyericsson/album/idd/IddCinemaShareActionEvent;->to(Landroid/content/ComponentName;)Lcom/sonyericsson/album/idd/IddCinemaShareActionEvent;

    move-result-object p1

    iget-object p0, p0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p0, Lcom/sonyericsson/album/idd/IddCinemaContentType;

    const/4 v0, 0x1

    .line 92
    invoke-virtual {p1, p0, v0}, Lcom/sonyericsson/album/idd/IddCinemaShareActionEvent;->contents(Lcom/sonyericsson/album/idd/IddCinemaContentType;I)Lcom/sonyericsson/album/idd/IddCinemaShareActionEvent;

    move-result-object p0

    .line 93
    invoke-virtual {p0}, Lcom/sonyericsson/album/idd/IddCinemaShareActionEvent;->trackEvent()V

    return v0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method
