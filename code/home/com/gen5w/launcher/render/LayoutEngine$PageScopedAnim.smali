.class public final Lcom/gen5w/launcher/render/LayoutEngine$PageScopedAnim;
.super Ljava/lang/Object;
.source "LayoutEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/render/LayoutEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "PageScopedAnim"
.end annotation


# instance fields
.field final cardFrame:Lcom/gen5w/launcher/render/InteractiveCardFrame;

.field final idleHandle:Lcom/gen5w/launcher/render/WidgetAnimator$IdleHandle;

.field final mediaLayer:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

.field final pageIndex:I


# direct methods
.method constructor <init>(ILcom/gen5w/launcher/render/WidgetAnimator$IdleHandle;Lcom/gen5w/launcher/render/InteractiveCardFrame;Lcom/gen5w/launcher/render/AnimatedMediaLayer;)V
    .registers 5

    .line 196
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 197
    iput p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$PageScopedAnim;->pageIndex:I

    .line 198
    iput-object p2, p0, Lcom/gen5w/launcher/render/LayoutEngine$PageScopedAnim;->idleHandle:Lcom/gen5w/launcher/render/WidgetAnimator$IdleHandle;

    .line 199
    iput-object p3, p0, Lcom/gen5w/launcher/render/LayoutEngine$PageScopedAnim;->cardFrame:Lcom/gen5w/launcher/render/InteractiveCardFrame;

    .line 200
    iput-object p4, p0, Lcom/gen5w/launcher/render/LayoutEngine$PageScopedAnim;->mediaLayer:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    return-void
.end method


# virtual methods
.method applyPaused(Z)V
    .registers 3

    .line 204
    iget-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$PageScopedAnim;->idleHandle:Lcom/gen5w/launcher/render/WidgetAnimator$IdleHandle;

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$PageScopedAnim;->idleHandle:Lcom/gen5w/launcher/render/WidgetAnimator$IdleHandle;

    invoke-virtual {v0, p1}, Lcom/gen5w/launcher/render/WidgetAnimator$IdleHandle;->setPaused(Z)V

    .line 205
    :cond_9
    iget-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$PageScopedAnim;->cardFrame:Lcom/gen5w/launcher/render/InteractiveCardFrame;

    if-eqz v0, :cond_12

    iget-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$PageScopedAnim;->cardFrame:Lcom/gen5w/launcher/render/InteractiveCardFrame;

    invoke-virtual {v0, p1}, Lcom/gen5w/launcher/render/InteractiveCardFrame;->setExternalPaused(Z)V

    .line 206
    :cond_12
    iget-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$PageScopedAnim;->mediaLayer:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    if-eqz v0, :cond_1b

    iget-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$PageScopedAnim;->mediaLayer:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    invoke-virtual {v0, p1}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->setExternalPaused(Z)V

    :cond_1b
    return-void
.end method

.method release()V
    .registers 3

    .line 210
    iget-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$PageScopedAnim;->idleHandle:Lcom/gen5w/launcher/render/WidgetAnimator$IdleHandle;

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$PageScopedAnim;->idleHandle:Lcom/gen5w/launcher/render/WidgetAnimator$IdleHandle;

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/WidgetAnimator$IdleHandle;->release()V

    .line 211
    :cond_9
    iget-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$PageScopedAnim;->cardFrame:Lcom/gen5w/launcher/render/InteractiveCardFrame;

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$PageScopedAnim;->cardFrame:Lcom/gen5w/launcher/render/InteractiveCardFrame;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/gen5w/launcher/render/InteractiveCardFrame;->setExternalPaused(Z)V

    .line 212
    :cond_13
    iget-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$PageScopedAnim;->mediaLayer:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    if-eqz v0, :cond_1c

    iget-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$PageScopedAnim;->mediaLayer:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->clear()V

    :cond_1c
    return-void
.end method
