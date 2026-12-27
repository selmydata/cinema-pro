.class Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$PriorityComparator;
.super Ljava/lang/Object;
.source "MessageDialogController.java"

# interfaces
.implements Ljava/util/Comparator;
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "PriorityComparator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;",
        ">;",
        "Ljava/io/Serializable;"
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$PriorityComparator-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$PriorityComparator;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;)I
    .locals 0

    .line 76
    iget-object p0, p1, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;->mDialogId:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->messagePriority:Lcom/sonymobile/cinemapro/view/messagedialog/MessagePriority;

    iget p0, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessagePriority;->priority:I

    .line 77
    iget-object p1, p2, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;->mDialogId:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    iget-object p1, p1, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->messagePriority:Lcom/sonymobile/cinemapro/view/messagedialog/MessagePriority;

    iget p1, p1, Lcom/sonymobile/cinemapro/view/messagedialog/MessagePriority;->priority:I

    if-ge p0, p1, :cond_0

    const/4 p0, -0x1

    return p0

    :cond_0
    if-le p0, p1, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 72
    check-cast p1, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;

    check-cast p2, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$PriorityComparator;->compare(Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;)I

    move-result p0

    return p0
.end method
