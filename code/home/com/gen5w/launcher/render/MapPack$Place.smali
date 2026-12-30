.class final Lcom/gen5w/launcher/render/MapPack$Place;
.super Ljava/lang/Object;
.source "MapPack.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/render/MapPack;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Place"
.end annotation


# instance fields
.field final kind:I

.field final name:Ljava/lang/String;

.field final weight:I

.field final x:I

.field final y:I


# direct methods
.method constructor <init>(IILjava/lang/String;II)V
    .registers 6

    .prologue
    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    iput p1, p0, Lcom/gen5w/launcher/render/MapPack$Place;->kind:I

    .line 42
    iput p2, p0, Lcom/gen5w/launcher/render/MapPack$Place;->weight:I

    .line 43
    iput-object p3, p0, Lcom/gen5w/launcher/render/MapPack$Place;->name:Ljava/lang/String;

    .line 44
    iput p4, p0, Lcom/gen5w/launcher/render/MapPack$Place;->x:I

    .line 45
    iput p5, p0, Lcom/gen5w/launcher/render/MapPack$Place;->y:I

    .line 46
    return-void
.end method
