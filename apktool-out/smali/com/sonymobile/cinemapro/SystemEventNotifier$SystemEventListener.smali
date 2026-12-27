.class public interface abstract Lcom/sonymobile/cinemapro/SystemEventNotifier$SystemEventListener;
.super Ljava/lang/Object;
.source "SystemEventNotifier.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/SystemEventNotifier;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "SystemEventListener"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000$\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\u0008f\u0018\u00002\u00020\u0001J\u0018\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H&J\u0010\u0010\u0008\u001a\u00020\u00032\u0006\u0010\t\u001a\u00020\nH&\u00a8\u0006\u000b"
    }
    d2 = {
        "Lcom/sonymobile/cinemapro/SystemEventNotifier$SystemEventListener;",
        "",
        "onBatteryStateChanged",
        "",
        "state",
        "Lcom/sonymobile/cinemapro/SystemEventNotifier$BatteryState;",
        "batteryLevel",
        "",
        "onThermalStateChanged",
        "newState",
        "Lcom/sonymobile/cinemapro/SystemEventNotifier$ThermalState;",
        "SomcCinemaPro_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# virtual methods
.method public abstract onBatteryStateChanged(Lcom/sonymobile/cinemapro/SystemEventNotifier$BatteryState;I)V
.end method

.method public abstract onThermalStateChanged(Lcom/sonymobile/cinemapro/SystemEventNotifier$ThermalState;)V
.end method
