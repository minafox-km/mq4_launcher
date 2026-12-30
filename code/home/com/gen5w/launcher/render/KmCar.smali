.class final Lcom/gen5w/launcher/render/KmCar;
.super Ljava/lang/Object;
.source "KmCar.java"


# static fields
.field private static last:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference",
            "<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private static of:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .prologue
    .line 8
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/gen5w/launcher/render/KmCar;->last:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    return-void
.end method

.method static have(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .registers 4

    .prologue
    .line 26
    sget-object v0, Lcom/gen5w/launcher/render/KmCar;->last:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    .line 27
    if-eqz v0, :cond_18

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-nez v1, :cond_18

    invoke-static {p0}, Lcom/gen5w/launcher/render/KmCar;->key(Landroid/graphics/Bitmap;)I

    move-result v1

    sget v2, Lcom/gen5w/launcher/render/KmCar;->of:I

    if-eq v1, v2, :cond_19

    :cond_18
    const/4 v0, 0x0

    :cond_19
    return-object v0
.end method

.method static keep(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)V
    .registers 3

    .prologue
    .line 31
    invoke-static {p0}, Lcom/gen5w/launcher/render/KmCar;->key(Landroid/graphics/Bitmap;)I

    move-result v0

    sput v0, Lcom/gen5w/launcher/render/KmCar;->of:I

    .line 32
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/gen5w/launcher/render/KmCar;->last:Ljava/lang/ref/WeakReference;

    .line 33
    return-void
.end method

.method private static key(Landroid/graphics/Bitmap;)I
    .registers 7

    .prologue
    .line 16
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    .line 17
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    .line 18
    mul-int/lit8 v0, v2, 0x1f

    add-int v1, v0, v3

    .line 19
    const/4 v0, 0x1

    :goto_d
    const/16 v4, 0x3c

    if-ge v0, v4, :cond_26

    .line 20
    mul-int/lit8 v1, v1, 0x1f

    mul-int v4, v2, v0

    div-int/lit8 v4, v4, 0x3c

    mul-int/lit8 v5, v0, 0x7

    rem-int/lit8 v5, v5, 0x3c

    mul-int/2addr v5, v3

    div-int/lit8 v5, v5, 0x3c

    invoke-virtual {p0, v4, v5}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v4

    add-int/2addr v1, v4

    .line 19
    add-int/lit8 v0, v0, 0x1

    goto :goto_d

    .line 22
    :cond_26
    return v1
.end method
