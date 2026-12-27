.class Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$1;
.super Ljava/lang/Object;
.source "PagingTutorialContentView.java"

# interfaces
.implements Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;)V
    .locals 0

    .line 179
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$1;->this$0:Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageScrollStateChanged(I)V
    .locals 1

    if-eqz p1, :cond_1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 262
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$1;->this$0:Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->-$$Nest$msuspend(Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;)V

    goto :goto_0

    .line 258
    :cond_1
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$1;->this$0:Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->-$$Nest$mresume(Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;)V

    :goto_0
    return-void
.end method

.method public onPageScrolled(IFI)V
    .locals 4

    .line 183
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$1;->this$0:Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->-$$Nest$mgetContent(Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;)Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$PagingTutorialContent;

    move-result-object p2

    .line 185
    iget-object p3, p2, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$PagingTutorialContent;->mMediaContentsResourceId:Ljava/util/ArrayList;

    if-eqz p3, :cond_5

    .line 186
    iget-object p3, p2, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$PagingTutorialContent;->mMediaContentsResourceId:Ljava/util/ArrayList;

    .line 187
    invoke-virtual {p3, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$MediaContentsResource;

    .line 190
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$1;->this$0:Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->-$$Nest$fgetmIcon(Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;)Landroid/widget/ImageView;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_2

    .line 191
    iget-object v0, p2, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$PagingTutorialContent;->mMediaContentsResourceId:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$MediaContentsResource;

    .line 192
    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$MediaContentsResource;->getType()Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$MediaContentsResourceType;

    move-result-object v2

    sget-object v3, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$MediaContentsResourceType;->IMAGE:Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$MediaContentsResourceType;

    if-ne v2, v3, :cond_0

    .line 193
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$1;->this$0:Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;

    const v2, 0x7f09024d

    invoke-virtual {v0, v2}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    invoke-static {v0, v2}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->-$$Nest$fputmIcon(Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;Landroid/widget/ImageView;)V

    .line 198
    :cond_1
    invoke-virtual {p3}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$MediaContentsResource;->getType()Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$MediaContentsResourceType;

    move-result-object v0

    sget-object v2, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$MediaContentsResourceType;->IMAGE:Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$MediaContentsResourceType;

    if-ne v0, v2, :cond_2

    .line 199
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$1;->this$0:Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->-$$Nest$fgetmIcon(Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;)Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 200
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$1;->this$0:Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->-$$Nest$fgetmIcon(Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;)Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {p3}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$MediaContentsResource;->getId()I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 205
    :cond_2
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$1;->this$0:Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->-$$Nest$fgetmVideo(Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;)Lcom/sonymobile/cinemapro/view/tutorial/TutorialVideoView;

    move-result-object v0

    if-nez v0, :cond_5

    .line 206
    iget-object p2, p2, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$PagingTutorialContent;->mMediaContentsResourceId:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_3
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$MediaContentsResource;

    .line 207
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$MediaContentsResource;->getType()Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$MediaContentsResourceType;

    move-result-object v0

    sget-object v2, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$MediaContentsResourceType;->VIDEO:Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$MediaContentsResourceType;

    if-ne v0, v2, :cond_3

    .line 208
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$1;->this$0:Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;

    const v0, 0x7f09024f

    invoke-virtual {p2, v0}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialVideoView;

    invoke-static {p2, v0}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->-$$Nest$fputmVideo(Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;Lcom/sonymobile/cinemapro/view/tutorial/TutorialVideoView;)V

    .line 213
    :cond_4
    invoke-virtual {p3}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$MediaContentsResource;->getType()Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$MediaContentsResourceType;

    move-result-object p2

    sget-object p3, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$MediaContentsResourceType;->VIDEO:Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$MediaContentsResourceType;

    if-ne p2, p3, :cond_5

    .line 214
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$1;->this$0:Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->-$$Nest$fgetmVideo(Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;)Lcom/sonymobile/cinemapro/view/tutorial/TutorialVideoView;

    move-result-object p2

    iget-object p3, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$1;->this$0:Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;

    invoke-static {p3, p1}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->-$$Nest$mcreateSurfaceTextureListener(Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;I)Landroid/view/TextureView$SurfaceTextureListener;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialVideoView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    .line 215
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$1;->this$0:Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->-$$Nest$fgetmVideo(Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;)Lcom/sonymobile/cinemapro/view/tutorial/TutorialVideoView;

    move-result-object p0

    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialVideoView;->setVisibility(I)V

    :cond_5
    return-void
.end method

.method public onPageSelected(I)V
    .locals 5

    .line 223
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$1;->this$0:Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->-$$Nest$mgetContent(Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;)Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$PagingTutorialContent;

    move-result-object v0

    .line 224
    iput p1, v0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$PagingTutorialContent;->mPageIndex:I

    .line 226
    iget-object v1, v0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$PagingTutorialContent;->mMediaContentsResourceId:Ljava/util/ArrayList;

    if-eqz v1, :cond_4

    .line 227
    iget-object v0, v0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$PagingTutorialContent;->mMediaContentsResourceId:Ljava/util/ArrayList;

    .line 228
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$MediaContentsResource;

    .line 229
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$1;->this$0:Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->-$$Nest$fgetmIcon(Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;)Landroid/widget/ImageView;

    move-result-object v1

    const/16 v2, 0x8

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    .line 230
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$MediaContentsResource;->getType()Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$MediaContentsResourceType;

    move-result-object v1

    sget-object v4, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$MediaContentsResourceType;->IMAGE:Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$MediaContentsResourceType;

    if-ne v1, v4, :cond_1

    .line 232
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$1;->this$0:Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->-$$Nest$fgetmIcon(Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;)Landroid/widget/ImageView;

    move-result-object p1

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$MediaContentsResource;->getId()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 233
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$1;->this$0:Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->-$$Nest$fgetmVideo(Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;)Lcom/sonymobile/cinemapro/view/tutorial/TutorialVideoView;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 234
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$1;->this$0:Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->-$$Nest$fgetmVideo(Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;)Lcom/sonymobile/cinemapro/view/tutorial/TutorialVideoView;

    move-result-object p1

    invoke-virtual {p1, v2}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialVideoView;->setVisibility(I)V

    .line 235
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$1;->this$0:Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->-$$Nest$mclearMediaPlayer(Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;)V

    .line 237
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$1;->this$0:Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->-$$Nest$fgetmIcon(Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;)Landroid/widget/ImageView;

    move-result-object p0

    invoke-virtual {p0, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_1

    .line 238
    :cond_1
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$1;->this$0:Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->-$$Nest$fgetmVideo(Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;)Lcom/sonymobile/cinemapro/view/tutorial/TutorialVideoView;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 239
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$MediaContentsResource;->getType()Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$MediaContentsResourceType;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$MediaContentsResourceType;->VIDEO:Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$MediaContentsResourceType;

    if-ne v0, v1, :cond_4

    .line 241
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$1;->this$0:Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->-$$Nest$fgetmSurfaceTexture(Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;)Landroid/graphics/SurfaceTexture;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 242
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$1;->this$0:Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;

    invoke-static {v0, p1}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->-$$Nest$mcreateMediaPlayer(Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;I)V

    goto :goto_0

    .line 244
    :cond_2
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$1;->this$0:Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->-$$Nest$fgetmVideo(Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;)Lcom/sonymobile/cinemapro/view/tutorial/TutorialVideoView;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$1;->this$0:Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;

    invoke-static {v1, p1}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->-$$Nest$mcreateSurfaceTextureListener(Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;I)Landroid/view/TextureView$SurfaceTextureListener;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialVideoView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    .line 246
    :goto_0
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$1;->this$0:Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->-$$Nest$fgetmIcon(Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;)Landroid/widget/ImageView;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 247
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$1;->this$0:Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->-$$Nest$fgetmIcon(Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;)Landroid/widget/ImageView;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 249
    :cond_3
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$1;->this$0:Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->-$$Nest$fgetmVideo(Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;)Lcom/sonymobile/cinemapro/view/tutorial/TutorialVideoView;

    move-result-object p0

    invoke-virtual {p0, v3}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialVideoView;->setVisibility(I)V

    :cond_4
    :goto_1
    return-void
.end method
