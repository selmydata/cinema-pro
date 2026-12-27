.class public interface abstract Lcom/sonymobile/cinemapro/PreviewRequestable$PreviewRequestListener;
.super Ljava/lang/Object;
.source "PreviewRequestable.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/PreviewRequestable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "PreviewRequestListener"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008f\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H&J\u0008\u0010\u0004\u001a\u00020\u0003H&J\u0008\u0010\u0005\u001a\u00020\u0003H&J\u0010\u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0007\u001a\u00020\u0008H&J\u0008\u0010\t\u001a\u00020\u0003H&J\u0010\u0010\n\u001a\u00020\u00032\u0006\u0010\u000b\u001a\u00020\u000cH&J\u0008\u0010\r\u001a\u00020\u0003H&J\u0008\u0010\u000e\u001a\u00020\u0003H&\u00a8\u0006\u000f"
    }
    d2 = {
        "Lcom/sonymobile/cinemapro/PreviewRequestable$PreviewRequestListener;",
        "",
        "onCheckEvfPreparationRetryingRequested",
        "",
        "onHideBlackScreenRequested",
        "onHideSurfaceRequested",
        "onResizeEvfScopeRequested",
        "surfaceSize",
        "Landroid/graphics/Rect;",
        "onScaleDownAnimationRequested",
        "onScaleUpAnimationRequested",
        "projectInfo",
        "Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;",
        "onShowBlackScreenRequested",
        "onShowSurfaceRequested",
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
.method public abstract onCheckEvfPreparationRetryingRequested()V
.end method

.method public abstract onHideBlackScreenRequested()V
.end method

.method public abstract onHideSurfaceRequested()V
.end method

.method public abstract onResizeEvfScopeRequested(Landroid/graphics/Rect;)V
.end method

.method public abstract onScaleDownAnimationRequested()V
.end method

.method public abstract onScaleUpAnimationRequested(Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V
.end method

.method public abstract onShowBlackScreenRequested()V
.end method

.method public abstract onShowSurfaceRequested()V
.end method
