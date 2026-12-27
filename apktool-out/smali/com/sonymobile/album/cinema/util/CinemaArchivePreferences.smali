.class public Lcom/sonymobile/album/cinema/util/CinemaArchivePreferences;
.super Ljava/lang/Object;
.source "CinemaArchivePreferences.java"


# static fields
.field private static final PREFERENCES_NAME:Ljava/lang/String; = "com.sonymobile.album.cinema_preferences"

.field private static final SET_LATEST_SEND_ACTION_DESTINATION:Ljava/lang/String; = "latest_send_action_destination"

.field private static final SHOULD_SUGGEST_SHORTCUT:Ljava/lang/String; = "should_suggest_shortcut"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getLatestSendActionDestination(Landroid/content/Context;)Landroid/content/ComponentName;
    .locals 2

    .line 48
    invoke-static {p0}, Lcom/sonymobile/album/cinema/util/CinemaArchivePreferences;->getPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 49
    const-string v0, "latest_send_action_destination"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 50
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 51
    invoke-static {p0}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object p0

    return-object p0

    :cond_0
    return-object v1
.end method

.method private static getPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 57
    const-string v0, "com.sonymobile.album.cinema_preferences"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method public static getShouldSuggestShortcut(Landroid/content/Context;)Z
    .locals 2

    .line 36
    invoke-static {p0}, Lcom/sonymobile/album/cinema/util/CinemaArchivePreferences;->getPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 37
    const-string v0, "should_suggest_shortcut"

    const/4 v1, 0x1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static setLatestSendActionDestination(Landroid/content/Context;Landroid/content/ComponentName;)V
    .locals 1

    .line 41
    invoke-static {p0}, Lcom/sonymobile/album/cinema/util/CinemaArchivePreferences;->getPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    if-eqz p1, :cond_0

    .line 43
    invoke-virtual {p1}, Landroid/content/ComponentName;->flattenToString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 42
    :goto_0
    const-string v0, "latest_send_action_destination"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 44
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public static setShouldSuggestShortcut(Landroid/content/Context;Z)V
    .locals 1

    .line 30
    invoke-static {p0}, Lcom/sonymobile/album/cinema/util/CinemaArchivePreferences;->getPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "should_suggest_shortcut"

    .line 31
    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 32
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method
