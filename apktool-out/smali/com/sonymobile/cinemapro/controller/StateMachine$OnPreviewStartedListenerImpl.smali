.class Lcom/sonymobile/cinemapro/controller/StateMachine$OnPreviewStartedListenerImpl;
.super Ljava/lang/Object;
.source "StateMachine.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OnPreviewStartedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/controller/StateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "OnPreviewStartedListenerImpl"
.end annotation


# instance fields
.field private final mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

.field final synthetic this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;


# direct methods
.method public constructor <init>(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)V
    .locals 0

    .line 2581
    iput-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$OnPreviewStartedListenerImpl;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2582
    iput-object p2, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$OnPreviewStartedListenerImpl;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    return-void
.end method


# virtual methods
.method public onPreviewStarted(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)V
    .locals 1

    .line 2587
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$OnPreviewStartedListenerImpl;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    if-ne v0, p1, :cond_0

    .line 2588
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$OnPreviewStartedListenerImpl;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmActivity(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/CinemaProActivity;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->reportFullyDrawnOnce()V

    :cond_0
    return-void
.end method
