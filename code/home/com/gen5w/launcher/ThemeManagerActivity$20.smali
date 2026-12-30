.class Lcom/gen5w/launcher/ThemeManagerActivity$20;
.super Ljava/lang/Object;
.source "ThemeManagerActivity.java"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/ThemeManagerActivity;->buildStoreTab()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/ThemeManagerActivity;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/ThemeManagerActivity;)V
    .registers 2

    .line 813
    iput-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$20;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .registers 4

    const/4 p1, 0x3

    if-eq p2, p1, :cond_16

    if-eqz p3, :cond_14

    .line 817
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p1

    const/16 p2, 0x42

    if-ne p1, p2, :cond_14

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_14

    goto :goto_16

    :cond_14
    const/4 p1, 0x0

    return p1

    .line 818
    :cond_16
    :goto_16
    iget-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$20;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # invokes: Lcom/gen5w/launcher/ThemeManagerActivity;->triggerStoreSearch()V
    invoke-static {p1}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$2400(Lcom/gen5w/launcher/ThemeManagerActivity;)V

    const/4 p1, 0x1

    return p1
.end method
