.class Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$1;
.super Ljava/lang/Object;
.source "IsoSettingView.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/view/widget/DrumPicker$OnValueChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->onFinishInflate()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;)V
    .locals 0

    .line 122
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$1;->this$0:Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onValueChanged(Lcom/sonymobile/cinemapro/view/widget/DrumPicker;II)V
    .locals 1

    .line 125
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$1;->this$0:Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;

    iget-object p1, p1, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->mListener:Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$IsoSettingViewListener;

    if-eqz p1, :cond_0

    .line 126
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$1;->this$0:Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;

    iget-object p1, p1, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->mListener:Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$IsoSettingViewListener;

    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$1;->this$0:Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->mValues:[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    aget-object p2, v0, p2

    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$1;->this$0:Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->mValues:[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    aget-object p3, v0, p3

    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$1;->this$0:Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->-$$Nest$fgetmIsAutoPressed(Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;)Z

    move-result v0

    invoke-interface {p1, p2, p3, v0}, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$IsoSettingViewListener;->onIsoValueSelected(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;Z)V

    .line 128
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$1;->this$0:Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->-$$Nest$fputmIsAutoPressed(Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;Z)V

    :cond_0
    return-void
.end method
