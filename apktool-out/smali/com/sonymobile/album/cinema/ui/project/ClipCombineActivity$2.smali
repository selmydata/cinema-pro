.class Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$2;
.super Ljava/lang/Object;
.source "ClipCombineActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->showCombineDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;


# direct methods
.method constructor <init>(Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;)V
    .locals 0

    .line 274
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$2;->this$0:Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 277
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$2;->this$0:Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->-$$Nest$fputmIsCancelled(Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;Z)V

    .line 278
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$2;->this$0:Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;

    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->-$$Nest$mcancelCombineService(Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;)V

    .line 279
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$2;->this$0:Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;

    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->-$$Nest$mdismissProgressDialog(Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;)V

    .line 280
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$2;->this$0:Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->-$$Nest$mshowCancelingDialog(Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;)V

    return-void
.end method
