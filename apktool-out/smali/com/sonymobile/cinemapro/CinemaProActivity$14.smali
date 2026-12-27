.class Lcom/sonymobile/cinemapro/CinemaProActivity$14;
.super Ljava/lang/Object;
.source "CinemaProActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/CinemaProActivity;->thermalStateChanged(Lcom/sonymobile/cinemapro/SystemEventNotifier$ThermalState;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

.field final synthetic val$newState:Lcom/sonymobile/cinemapro/SystemEventNotifier$ThermalState;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/CinemaProActivity;Lcom/sonymobile/cinemapro/SystemEventNotifier$ThermalState;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2230
    iput-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$14;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    iput-object p2, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$14;->val$newState:Lcom/sonymobile/cinemapro/SystemEventNotifier$ThermalState;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 2233
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$14;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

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

    .line 2234
    iget-object v2, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$14;->val$newState:Lcom/sonymobile/cinemapro/SystemEventNotifier$ThermalState;

    invoke-interface {v1, v2}, Lcom/sonymobile/cinemapro/SystemEventNotifier$SystemEventListener;->onThermalStateChanged(Lcom/sonymobile/cinemapro/SystemEventNotifier$ThermalState;)V

    goto :goto_0

    :cond_0
    return-void
.end method
