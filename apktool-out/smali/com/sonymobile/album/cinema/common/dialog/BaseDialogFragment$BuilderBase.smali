.class public abstract Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment$BuilderBase;
.super Ljava/lang/Object;
.source "BaseDialogFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x40c
    name = "BuilderBase"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<B:",
        "Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment$BuilderBase;",
        "D:",
        "Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field protected mArgs:Landroid/os/Bundle;

.field private final mClass:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "+TD;>;"
        }
    .end annotation
.end field

.field protected mContext:Landroid/content/Context;


# direct methods
.method protected constructor <init>(Landroid/content/Context;Ljava/lang/Class;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/Class<",
            "+TD;>;)V"
        }
    .end annotation

    .line 121
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 122
    iput-object p1, p0, Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment$BuilderBase;->mContext:Landroid/content/Context;

    .line 123
    iput-object p2, p0, Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment$BuilderBase;->mClass:Ljava/lang/Class;

    .line 124
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    iput-object p1, p0, Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment$BuilderBase;->mArgs:Landroid/os/Bundle;

    return-void
.end method


# virtual methods
.method public final build()Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TD;"
        }
    .end annotation

    .line 128
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment$BuilderBase;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment$BuilderBase;->mClass:Ljava/lang/Class;

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment$BuilderBase;->mArgs:Landroid/os/Bundle;

    invoke-static {v0, v1, p0}, Landroidx/fragment/app/Fragment;->instantiate(Landroid/content/Context;Ljava/lang/String;Landroid/os/Bundle;)Landroidx/fragment/app/Fragment;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;

    return-object p0
.end method
