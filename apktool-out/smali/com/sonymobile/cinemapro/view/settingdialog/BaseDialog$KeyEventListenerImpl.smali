.class Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog$KeyEventListenerImpl;
.super Ljava/lang/Object;
.source "BaseDialog.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/KeyEventNotifier$KeyEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "KeyEventListenerImpl"
.end annotation


# instance fields
.field private mFragment:Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 269
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog$KeyEventListenerImpl-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog$KeyEventListenerImpl;-><init>()V

    return-void
.end method


# virtual methods
.method public onKeyEvent(Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;Landroid/view/KeyEvent;)Z
    .locals 0

    .line 278
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog$KeyEventListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->onKeyEvent(Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;Landroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method setFragment(Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;)V
    .locals 0

    .line 273
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog$KeyEventListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;

    return-void
.end method
