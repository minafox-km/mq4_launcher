.class final Lkm/mq4/side/FlatMap$Sheet;
.super Ljava/lang/Object;
.source "FlatMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkm/mq4/side/FlatMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Sheet"
.end annotation


# instance fields
.field b:Landroid/graphics/Bitmap;

.field day:Z

.field level:I

.field final names:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lkm/mq4/side/FlatMap$Name;",
            ">;"
        }
    .end annotation
.end field

.field plain:Z

.field scale:D

.field x:D

.field y:D


# direct methods
.method private constructor <init>()V
    .registers 2

    .prologue
    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 66
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lkm/mq4/side/FlatMap$Sheet;->names:Ljava/util/List;

    return-void
.end method

.method synthetic constructor <init>(Lkm/mq4/side/FlatMap$1;)V
    .registers 2

    .prologue
    .line 61
    invoke-direct {p0}, Lkm/mq4/side/FlatMap$Sheet;-><init>()V

    return-void
.end method
