.class Lcom/gen5w/launcher/render/LayoutEngine$1;
.super Ljava/lang/Object;
.source "LayoutEngine.java"

# interfaces
.implements Lcom/gen5w/launcher/render/HorizontalPagerView$OnPageChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/LayoutEngine;->buildPagerPanel(Lcom/gen5w/launcher/model/PanelSpec;Z)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/render/LayoutEngine;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/render/LayoutEngine;)V
    .registers 2

    .line 1259
    iput-object p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$1;->this$0:Lcom/gen5w/launcher/render/LayoutEngine;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageSelected(I)V
    .registers 2

    .line 1262
    iget-object p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$1;->this$0:Lcom/gen5w/launcher/render/LayoutEngine;

    # getter for: Lcom/gen5w/launcher/render/LayoutEngine;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;
    invoke-static {p1}, Lcom/gen5w/launcher/render/LayoutEngine;->access$100(Lcom/gen5w/launcher/render/LayoutEngine;)Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    move-result-object p1

    invoke-virtual {p1}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->syncScopedAnimations()V

    return-void
.end method
