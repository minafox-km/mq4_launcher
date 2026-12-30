.class Lkm/mq4/side/KmPaint$4;
.super Ljava/lang/Object;
.source "KmPaint.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkm/mq4/side/KmPaint;->close(Landroid/view/Surface;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$p:Lkm/mq4/side/KmPaint;


# direct methods
.method constructor <init>(Lkm/mq4/side/KmPaint;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 280
    iput-object p1, p0, Lkm/mq4/side/KmPaint$4;->val$p:Lkm/mq4/side/KmPaint;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 283
    iget-object v0, p0, Lkm/mq4/side/KmPaint$4;->val$p:Lkm/mq4/side/KmPaint;

    # invokes: Lkm/mq4/side/KmPaint;->stop()V
    invoke-static {v0}, Lkm/mq4/side/KmPaint;->access$100(Lkm/mq4/side/KmPaint;)V

    .line 284
    return-void
.end method
