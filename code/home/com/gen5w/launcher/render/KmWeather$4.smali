.class Lcom/gen5w/launcher/render/KmWeather$4;
.super Ljava/lang/Object;
.source "KmWeather.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/KmWeather;->touch(Landroid/widget/LinearLayout;Landroid/widget/TextView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private held:Z

.field final synthetic val$v:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/widget/TextView;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 188
    iput-object p1, p0, Lcom/gen5w/launcher/render/KmWeather$4;->val$v:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 6

    .prologue
    const/4 v1, 0x0

    .line 191
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWeather$4;->val$v:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_36

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget-object v2, p0, Lcom/gen5w/launcher/render/KmWeather$4;->val$v:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getLeft()I

    move-result v2

    add-int/lit8 v2, v2, -0x10

    int-to-float v2, v2

    cmpl-float v0, v0, v2

    if-lez v0, :cond_36

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget-object v2, p0, Lcom/gen5w/launcher/render/KmWeather$4;->val$v:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getRight()I

    move-result v2

    add-int/lit8 v2, v2, 0x28

    int-to-float v2, v2

    cmpg-float v0, v0, v2

    if-gez v0, :cond_36

    const/4 v0, 0x1

    .line 192
    :goto_2c
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    packed-switch v2, :pswitch_data_52

    .line 204
    :pswitch_33
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/KmWeather$4;->held:Z

    :goto_35
    return v0

    :cond_36
    move v0, v1

    .line 191
    goto :goto_2c

    .line 194
    :pswitch_38
    iput-boolean v0, p0, Lcom/gen5w/launcher/render/KmWeather$4;->held:Z

    goto :goto_35

    .line 196
    :pswitch_3b
    iget-boolean v2, p0, Lcom/gen5w/launcher/render/KmWeather$4;->held:Z

    if-eqz v2, :cond_48

    if-eqz v0, :cond_48

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/render/KmWeather;->open(Landroid/content/Context;)V

    .line 197
    :cond_48
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/KmWeather$4;->held:Z

    .line 198
    iput-boolean v1, p0, Lcom/gen5w/launcher/render/KmWeather$4;->held:Z

    goto :goto_35

    .line 201
    :pswitch_4d
    iput-boolean v1, p0, Lcom/gen5w/launcher/render/KmWeather$4;->held:Z

    move v0, v1

    .line 202
    goto :goto_35

    .line 192
    nop

    :pswitch_data_52
    .packed-switch 0x0
        :pswitch_38
        :pswitch_3b
        :pswitch_33
        :pswitch_4d
    .end packed-switch
.end method
