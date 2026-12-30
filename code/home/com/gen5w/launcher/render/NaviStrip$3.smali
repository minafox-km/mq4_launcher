.class Lcom/gen5w/launcher/render/NaviStrip$3;
.super Ljava/lang/Object;
.source "NaviStrip.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/NaviStrip;->take()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 223
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 1

    .prologue
    .line 224
    # invokes: Lcom/gen5w/launcher/render/NaviStrip;->remove()V
    invoke-static {}, Lcom/gen5w/launcher/render/NaviStrip;->access$800()V

    return-void
.end method
