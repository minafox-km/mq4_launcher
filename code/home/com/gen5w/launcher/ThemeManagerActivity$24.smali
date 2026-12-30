.class Lcom/gen5w/launcher/ThemeManagerActivity$24;
.super Ljava/lang/Object;
.source "ThemeManagerActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/ThemeManagerActivity;->showCategoryPickerDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

.field final synthetic val$opts:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/ThemeManagerActivity;Ljava/util/List;)V
    .registers 3

    .line 955
    iput-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$24;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    iput-object p2, p0, Lcom/gen5w/launcher/ThemeManagerActivity$24;->val$opts:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    if-ltz p2, :cond_41

    .line 958
    iget-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$24;->val$opts:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-ge p2, p1, :cond_41

    .line 959
    iget-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$24;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$24;->val$opts:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    # setter for: Lcom/gen5w/launcher/ThemeManagerActivity;->selectedCategory:Ljava/lang/String;
    invoke-static {p1, p2}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$3002(Lcom/gen5w/launcher/ThemeManagerActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 960
    iget-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$24;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->categoryPickerBtn:Landroid/widget/TextView;
    invoke-static {p1}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$3100(Lcom/gen5w/launcher/ThemeManagerActivity;)Landroid/widget/TextView;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Category: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$24;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->selectedCategory:Ljava/lang/String;
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$3000(Lcom/gen5w/launcher/ThemeManagerActivity;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u25bc"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 961
    iget-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$24;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # invokes: Lcom/gen5w/launcher/ThemeManagerActivity;->fetchStoreCatalogAsync()V
    invoke-static {p1}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$2900(Lcom/gen5w/launcher/ThemeManagerActivity;)V

    :cond_41
    return-void
.end method
