.class public Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$ToastRequestListenerImpl;
.super Ljava/lang/Object;
.source "ViewFinderFragment.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/Messageable$ToastRequestListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ToastRequestListenerImpl"
.end annotation


# instance fields
.field public mFragment:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1056
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onHideToastRequested()V
    .locals 0

    .line 1073
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$ToastRequestListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;

    if-eqz p0, :cond_0

    .line 1074
    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->-$$Nest$mhideToast(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;)V

    :cond_0
    return-void
.end method

.method public onShowToastRequested(Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;)V
    .locals 0

    .line 1066
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$ToastRequestListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;

    if-eqz p0, :cond_0

    .line 1067
    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->-$$Nest$mshowToast(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;)V

    :cond_0
    return-void
.end method

.method setFragment(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;)V
    .locals 0

    .line 1061
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$ToastRequestListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;

    return-void
.end method
