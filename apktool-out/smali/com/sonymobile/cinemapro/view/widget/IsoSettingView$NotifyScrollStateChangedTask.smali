.class Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$NotifyScrollStateChangedTask;
.super Ljava/lang/Object;
.source "IsoSettingView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "NotifyScrollStateChangedTask"
.end annotation


# instance fields
.field private final mState:I

.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;


# direct methods
.method static bridge synthetic -$$Nest$fgetmState(Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$NotifyScrollStateChangedTask;)I
    .locals 0

    iget p0, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$NotifyScrollStateChangedTask;->mState:I

    return p0
.end method

.method public constructor <init>(Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;I)V
    .locals 0

    .line 74
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$NotifyScrollStateChangedTask;->this$0:Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 75
    iput p2, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$NotifyScrollStateChangedTask;->mState:I

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 80
    iget v0, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$NotifyScrollStateChangedTask;->mState:I

    if-nez v0, :cond_0

    .line 81
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$NotifyScrollStateChangedTask;->this$0:Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->onPickerScrollEnd()V

    goto :goto_0

    .line 83
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$NotifyScrollStateChangedTask;->this$0:Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->onPickerScrollStart()V

    :goto_0
    return-void
.end method
