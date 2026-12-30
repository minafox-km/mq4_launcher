.class final Lcom/gen5w/launcher/EngineRemote$Led;
.super Landroid/view/View;
.source "EngineRemote.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/EngineRemote;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Led"
.end annotation


# static fields
.field static final CX:I = 0x28

.field static final CY:I = 0xf

.field static final REF_H:I = 0x38

.field static final REF_W:I = 0x50


# instance fields
.field private final fill:Landroid/graphics/Paint;

.field private final label:Landroid/graphics/Paint;

.field private on:Z

.field private final unit:F


# direct methods
.method constructor <init>(Landroid/content/Context;F)V
    .registers 4

    .line 55
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 49
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/gen5w/launcher/EngineRemote$Led;->fill:Landroid/graphics/Paint;

    .line 50
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/gen5w/launcher/EngineRemote$Led;->label:Landroid/graphics/Paint;

    .line 56
    iput p2, p0, Lcom/gen5w/launcher/EngineRemote$Led;->unit:F

    .line 57
    iget-object p1, p0, Lcom/gen5w/launcher/EngineRemote$Led;->label:Landroid/graphics/Paint;

    const v0, -0x3b322a

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 58
    iget-object p1, p0, Lcom/gen5w/launcher/EngineRemote$Led;->label:Landroid/graphics/Paint;

    const/high16 v0, 0x41700000    # 15.0f

    mul-float p2, p2, v0

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 59
    iget-object p1, p0, Lcom/gen5w/launcher/EngineRemote$Led;->label:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 60
    iget-object p1, p0, Lcom/gen5w/launcher/EngineRemote$Led;->label:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const-string p1, "\uc5d4\uc9c4\uc74c \uaebc\uc9d0"

    .line 61
    invoke-virtual {p0, p1}, Lcom/gen5w/launcher/EngineRemote$Led;->setContentDescription(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 7

    .line 73
    iget v0, p0, Lcom/gen5w/launcher/EngineRemote$Led;->unit:F

    const/high16 v1, 0x42200000    # 40.0f

    mul-float v0, v0, v1

    iget v1, p0, Lcom/gen5w/launcher/EngineRemote$Led;->unit:F

    const/high16 v2, 0x41700000    # 15.0f

    mul-float v1, v1, v2

    iget v2, p0, Lcom/gen5w/launcher/EngineRemote$Led;->unit:F

    const/high16 v3, 0x41300000    # 11.0f

    mul-float v2, v2, v3

    .line 74
    iget-boolean v3, p0, Lcom/gen5w/launcher/EngineRemote$Led;->on:Z

    if-eqz v3, :cond_3e

    .line 75
    iget-object v3, p0, Lcom/gen5w/launcher/EngineRemote$Led;->fill:Landroid/graphics/Paint;

    const v4, 0x28ff8c14

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v3, 0x41000000    # 8.0f

    .line 76
    iget v4, p0, Lcom/gen5w/launcher/EngineRemote$Led;->unit:F

    mul-float v4, v4, v3

    add-float/2addr v4, v2

    iget-object v3, p0, Lcom/gen5w/launcher/EngineRemote$Led;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v4, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 77
    iget-object v3, p0, Lcom/gen5w/launcher/EngineRemote$Led;->fill:Landroid/graphics/Paint;

    const v4, 0x55ff961e

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v3, 0x40800000    # 4.0f

    .line 78
    iget v4, p0, Lcom/gen5w/launcher/EngineRemote$Led;->unit:F

    mul-float v4, v4, v3

    add-float/2addr v4, v2

    iget-object v3, p0, Lcom/gen5w/launcher/EngineRemote$Led;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v4, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 80
    :cond_3e
    iget-object v3, p0, Lcom/gen5w/launcher/EngineRemote$Led;->fill:Landroid/graphics/Paint;

    iget-boolean v4, p0, Lcom/gen5w/launcher/EngineRemote$Led;->on:Z

    if-eqz v4, :cond_47

    const/16 v4, -0x5eda

    goto :goto_4a

    :cond_47
    const v4, -0xd1dbe7

    :goto_4a
    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 81
    iget-object v3, p0, Lcom/gen5w/launcher/EngineRemote$Led;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const-string v3, "\uc5d4\uc9c4\uc74c"

    add-float/2addr v1, v2

    const/high16 v2, 0x41980000    # 19.0f

    .line 82
    iget v4, p0, Lcom/gen5w/launcher/EngineRemote$Led;->unit:F

    mul-float v4, v4, v2

    add-float/2addr v1, v4

    iget-object v2, p0, Lcom/gen5w/launcher/EngineRemote$Led;->label:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v0, v1, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method setOn(Z)V
    .registers 3

    .line 65
    iget-boolean v0, p0, Lcom/gen5w/launcher/EngineRemote$Led;->on:Z

    if-ne p1, v0, :cond_5

    return-void

    .line 66
    :cond_5
    iput-boolean p1, p0, Lcom/gen5w/launcher/EngineRemote$Led;->on:Z

    if-eqz p1, :cond_c

    const-string p1, "\uc5d4\uc9c4\uc74c \ucf1c\uc9d0"

    goto :goto_e

    :cond_c
    const-string p1, "\uc5d4\uc9c4\uc74c \uaebc\uc9d0"

    .line 67
    :goto_e
    invoke-virtual {p0, p1}, Lcom/gen5w/launcher/EngineRemote$Led;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 68
    invoke-virtual {p0}, Lcom/gen5w/launcher/EngineRemote$Led;->invalidate()V

    return-void
.end method
