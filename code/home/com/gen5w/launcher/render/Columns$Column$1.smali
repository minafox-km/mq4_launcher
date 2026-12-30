.class Lcom/gen5w/launcher/render/Columns$Column$1;
.super Ljava/lang/Object;
.source "Columns.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/render/Columns$Column;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/render/Columns$Column;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/render/Columns$Column;)V
    .registers 2

    .prologue
    .line 293
    iput-object p1, p0, Lcom/gen5w/launcher/render/Columns$Column$1;->this$0:Lcom/gen5w/launcher/render/Columns$Column;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 295
    iget-object v0, p0, Lcom/gen5w/launcher/render/Columns$Column$1;->this$0:Lcom/gen5w/launcher/render/Columns$Column;

    const/4 v1, 0x0

    # setter for: Lcom/gen5w/launcher/render/Columns$Column;->marks:Z
    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/Columns$Column;->access$302(Lcom/gen5w/launcher/render/Columns$Column;Z)Z

    .line 296
    iget-object v0, p0, Lcom/gen5w/launcher/render/Columns$Column$1;->this$0:Lcom/gen5w/launcher/render/Columns$Column;

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/Columns$Column;->invalidate()V

    .line 297
    return-void
.end method
