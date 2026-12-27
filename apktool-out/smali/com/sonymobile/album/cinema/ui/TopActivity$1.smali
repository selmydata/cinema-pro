.class Lcom/sonymobile/album/cinema/ui/TopActivity$1;
.super Ljava/lang/Object;
.source "TopActivity.java"

# interfaces
.implements Lcom/sonymobile/album/cinema/ui/TaskListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/album/cinema/ui/TopActivity;->loadItem()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/album/cinema/ui/TopActivity;


# direct methods
.method constructor <init>(Lcom/sonymobile/album/cinema/ui/TopActivity;)V
    .locals 0

    .line 260
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/TopActivity$1;->this$0:Lcom/sonymobile/album/cinema/ui/TopActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSuccess(Lcom/sonymobile/album/cinema/ui/TopItem;)V
    .locals 0

    .line 263
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/TopActivity$1;->this$0:Lcom/sonymobile/album/cinema/ui/TopActivity;

    invoke-static {p0, p1}, Lcom/sonymobile/album/cinema/ui/TopActivity;->-$$Nest$mbindToCinemaListButton(Lcom/sonymobile/album/cinema/ui/TopActivity;Lcom/sonymobile/album/cinema/ui/TopItem;)V

    return-void
.end method
