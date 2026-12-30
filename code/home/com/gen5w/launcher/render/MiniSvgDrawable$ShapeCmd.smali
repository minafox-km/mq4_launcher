.class final Lcom/gen5w/launcher/render/MiniSvgDrawable$ShapeCmd;
.super Ljava/lang/Object;
.source "MiniSvgDrawable.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/render/MiniSvgDrawable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ShapeCmd"
.end annotation


# instance fields
.field fillColor:Ljava/lang/Integer;

.field final path:Landroid/graphics/Path;

.field strokeColor:Ljava/lang/Integer;

.field strokeWidth:F


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable$ShapeCmd;->path:Landroid/graphics/Path;

    const/high16 v0, 0x40000000    # 2.0f

    .line 31
    iput v0, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable$ShapeCmd;->strokeWidth:F

    return-void
.end method

.method synthetic constructor <init>(Lcom/gen5w/launcher/render/MiniSvgDrawable$1;)V
    .registers 2

    .line 27
    invoke-direct {p0}, Lcom/gen5w/launcher/render/MiniSvgDrawable$ShapeCmd;-><init>()V

    return-void
.end method
