.class Lcom/gen5w/launcher/EngineRemote$Panel$4;
.super Ljava/lang/Object;
.source "EngineRemote.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/EngineRemote$Panel;-><init>(Landroid/content/Context;ILjava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/EngineRemote$Panel;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/EngineRemote$Panel;)V
    .registers 2

    .line 180
    iput-object p1, p0, Lcom/gen5w/launcher/EngineRemote$Panel$4;->this$0:Lcom/gen5w/launcher/EngineRemote$Panel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .line 183
    iget-object p1, p0, Lcom/gen5w/launcher/EngineRemote$Panel$4;->this$0:Lcom/gen5w/launcher/EngineRemote$Panel;

    iget-object v0, p0, Lcom/gen5w/launcher/EngineRemote$Panel$4;->this$0:Lcom/gen5w/launcher/EngineRemote$Panel;

    # getter for: Lcom/gen5w/launcher/EngineRemote$Panel;->popOn:Z
    invoke-static {v0}, Lcom/gen5w/launcher/EngineRemote$Panel;->access$600(Lcom/gen5w/launcher/EngineRemote$Panel;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    # setter for: Lcom/gen5w/launcher/EngineRemote$Panel;->popOn:Z
    invoke-static {p1, v0}, Lcom/gen5w/launcher/EngineRemote$Panel;->access$602(Lcom/gen5w/launcher/EngineRemote$Panel;Z)Z

    .line 184
    iget-object p1, p0, Lcom/gen5w/launcher/EngineRemote$Panel$4;->this$0:Lcom/gen5w/launcher/EngineRemote$Panel;

    iget-object v0, p0, Lcom/gen5w/launcher/EngineRemote$Panel$4;->this$0:Lcom/gen5w/launcher/EngineRemote$Panel;

    # getter for: Lcom/gen5w/launcher/EngineRemote$Panel;->popSw:Landroid/widget/TextView;
    invoke-static {v0}, Lcom/gen5w/launcher/EngineRemote$Panel;->access$700(Lcom/gen5w/launcher/EngineRemote$Panel;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/gen5w/launcher/EngineRemote$Panel$4;->this$0:Lcom/gen5w/launcher/EngineRemote$Panel;

    # getter for: Lcom/gen5w/launcher/EngineRemote$Panel;->popBody:Landroid/widget/LinearLayout;
    invoke-static {v1}, Lcom/gen5w/launcher/EngineRemote$Panel;->access$800(Lcom/gen5w/launcher/EngineRemote$Panel;)Landroid/widget/LinearLayout;

    move-result-object v1

    iget-object v2, p0, Lcom/gen5w/launcher/EngineRemote$Panel$4;->this$0:Lcom/gen5w/launcher/EngineRemote$Panel;

    # getter for: Lcom/gen5w/launcher/EngineRemote$Panel;->popOn:Z
    invoke-static {v2}, Lcom/gen5w/launcher/EngineRemote$Panel;->access$600(Lcom/gen5w/launcher/EngineRemote$Panel;)Z

    move-result v2

    # invokes: Lcom/gen5w/launcher/EngineRemote$Panel;->paintSw(Landroid/widget/TextView;Landroid/widget/LinearLayout;Z)V
    invoke-static {p1, v0, v1, v2}, Lcom/gen5w/launcher/EngineRemote$Panel;->access$400(Lcom/gen5w/launcher/EngineRemote$Panel;Landroid/widget/TextView;Landroid/widget/LinearLayout;Z)V

    .line 185
    iget-object p1, p0, Lcom/gen5w/launcher/EngineRemote$Panel$4;->this$0:Lcom/gen5w/launcher/EngineRemote$Panel;

    # getter for: Lcom/gen5w/launcher/EngineRemote$Panel;->ctx:Landroid/content/Context;
    invoke-static {p1}, Lcom/gen5w/launcher/EngineRemote$Panel;->access$500(Lcom/gen5w/launcher/EngineRemote$Panel;)Landroid/content/Context;

    move-result-object p1

    const-string v0, "pop_on"

    iget-object v1, p0, Lcom/gen5w/launcher/EngineRemote$Panel$4;->this$0:Lcom/gen5w/launcher/EngineRemote$Panel;

    # getter for: Lcom/gen5w/launcher/EngineRemote$Panel;->popOn:Z
    invoke-static {v1}, Lcom/gen5w/launcher/EngineRemote$Panel;->access$600(Lcom/gen5w/launcher/EngineRemote$Panel;)Z

    move-result v1

    invoke-static {p1, v0, v1}, Lcom/gen5w/launcher/EngineRemote;->sendBool(Landroid/content/Context;Ljava/lang/String;Z)V

    return-void
.end method
