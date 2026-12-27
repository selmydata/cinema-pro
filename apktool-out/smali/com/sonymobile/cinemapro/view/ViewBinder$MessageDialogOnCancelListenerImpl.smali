.class Lcom/sonymobile/cinemapro/view/ViewBinder$MessageDialogOnCancelListenerImpl;
.super Ljava/lang/Object;
.source "ViewBinder.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$MessageDialogOnCancelListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/ViewBinder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "MessageDialogOnCancelListenerImpl"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 973
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/view/ViewBinder$MessageDialogOnCancelListenerImpl-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/ViewBinder$MessageDialogOnCancelListenerImpl;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel(Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;)V
    .locals 0

    .line 977
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_0

    const-string p0, "OnCancelListener onCancel()"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    return-void
.end method
