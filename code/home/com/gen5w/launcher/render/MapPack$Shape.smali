.class final Lcom/gen5w/launcher/render/MapPack$Shape;
.super Ljava/lang/Object;
.source "MapPack.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/render/MapPack;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Shape"
.end annotation


# instance fields
.field final flags:I

.field final kind:I

.field final name:Ljava/lang/String;

.field final rings:[[I


# direct methods
.method constructor <init>(IILjava/lang/String;[[I)V
    .registers 5

    .prologue
    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput p1, p0, Lcom/gen5w/launcher/render/MapPack$Shape;->kind:I

    .line 30
    iput p2, p0, Lcom/gen5w/launcher/render/MapPack$Shape;->flags:I

    .line 31
    iput-object p3, p0, Lcom/gen5w/launcher/render/MapPack$Shape;->name:Ljava/lang/String;

    .line 32
    iput-object p4, p0, Lcom/gen5w/launcher/render/MapPack$Shape;->rings:[[I

    .line 33
    return-void
.end method
