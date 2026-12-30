.class public final Lcom/gen5w/launcher/render/LayoutEngine$SwitcherBinding;
.super Ljava/lang/Object;
.source "LayoutEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/render/LayoutEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "SwitcherBinding"
.end annotation


# instance fields
.field final borderPx:I

.field final card:Landroid/view/View;

.field hasAccent:Z

.field lastAccentColor:I

.field pulse:Landroid/animation/ObjectAnimator;

.field final radiusPx:F

.field final spec:Lcom/gen5w/launcher/model/WidgetSpec;

.field final sub:Landroid/widget/TextView;

.field final title:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/view/View;Lcom/gen5w/launcher/model/WidgetSpec;Landroid/widget/TextView;Landroid/widget/TextView;IF)V
    .registers 8

    .line 1010
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 1006
    iput-boolean v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$SwitcherBinding;->hasAccent:Z

    .line 1007
    iput v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$SwitcherBinding;->lastAccentColor:I

    .line 1011
    iput-object p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$SwitcherBinding;->card:Landroid/view/View;

    .line 1012
    iput-object p2, p0, Lcom/gen5w/launcher/render/LayoutEngine$SwitcherBinding;->spec:Lcom/gen5w/launcher/model/WidgetSpec;

    .line 1013
    iput-object p3, p0, Lcom/gen5w/launcher/render/LayoutEngine$SwitcherBinding;->title:Landroid/widget/TextView;

    .line 1014
    iput-object p4, p0, Lcom/gen5w/launcher/render/LayoutEngine$SwitcherBinding;->sub:Landroid/widget/TextView;

    .line 1015
    iput p5, p0, Lcom/gen5w/launcher/render/LayoutEngine$SwitcherBinding;->borderPx:I

    .line 1016
    iput p6, p0, Lcom/gen5w/launcher/render/LayoutEngine$SwitcherBinding;->radiusPx:F

    return-void
.end method


# virtual methods
.method startPulse()V
    .registers 2

    .line 1020
    iget-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$SwitcherBinding;->pulse:Landroid/animation/ObjectAnimator;

    if-nez v0, :cond_11

    .line 1021
    iget-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$SwitcherBinding;->card:Landroid/view/View;

    invoke-static {v0}, Lcom/gen5w/launcher/render/WidgetAnimator;->createPulseAnimator(Landroid/view/View;)Landroid/animation/ObjectAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$SwitcherBinding;->pulse:Landroid/animation/ObjectAnimator;

    .line 1022
    iget-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$SwitcherBinding;->pulse:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    :cond_11
    return-void
.end method

.method stopPulse()V
    .registers 3

    .line 1027
    iget-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$SwitcherBinding;->pulse:Landroid/animation/ObjectAnimator;

    if-eqz v0, :cond_13

    .line 1028
    iget-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$SwitcherBinding;->pulse:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->cancel()V

    const/4 v0, 0x0

    .line 1029
    iput-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$SwitcherBinding;->pulse:Landroid/animation/ObjectAnimator;

    .line 1030
    iget-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$SwitcherBinding;->card:Landroid/view/View;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    :cond_13
    return-void
.end method
