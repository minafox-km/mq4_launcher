.class Lcom/gen5w/launcher/ThemedSettingsLabOverlay$9;
.super Ljava/lang/Object;
.source "ThemedSettingsLabOverlay.java"

# interfaces
.implements Lcom/gen5w/launcher/ipc/SwitcherClient$SimpleCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->launchEntry(Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/ThemedSettingsLabOverlay;

.field final synthetic val$label:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/ThemedSettingsLabOverlay;Ljava/lang/String;)V
    .registers 3

    .line 646
    iput-object p1, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$9;->this$0:Lcom/gen5w/launcher/ThemedSettingsLabOverlay;

    iput-object p2, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$9;->val$label:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResult(ZLjava/lang/String;)V
    .registers 6

    .line 649
    iget-object v0, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$9;->this$0:Lcom/gen5w/launcher/ThemedSettingsLabOverlay;

    # getter for: Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->launchLogView:Landroid/widget/TextView;
    invoke-static {v0}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->access$1200(Lcom/gen5w/launcher/ThemedSettingsLabOverlay;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$9;->val$label:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " -> [ROOT am] "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_1a

    const-string p1, "OK: "

    goto :goto_1c

    :cond_1a
    const-string p1, "ERR: "

    :goto_1c
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
