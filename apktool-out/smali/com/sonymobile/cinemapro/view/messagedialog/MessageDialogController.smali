.class public Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;
.super Ljava/lang/Object;
.source "MessageDialogController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$MessageDialogOnClickListener;,
        Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$MessageDialogOnCancelListener;,
        Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$MessageDialogOnDismissListener;,
        Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$MessageDialogOnOpenListener;,
        Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$PriorityComparator;,
        Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$OnClickPositiveListener;,
        Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$OnClickNegativeListener;,
        Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$OnCancelListener;,
        Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$OnDismissListener;
    }
.end annotation


# instance fields
.field private final mContext:Landroid/content/Context;

.field private mCurrentDialogId:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

.field private final mDialogList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/app/AlertDialog;",
            ">;"
        }
    .end annotation
.end field

.field private final mMessageList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;",
            ">;"
        }
    .end annotation
.end field

.field private final mOnCancelListener:Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$MessageDialogOnCancelListener;

.field private final mOnClickNegativeListener:Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$MessageDialogOnClickListener;

.field private final mOnClickPositiveListener:Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$MessageDialogOnClickListener;

.field private final mOnDismissListener:Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$MessageDialogOnDismissListener;

.field private final mOnOpenListener:Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$MessageDialogOnOpenListener;


# direct methods
.method static bridge synthetic -$$Nest$fgetmCurrentDialogId(Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;)Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;->mCurrentDialogId:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDialogList(Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;->mDialogList:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmOnCancelListener(Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;)Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$MessageDialogOnCancelListener;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;->mOnCancelListener:Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$MessageDialogOnCancelListener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmOnClickNegativeListener(Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;)Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$MessageDialogOnClickListener;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;->mOnClickNegativeListener:Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$MessageDialogOnClickListener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmOnClickPositiveListener(Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;)Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$MessageDialogOnClickListener;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;->mOnClickPositiveListener:Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$MessageDialogOnClickListener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmOnDismissListener(Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;)Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$MessageDialogOnDismissListener;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;->mOnDismissListener:Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$MessageDialogOnDismissListener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmCurrentDialogId(Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;)V
    .locals 0

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;->mCurrentDialogId:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    return-void
.end method

.method static bridge synthetic -$$Nest$mshow(Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;->show()V

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$MessageDialogOnClickListener;Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$MessageDialogOnClickListener;Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$MessageDialogOnCancelListener;Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$MessageDialogOnDismissListener;Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$MessageDialogOnOpenListener;)V
    .locals 1

    .line 97
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;->mMessageList:Ljava/util/List;

    .line 36
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;->mDialogList:Ljava/util/List;

    .line 99
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;->mContext:Landroid/content/Context;

    .line 100
    iput-object p2, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;->mOnClickPositiveListener:Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$MessageDialogOnClickListener;

    .line 101
    iput-object p3, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;->mOnClickNegativeListener:Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$MessageDialogOnClickListener;

    .line 102
    iput-object p4, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;->mOnCancelListener:Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$MessageDialogOnCancelListener;

    .line 103
    iput-object p5, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;->mOnDismissListener:Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$MessageDialogOnDismissListener;

    .line 104
    iput-object p6, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;->mOnOpenListener:Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$MessageDialogOnOpenListener;

    return-void
.end method

.method private show()V
    .locals 11

    .line 148
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;->mMessageList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 152
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;->mCurrentDialogId:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 154
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;->mMessageList:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;->mDialogId:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->messagePriority:Lcom/sonymobile/cinemapro/view/messagedialog/MessagePriority;

    iget v0, v0, Lcom/sonymobile/cinemapro/view/messagedialog/MessagePriority;->priority:I

    sget-object v2, Lcom/sonymobile/cinemapro/view/messagedialog/MessagePriority;->IMMEDIATELY:Lcom/sonymobile/cinemapro/view/messagedialog/MessagePriority;

    iget v2, v2, Lcom/sonymobile/cinemapro/view/messagedialog/MessagePriority;->priority:I

    if-eq v0, v2, :cond_1

    .line 156
    const-string p0, "show() Message is shown"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    return-void

    .line 160
    :cond_1
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;->mDialogList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .line 161
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;->mDialogList:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/AlertDialog;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 162
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;->mDialogList:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/AlertDialog;

    invoke-virtual {v2}, Landroid/app/AlertDialog;->dismiss()V

    .line 163
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;->mDialogList:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 166
    :cond_2
    new-instance v3, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogBuilder;

    invoke-direct {v3}, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogBuilder;-><init>()V

    .line 167
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;->mDialogList:Ljava/util/List;

    iget-object v4, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;->mMessageList:Ljava/util/List;

    .line 169
    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;

    new-instance v6, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$OnClickPositiveListener;

    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;->mMessageList:Ljava/util/List;

    .line 170
    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;

    invoke-direct {v6, p0, v2}, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$OnClickPositiveListener;-><init>(Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;)V

    new-instance v7, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$OnClickNegativeListener;

    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;->mMessageList:Ljava/util/List;

    .line 171
    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;

    invoke-direct {v7, p0, v2}, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$OnClickNegativeListener;-><init>(Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;)V

    new-instance v8, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$OnCancelListener;

    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;->mMessageList:Ljava/util/List;

    .line 172
    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;

    invoke-direct {v8, p0, v2}, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$OnCancelListener;-><init>(Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;)V

    new-instance v9, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$OnDismissListener;

    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;->mMessageList:Ljava/util/List;

    .line 173
    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;

    invoke-direct {v9, p0, v2}, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$OnDismissListener;-><init>(Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;)V

    new-instance v10, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$1;

    invoke-direct {v10, p0}, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$1;-><init>(Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;)V

    .line 167
    invoke-virtual/range {v3 .. v10}, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogBuilder;->create(Landroid/content/Context;Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnCancelListener;Landroid/content/DialogInterface$OnDismissListener;Landroid/widget/CompoundButton$OnCheckedChangeListener;)Landroid/app/AlertDialog;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 182
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;->mOnOpenListener:Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$MessageDialogOnOpenListener;

    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;->mMessageList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;

    invoke-interface {v0, v2}, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$MessageDialogOnOpenListener;->onOpen(Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;)V

    .line 185
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;->mDialogList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 186
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;->mMessageList:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;->mDialogId:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;->mCurrentDialogId:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    .line 187
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;->mMessageList:Ljava/util/List;

    invoke-interface {p0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public dismiss(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;)V
    .locals 3

    .line 194
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;->mCurrentDialogId:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    if-ne v0, p1, :cond_0

    .line 195
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;->mDialogList:Ljava/util/List;

    const/4 p1, 0x0

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/AlertDialog;

    invoke-virtual {p0}, Landroid/app/AlertDialog;->dismiss()V

    goto :goto_1

    .line 197
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;->mMessageList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;

    .line 198
    iget-object v2, v1, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;->mDialogId:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    if-ne v2, p1, :cond_1

    .line 199
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;->mMessageList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    :goto_1
    return-void
.end method

.method public isOpened()Z
    .locals 0

    .line 211
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;->mCurrentDialogId:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public request(Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;)Z
    .locals 4

    .line 117
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "request() E DLG_ID = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p1, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;->mDialogId:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 119
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;->mCurrentDialogId:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->messagePriority:Lcom/sonymobile/cinemapro/view/messagedialog/MessagePriority;

    iget v0, v0, Lcom/sonymobile/cinemapro/view/messagedialog/MessagePriority;->priority:I

    sget-object v1, Lcom/sonymobile/cinemapro/view/messagedialog/MessagePriority;->IMMEDIATELY:Lcom/sonymobile/cinemapro/view/messagedialog/MessagePriority;

    iget v1, v1, Lcom/sonymobile/cinemapro/view/messagedialog/MessagePriority;->priority:I

    if-ne v0, v1, :cond_0

    .line 121
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "request() immediately priority dialog showing: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;->mCurrentDialogId:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0

    .line 124
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;->mCurrentDialogId:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    iget-object v1, p1, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;->mDialogId:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    const/4 v2, 0x1

    if-ne v0, v1, :cond_1

    .line 125
    const-string p0, "request() current showing"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    return v2

    .line 128
    :cond_1
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;->mMessageList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;

    .line 129
    iget-object v1, v1, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;->mDialogId:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    iget-object v3, p1, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;->mDialogId:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    if-ne v1, v3, :cond_2

    .line 130
    const-string p0, "request() already requested."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    return v2

    .line 135
    :cond_3
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;->mMessageList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 137
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;->mMessageList:Ljava/util/List;

    new-instance v0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$PriorityComparator;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$PriorityComparator;-><init>(Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$PriorityComparator-IA;)V

    invoke-static {p1, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 138
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;->show()V

    return v2
.end method
