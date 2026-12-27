.class Lcom/sonymobile/cinemapro/setting/CinemaSettings$61;
.super Ljava/lang/Object;
.source "CinemaSettings.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/setting/CinemaSettings;->onSettingChanged(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/setting/CinemaSettings;

.field final synthetic val$key:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

.field final synthetic val$listener:Lcom/sonymobile/cinemapro/setting/CinemaSettings$CinemaSettingChangedListener;

.field final synthetic val$value:Ljava/lang/Object;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/setting/CinemaSettings;Lcom/sonymobile/cinemapro/setting/CinemaSettings$CinemaSettingChangedListener;Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 592
    iput-object p1, p0, Lcom/sonymobile/cinemapro/setting/CinemaSettings$61;->this$0:Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    iput-object p2, p0, Lcom/sonymobile/cinemapro/setting/CinemaSettings$61;->val$listener:Lcom/sonymobile/cinemapro/setting/CinemaSettings$CinemaSettingChangedListener;

    iput-object p3, p0, Lcom/sonymobile/cinemapro/setting/CinemaSettings$61;->val$key:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    iput-object p4, p0, Lcom/sonymobile/cinemapro/setting/CinemaSettings$61;->val$value:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 595
    iget-object v0, p0, Lcom/sonymobile/cinemapro/setting/CinemaSettings$61;->val$listener:Lcom/sonymobile/cinemapro/setting/CinemaSettings$CinemaSettingChangedListener;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/setting/CinemaSettings$61;->val$key:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/setting/CinemaSettings$61;->val$value:Ljava/lang/Object;

    invoke-interface {v0, v1, p0}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$CinemaSettingChangedListener;->onSettingChanged(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;Ljava/lang/Object;)V

    return-void
.end method
