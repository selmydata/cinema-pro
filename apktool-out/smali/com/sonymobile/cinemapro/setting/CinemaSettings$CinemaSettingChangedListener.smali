.class public interface abstract Lcom/sonymobile/cinemapro/setting/CinemaSettings$CinemaSettingChangedListener;
.super Ljava/lang/Object;
.source "CinemaSettings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/setting/CinemaSettings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "CinemaSettingChangedListener"
.end annotation


# virtual methods
.method public abstract onSettingChanged(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;Ljava/lang/Object;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key<",
            "TT;>;TT;)V"
        }
    .end annotation
.end method
