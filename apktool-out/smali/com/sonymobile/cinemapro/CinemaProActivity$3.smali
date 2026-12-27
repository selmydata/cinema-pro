.class Lcom/sonymobile/cinemapro/CinemaProActivity$3;
.super Ljava/lang/Object;
.source "CinemaProActivity.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseCopyResultNotifier$DatabaseCopyResultListener;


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

    .line 216
    iput-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$3;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError()V
    .locals 1

    .line 219
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$3;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    sget-object v0, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->MEMORY_UNAVAILABLE:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->requestShowDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;)V

    return-void
.end method
