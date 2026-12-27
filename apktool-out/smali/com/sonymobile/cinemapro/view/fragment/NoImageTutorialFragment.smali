.class public final Lcom/sonymobile/cinemapro/view/fragment/NoImageTutorialFragment;
.super Landroidx/fragment/app/Fragment;
.source "NoImageTutorialFragment.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/view/fragment/NoImageTutorialFragment$Companion;,
        Lcom/sonymobile/cinemapro/view/fragment/NoImageTutorialFragment$InfoItem;,
        Lcom/sonymobile/cinemapro/view/fragment/NoImageTutorialFragment$WhenMappings;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000B\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\u0018\u0000 \u001b2\u00020\u0001:\u0002\u001b\u001cB\u0005\u00a2\u0006\u0002\u0010\u0002J\u0010\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000cH\u0002J\u0008\u0010\r\u001a\u00020\u000eH\u0002J\u0012\u0010\u000f\u001a\u00020\u00102\u0008\u0010\u0011\u001a\u0004\u0018\u00010\u0004H\u0002J&\u0010\u0012\u001a\u0004\u0018\u00010\u000c2\u0006\u0010\u0013\u001a\u00020\u00142\u0008\u0010\u0015\u001a\u0004\u0018\u00010\u00162\u0008\u0010\u0017\u001a\u0004\u0018\u00010\u0018H\u0016J\u0010\u0010\u0019\u001a\u00020\n2\u0006\u0010\u001a\u001a\u00020\u0018H\u0016R\u001c\u0010\u0003\u001a\u0004\u0018\u00010\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\"\u0004\u0008\u0007\u0010\u0008\u00a8\u0006\u001d"
    }
    d2 = {
        "Lcom/sonymobile/cinemapro/view/fragment/NoImageTutorialFragment;",
        "Landroidx/fragment/app/Fragment;",
        "()V",
        "tutorialType",
        "Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;",
        "getTutorialType",
        "()Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;",
        "setTutorialType",
        "(Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;)V",
        "adjustLayout",
        "",
        "view",
        "Landroid/view/View;",
        "getHdrTutorialDescription",
        "",
        "getInfoItem",
        "Lcom/sonymobile/cinemapro/view/fragment/NoImageTutorialFragment$InfoItem;",
        "type",
        "onCreateView",
        "inflater",
        "Landroid/view/LayoutInflater;",
        "container",
        "Landroid/view/ViewGroup;",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "onSaveInstanceState",
        "outState",
        "Companion",
        "InfoItem",
        "SomcCinemaPro_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final Companion:Lcom/sonymobile/cinemapro/view/fragment/NoImageTutorialFragment$Companion;

.field private static final STATE_KEY_TUTORIAL_TYPE:Ljava/lang/String; = "state_key_tutorial_type"


# instance fields
.field private tutorialType:Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;


# direct methods
.method public static synthetic $r8$lambda$5PHYNDpgkIafUuuoUutX85AXdA4(Lcom/sonymobile/cinemapro/view/fragment/NoImageTutorialFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/NoImageTutorialFragment;->onCreateView$lambda$3(Lcom/sonymobile/cinemapro/view/fragment/NoImageTutorialFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$BiM2bUAQ6LbYiJQVq7XJgloJP54(Lcom/sonymobile/cinemapro/view/fragment/NoImageTutorialFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/NoImageTutorialFragment;->onCreateView$lambda$2(Lcom/sonymobile/cinemapro/view/fragment/NoImageTutorialFragment;Landroid/view/View;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/sonymobile/cinemapro/view/fragment/NoImageTutorialFragment$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/sonymobile/cinemapro/view/fragment/NoImageTutorialFragment$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/sonymobile/cinemapro/view/fragment/NoImageTutorialFragment;->Companion:Lcom/sonymobile/cinemapro/view/fragment/NoImageTutorialFragment$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    return-void
.end method

.method private final adjustLayout(Landroid/view/View;)V
    .locals 6

    const p0, 0x7f0900c7

    .line 77
    invoke-virtual {p1, p0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/TextView;

    .line 78
    invoke-virtual {p0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/LayoutDependencyResolver;->getViewFinderSize(Landroid/content/Context;)Landroid/graphics/Rect;

    move-result-object p1

    .line 79
    invoke-virtual {p0}, Landroid/widget/TextView;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/widget/TextView;->getPaddingStart()I

    move-result v1

    sub-int/2addr v0, v1

    int-to-double v0, v0

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result p1

    int-to-double v2, p1

    const-wide v4, 0x3fe4cccccccccccdL    # 0.65

    mul-double/2addr v2, v4

    sub-double/2addr v0, v2

    double-to-int p1, v0

    .line 80
    invoke-virtual {p0}, Landroid/widget/TextView;->getPaddingStart()I

    move-result v0

    invoke-virtual {p0}, Landroid/widget/TextView;->getPaddingTop()I

    move-result v1

    invoke-virtual {p0}, Landroid/widget/TextView;->getPaddingBottom()I

    move-result v2

    invoke-virtual {p0, v0, v1, p1, v2}, Landroid/widget/TextView;->setPaddingRelative(IIII)V

    return-void
.end method

.method private final getHdrTutorialDescription()Ljava/lang/String;
    .locals 3

    const v0, 0x7f100242

    .line 71
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/fragment/NoImageTutorialFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0x7f10024c

    .line 72
    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/view/fragment/NoImageTutorialFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    const v2, 0x7f100241

    .line 73
    invoke-virtual {p0, v2}, Lcom/sonymobile/cinemapro/view/fragment/NoImageTutorialFragment;->getString(I)Ljava/lang/String;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private final getInfoItem(Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;)Lcom/sonymobile/cinemapro/view/fragment/NoImageTutorialFragment$InfoItem;
    .locals 2

    if-nez p1, :cond_0

    goto :goto_0

    .line 61
    :cond_0
    sget-object v0, Lcom/sonymobile/cinemapro/view/fragment/NoImageTutorialFragment$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    .line 62
    new-instance p1, Lcom/sonymobile/cinemapro/view/fragment/NoImageTutorialFragment$InfoItem;

    const v0, 0x7f10018a

    .line 63
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/fragment/NoImageTutorialFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "getString(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 64
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/NoImageTutorialFragment;->getHdrTutorialDescription()Ljava/lang/String;

    move-result-object p0

    .line 62
    invoke-direct {p1, v0, p0}, Lcom/sonymobile/cinemapro/view/fragment/NoImageTutorialFragment$InfoItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 66
    :cond_1
    :goto_0
    new-instance p1, Lcom/sonymobile/cinemapro/view/fragment/NoImageTutorialFragment$InfoItem;

    const-string p0, ""

    invoke-direct {p1, p0, p0}, Lcom/sonymobile/cinemapro/view/fragment/NoImageTutorialFragment$InfoItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    return-object p1
.end method

.method public static final newInstance(Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;)Landroidx/fragment/app/Fragment;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/sonymobile/cinemapro/view/fragment/NoImageTutorialFragment;->Companion:Lcom/sonymobile/cinemapro/view/fragment/NoImageTutorialFragment$Companion;

    invoke-virtual {v0, p0}, Lcom/sonymobile/cinemapro/view/fragment/NoImageTutorialFragment$Companion;->newInstance(Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;)Landroidx/fragment/app/Fragment;

    move-result-object p0

    return-object p0
.end method

.method private static final onCreateView$lambda$2(Lcom/sonymobile/cinemapro/view/fragment/NoImageTutorialFragment;Landroid/view/View;)V
    .locals 0

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 52
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/NoImageTutorialFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->onBackPressed()V

    :cond_0
    return-void
.end method

.method private static final onCreateView$lambda$3(Lcom/sonymobile/cinemapro/view/fragment/NoImageTutorialFragment;Landroid/view/View;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 55
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/NoImageTutorialFragment;->adjustLayout(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public final getTutorialType()Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/NoImageTutorialFragment;->tutorialType:Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;

    return-object p0
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 5

    const-string v0, "inflater"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, 0x7f0c00b5

    const/4 v1, 0x0

    .line 31
    invoke-virtual {p1, v0, p2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const p2, 0x7f09024b

    .line 34
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/view/ViewGroup;

    .line 35
    invoke-virtual {p2}, Landroid/view/ViewGroup;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    const-string v1, "getLayoutParams(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 36
    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 37
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/NoImageTutorialFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/sonymobile/cinemapro/view/LayoutDependencyResolver;->getNavigationBarMargin(Landroid/content/Context;)I

    move-result v1

    .line 38
    iget v2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    iget v3, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    iget v4, v0, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    invoke-virtual {v0, v2, v3, v1, v4}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 39
    check-cast v0, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {p2, v0}, Landroid/view/ViewGroup;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 41
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/NoImageTutorialFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p2

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    move-object p3, p2

    :goto_0
    if-eqz p3, :cond_1

    .line 42
    const-string p2, "state_key_tutorial_type"

    const-class v0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;

    invoke-virtual {p3, p2, v0}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;Ljava/lang/Class;)Ljava/io/Serializable;

    move-result-object p2

    check-cast p2, Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;

    iput-object p2, p0, Lcom/sonymobile/cinemapro/view/fragment/NoImageTutorialFragment;->tutorialType:Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;

    .line 45
    :cond_1
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/fragment/NoImageTutorialFragment;->tutorialType:Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;

    invoke-direct {p0, p2}, Lcom/sonymobile/cinemapro/view/fragment/NoImageTutorialFragment;->getInfoItem(Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;)Lcom/sonymobile/cinemapro/view/fragment/NoImageTutorialFragment$InfoItem;

    move-result-object p2

    const p3, 0x7f09022e

    .line 46
    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/view/fragment/NoImageTutorialFragment$InfoItem;->getTitle()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p3, 0x7f0900c7

    .line 47
    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    .line 48
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/view/fragment/NoImageTutorialFragment$InfoItem;->getDescription()Ljava/lang/String;

    move-result-object p2

    check-cast p2, Ljava/lang/CharSequence;

    invoke-virtual {p3, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 49
    new-instance p2, Landroid/text/method/ScrollingMovementMethod;

    invoke-direct {p2}, Landroid/text/method/ScrollingMovementMethod;-><init>()V

    check-cast p2, Landroid/text/method/MovementMethod;

    invoke-virtual {p3, p2}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    const p2, 0x7f09010c

    .line 51
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    new-instance p3, Lcom/sonymobile/cinemapro/view/fragment/NoImageTutorialFragment$$ExternalSyntheticLambda0;

    invoke-direct {p3, p0}, Lcom/sonymobile/cinemapro/view/fragment/NoImageTutorialFragment$$ExternalSyntheticLambda0;-><init>(Lcom/sonymobile/cinemapro/view/fragment/NoImageTutorialFragment;)V

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 55
    new-instance p2, Lcom/sonymobile/cinemapro/view/fragment/NoImageTutorialFragment$$ExternalSyntheticLambda1;

    invoke-direct {p2, p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/NoImageTutorialFragment$$ExternalSyntheticLambda1;-><init>(Lcom/sonymobile/cinemapro/view/fragment/NoImageTutorialFragment;Landroid/view/View;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-object p1
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 1

    const-string v0, "outState"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 85
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 86
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/NoImageTutorialFragment;->tutorialType:Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;

    check-cast p0, Ljava/io/Serializable;

    const-string v0, "state_key_tutorial_type"

    invoke-virtual {p1, v0, p0}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    return-void
.end method

.method public final setTutorialType(Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;)V
    .locals 0

    .line 27
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/NoImageTutorialFragment;->tutorialType:Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;

    return-void
.end method
