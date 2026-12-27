.class Lcom/sonymobile/cinemapro/CinemaProActivity$6;
.super Ljava/lang/Object;
.source "CinemaProActivity.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/controller/UpdateDisplayController$UpdateDisplayControlListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/CinemaProActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/CinemaProActivity;)V
    .locals 0

    .line 530
    iput-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$6;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onNotifyUpdateDisplay()V
    .locals 0

    .line 533
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$6;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->updateDisplay()V

    return-void
.end method
