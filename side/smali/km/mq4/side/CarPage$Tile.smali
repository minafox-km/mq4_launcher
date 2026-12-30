.class final Lkm/mq4/side/CarPage$Tile;
.super Ljava/lang/Object;
.source "CarPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkm/mq4/side/CarPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Tile"
.end annotation


# instance fields
.field final cmd:Ljava/lang/String;

.field final icon:Ljava/lang/String;

.field keepUntil:J

.field final key:Ljava/lang/String;

.field final kind:I

.field level:I

.field final mirror:Z

.field final off:Ljava/lang/String;

.field final on:Ljava/lang/String;

.field final tint:I

.field final title:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;)V
    .registers 11

    .prologue
    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    const/4 v0, -0x1

    iput v0, p0, Lkm/mq4/side/CarPage$Tile;->level:I

    .line 45
    iput-object p1, p0, Lkm/mq4/side/CarPage$Tile;->title:Ljava/lang/String;

    iput-object p2, p0, Lkm/mq4/side/CarPage$Tile;->icon:Ljava/lang/String;

    iput p3, p0, Lkm/mq4/side/CarPage$Tile;->tint:I

    iput p4, p0, Lkm/mq4/side/CarPage$Tile;->kind:I

    iput-object p5, p0, Lkm/mq4/side/CarPage$Tile;->key:Ljava/lang/String;

    iput-object p6, p0, Lkm/mq4/side/CarPage$Tile;->cmd:Ljava/lang/String;

    .line 46
    iput-boolean p7, p0, Lkm/mq4/side/CarPage$Tile;->mirror:Z

    iput-object p8, p0, Lkm/mq4/side/CarPage$Tile;->on:Ljava/lang/String;

    iput-object p9, p0, Lkm/mq4/side/CarPage$Tile;->off:Ljava/lang/String;

    .line 47
    return-void
.end method
