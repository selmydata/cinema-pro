.class Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$CinemaSettingChangedListenerImpl;
.super Ljava/lang/Object;
.source "RecordControlFrameFragment.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/setting/CinemaSettings$CinemaSettingChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CinemaSettingChangedListenerImpl"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;


# direct methods
.method private constructor <init>(Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;)V
    .locals 0

    .line 462
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$CinemaSettingChangedListenerImpl;->this$0:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$CinemaSettingChangedListenerImpl-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$CinemaSettingChangedListenerImpl;-><init>(Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;)V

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

    .line 467
    sget-object p2, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_RECORD_BUTTON_POSITION:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    if-ne p1, p2, :cond_0

    .line 468
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$CinemaSettingChangedListenerImpl;->this$0:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->getView()Landroid/view/View;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->-$$Nest$mupdateLayout(Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;Landroid/view/View;)V

    :cond_0
    return-void
.end method
