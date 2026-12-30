.class Lcom/gen5w/launcher/EngineRemote$Panel$6;
.super Ljava/lang/Object;
.source "EngineRemote.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/EngineRemote$Panel;->slider(Landroid/widget/LinearLayout;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)Landroid/widget/SeekBar;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/EngineRemote$Panel;

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$out:Landroid/widget/TextView;

.field final synthetic val$unit:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/EngineRemote$Panel;Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 330
    iput-object p1, p0, Lcom/gen5w/launcher/EngineRemote$Panel$6;->this$0:Lcom/gen5w/launcher/EngineRemote$Panel;

    iput-object p2, p0, Lcom/gen5w/launcher/EngineRemote$Panel$6;->val$out:Landroid/widget/TextView;

    iput-object p3, p0, Lcom/gen5w/launcher/EngineRemote$Panel$6;->val$unit:Ljava/lang/String;

    iput-object p4, p0, Lcom/gen5w/launcher/EngineRemote$Panel$6;->val$key:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .registers 5

    .line 333
    iget-object p1, p0, Lcom/gen5w/launcher/EngineRemote$Panel$6;->val$out:Landroid/widget/TextView;

    const-string p3, " dB"

    iget-object v0, p0, Lcom/gen5w/launcher/EngineRemote$Panel$6;->val$unit:Ljava/lang/String;

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_23

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "+"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_16
    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lcom/gen5w/launcher/EngineRemote$Panel$6;->val$unit:Ljava/lang/String;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_29

    :cond_23
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    goto :goto_16

    :goto_29
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 2

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 4

    .line 342
    iget-object v0, p0, Lcom/gen5w/launcher/EngineRemote$Panel$6;->this$0:Lcom/gen5w/launcher/EngineRemote$Panel;

    # getter for: Lcom/gen5w/launcher/EngineRemote$Panel;->ctx:Landroid/content/Context;
    invoke-static {v0}, Lcom/gen5w/launcher/EngineRemote$Panel;->access$500(Lcom/gen5w/launcher/EngineRemote$Panel;)Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/gen5w/launcher/EngineRemote$Panel$6;->val$key:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result p1

    invoke-static {v0, v1, p1}, Lcom/gen5w/launcher/EngineRemote;->sendInt(Landroid/content/Context;Ljava/lang/String;I)V

    return-void
.end method
