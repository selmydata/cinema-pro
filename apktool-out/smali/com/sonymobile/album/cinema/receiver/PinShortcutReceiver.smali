.class public Lcom/sonymobile/album/cinema/receiver/PinShortcutReceiver;
.super Landroid/content/BroadcastReceiver;
.source "PinShortcutReceiver.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    const/4 p0, 0x0

    .line 21
    invoke-static {p1, p0}, Lcom/sonymobile/album/cinema/util/CinemaArchivePreferences;->setShouldSuggestShortcut(Landroid/content/Context;Z)V

    return-void
.end method
