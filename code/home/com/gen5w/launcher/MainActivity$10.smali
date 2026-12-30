.class Lcom/gen5w/launcher/MainActivity$10;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/MainActivity;->openShortcutEditor(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/MainActivity;

.field final synthetic val$other:Ljava/lang/String;

.field final synthetic val$slot:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/MainActivity;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 616
    iput-object p1, p0, Lcom/gen5w/launcher/MainActivity$10;->this$0:Lcom/gen5w/launcher/MainActivity;

    iput-object p2, p0, Lcom/gen5w/launcher/MainActivity$10;->val$slot:Ljava/lang/String;

    iput-object p3, p0, Lcom/gen5w/launcher/MainActivity$10;->val$other:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 619
    iget-object p1, p0, Lcom/gen5w/launcher/MainActivity$10;->this$0:Lcom/gen5w/launcher/MainActivity;

    # getter for: Lcom/gen5w/launcher/MainActivity;->currentPack:Lcom/gen5w/launcher/model/ThemePack;
    invoke-static {p1}, Lcom/gen5w/launcher/MainActivity;->access$1900(Lcom/gen5w/launcher/MainActivity;)Lcom/gen5w/launcher/model/ThemePack;

    move-result-object p1

    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity$10;->val$slot:Ljava/lang/String;

    iget-object v1, p0, Lcom/gen5w/launcher/MainActivity$10;->val$other:Ljava/lang/String;

    invoke-static {p1, v0, v1}, Lcom/gen5w/launcher/model/ShortcutSlots;->swap(Lcom/gen5w/launcher/model/ThemePack;Ljava/lang/String;Ljava/lang/String;)V

    .line 620
    iget-object p1, p0, Lcom/gen5w/launcher/MainActivity$10;->this$0:Lcom/gen5w/launcher/MainActivity;

    const/4 v0, 0x1

    # invokes: Lcom/gen5w/launcher/MainActivity;->closeShortcutEditor(Z)V
    invoke-static {p1, v0}, Lcom/gen5w/launcher/MainActivity;->access$1800(Lcom/gen5w/launcher/MainActivity;Z)V

    return-void
.end method
