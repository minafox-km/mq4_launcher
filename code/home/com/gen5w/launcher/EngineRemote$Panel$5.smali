.class Lcom/gen5w/launcher/EngineRemote$Panel$5;
.super Ljava/lang/Object;
.source "EngineRemote.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/EngineRemote$Panel;->seg(Landroid/widget/LinearLayout;Ljava/lang/String;)[Landroid/widget/TextView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/EngineRemote$Panel;

.field final synthetic val$btns:[Landroid/widget/TextView;

.field final synthetic val$k:Ljava/lang/String;

.field final synthetic val$key:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/EngineRemote$Panel;[Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 293
    iput-object p1, p0, Lcom/gen5w/launcher/EngineRemote$Panel$5;->this$0:Lcom/gen5w/launcher/EngineRemote$Panel;

    iput-object p2, p0, Lcom/gen5w/launcher/EngineRemote$Panel$5;->val$btns:[Landroid/widget/TextView;

    iput-object p3, p0, Lcom/gen5w/launcher/EngineRemote$Panel$5;->val$k:Ljava/lang/String;

    iput-object p4, p0, Lcom/gen5w/launcher/EngineRemote$Panel$5;->val$key:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 296
    iget-object p1, p0, Lcom/gen5w/launcher/EngineRemote$Panel$5;->this$0:Lcom/gen5w/launcher/EngineRemote$Panel;

    iget-object v0, p0, Lcom/gen5w/launcher/EngineRemote$Panel$5;->val$btns:[Landroid/widget/TextView;

    iget-object v1, p0, Lcom/gen5w/launcher/EngineRemote$Panel$5;->val$k:Ljava/lang/String;

    # invokes: Lcom/gen5w/launcher/EngineRemote$Panel;->paintSeg([Landroid/widget/TextView;Ljava/lang/String;)V
    invoke-static {p1, v0, v1}, Lcom/gen5w/launcher/EngineRemote$Panel;->access$900(Lcom/gen5w/launcher/EngineRemote$Panel;[Landroid/widget/TextView;Ljava/lang/String;)V

    .line 297
    iget-object p1, p0, Lcom/gen5w/launcher/EngineRemote$Panel$5;->this$0:Lcom/gen5w/launcher/EngineRemote$Panel;

    # getter for: Lcom/gen5w/launcher/EngineRemote$Panel;->ctx:Landroid/content/Context;
    invoke-static {p1}, Lcom/gen5w/launcher/EngineRemote$Panel;->access$500(Lcom/gen5w/launcher/EngineRemote$Panel;)Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/gen5w/launcher/EngineRemote$Panel$5;->val$key:Ljava/lang/String;

    iget-object v1, p0, Lcom/gen5w/launcher/EngineRemote$Panel$5;->val$k:Ljava/lang/String;

    invoke-static {p1, v0, v1}, Lcom/gen5w/launcher/EngineRemote;->sendStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
