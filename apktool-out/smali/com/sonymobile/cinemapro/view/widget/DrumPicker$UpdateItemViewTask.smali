.class Lcom/sonymobile/cinemapro/view/widget/DrumPicker$UpdateItemViewTask;
.super Ljava/lang/Object;
.source "DrumPicker.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/widget/DrumPicker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "UpdateItemViewTask"
.end annotation


# instance fields
.field private mItemPosition:I

.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/widget/DrumPicker;


# direct methods
.method static bridge synthetic -$$Nest$msetItemPosition(Lcom/sonymobile/cinemapro/view/widget/DrumPicker$UpdateItemViewTask;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$UpdateItemViewTask;->setItemPosition(I)V

    return-void
.end method

.method private constructor <init>(Lcom/sonymobile/cinemapro/view/widget/DrumPicker;)V
    .locals 0

    .line 307
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$UpdateItemViewTask;->this$0:Lcom/sonymobile/cinemapro/view/widget/DrumPicker;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/view/widget/DrumPicker;Lcom/sonymobile/cinemapro/view/widget/DrumPicker$UpdateItemViewTask-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$UpdateItemViewTask;-><init>(Lcom/sonymobile/cinemapro/view/widget/DrumPicker;)V

    return-void
.end method

.method private setItemPosition(I)V
    .locals 0

    .line 311
    iput p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$UpdateItemViewTask;->mItemPosition:I

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 316
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$UpdateItemViewTask;->this$0:Lcom/sonymobile/cinemapro/view/widget/DrumPicker;

    iget v1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$UpdateItemViewTask;->mItemPosition:I

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->-$$Nest$mupdateCenterItemPosition(Lcom/sonymobile/cinemapro/view/widget/DrumPicker;IZ)V

    .line 317
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$UpdateItemViewTask;->this$0:Lcom/sonymobile/cinemapro/view/widget/DrumPicker;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->-$$Nest$mupdateItemTextColor(Lcom/sonymobile/cinemapro/view/widget/DrumPicker;)V

    return-void
.end method
