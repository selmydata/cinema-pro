.class public interface abstract Lcom/sonymobile/cinemapro/CameraAccessor$ProjectInfoListener;
.super Ljava/lang/Object;
.source "CameraAccessor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/CameraAccessor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "ProjectInfoListener"
.end annotation


# virtual methods
.method public abstract onProjectLoadCompleted(Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V
.end method

.method public abstract onProjectLoadFailed()V
.end method

.method public abstract onProjectLoadStarted()V
.end method

.method public abstract onProjectUpdated(Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V
.end method
