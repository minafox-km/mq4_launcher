.class Lcom/gen5w/launcher/render/KmPan$1$1;
.super Ljava/lang/Object;
.source "KmPan.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/KmPan$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/render/KmPan$1;

.field final synthetic val$r:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/render/KmPan$1;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 58
    iput-object p1, p0, Lcom/gen5w/launcher/render/KmPan$1$1;->this$0:Lcom/gen5w/launcher/render/KmPan$1;

    iput-object p2, p0, Lcom/gen5w/launcher/render/KmPan$1$1;->val$r:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 61
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmPan$1$1;->this$0:Lcom/gen5w/launcher/render/KmPan$1;

    iget v0, v0, Lcom/gen5w/launcher/render/KmPan$1;->val$mine:I

    # getter for: Lcom/gen5w/launcher/render/KmPan;->press:I
    invoke-static {}, Lcom/gen5w/launcher/render/KmPan;->access$100()I

    move-result v1

    if-ne v0, v1, :cond_1f

    .line 62
    const/4 v0, 0x0

    # setter for: Lcom/gen5w/launcher/render/KmPan;->press:I
    invoke-static {v0}, Lcom/gen5w/launcher/render/KmPan;->access$102(I)I

    .line 63
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmPan$1$1;->this$0:Lcom/gen5w/launcher/render/KmPan$1;

    iget-object v0, v0, Lcom/gen5w/launcher/render/KmPan$1;->val$app:Landroid/content/Context;

    iget-object v1, p0, Lcom/gen5w/launcher/render/KmPan$1$1;->val$r:Ljava/lang/String;

    iget-object v2, p0, Lcom/gen5w/launcher/render/KmPan$1$1;->this$0:Lcom/gen5w/launcher/render/KmPan$1;

    iget-boolean v2, v2, Lcom/gen5w/launcher/render/KmPan$1;->val$on:Z

    invoke-static {v1, v2}, Lcom/gen5w/launcher/render/KmPan;->words(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v1

    # invokes: Lcom/gen5w/launcher/render/KmPan;->say(Landroid/content/Context;Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/KmPan;->access$200(Landroid/content/Context;Ljava/lang/String;)V

    .line 65
    :cond_1f
    return-void
.end method
