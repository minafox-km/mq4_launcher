.class Lcom/gen5w/launcher/MainActivity$7;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;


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

    .line 397
    iput-object p1, p0, Lcom/gen5w/launcher/MainActivity$7;->this$0:Lcom/gen5w/launcher/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreDraw()Z
    .registers 3

    .line 400
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity$7;->this$0:Lcom/gen5w/launcher/MainActivity;

    # getter for: Lcom/gen5w/launcher/MainActivity;->packLayer:Landroid/widget/FrameLayout;
    invoke-static {v0}, Lcom/gen5w/launcher/MainActivity;->access$1500(Lcom/gen5w/launcher/MainActivity;)Landroid/widget/FrameLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 401
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity$7;->this$0:Lcom/gen5w/launcher/MainActivity;

    # getter for: Lcom/gen5w/launcher/MainActivity;->rootFrame:Landroid/widget/FrameLayout;
    invoke-static {v0}, Lcom/gen5w/launcher/MainActivity;->access$1600(Lcom/gen5w/launcher/MainActivity;)Landroid/widget/FrameLayout;

    move-result-object v0

    iget-object v1, p0, Lcom/gen5w/launcher/MainActivity$7;->this$0:Lcom/gen5w/launcher/MainActivity;

    # getter for: Lcom/gen5w/launcher/MainActivity;->packLayer:Landroid/widget/FrameLayout;
    invoke-static {v1}, Lcom/gen5w/launcher/MainActivity;->access$1500(Lcom/gen5w/launcher/MainActivity;)Landroid/widget/FrameLayout;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/TransformTransition;->playIfPending(Landroid/view/ViewGroup;Landroid/view/View;)V

    const/4 v0, 0x1

    return v0
.end method
