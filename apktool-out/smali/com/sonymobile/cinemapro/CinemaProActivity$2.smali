.class Lcom/sonymobile/cinemapro/CinemaProActivity$2;
.super Ljava/lang/Object;
.source "CinemaProActivity.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/Messageable$MessageDialogListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/CinemaProActivity;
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

    .line 193
    iput-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$2;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;I)V
    .locals 0

    return-void
.end method

.method public onDismiss(Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;)V
    .locals 0

    return-void
.end method

.method public onOpened(Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;)V
    .locals 1

    .line 207
    sget-object v0, Lcom/sonymobile/cinemapro/CinemaProActivity$20;->$SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId:[I

    iget-object p1, p1, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;->mDialogId:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 209
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$2;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$fputmIsProjectLoadFailed(Lcom/sonymobile/cinemapro/CinemaProActivity;Z)V

    :goto_0
    return-void
.end method
