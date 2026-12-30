.class Lcom/gen5w/launcher/render/KmWeather$3$1;
.super Ljava/lang/Object;
.source "KmWeather.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/KmWeather$3;->onResult(ZLjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/render/KmWeather$3;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/render/KmWeather$3;)V
    .registers 2

    .prologue
    .line 159
    iput-object p1, p0, Lcom/gen5w/launcher/render/KmWeather$3$1;->this$0:Lcom/gen5w/launcher/render/KmWeather$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 160
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWeather$3$1;->this$0:Lcom/gen5w/launcher/render/KmWeather$3;

    iget-object v0, v0, Lcom/gen5w/launcher/render/KmWeather$3;->val$c:Landroid/content/Context;

    iget-object v1, p0, Lcom/gen5w/launcher/render/KmWeather$3$1;->this$0:Lcom/gen5w/launcher/render/KmWeather$3;

    iget-object v1, v1, Lcom/gen5w/launcher/render/KmWeather$3;->val$screens:Ljava/util/List;

    iget-object v2, p0, Lcom/gen5w/launcher/render/KmWeather$3$1;->this$0:Lcom/gen5w/launcher/render/KmWeather$3;

    iget v2, v2, Lcom/gen5w/launcher/render/KmWeather$3;->val$at:I

    add-int/lit8 v2, v2, 0x1

    # invokes: Lcom/gen5w/launcher/render/KmWeather;->root(Landroid/content/Context;Ljava/util/List;I)V
    invoke-static {v0, v1, v2}, Lcom/gen5w/launcher/render/KmWeather;->access$100(Landroid/content/Context;Ljava/util/List;I)V

    return-void
.end method
