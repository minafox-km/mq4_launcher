.class final Lcom/gen5w/launcher/render/FlatMap$Sheet;
.super Ljava/lang/Object;
.source "FlatMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/render/FlatMap;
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
            "Lcom/gen5w/launcher/render/FlatMap$Name;",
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

    iput-object v0, p0, Lcom/gen5w/launcher/render/FlatMap$Sheet;->names:Ljava/util/List;

    return-void
.end method

.method synthetic constructor <init>(Lcom/gen5w/launcher/render/FlatMap$1;)V
    .registers 2

    .prologue
    .line 61
    invoke-direct {p0}, Lcom/gen5w/launcher/render/FlatMap$Sheet;-><init>()V

    return-void
.end method
