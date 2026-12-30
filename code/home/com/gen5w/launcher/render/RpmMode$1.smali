.class Lcom/gen5w/launcher/render/RpmMode$1;
.super Ljava/lang/Object;
.source "RpmMode.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/RpmMode;->hook(Lcom/gen5w/launcher/render/CircularRingGaugeView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field swiped:Z

.field final synthetic val$g:Lcom/gen5w/launcher/render/CircularRingGaugeView;

.field final synthetic val$prev:Landroid/view/View$OnTouchListener;

.field final synthetic val$slop:I

.field x0:F

.field y0:F


# direct methods
.method constructor <init>(Landroid/view/View$OnTouchListener;ILcom/gen5w/launcher/render/CircularRingGaugeView;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 75
    iput-object p1, p0, Lcom/gen5w/launcher/render/RpmMode$1;->val$prev:Landroid/view/View$OnTouchListener;

    iput p2, p0, Lcom/gen5w/launcher/render/RpmMode$1;->val$slop:I

    iput-object p3, p0, Lcom/gen5w/launcher/render/RpmMode$1;->val$g:Lcom/gen5w/launcher/render/CircularRingGaugeView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 6

    .prologue
    const/4 v2, 0x1

    .line 80
    iget-object v0, p0, Lcom/gen5w/launcher/render/RpmMode$1;->val$prev:Landroid/view/View$OnTouchListener;

    if-eqz v0, :cond_a

    .line 81
    :try_start_5
    iget-object v0, p0, Lcom/gen5w/launcher/render/RpmMode$1;->val$prev:Landroid/view/View$OnTouchListener;

    invoke-interface {v0, p1, p2}, Landroid/view/View$OnTouchListener;->onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    :try_end_a
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_a} :catch_77

    .line 83
    :cond_a
    :goto_a
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    packed-switch v0, :pswitch_data_7a

    .line 101
    :cond_11
    :goto_11
    return v2

    .line 85
    :pswitch_12
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/render/RpmMode$1;->x0:F

    .line 86
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/render/RpmMode$1;->y0:F

    .line 87
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/gen5w/launcher/render/RpmMode$1;->swiped:Z

    goto :goto_11

    .line 92
    :pswitch_22
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iget v1, p0, Lcom/gen5w/launcher/render/RpmMode$1;->x0:F

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v1, p0, Lcom/gen5w/launcher/render/RpmMode$1;->val$slop:I

    int-to-float v1, v1

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_46

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    iget v1, p0, Lcom/gen5w/launcher/render/RpmMode$1;->y0:F

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v1, p0, Lcom/gen5w/launcher/render/RpmMode$1;->val$slop:I

    int-to-float v1, v1

    cmpl-float v0, v0, v1

    if-lez v0, :cond_11

    :cond_46
    iput-boolean v2, p0, Lcom/gen5w/launcher/render/RpmMode$1;->swiped:Z

    goto :goto_11

    .line 96
    :pswitch_49
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/RpmMode$1;->swiped:Z

    if-nez v0, :cond_11

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iget v1, p0, Lcom/gen5w/launcher/render/RpmMode$1;->x0:F

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v1, p0, Lcom/gen5w/launcher/render/RpmMode$1;->val$slop:I

    int-to-float v1, v1

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_11

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    iget v1, p0, Lcom/gen5w/launcher/render/RpmMode$1;->y0:F

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v1, p0, Lcom/gen5w/launcher/render/RpmMode$1;->val$slop:I

    int-to-float v1, v1

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_11

    .line 97
    iget-object v0, p0, Lcom/gen5w/launcher/render/RpmMode$1;->val$g:Lcom/gen5w/launcher/render/CircularRingGaugeView;

    # invokes: Lcom/gen5w/launcher/render/RpmMode;->toggle(Lcom/gen5w/launcher/render/CircularRingGaugeView;)V
    invoke-static {v0}, Lcom/gen5w/launcher/render/RpmMode;->access$000(Lcom/gen5w/launcher/render/CircularRingGaugeView;)V

    goto :goto_11

    .line 81
    :catch_77
    move-exception v0

    goto :goto_a

    .line 83
    nop

    :pswitch_data_7a
    .packed-switch 0x0
        :pswitch_12
        :pswitch_49
        :pswitch_22
    .end packed-switch
.end method
