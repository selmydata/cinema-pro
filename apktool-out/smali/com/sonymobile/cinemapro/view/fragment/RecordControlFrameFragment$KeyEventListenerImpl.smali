.class Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$KeyEventListenerImpl;
.super Ljava/lang/Object;
.source "RecordControlFrameFragment.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/KeyEventNotifier$KeyEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "KeyEventListenerImpl"
.end annotation


# instance fields
.field private mFragment:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 445
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$KeyEventListenerImpl-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$KeyEventListenerImpl;-><init>()V

    return-void
.end method


# virtual methods
.method public onKeyEvent(Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;Landroid/view/KeyEvent;)Z
    .locals 0

    .line 455
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$KeyEventListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;

    if-eqz p0, :cond_0

    .line 456
    invoke-static {p0, p1, p2}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->-$$Nest$mnotifyKeyEvent(Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;Landroid/view/KeyEvent;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method setFragment(Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;)V
    .locals 0

    .line 450
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$KeyEventListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;

    return-void
.end method
