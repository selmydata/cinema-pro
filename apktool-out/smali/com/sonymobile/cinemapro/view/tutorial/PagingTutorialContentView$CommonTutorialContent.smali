.class public final Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$CommonTutorialContent;
.super Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$PagingTutorialContent;
.source "PagingTutorialContentView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1c
    name = "CommonTutorialContent"
.end annotation


# direct methods
.method protected constructor <init>(Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;)V
    .locals 0

    .line 703
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$PagingTutorialContent;-><init>(Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;)V

    return-void
.end method


# virtual methods
.method protected setupResource()V
    .locals 6

    .line 708
    invoke-super {p0}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$PagingTutorialContent;->setupResource()V

    .line 709
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$CommonTutorialContent;->mTutorialType:Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 712
    :goto_0
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$CommonTutorialContent;->mTutorialType:Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;->getPageNum()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 713
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$CommonTutorialContent;->mPageResources:Ljava/util/ArrayList;

    const v2, 0x7f0c00b6

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 714
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$CommonTutorialContent;->mMediaContentsResourceId:Ljava/util/ArrayList;

    new-instance v2, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$MediaContentsResource;

    iget-object v3, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$CommonTutorialContent;->mTutorialType:Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;

    .line 715
    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;->getContentsImageIdList()[I

    move-result-object v3

    aget v3, v3, v0

    iget-object v4, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$CommonTutorialContent;->mTutorialType:Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;

    .line 716
    invoke-virtual {v4}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;->getMediaContentsResourceType()Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$MediaContentsResourceType;

    move-result-object v4

    iget-object v5, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$CommonTutorialContent;->mTutorialType:Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;

    .line 717
    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;->getContentsCheckLoopingList()[Z

    move-result-object v5

    aget-boolean v5, v5, v0

    invoke-direct {v2, v3, v4, v5}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$MediaContentsResource;-><init>(ILcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$MediaContentsResourceType;Z)V

    .line 715
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 718
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$CommonTutorialContent;->mTitleResourceId:Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$CommonTutorialContent;->mTutorialType:Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;->getContentsTitleIdList()[I

    move-result-object v2

    aget v2, v2, v0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 719
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$CommonTutorialContent;->mDescriptionResourceId:Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$CommonTutorialContent;->mTutorialType:Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;->getContentsDescriptionIdList()[I

    move-result-object v2

    aget v2, v2, v0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method
