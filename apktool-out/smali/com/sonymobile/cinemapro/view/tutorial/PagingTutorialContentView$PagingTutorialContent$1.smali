.class Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$PagingTutorialContent$1;
.super Ljava/lang/Object;
.source "PagingTutorialContentView.java"

# interfaces
.implements Landroid/view/View$OnKeyListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$PagingTutorialContent;->getPageContentView(Landroid/content/Context;I)Landroid/view/ViewGroup;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$PagingTutorialContent;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$PagingTutorialContent;)V
    .locals 0

    .line 573
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$PagingTutorialContent$1;->this$0:Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$PagingTutorialContent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 1

    .line 576
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p3

    if-eqz p3, :cond_1

    const/16 p3, 0x15

    const/4 v0, 0x1

    if-ne p2, p3, :cond_0

    .line 578
    new-instance p2, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$PagingTutorialContent$1$1;

    invoke-direct {p2, p0, p1}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$PagingTutorialContent$1$1;-><init>(Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$PagingTutorialContent$1;Landroid/view/View;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return v0

    :cond_0
    const/16 p3, 0x16

    if-ne p2, p3, :cond_1

    .line 586
    new-instance p2, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$PagingTutorialContent$1$2;

    invoke-direct {p2, p0, p1}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$PagingTutorialContent$1$2;-><init>(Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$PagingTutorialContent$1;Landroid/view/View;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return v0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method
