.class final Lkm/mq4/side/KmWay$Step;
.super Ljava/lang/Object;
.source "KmWay.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkm/mq4/side/KmWay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Step"
.end annotation


# instance fields
.field final before:Lkm/mq4/side/KmWay$Step;

.field bend:Lkm/mq4/side/KmWay$Step;

.field cost:D

.field length:F

.field next:I

.field final node:I

.field final road:I

.field shift:F


# direct methods
.method constructor <init>(ILkm/mq4/side/KmWay$Step;FDI)V
    .registers 7

    .prologue
    .line 313
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 314
    iput p1, p0, Lkm/mq4/side/KmWay$Step;->node:I

    .line 315
    iput-object p2, p0, Lkm/mq4/side/KmWay$Step;->before:Lkm/mq4/side/KmWay$Step;

    .line 316
    iput p3, p0, Lkm/mq4/side/KmWay$Step;->length:F

    .line 317
    iput-wide p4, p0, Lkm/mq4/side/KmWay$Step;->cost:D

    .line 318
    iput p6, p0, Lkm/mq4/side/KmWay$Step;->road:I

    .line 319
    return-void
.end method
