.class Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity$1;
.super Ljava/lang/Object;
.source "ScreenGrabPagerActivity.java"

# interfaces
.implements Landroid/view/View$OnApplyWindowInsetsListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity;


# direct methods
.method constructor <init>(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity;)V
    .locals 0

    .line 101
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity$1;->this$0:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onApplyWindowInsets(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 0

    .line 104
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity$1;->this$0:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity;->-$$Nest$mupdateViewVisibility(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity;)V

    return-object p2
.end method
