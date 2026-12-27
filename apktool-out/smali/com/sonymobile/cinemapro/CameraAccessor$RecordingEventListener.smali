.class public interface abstract Lcom/sonymobile/cinemapro/CameraAccessor$RecordingEventListener;
.super Ljava/lang/Object;
.source "CameraAccessor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/CameraAccessor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "RecordingEventListener"
.end annotation


# virtual methods
.method public abstract onMaxDurationReached()V
.end method

.method public abstract onMaxFileSizeReached()V
.end method

.method public abstract onRecordingFailed()V
.end method

.method public abstract onRecordingProgressChanged(J)V
.end method

.method public abstract onStartRecording()V
.end method

.method public abstract onStopRecording()V
.end method
