.class Lcom/sonymobile/cinemapro/CinemaProActivity$8;
.super Ljava/lang/Object;
.source "CinemaProActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/CinemaProActivity;->setup()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/CinemaProActivity;)V
    .locals 0

    .line 674
    iput-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$8;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 1

    .line 678
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object p1

    const/16 v0, 0x270f

    invoke-virtual {p1, v0}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendDialogClosedEvent(I)V

    .line 680
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$8;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$mfinishUrgently(Lcom/sonymobile/cinemapro/CinemaProActivity;)V

    return-void
.end method
