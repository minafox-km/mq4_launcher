.class Lcom/gen5w/launcher/render/MapCard$2;
.super Ljava/lang/Object;
.source "MapCard.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/MapCard;->onDetachedFromWindow()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/render/MapCard;

.field final synthetic val$app:Landroid/content/Context;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/render/MapCard;Landroid/content/Context;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 148
    iput-object p1, p0, Lcom/gen5w/launcher/render/MapCard$2;->this$0:Lcom/gen5w/launcher/render/MapCard;

    iput-object p2, p0, Lcom/gen5w/launcher/render/MapCard$2;->val$app:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 150
    # getter for: Lcom/gen5w/launcher/render/MapCard;->MAIN:Landroid/os/Handler;
    invoke-static {}, Lcom/gen5w/launcher/render/MapCard;->access$200()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/gen5w/launcher/render/MapCard$2$1;

    invoke-direct {v1, p0}, Lcom/gen5w/launcher/render/MapCard$2$1;-><init>(Lcom/gen5w/launcher/render/MapCard$2;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 155
    return-void
.end method
