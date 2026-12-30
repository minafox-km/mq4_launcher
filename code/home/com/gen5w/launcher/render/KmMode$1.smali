.class Lcom/gen5w/launcher/render/KmMode$1;
.super Ljava/lang/Object;
.source "KmMode.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/KmMode;->host(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 68
    # getter for: Lcom/gen5w/launcher/render/KmMode;->MAIN:Landroid/os/Handler;
    invoke-static {}, Lcom/gen5w/launcher/render/KmMode;->access$100()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/gen5w/launcher/render/KmMode$1$1;

    invoke-direct {v1, p0}, Lcom/gen5w/launcher/render/KmMode$1$1;-><init>(Lcom/gen5w/launcher/render/KmMode$1;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 77
    return-void
.end method
