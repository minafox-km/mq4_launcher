.class Lcom/gen5w/launcher/render/KmStock$1;
.super Ljava/lang/Object;
.source "KmStock.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/render/KmStock;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 1

    .prologue
    .line 36
    # invokes: Lcom/gen5w/launcher/render/KmStock;->tick()V
    invoke-static {}, Lcom/gen5w/launcher/render/KmStock;->access$000()V

    .line 37
    return-void
.end method
