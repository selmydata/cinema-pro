.class Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog$1;
.super Ljava/lang/Object;
.source "BaseDialog.java"

# interfaces
.implements Landroid/view/accessibility/AccessibilityManager$TouchExplorationStateChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;)V
    .locals 0

    .line 57
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$onTouchExplorationStateChanged$0(Landroid/view/View;)Lkotlin/Unit;
    .locals 1

    const/16 v0, 0x8

    .line 65
    invoke-virtual {p0, v0}, Landroid/view/View;->sendAccessibilityEvent(I)V

    .line 66
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method


# virtual methods
.method public onTouchExplorationStateChanged(Z)V
    .locals 2

    if-eqz p1, :cond_0

    .line 61
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->getView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object p1

    .line 62
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->getInitialFocusView()Landroid/view/View;

    move-result-object p0

    if-eqz p1, :cond_0

    if-eqz p0, :cond_0

    .line 64
    sget-object v0, Lcom/sonymobile/cinemapro/util/AccessibilityUtil;->INSTANCE:Lcom/sonymobile/cinemapro/util/AccessibilityUtil;

    invoke-virtual {p1}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object p1

    new-instance v1, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog$1$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog$1$$ExternalSyntheticLambda0;-><init>(Landroid/view/View;)V

    invoke-virtual {v0, p1, v1}, Lcom/sonymobile/cinemapro/util/AccessibilityUtil;->watchFocused(Landroid/view/View;Lkotlin/jvm/functions/Function0;)V

    :cond_0
    return-void
.end method
