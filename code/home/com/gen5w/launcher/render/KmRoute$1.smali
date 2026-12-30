.class Lcom/gen5w/launcher/render/KmRoute$1;
.super Ljava/lang/Object;
.source "KmRoute.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/KmRoute;->draw(Landroid/graphics/Canvas;Lcom/gen5w/launcher/render/FlatMap;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ahead:Lcom/gen5w/launcher/render/KmGuide$Ahead;

.field final synthetic val$edge:F

.field final synthetic val$f:Lcom/gen5w/launcher/render/FlatMap;

.field final synthetic val$h:F

.field final synthetic val$leg:F

.field final synthetic val$metres:I

.field final synthetic val$pack:Lcom/gen5w/launcher/render/MapPack;

.field final synthetic val$rest:I

.field final synthetic val$to:I

.field final synthetic val$x:D

.field final synthetic val$y:D


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/render/MapPack;DDFIIFFILcom/gen5w/launcher/render/KmGuide$Ahead;Lcom/gen5w/launcher/render/FlatMap;)V
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 87
    iput-object p1, p0, Lcom/gen5w/launcher/render/KmRoute$1;->val$pack:Lcom/gen5w/launcher/render/MapPack;

    iput-wide p2, p0, Lcom/gen5w/launcher/render/KmRoute$1;->val$x:D

    iput-wide p4, p0, Lcom/gen5w/launcher/render/KmRoute$1;->val$y:D

    iput p6, p0, Lcom/gen5w/launcher/render/KmRoute$1;->val$h:F

    iput p7, p0, Lcom/gen5w/launcher/render/KmRoute$1;->val$metres:I

    iput p8, p0, Lcom/gen5w/launcher/render/KmRoute$1;->val$to:I

    iput p9, p0, Lcom/gen5w/launcher/render/KmRoute$1;->val$leg:F

    iput p10, p0, Lcom/gen5w/launcher/render/KmRoute$1;->val$edge:F

    iput p11, p0, Lcom/gen5w/launcher/render/KmRoute$1;->val$rest:I

    iput-object p12, p0, Lcom/gen5w/launcher/render/KmRoute$1;->val$ahead:Lcom/gen5w/launcher/render/KmGuide$Ahead;

    iput-object p13, p0, Lcom/gen5w/launcher/render/KmRoute$1;->val$f:Lcom/gen5w/launcher/render/FlatMap;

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
    iget-object v1, p0, Lcom/gen5w/launcher/render/KmRoute$1;->val$pack:Lcom/gen5w/launcher/render/MapPack;

    iget-wide v2, p0, Lcom/gen5w/launcher/render/KmRoute$1;->val$x:D

    iget-wide v4, p0, Lcom/gen5w/launcher/render/KmRoute$1;->val$y:D

    iget v6, p0, Lcom/gen5w/launcher/render/KmRoute$1;->val$h:F

    iget v7, p0, Lcom/gen5w/launcher/render/KmRoute$1;->val$metres:I

    iget v8, p0, Lcom/gen5w/launcher/render/KmRoute$1;->val$to:I

    iget v9, p0, Lcom/gen5w/launcher/render/KmRoute$1;->val$leg:F

    iget v10, p0, Lcom/gen5w/launcher/render/KmRoute$1;->val$edge:F

    iget v11, p0, Lcom/gen5w/launcher/render/KmRoute$1;->val$rest:I

    iget-object v12, p0, Lcom/gen5w/launcher/render/KmRoute$1;->val$ahead:Lcom/gen5w/launcher/render/KmGuide$Ahead;

    # invokes: Lcom/gen5w/launcher/render/KmRoute;->look(Lcom/gen5w/launcher/render/MapPack;DDFIIFFILcom/gen5w/launcher/render/KmGuide$Ahead;)V
    invoke-static/range {v1 .. v12}, Lcom/gen5w/launcher/render/KmRoute;->access$000(Lcom/gen5w/launcher/render/MapPack;DDFIIFFILcom/gen5w/launcher/render/KmGuide$Ahead;)V
    :try_end_18
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_18} :catch_22

    .line 97
    :goto_18
    const/4 v0, 0x0

    # setter for: Lcom/gen5w/launcher/render/KmRoute;->busy:Z
    invoke-static {v0}, Lcom/gen5w/launcher/render/KmRoute;->access$302(Z)Z

    .line 98
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmRoute$1;->val$f:Lcom/gen5w/launcher/render/FlatMap;

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/FlatMap;->postInvalidate()V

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
    # setter for: Lcom/gen5w/launcher/render/KmRoute;->way:Lcom/gen5w/launcher/render/KmWay;
    invoke-static {v13}, Lcom/gen5w/launcher/render/KmRoute;->access$102(Lcom/gen5w/launcher/render/KmWay;)Lcom/gen5w/launcher/render/KmWay;

    .line 95
    # setter for: Lcom/gen5w/launcher/render/KmRoute;->found:Lcom/gen5w/launcher/render/KmRoute$Shown;
    invoke-static {v13}, Lcom/gen5w/launcher/render/KmRoute;->access$202(Lcom/gen5w/launcher/render/KmRoute$Shown;)Lcom/gen5w/launcher/render/KmRoute$Shown;

    goto :goto_18
.end method
