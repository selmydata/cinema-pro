.class Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$MessageDialogListenerImpl;
.super Ljava/lang/Object;
.source "RecordingFrameFragment.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/Messageable$MessageDialogListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "MessageDialogListenerImpl"
.end annotation


# instance fields
.field private mFragment:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 936
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$MessageDialogListenerImpl-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$MessageDialogListenerImpl;-><init>()V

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

    .line 946
    sget-object v0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$14;->$SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId:[I

    iget-object p1, p1, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;->mDialogId:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 951
    :cond_0
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$MessageDialogListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;

    if-eqz p1, :cond_1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->-$$Nest$fgetmPreviewRequestable(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)Lcom/sonymobile/cinemapro/PreviewRequestable;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 952
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$MessageDialogListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->-$$Nest$fgetmPreviewRequestable(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)Lcom/sonymobile/cinemapro/PreviewRequestable;

    move-result-object p1

    invoke-interface {p1}, Lcom/sonymobile/cinemapro/PreviewRequestable;->requestScaleDownAnimation()V

    .line 953
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$MessageDialogListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->-$$Nest$mdisableFragment(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)V

    :cond_1
    :goto_0
    return-void
.end method

.method setFragment(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)V
    .locals 0

    .line 941
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$MessageDialogListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;

    return-void
.end method
