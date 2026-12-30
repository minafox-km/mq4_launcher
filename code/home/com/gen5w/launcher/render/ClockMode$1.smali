.class Lcom/gen5w/launcher/render/ClockMode$1;
.super Ljava/lang/Object;
.source "ClockMode.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/ClockMode;->hook(Landroid/widget/TextView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 102
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 6

    .prologue
    const/4 v0, 0x0

    .line 104
    # getter for: Lcom/gen5w/launcher/render/ClockMode;->h24:Z
    invoke-static {}, Lcom/gen5w/launcher/render/ClockMode;->access$000()Z

    move-result v1

    if-nez v1, :cond_8

    const/4 v0, 0x1

    :cond_8
    # setter for: Lcom/gen5w/launcher/render/ClockMode;->h24:Z
    invoke-static {v0}, Lcom/gen5w/launcher/render/ClockMode;->access$002(Z)Z

    .line 106
    :try_start_b
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "km_center_ring"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 107
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "clock24"

    # getter for: Lcom/gen5w/launcher/render/ClockMode;->h24:Z
    invoke-static {}, Lcom/gen5w/launcher/render/ClockMode;->access$000()Z

    move-result v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_27
    .catch Ljava/lang/Throwable; {:try_start_b .. :try_end_27} :catch_4f

    .line 109
    :goto_27
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    # invokes: Lcom/gen5w/launcher/render/ClockMode;->format(Ljava/util/Date;)Ljava/lang/String;
    invoke-static {v0}, Lcom/gen5w/launcher/render/ClockMode;->access$100(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    .line 110
    # getter for: Lcom/gen5w/launcher/render/ClockMode;->lastViews:Ljava/util/List;
    invoke-static {}, Lcom/gen5w/launcher/render/ClockMode;->access$200()Ljava/util/List;

    move-result-object v0

    .line 111
    if-nez v0, :cond_37

    .line 115
    :cond_36
    return-void

    .line 112
    :cond_37
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_3b
    :goto_3b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_36

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 113
    instance-of v3, v0, Landroid/widget/TextView;

    if-eqz v3, :cond_3b

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_3b

    .line 108
    :catch_4f
    move-exception v0

    goto :goto_27
.end method
