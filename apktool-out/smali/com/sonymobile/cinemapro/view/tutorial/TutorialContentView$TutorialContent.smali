.class public abstract Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$TutorialContent;
.super Ljava/lang/Object;
.source "TutorialContentView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "TutorialContent"
.end annotation


# instance fields
.field protected mLayoutId:I

.field protected mParams:[Ljava/lang/Object;

.field protected mTutorialType:Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;


# direct methods
.method protected constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 114
    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$TutorialContent;-><init>(Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;)V

    return-void
.end method

.method protected constructor <init>(Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;)V
    .locals 1

    const/4 v0, 0x0

    .line 118
    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$TutorialContent;-><init>(Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;[Ljava/lang/Object;)V

    return-void
.end method

.method protected varargs constructor <init>(Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;[Ljava/lang/Object;)V
    .locals 0

    .line 121
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 122
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$TutorialContent;->mTutorialType:Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;

    .line 123
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$TutorialContent;->setupResource()V

    .line 124
    iput-object p2, p0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$TutorialContent;->mParams:[Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method protected equalsWith(Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$TutorialContent;)Z
    .locals 0

    if-eqz p1, :cond_0

    .line 133
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    .line 134
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method protected abstract getCurrentTutorialPageInfo()Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$TutorialPageInfo;
.end method

.method protected abstract getCurrentTutorialPageInfo(I)Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$TutorialPageInfo;
.end method

.method protected abstract getPages()I
.end method

.method protected abstract getTutorialTypes()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;",
            ">;"
        }
    .end annotation
.end method

.method protected abstract setupResource()V
.end method
