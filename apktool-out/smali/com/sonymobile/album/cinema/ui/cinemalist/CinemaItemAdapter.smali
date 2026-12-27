.class Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;
.super Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;
.source "CinemaItemAdapter.java"

# interfaces
.implements Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter$ScreenGrabItemViewHolder;,
        Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter$CinemaItemViewHolder;,
        Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter$BaseItemViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter<",
        "Ljava/lang/String;",
        "Lcom/sonymobile/album/cinema/ui/common/ComparableItem;",
        "Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter$BaseItemViewHolder;",
        ">;",
        "Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback<",
        "Lcom/sonymobile/album/cinema/ui/common/ComparableItem;",
        ">;"
    }
.end annotation


# static fields
.field private static final KEY_SCREEN_GRAB_ITEM:Ljava/lang/String; = "screen_grab"

.field private static final THUMBNAIL_SIZE:I = 0x400

.field public static final VIEW_TYPE_CINEMA_ITEM:I = 0x1

.field public static final VIEW_TYPE_SCREEN_GRAB_ITEM:I


# instance fields
.field private final mCacheManager:Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;

.field private mItemChoiceHelper:Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

.field private final mLoaderManager:Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;


# direct methods
.method static bridge synthetic -$$Nest$fgetmCacheManager(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;)Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;->mCacheManager:Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetThumbnailCacheKey(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;->getThumbnailCacheKey(Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;)V
    .locals 1

    .line 59
    const-class v0, Lcom/sonymobile/album/cinema/ui/common/ComparableItem;

    invoke-direct {p0, v0}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;-><init>(Ljava/lang/Class;)V

    .line 60
    invoke-virtual {p0, p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;->setCallback(Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback;)V

    .line 62
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;->mLoaderManager:Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;

    .line 63
    iput-object p2, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;->mCacheManager:Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;

    return-void
.end method

.method private getLoader(Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;)Lcom/sonymobile/album/cinema/ui/common/ImageThumbnailLoader;
    .locals 3

    .line 272
    new-instance v0, Lcom/sonymobile/album/cinema/ui/common/ImageThumbnailLoader;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;->getContext()Landroid/content/Context;

    move-result-object p0

    iget-wide v1, p1, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;->id:J

    const/16 p1, 0x400

    invoke-direct {v0, p0, v1, v2, p1}, Lcom/sonymobile/album/cinema/ui/common/ImageThumbnailLoader;-><init>(Landroid/content/Context;JI)V

    return-object v0
.end method

.method private getLoader(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItem;)Lcom/sonymobile/album/cinema/ui/common/VideoThumbnailLoader;
    .locals 3

    .line 268
    new-instance v0, Lcom/sonymobile/album/cinema/ui/common/VideoThumbnailLoader;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;->getContext()Landroid/content/Context;

    move-result-object p0

    iget-wide v1, p1, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItem;->id:J

    const/16 p1, 0x400

    invoke-direct {v0, p0, v1, v2, p1}, Lcom/sonymobile/album/cinema/ui/common/VideoThumbnailLoader;-><init>(Landroid/content/Context;JI)V

    return-object v0
.end method

.method private getLoaderCallbacks(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItem;)Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderCallbacks;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItem;",
            ")",
            "Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderCallbacks<",
            "Lcom/sonymobile/album/cinema/ui/common/Thumbnail;",
            ">;"
        }
    .end annotation

    .line 278
    new-instance v0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter$1;

    invoke-direct {v0, p0, p1}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter$1;-><init>(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItem;)V

    return-object v0
.end method

.method private getLoaderCallbacks(Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;)Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderCallbacks;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;",
            ")",
            "Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderCallbacks<",
            "Lcom/sonymobile/album/cinema/ui/common/Thumbnail;",
            ">;"
        }
    .end annotation

    .line 296
    new-instance v0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter$2;

    invoke-direct {v0, p0, p1}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter$2;-><init>(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;)V

    return-object v0
.end method

.method private getThumbnailCacheKey(Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;)Ljava/lang/String;
    .locals 2

    .line 312
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p1, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;->screenGrabVolumeName:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "_"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget-object v1, p1, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;->latestScreenGrabDisplayName:Ljava/lang/String;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget p1, p1, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;->latestScreenGrabOrientation:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private onBindViewHolder(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter$CinemaItemViewHolder;I)V
    .locals 6

    .line 158
    invoke-virtual {p0, p2}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItem;

    .line 161
    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;->mItemChoiceHelper:Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-eqz v1, :cond_2

    .line 162
    invoke-virtual {v1, p2}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->getCheckedItemOrder(I)I

    move-result p2

    const/4 v1, -0x1

    const/4 v4, 0x1

    if-eq p2, v1, :cond_0

    move v1, v4

    goto :goto_0

    :cond_0
    move v1, v3

    .line 164
    :goto_0
    iget-object v5, p1, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter$CinemaItemViewHolder;->frame:Lcom/sonymobile/album/cinema/common/widget/CheckableConstraintLayout;

    invoke-virtual {v5, v1}, Lcom/sonymobile/album/cinema/common/widget/CheckableConstraintLayout;->setChecked(Z)V

    .line 165
    iget-object v5, p1, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter$CinemaItemViewHolder;->selection_order:Landroid/widget/TextView;

    if-eqz v1, :cond_1

    add-int/2addr p2, v4

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    goto :goto_1

    :cond_1
    move-object p2, v2

    :goto_1
    invoke-virtual {v5, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 168
    :cond_2
    iget-object p2, p1, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter$CinemaItemViewHolder;->flag:Landroid/widget/ImageView;

    iget-boolean v1, v0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItem;->flagged:Z

    if-eqz v1, :cond_3

    goto :goto_2

    :cond_3
    const/4 v3, 0x4

    :goto_2
    invoke-virtual {p2, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 171
    iget-object p2, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;->mCacheManager:Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;

    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItem;->getContentKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;->get(Ljava/lang/String;)Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$Cacheable;

    move-result-object p2

    check-cast p2, Lcom/sonymobile/album/cinema/ui/common/Thumbnail;

    .line 172
    iget-object v1, p1, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter$CinemaItemViewHolder;->thumbnail:Landroid/widget/ImageView;

    invoke-virtual {v1, p2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 173
    invoke-static {p1, v2}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter$CinemaItemViewHolder;->-$$Nest$fputloader(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter$CinemaItemViewHolder;Lcom/sonymobile/album/cinema/common/app/LazyLoader;)V

    if-nez p2, :cond_4

    .line 175
    invoke-direct {p0, v0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;->getLoader(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItem;)Lcom/sonymobile/album/cinema/ui/common/VideoThumbnailLoader;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter$CinemaItemViewHolder;->-$$Nest$fputloader(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter$CinemaItemViewHolder;Lcom/sonymobile/album/cinema/common/app/LazyLoader;)V

    .line 176
    iget-object p2, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;->mLoaderManager:Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;

    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItem;->getContentKey()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter$CinemaItemViewHolder;->-$$Nest$fgetloader(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter$CinemaItemViewHolder;)Lcom/sonymobile/album/cinema/common/app/LazyLoader;

    move-result-object v2

    invoke-direct {p0, v0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;->getLoaderCallbacks(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItem;)Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderCallbacks;

    move-result-object v3

    invoke-virtual {p2, v1, v2, v3}, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;->submit(Ljava/lang/String;Lcom/sonymobile/album/cinema/common/app/LazyLoader;Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderCallbacks;)V

    goto :goto_4

    .line 178
    :cond_4
    iget-object v1, p1, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter$CinemaItemViewHolder;->thumbnail:Landroid/widget/ImageView;

    .line 179
    iget-boolean p2, p2, Lcom/sonymobile/album/cinema/ui/common/Thumbnail;->corrupted:Z

    if-eqz p2, :cond_5

    sget-object p2, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;

    goto :goto_3

    :cond_5
    sget-object p2, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    .line 178
    :goto_3
    invoke-virtual {v1, p2}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 183
    :goto_4
    iget-object p1, p1, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter$CinemaItemViewHolder;->thumbnail:Landroid/widget/ImageView;

    .line 184
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;->getContext()Landroid/content/Context;

    move-result-object p2

    sget v1, Lcom/sonymobile/album/cinema/R$string;->cine_arch_accessibility_video_content_txt:I

    .line 185
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Landroid/text/format/DateFormat;->getLongDateFormat(Landroid/content/Context;)Ljava/text/DateFormat;

    move-result-object v2

    iget-wide v3, v0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItem;->dateTaken:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/text/DateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 186
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Landroid/text/format/DateFormat;->getTimeFormat(Landroid/content/Context;)Ljava/text/DateFormat;

    move-result-object p0

    iget-wide v3, v0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItem;->dateTaken:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/text/DateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    filled-new-array {v2, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 184
    invoke-virtual {p2, v1, p0}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 183
    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private onBindViewHolder(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter$ScreenGrabItemViewHolder;I)V
    .locals 4

    .line 130
    iget-object v0, p1, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter$ScreenGrabItemViewHolder;->itemView:Landroid/view/View;

    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;->mItemChoiceHelper:Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    if-eqz v1, :cond_1

    .line 131
    invoke-virtual {v1}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->getChoiceMode()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v1, 0x1

    .line 130
    :goto_1
    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 133
    invoke-virtual {p0, p2}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;

    .line 136
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;->mCacheManager:Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;

    invoke-direct {p0, p2}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;->getThumbnailCacheKey(Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;->get(Ljava/lang/String;)Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$Cacheable;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/album/cinema/ui/common/Thumbnail;

    .line 137
    iget-object v1, p1, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter$ScreenGrabItemViewHolder;->thumbnail:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    const/4 v1, 0x0

    .line 138
    iput-object v1, p1, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter$ScreenGrabItemViewHolder;->loader:Lcom/sonymobile/album/cinema/common/app/LazyLoader;

    if-nez v0, :cond_2

    .line 140
    invoke-direct {p0, p2}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;->getLoader(Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;)Lcom/sonymobile/album/cinema/ui/common/ImageThumbnailLoader;

    move-result-object v0

    iput-object v0, p1, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter$ScreenGrabItemViewHolder;->loader:Lcom/sonymobile/album/cinema/common/app/LazyLoader;

    .line 141
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;->mLoaderManager:Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;

    iget-object v1, p2, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;->latestScreenGrabDisplayName:Ljava/lang/String;

    iget-object v2, p1, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter$ScreenGrabItemViewHolder;->loader:Lcom/sonymobile/album/cinema/common/app/LazyLoader;

    .line 142
    invoke-direct {p0, p2}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;->getLoaderCallbacks(Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;)Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderCallbacks;

    move-result-object v3

    .line 141
    invoke-virtual {v0, v1, v2, v3}, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;->submit(Ljava/lang/String;Lcom/sonymobile/album/cinema/common/app/LazyLoader;Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderCallbacks;)V

    goto :goto_3

    .line 144
    :cond_2
    iget-object v1, p1, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter$ScreenGrabItemViewHolder;->thumbnail:Landroid/widget/ImageView;

    .line 145
    iget-boolean v0, v0, Lcom/sonymobile/album/cinema/ui/common/Thumbnail;->corrupted:Z

    if-eqz v0, :cond_3

    sget-object v0, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;

    goto :goto_2

    :cond_3
    sget-object v0, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    .line 144
    :goto_2
    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 148
    :goto_3
    iget-object p1, p1, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter$ScreenGrabItemViewHolder;->number_of_items:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget v0, Lcom/sonymobile/album/cinema/R$plurals;->cine_arch_panel_number_grab_txt:I

    iget v1, p2, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;->numberOfScreenGrabs:I

    iget p2, p2, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;->numberOfScreenGrabs:I

    .line 150
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    .line 149
    invoke-virtual {p0, v0, v1, p2}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 148
    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method public areContentsTheSame(Lcom/sonymobile/album/cinema/ui/common/ComparableItem;Lcom/sonymobile/album/cinema/ui/common/ComparableItem;)Z
    .locals 0

    .line 228
    invoke-interface {p1, p2}, Lcom/sonymobile/album/cinema/ui/common/ComparableItem;->isSameContentOf(Lcom/sonymobile/album/cinema/ui/common/ComparableItem;)Z

    move-result p0

    return p0
.end method

.method public bridge synthetic areContentsTheSame(Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 0

    .line 37
    check-cast p1, Lcom/sonymobile/album/cinema/ui/common/ComparableItem;

    check-cast p2, Lcom/sonymobile/album/cinema/ui/common/ComparableItem;

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;->areContentsTheSame(Lcom/sonymobile/album/cinema/ui/common/ComparableItem;Lcom/sonymobile/album/cinema/ui/common/ComparableItem;)Z

    move-result p0

    return p0
.end method

.method public areItemsTheSame(Lcom/sonymobile/album/cinema/ui/common/ComparableItem;Lcom/sonymobile/album/cinema/ui/common/ComparableItem;)Z
    .locals 0

    .line 233
    invoke-interface {p1, p2}, Lcom/sonymobile/album/cinema/ui/common/ComparableItem;->isSameItemOf(Lcom/sonymobile/album/cinema/ui/common/ComparableItem;)Z

    move-result p0

    return p0
.end method

.method public bridge synthetic areItemsTheSame(Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 0

    .line 37
    check-cast p1, Lcom/sonymobile/album/cinema/ui/common/ComparableItem;

    check-cast p2, Lcom/sonymobile/album/cinema/ui/common/ComparableItem;

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;->areItemsTheSame(Lcom/sonymobile/album/cinema/ui/common/ComparableItem;Lcom/sonymobile/album/cinema/ui/common/ComparableItem;)Z

    move-result p0

    return p0
.end method

.method public compare(Lcom/sonymobile/album/cinema/ui/common/ComparableItem;Lcom/sonymobile/album/cinema/ui/common/ComparableItem;)I
    .locals 0

    .line 214
    invoke-interface {p1, p2}, Lcom/sonymobile/album/cinema/ui/common/ComparableItem;->isSameTypeOf(Lcom/sonymobile/album/cinema/ui/common/ComparableItem;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 215
    invoke-interface {p1, p2}, Lcom/sonymobile/album/cinema/ui/common/ComparableItem;->compareTo(Ljava/lang/Object;)I

    move-result p0

    return p0

    .line 216
    :cond_0
    instance-of p0, p1, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;

    if-eqz p0, :cond_1

    const/4 p0, -0x1

    return p0

    .line 218
    :cond_1
    instance-of p0, p1, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItem;

    if-eqz p0, :cond_2

    const/4 p0, 0x1

    return p0

    .line 221
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 37
    check-cast p1, Lcom/sonymobile/album/cinema/ui/common/ComparableItem;

    check-cast p2, Lcom/sonymobile/album/cinema/ui/common/ComparableItem;

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;->compare(Lcom/sonymobile/album/cinema/ui/common/ComparableItem;Lcom/sonymobile/album/cinema/ui/common/ComparableItem;)I

    move-result p0

    return p0
.end method

.method public getItemViewType(I)I
    .locals 0

    .line 88
    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;->get(I)Ljava/lang/Object;

    move-result-object p0

    .line 89
    instance-of p1, p0, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;

    if-eqz p1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 91
    :cond_0
    instance-of p0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItem;

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    return p0

    .line 94
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0
.end method

.method public onAttachedToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 0

    .line 72
    invoke-super {p0, p1}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->onAttachedToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V

    .line 73
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;->mItemChoiceHelper:Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    if-eqz p1, :cond_0

    .line 74
    invoke-virtual {p1, p0}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->attachToAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    :cond_0
    return-void
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 37
    check-cast p1, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter$BaseItemViewHolder;

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;->onBindViewHolder(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter$BaseItemViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter$BaseItemViewHolder;I)V
    .locals 2

    .line 116
    invoke-virtual {p1}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter$BaseItemViewHolder;->getItemViewType()I

    move-result v0

    if-eqz v0, :cond_1

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 121
    check-cast p1, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter$CinemaItemViewHolder;

    invoke-direct {p0, p1, p2}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;->onBindViewHolder(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter$CinemaItemViewHolder;I)V

    goto :goto_0

    .line 124
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0

    .line 118
    :cond_1
    check-cast p1, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter$ScreenGrabItemViewHolder;

    invoke-direct {p0, p1, p2}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;->onBindViewHolder(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter$ScreenGrabItemViewHolder;I)V

    :goto_0
    return-void
.end method

.method public onChange(II)V
    .locals 0

    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 37
    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter$BaseItemViewHolder;

    move-result-object p0

    return-object p0
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter$BaseItemViewHolder;
    .locals 1

    if-eqz p2, :cond_1

    const/4 v0, 0x1

    if-ne p2, v0, :cond_0

    .line 107
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter$CinemaItemViewHolder;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter$CinemaItemViewHolder;

    move-result-object p0

    return-object p0

    .line 109
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0

    .line 104
    :cond_1
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter$ScreenGrabItemViewHolder;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter$ScreenGrabItemViewHolder;

    move-result-object p0

    return-object p0
.end method

.method public onDetachedFromRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;->mItemChoiceHelper:Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    if-eqz v0, :cond_0

    .line 81
    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->detachFromAdapter()V

    .line 83
    :cond_0
    invoke-super {p0, p1}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->onDetachedFromRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V

    return-void
.end method

.method public onInsert(II)V
    .locals 0

    return-void
.end method

.method public onMove(II)V
    .locals 0

    return-void
.end method

.method public onRemove(II)V
    .locals 0

    return-void
.end method

.method public bridge synthetic onViewRecycled(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
    .locals 0

    .line 37
    check-cast p1, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter$BaseItemViewHolder;

    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;->onViewRecycled(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter$BaseItemViewHolder;)V

    return-void
.end method

.method public onViewRecycled(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter$BaseItemViewHolder;)V
    .locals 1

    .line 191
    invoke-super {p0, p1}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->onViewRecycled(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V

    .line 193
    iget-object p0, p1, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter$BaseItemViewHolder;->loader:Lcom/sonymobile/album/cinema/common/app/LazyLoader;

    if-eqz p0, :cond_0

    .line 194
    iget-object p0, p1, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter$BaseItemViewHolder;->loader:Lcom/sonymobile/album/cinema/common/app/LazyLoader;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/common/app/LazyLoader;->cancelLoading(Z)Z

    const/4 p0, 0x0

    .line 195
    iput-object p0, p1, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter$BaseItemViewHolder;->loader:Lcom/sonymobile/album/cinema/common/app/LazyLoader;

    :cond_0
    return-void
.end method

.method public setItemChoiceHelper(Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;)V
    .locals 0

    .line 67
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;->mItemChoiceHelper:Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    return-void
.end method

.method public setScreenGrabItem(Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;)V
    .locals 1

    .line 257
    const-string v0, "screen_grab"

    if-nez p1, :cond_0

    .line 258
    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 263
    :cond_0
    invoke-virtual {p0, v0, p1}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 264
    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;->indexOfValue(Ljava/lang/Object;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;->notifyItemChanged(I)V

    return-void
.end method

.method public syncTo(Ljava/util/Map;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "+",
            "Ljava/lang/String;",
            "+",
            "Lcom/sonymobile/album/cinema/ui/common/ComparableItem;",
            ">;)V"
        }
    .end annotation

    .line 201
    const-string v0, "screen_grab"

    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;

    if-eqz v1, :cond_0

    .line 204
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2, p1}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    .line 205
    invoke-interface {v2, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 206
    invoke-super {p0, v2}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->syncTo(Ljava/util/Map;)V

    goto :goto_0

    .line 208
    :cond_0
    invoke-super {p0, p1}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->syncTo(Ljava/util/Map;)V

    :goto_0
    return-void
.end method
