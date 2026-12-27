.class Lcom/sonyericsson/album/video/player/controller/ClosedCaptionManager;
.super Lcom/sonyericsson/album/video/player/controller/SettingManager;
.source "ClosedCaptionManager.java"


# static fields
.field private static final CLOSED_CAPTION_ENABLE_PREFS:Ljava/lang/String; = "closed_caption_enable_prefs"


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 20
    invoke-direct {p0, p1}, Lcom/sonyericsson/album/video/player/controller/SettingManager;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method isClosedCaptionEnabled()Z
    .locals 2

    .line 29
    invoke-virtual {p0}, Lcom/sonyericsson/album/video/player/controller/ClosedCaptionManager;->getSharedPreference()Landroid/content/SharedPreferences;

    move-result-object p0

    .line 30
    const-string v0, "closed_caption_enable_prefs"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method setClosedCaptionEnabled(Z)V
    .locals 1

    .line 39
    invoke-virtual {p0}, Lcom/sonyericsson/album/video/player/controller/ClosedCaptionManager;->getSharedPreference()Landroid/content/SharedPreferences;

    move-result-object p0

    .line 40
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "closed_caption_enable_prefs"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method
