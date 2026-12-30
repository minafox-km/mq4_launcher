.class Lcom/gen5w/launcher/render/KmZoom$1;
.super Ljava/lang/Object;
.source "KmZoom.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/KmZoom;->told(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$n:I


# direct methods
.method constructor <init>(I)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 100
    iput p1, p0, Lcom/gen5w/launcher/render/KmZoom$1;->val$n:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 103
    # getter for: Lcom/gen5w/launcher/render/KmZoom;->app:Landroid/content/Context;
    invoke-static {}, Lcom/gen5w/launcher/render/KmZoom;->access$000()Landroid/content/Context;

    move-result-object v0

    iget v1, p0, Lcom/gen5w/launcher/render/KmZoom$1;->val$n:I

    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/KmZoom;->set(Landroid/content/Context;I)V

    .line 104
    return-void
.end method
