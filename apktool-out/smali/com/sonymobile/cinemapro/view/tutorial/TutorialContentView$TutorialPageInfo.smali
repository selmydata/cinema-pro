.class public Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$TutorialPageInfo;
.super Ljava/lang/Object;
.source "TutorialContentView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xc
    name = "TutorialPageInfo"
.end annotation


# instance fields
.field final pageIndexByType:I

.field final type:Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;


# direct methods
.method public constructor <init>(Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;I)V
    .locals 0

    .line 96
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 97
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$TutorialPageInfo;->type:Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;

    .line 98
    iput p2, p0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$TutorialPageInfo;->pageIndexByType:I

    return-void
.end method
