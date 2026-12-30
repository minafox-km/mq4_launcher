.class Lcom/gen5w/launcher/render/KmWeather$3;
.super Ljava/lang/Object;
.source "KmWeather.java"

# interfaces
.implements Lcom/gen5w/launcher/ipc/SwitcherClient$SimpleCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/KmWeather;->root(Landroid/content/Context;Ljava/util/List;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$at:I

.field final synthetic val$c:Landroid/content/Context;

.field final synthetic val$s:Ljava/lang/String;

.field final synthetic val$screens:Ljava/util/List;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/util/List;I)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 156
    iput-object p1, p0, Lcom/gen5w/launcher/render/KmWeather$3;->val$c:Landroid/content/Context;

    iput-object p2, p0, Lcom/gen5w/launcher/render/KmWeather$3;->val$s:Ljava/lang/String;

    iput-object p3, p0, Lcom/gen5w/launcher/render/KmWeather$3;->val$screens:Ljava/util/List;

    iput p4, p0, Lcom/gen5w/launcher/render/KmWeather$3;->val$at:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResult(ZLjava/lang/String;)V
    .registers 6

    .prologue
    .line 158
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWeather$3;->val$c:Landroid/content/Context;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "root "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/gen5w/launcher/render/KmWeather$3;->val$s:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ": "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    # invokes: Lcom/gen5w/launcher/render/KmWeather;->note(Landroid/content/Context;Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/KmWeather;->access$000(Landroid/content/Context;Ljava/lang/String;)V

    .line 159
    if-nez p1, :cond_3c

    # getter for: Lcom/gen5w/launcher/render/KmWeather;->main:Landroid/os/Handler;
    invoke-static {}, Lcom/gen5w/launcher/render/KmWeather;->access$200()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/gen5w/launcher/render/KmWeather$3$1;

    invoke-direct {v1, p0}, Lcom/gen5w/launcher/render/KmWeather$3$1;-><init>(Lcom/gen5w/launcher/render/KmWeather$3;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 162
    :cond_3c
    return-void
.end method
