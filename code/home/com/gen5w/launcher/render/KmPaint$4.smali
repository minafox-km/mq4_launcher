.class Lcom/gen5w/launcher/render/KmPaint$4;
.super Ljava/lang/Object;
.source "KmPaint.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/KmPaint;->close(Landroid/view/Surface;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$p:Lcom/gen5w/launcher/render/KmPaint;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/render/KmPaint;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 280
    iput-object p1, p0, Lcom/gen5w/launcher/render/KmPaint$4;->val$p:Lcom/gen5w/launcher/render/KmPaint;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 283
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmPaint$4;->val$p:Lcom/gen5w/launcher/render/KmPaint;

    # invokes: Lcom/gen5w/launcher/render/KmPaint;->stop()V
    invoke-static {v0}, Lcom/gen5w/launcher/render/KmPaint;->access$100(Lcom/gen5w/launcher/render/KmPaint;)V

    .line 284
    return-void
.end method
