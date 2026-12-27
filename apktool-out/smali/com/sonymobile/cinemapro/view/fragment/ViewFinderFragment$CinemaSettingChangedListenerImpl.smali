.class Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$CinemaSettingChangedListenerImpl;
.super Ljava/lang/Object;
.source "ViewFinderFragment.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/setting/CinemaSettings$CinemaSettingChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CinemaSettingChangedListenerImpl"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;


# direct methods
.method private constructor <init>(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;)V
    .locals 0

    .line 1079
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$CinemaSettingChangedListenerImpl;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$CinemaSettingChangedListenerImpl-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$CinemaSettingChangedListenerImpl;-><init>(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;)V

    return-void
.end method


# virtual methods
.method public onSettingChanged(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key<",
            "TT;>;TT;)V"
        }
    .end annotation

    .line 1084
    sget-object p2, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_DISP:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    if-ne p1, p2, :cond_0

    .line 1085
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$CinemaSettingChangedListenerImpl;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->-$$Nest$fgetmIsRecording(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;)Z

    move-result p1

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->-$$Nest$mupdateDispItem(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;Z)V

    goto :goto_0

    .line 1086
    :cond_0
    sget-object p2, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_FRAME_LINE:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    if-ne p1, p2, :cond_1

    .line 1087
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$CinemaSettingChangedListenerImpl;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->getView()Landroid/view/View;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->-$$Nest$mupdateFrameLines(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;Landroid/view/View;)V

    goto :goto_0

    .line 1088
    :cond_1
    sget-object p2, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_GRID_LINE:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    if-ne p1, p2, :cond_2

    .line 1089
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$CinemaSettingChangedListenerImpl;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->getView()Landroid/view/View;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->-$$Nest$mupdateGridLines(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;Landroid/view/View;)V

    :cond_2
    :goto_0
    return-void
.end method
