.class final Lcom/gen5w/launcher/render/ShortcutLedDrawable$Under;
.super Landroid/graphics/drawable/Drawable;
.source "ShortcutLedDrawable.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/render/ShortcutLedDrawable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Under"
.end annotation


# instance fields
.field private final p:Landroid/graphics/Paint;

.field private final r:Landroid/graphics/RectF;

.field final synthetic this$0:Lcom/gen5w/launcher/render/ShortcutLedDrawable;


# direct methods
.method private constructor <init>(Lcom/gen5w/launcher/render/ShortcutLedDrawable;)V
    .registers 4

    .prologue
    .line 199
    iput-object p1, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable$Under;->this$0:Lcom/gen5w/launcher/render/ShortcutLedDrawable;

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 200
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable$Under;->p:Landroid/graphics/Paint;

    .line 201
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable$Under;->r:Landroid/graphics/RectF;

    return-void
.end method

.method synthetic constructor <init>(Lcom/gen5w/launcher/render/ShortcutLedDrawable;Lcom/gen5w/launcher/render/ShortcutLedDrawable$1;)V
    .registers 3

    .prologue
    .line 199
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/render/ShortcutLedDrawable$Under;-><init>(Lcom/gen5w/launcher/render/ShortcutLedDrawable;)V

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .registers 7

    .prologue
    .line 205
    iget-object v0, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable$Under;->this$0:Lcom/gen5w/launcher/render/ShortcutLedDrawable;

    # invokes: Lcom/gen5w/launcher/render/ShortcutLedDrawable;->lightCard()V
    invoke-static {v0}, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->access$100(Lcom/gen5w/launcher/render/ShortcutLedDrawable;)V

    .line 206
    iget-object v0, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable$Under;->this$0:Lcom/gen5w/launcher/render/ShortcutLedDrawable;

    # getter for: Lcom/gen5w/launcher/render/ShortcutLedDrawable;->level:I
    invoke-static {v0}, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->access$200(Lcom/gen5w/launcher/render/ShortcutLedDrawable;)I

    move-result v0

    if-lez v0, :cond_17

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/ShortcutLedDrawable$Under;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 211
    :cond_17
    :goto_17
    return-void

    .line 207
    :cond_18
    invoke-static {}, Lcom/gen5w/launcher/render/DayTheme;->isDay()Z

    move-result v1

    .line 208
    iget-object v2, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable$Under;->p:Landroid/graphics/Paint;

    if-eqz v1, :cond_51

    const/high16 v0, 0x38000000

    :goto_22
    iget-object v3, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable$Under;->this$0:Lcom/gen5w/launcher/render/ShortcutLedDrawable;

    # getter for: Lcom/gen5w/launcher/render/ShortcutLedDrawable;->color:I
    invoke-static {v3}, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->access$300(Lcom/gen5w/launcher/render/ShortcutLedDrawable;)I

    move-result v3

    const v4, 0xffffff

    and-int/2addr v3, v4

    # invokes: Lcom/gen5w/launcher/render/ShortcutLedDrawable;->bright(IZ)I
    invoke-static {v3, v1}, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->access$400(IZ)I

    move-result v1

    or-int/2addr v0, v1

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 209
    iget-object v0, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable$Under;->r:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/ShortcutLedDrawable$Under;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/Rect;)V

    .line 210
    iget-object v0, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable$Under;->r:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable$Under;->this$0:Lcom/gen5w/launcher/render/ShortcutLedDrawable;

    # getter for: Lcom/gen5w/launcher/render/ShortcutLedDrawable;->radius:F
    invoke-static {v1}, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->access$500(Lcom/gen5w/launcher/render/ShortcutLedDrawable;)F

    move-result v1

    iget-object v2, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable$Under;->this$0:Lcom/gen5w/launcher/render/ShortcutLedDrawable;

    # getter for: Lcom/gen5w/launcher/render/ShortcutLedDrawable;->radius:F
    invoke-static {v2}, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->access$500(Lcom/gen5w/launcher/render/ShortcutLedDrawable;)F

    move-result v2

    iget-object v3, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable$Under;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    goto :goto_17

    .line 208
    :cond_51
    const/high16 v0, 0x33000000

    goto :goto_22
.end method

.method public getOpacity()I
    .registers 2

    .prologue
    .line 215
    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .registers 2

    .prologue
    .line 213
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .registers 2

    .prologue
    .line 214
    return-void
.end method
