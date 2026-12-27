.class public interface abstract Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$BillboardClickListener;
.super Ljava/lang/Object;
.source "ClipBillboardView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "BillboardClickListener"
.end annotation


# virtual methods
.method public abstract onAllClipsClick(Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V
.end method

.method public abstract onClipClick(Landroid/net/Uri;Ljava/util/ArrayList;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/Uri;",
            "Ljava/util/ArrayList<",
            "Landroid/net/Uri;",
            ">;",
            "Ljava/lang/String;",
            "Lcom/sonymobile/cinemapro/common/util/storage/StorageType;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation
.end method
