.class Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$MediaContentsResource;
.super Ljava/lang/Object;
.source "PagingTutorialContentView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "MediaContentsResource"
.end annotation


# instance fields
.field private final mIsLooping:Z

.field private final mResourceId:I

.field private final mType:Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$MediaContentsResourceType;


# direct methods
.method constructor <init>(ILcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$MediaContentsResourceType;Z)V
    .locals 0

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 68
    iput p1, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$MediaContentsResource;->mResourceId:I

    .line 69
    iput-object p2, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$MediaContentsResource;->mType:Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$MediaContentsResourceType;

    .line 70
    iput-boolean p3, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$MediaContentsResource;->mIsLooping:Z

    return-void
.end method


# virtual methods
.method public getId()I
    .locals 0

    .line 74
    iget p0, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$MediaContentsResource;->mResourceId:I

    return p0
.end method

.method public getType()Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$MediaContentsResourceType;
    .locals 0

    .line 78
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$MediaContentsResource;->mType:Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$MediaContentsResourceType;

    return-object p0
.end method

.method public isLooping()Z
    .locals 0

    .line 87
    iget-boolean p0, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$MediaContentsResource;->mIsLooping:Z

    return p0
.end method
