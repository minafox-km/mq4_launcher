.class Lcom/gen5w/launcher/MainActivity$6;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/gen5w/launcher/render/LayoutEngine$ActionHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/MainActivity;->rebuildPackView(II)V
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

    .line 386
    iput-object p1, p0, Lcom/gen5w/launcher/MainActivity$6;->this$0:Lcom/gen5w/launcher/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAction(Landroid/view/View;Lcom/gen5w/launcher/model/LayoutNode;Lcom/gen5w/launcher/model/ActionSpec;)V
    .registers 4

    .line 389
    iget-object p2, p0, Lcom/gen5w/launcher/MainActivity$6;->this$0:Lcom/gen5w/launcher/MainActivity;

    # invokes: Lcom/gen5w/launcher/MainActivity;->handleWidgetAction(Landroid/view/View;Lcom/gen5w/launcher/model/ActionSpec;)V
    invoke-static {p2, p1, p3}, Lcom/gen5w/launcher/MainActivity;->access$1400(Lcom/gen5w/launcher/MainActivity;Landroid/view/View;Lcom/gen5w/launcher/model/ActionSpec;)V

    return-void
.end method
