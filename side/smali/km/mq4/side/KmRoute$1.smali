.class Lkm/mq4/side/KmRoute$1;
.super Ljava/lang/Object;
.source "KmRoute.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkm/mq4/side/KmRoute;->draw(Landroid/graphics/Canvas;Lkm/mq4/side/FlatMap;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ahead:Lkm/mq4/side/KmGuide$Ahead;

.field final synthetic val$edge:F

.field final synthetic val$f:Lkm/mq4/side/FlatMap;

.field final synthetic val$h:F

.field final synthetic val$leg:F

.field final synthetic val$metres:I

.field final synthetic val$pack:Lkm/mq4/side/MapPack;

.field final synthetic val$rest:I

.field final synthetic val$to:I

.field final synthetic val$x:D

.field final synthetic val$y:D


# direct methods
.method constructor <init>(Lkm/mq4/side/MapPack;DDFIIFFILkm/mq4/side/KmGuide$Ahead;Lkm/mq4/side/FlatMap;)V
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 87
    iput-object p1, p0, Lkm/mq4/side/KmRoute$1;->val$pack:Lkm/mq4/side/MapPack;

    iput-wide p2, p0, Lkm/mq4/side/KmRoute$1;->val$x:D

    iput-wide p4, p0, Lkm/mq4/side/KmRoute$1;->val$y:D

    iput p6, p0, Lkm/mq4/side/KmRoute$1;->val$h:F

    iput p7, p0, Lkm/mq4/side/KmRoute$1;->val$metres:I

    iput p8, p0, Lkm/mq4/side/KmRoute$1;->val$to:I

    iput p9, p0, Lkm/mq4/side/KmRoute$1;->val$leg:F

    iput p10, p0, Lkm/mq4/side/KmRoute$1;->val$edge:F

    iput p11, p0, Lkm/mq4/side/KmRoute$1;->val$rest:I

    iput-object p12, p0, Lkm/mq4/side/KmRoute$1;->val$ahead:Lkm/mq4/side/KmGuide$Ahead;

    iput-object p13, p0, Lkm/mq4/side/KmRoute$1;->val$f:Lkm/mq4/side/FlatMap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 15

    .prologue
    const/4 v13, 0x0

    .line 91
    :try_start_1
    iget-object v1, p0, Lkm/mq4/side/KmRoute$1;->val$pack:Lkm/mq4/side/MapPack;

    iget-wide v2, p0, Lkm/mq4/side/KmRoute$1;->val$x:D

    iget-wide v4, p0, Lkm/mq4/side/KmRoute$1;->val$y:D

    iget v6, p0, Lkm/mq4/side/KmRoute$1;->val$h:F

    iget v7, p0, Lkm/mq4/side/KmRoute$1;->val$metres:I

    iget v8, p0, Lkm/mq4/side/KmRoute$1;->val$to:I

    iget v9, p0, Lkm/mq4/side/KmRoute$1;->val$leg:F

    iget v10, p0, Lkm/mq4/side/KmRoute$1;->val$edge:F

    iget v11, p0, Lkm/mq4/side/KmRoute$1;->val$rest:I

    iget-object v12, p0, Lkm/mq4/side/KmRoute$1;->val$ahead:Lkm/mq4/side/KmGuide$Ahead;

    # invokes: Lkm/mq4/side/KmRoute;->look(Lkm/mq4/side/MapPack;DDFIIFFILkm/mq4/side/KmGuide$Ahead;)V
    invoke-static/range {v1 .. v12}, Lkm/mq4/side/KmRoute;->access$000(Lkm/mq4/side/MapPack;DDFIIFFILkm/mq4/side/KmGuide$Ahead;)V
    :try_end_18
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_18} :catch_22

    .line 97
    :goto_18
    const/4 v0, 0x0

    # setter for: Lkm/mq4/side/KmRoute;->busy:Z
    invoke-static {v0}, Lkm/mq4/side/KmRoute;->access$302(Z)Z

    .line 98
    iget-object v0, p0, Lkm/mq4/side/KmRoute$1;->val$f:Lkm/mq4/side/FlatMap;

    invoke-virtual {v0}, Lkm/mq4/side/FlatMap;->postInvalidate()V

    .line 99
    return-void

    .line 92
    :catch_22
    move-exception v0

    .line 93
    const-string v1, "KmRoute"

    const-string v2, "look: "

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 94
    # setter for: Lkm/mq4/side/KmRoute;->way:Lkm/mq4/side/KmWay;
    invoke-static {v13}, Lkm/mq4/side/KmRoute;->access$102(Lkm/mq4/side/KmWay;)Lkm/mq4/side/KmWay;

    .line 95
    # setter for: Lkm/mq4/side/KmRoute;->found:Lkm/mq4/side/KmRoute$Shown;
    invoke-static {v13}, Lkm/mq4/side/KmRoute;->access$202(Lkm/mq4/side/KmRoute$Shown;)Lkm/mq4/side/KmRoute$Shown;

    goto :goto_18
.end method
