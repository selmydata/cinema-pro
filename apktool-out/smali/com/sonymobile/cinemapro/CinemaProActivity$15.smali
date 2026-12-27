.class Lcom/sonymobile/cinemapro/CinemaProActivity$15;
.super Ljava/lang/Object;
.source "CinemaProActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/CinemaProActivity;->batteryStateChanged(Lcom/sonymobile/cinemapro/SystemEventNotifier$BatteryState;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

.field final synthetic val$batteryLevel:I

.field final synthetic val$state:Lcom/sonymobile/cinemapro/SystemEventNotifier$BatteryState;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/CinemaProActivity;Lcom/sonymobile/cinemapro/SystemEventNotifier$BatteryState;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2243
    iput-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$15;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    iput-object p2, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$15;->val$state:Lcom/sonymobile/cinemapro/SystemEventNotifier$BatteryState;

    iput p3, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$15;->val$batteryLevel:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 2246
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$15;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$fgetmSystemEventListeners(Lcom/sonymobile/cinemapro/CinemaProActivity;)Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/SystemEventNotifier$SystemEventListener;

    .line 2247
    iget-object v2, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$15;->val$state:Lcom/sonymobile/cinemapro/SystemEventNotifier$BatteryState;

    iget v3, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$15;->val$batteryLevel:I

    invoke-interface {v1, v2, v3}, Lcom/sonymobile/cinemapro/SystemEventNotifier$SystemEventListener;->onBatteryStateChanged(Lcom/sonymobile/cinemapro/SystemEventNotifier$BatteryState;I)V

    goto :goto_0

    :cond_0
    return-void
.end method
