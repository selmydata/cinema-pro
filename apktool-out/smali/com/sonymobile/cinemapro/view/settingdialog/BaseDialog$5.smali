.class Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog$5;
.super Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;
.source "BaseDialog.java"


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

    .line 155
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog$5;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;

    invoke-direct {p0}, Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;-><init>()V

    return-void
.end method


# virtual methods
.method public onFragmentAttached(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;Landroid/content/Context;)V
    .locals 0

    .line 159
    invoke-super {p0, p1, p2, p3}, Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;->onFragmentAttached(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;Landroid/content/Context;)V

    .line 160
    instance-of p1, p2, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;

    if-eqz p1, :cond_0

    .line 161
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog$5;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->-$$Nest$fgetmOpeningDialogNum(Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;)I

    move-result p2

    add-int/lit8 p2, p2, 0x1

    invoke-static {p1, p2}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->-$$Nest$fputmOpeningDialogNum(Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;I)V

    .line 162
    sget-object p1, Lcom/sonymobile/cinemapro/util/AccessibilityUtil;->INSTANCE:Lcom/sonymobile/cinemapro/util/AccessibilityUtil;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog$5;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->-$$Nest$fgetmTouchExplorationStateChangeListener(Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;)Landroid/view/accessibility/AccessibilityManager$TouchExplorationStateChangeListener;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/sonymobile/cinemapro/util/AccessibilityUtil;->unregister(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public onFragmentDetached(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;)V
    .locals 0

    .line 168
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;->onFragmentDetached(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;)V

    .line 169
    instance-of p1, p2, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;

    if-eqz p1, :cond_0

    .line 170
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog$5;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->-$$Nest$fgetmOpeningDialogNum(Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;)I

    move-result p2

    add-int/lit8 p2, p2, -0x1

    invoke-static {p1, p2}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->-$$Nest$fputmOpeningDialogNum(Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;I)V

    .line 171
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog$5;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->-$$Nest$fgetmOpeningDialogNum(Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;)I

    move-result p1

    if-nez p1, :cond_0

    .line 172
    sget-object p1, Lcom/sonymobile/cinemapro/util/AccessibilityUtil;->INSTANCE:Lcom/sonymobile/cinemapro/util/AccessibilityUtil;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog$5;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->-$$Nest$fgetmTouchExplorationStateChangeListener(Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;)Landroid/view/accessibility/AccessibilityManager$TouchExplorationStateChangeListener;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/sonymobile/cinemapro/util/AccessibilityUtil;->register(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method
