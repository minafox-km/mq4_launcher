.class Lcom/gen5w/launcher/render/MapCard$9;
.super Ljava/lang/Object;
.source "MapCard.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/MapCard;->frame()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/render/MapCard;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/render/MapCard;)V
    .registers 2

    .prologue
    .line 387
    iput-object p1, p0, Lcom/gen5w/launcher/render/MapCard$9;->this$0:Lcom/gen5w/launcher/render/MapCard;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 388
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard$9;->this$0:Lcom/gen5w/launcher/render/MapCard;

    # invokes: Lcom/gen5w/launcher/render/MapCard;->look()V
    invoke-static {v0}, Lcom/gen5w/launcher/render/MapCard;->access$2400(Lcom/gen5w/launcher/render/MapCard;)V

    return-void
.end method
