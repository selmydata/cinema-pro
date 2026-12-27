.class Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$3;
.super Ljava/lang/Object;
.source "BaseRecorderController.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/recorder/RecorderInterface$OnMaxReachedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;)V
    .locals 0

    .line 901
    iput-object p1, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$3;->this$0:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMaxDurationReached()V
    .locals 1

    .line 905
    const-string v0, "onMaxDurationReached() E"

    invoke-static {v0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->-$$Nest$smtrace(Ljava/lang/String;)V

    .line 906
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$3;->this$0:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->-$$Nest$mdisplayMaxDuration(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;)V

    .line 907
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$3;->this$0:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;

    sget-object v0, Lcom/sonymobile/cinemapro/recorder/RecorderController$Result;->MAX_DURATION_REACHED:Lcom/sonymobile/cinemapro/recorder/RecorderController$Result;

    invoke-static {p0, v0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->-$$Nest$mnotifyFinishResult(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;Lcom/sonymobile/cinemapro/recorder/RecorderController$Result;)V

    .line 908
    const-string p0, "onMaxDurationReached() X"

    invoke-static {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->-$$Nest$smtrace(Ljava/lang/String;)V

    return-void
.end method

.method public onMaxFileSizeReached()V
    .locals 1

    .line 913
    const-string v0, "onMaxFileSizeReached() E"

    invoke-static {v0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->-$$Nest$smtrace(Ljava/lang/String;)V

    .line 914
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$3;->this$0:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;

    sget-object v0, Lcom/sonymobile/cinemapro/recorder/RecorderController$Result;->MAX_FILESIZE_REACHED:Lcom/sonymobile/cinemapro/recorder/RecorderController$Result;

    invoke-static {p0, v0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->-$$Nest$mnotifyFinishResult(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;Lcom/sonymobile/cinemapro/recorder/RecorderController$Result;)V

    .line 915
    const-string p0, "onMaxFileSizeReached() X"

    invoke-static {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->-$$Nest$smtrace(Ljava/lang/String;)V

    return-void
.end method
