.class Lcom/gen5w/launcher/render/ObdPage$7;
.super Ljava/lang/Object;
.source "ObdPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/ObdPage;->onAttachedToWindow()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/render/ObdPage;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/render/ObdPage;)V
    .registers 2

    .prologue
    .line 905
    iput-object p1, p0, Lcom/gen5w/launcher/render/ObdPage$7;->this$0:Lcom/gen5w/launcher/render/ObdPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 906
    sget-boolean v0, Lcom/gen5w/launcher/render/Setup;->wanted:Z

    if-eqz v0, :cond_d

    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$7;->this$0:Lcom/gen5w/launcher/render/ObdPage;

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/ObdPage;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/render/Setup;->open(Landroid/content/Context;)V

    :cond_d
    return-void
.end method
