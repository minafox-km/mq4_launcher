.class final Lkm/mq4/side/FlatMap$Name;
.super Ljava/lang/Object;
.source "FlatMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkm/mq4/side/FlatMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Name"
.end annotation


# instance fields
.field final b:Landroid/graphics/Bitmap;

.field shown:Z

.field final weight:I

.field final x:D

.field final y:D


# direct methods
.method constructor <init>(DDILandroid/graphics/Bitmap;)V
    .registers 8

    .prologue
    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    iput-wide p1, p0, Lkm/mq4/side/FlatMap$Name;->x:D

    .line 55
    iput-wide p3, p0, Lkm/mq4/side/FlatMap$Name;->y:D

    .line 56
    iput p5, p0, Lkm/mq4/side/FlatMap$Name;->weight:I

    .line 57
    iput-object p6, p0, Lkm/mq4/side/FlatMap$Name;->b:Landroid/graphics/Bitmap;

    .line 58
    return-void
.end method
