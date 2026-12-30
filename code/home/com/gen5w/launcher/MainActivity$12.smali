.class Lcom/gen5w/launcher/MainActivity$12;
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


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/MainActivity;)V
    .registers 2

    .line 655
    iput-object p1, p0, Lcom/gen5w/launcher/MainActivity$12;->this$0:Lcom/gen5w/launcher/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 658
    iget-object p1, p0, Lcom/gen5w/launcher/MainActivity$12;->this$0:Lcom/gen5w/launcher/MainActivity;

    # getter for: Lcom/gen5w/launcher/MainActivity;->currentPack:Lcom/gen5w/launcher/model/ThemePack;
    invoke-static {p1}, Lcom/gen5w/launcher/MainActivity;->access$1900(Lcom/gen5w/launcher/MainActivity;)Lcom/gen5w/launcher/model/ThemePack;

    move-result-object p1

    invoke-static {p1}, Lcom/gen5w/launcher/model/ShortcutSlots;->reset(Lcom/gen5w/launcher/model/ThemePack;)V

    .line 659
    iget-object p1, p0, Lcom/gen5w/launcher/MainActivity$12;->this$0:Lcom/gen5w/launcher/MainActivity;

    const/4 v0, 0x1

    # invokes: Lcom/gen5w/launcher/MainActivity;->closeShortcutEditor(Z)V
    invoke-static {p1, v0}, Lcom/gen5w/launcher/MainActivity;->access$1800(Lcom/gen5w/launcher/MainActivity;Z)V

    return-void
.end method
