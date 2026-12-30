.class Lcom/gen5w/launcher/render/RpmMode$3;
.super Ljava/lang/Thread;
.source "RpmMode.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/RpmMode;->startPoller()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 311
    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v6, 0x0

    .line 315
    :cond_3
    :goto_3
    :try_start_3
    # getter for: Lcom/gen5w/launcher/render/RpmMode;->ALL:Lcom/gen5w/launcher/render/Live;
    invoke-static {}, Lcom/gen5w/launcher/render/RpmMode;->access$100()Lcom/gen5w/launcher/render/Live;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/Live;->all()Ljava/util/List;

    move-result-object v3

    .line 316
    # getter for: Lcom/gen5w/launcher/render/RpmMode;->rpm:Z
    invoke-static {}, Lcom/gen5w/launcher/render/RpmMode;->access$200()Z

    move-result v0

    if-eqz v0, :cond_70

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_70

    invoke-static {}, Lcom/gen5w/launcher/render/RpmMode;->visible()Z

    move-result v0

    if-eqz v0, :cond_70

    sget-boolean v0, Lcom/gen5w/launcher/render/AnalogClock;->showing:Z

    if-nez v0, :cond_70

    move v0, v1

    .line 317
    :goto_22
    if-eqz v0, :cond_72

    const-wide/16 v4, 0x64

    :goto_26
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V

    .line 318
    if-eqz v0, :cond_3

    .line 319
    # invokes: Lcom/gen5w/launcher/render/RpmMode;->read()F
    invoke-static {}, Lcom/gen5w/launcher/render/RpmMode;->access$300()F

    move-result v4

    .line 320
    cmpg-float v0, v4, v6

    if-gez v0, :cond_75

    # getter for: Lcom/gen5w/launcher/render/RpmMode;->rpmTarget:F
    invoke-static {}, Lcom/gen5w/launcher/render/RpmMode;->access$400()F

    move-result v0

    :goto_37
    # setter for: Lcom/gen5w/launcher/render/RpmMode;->rpmTarget:F
    invoke-static {v0}, Lcom/gen5w/launcher/render/RpmMode;->access$402(F)F

    .line 321
    cmpl-float v0, v4, v6

    if-ltz v0, :cond_87

    move v0, v1

    :goto_3f
    # setter for: Lcom/gen5w/launcher/render/RpmMode;->hasRpm:Z
    invoke-static {v0}, Lcom/gen5w/launcher/render/RpmMode;->access$502(Z)Z

    .line 322
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    # invokes: Lcom/gen5w/launcher/render/RpmMode;->changed(Landroid/view/View;)Z
    invoke-static {v0}, Lcom/gen5w/launcher/render/RpmMode;->access$600(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_58
    :goto_58
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gen5w/launcher/render/CircularRingGaugeView;

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/CircularRingGaugeView;->isShown()Z

    move-result v4

    if-eqz v4, :cond_58

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/CircularRingGaugeView;->postInvalidate()V

    goto :goto_58

    .line 323
    :catch_6e
    move-exception v0

    .line 324
    return-void

    :cond_70
    move v0, v2

    .line 316
    goto :goto_22

    .line 317
    :cond_72
    const-wide/16 v4, 0x2bc

    goto :goto_26

    .line 320
    :cond_75
    # getter for: Lcom/gen5w/launcher/render/RpmMode;->hasRpm:Z
    invoke-static {}, Lcom/gen5w/launcher/render/RpmMode;->access$500()Z

    move-result v0

    if-eqz v0, :cond_84

    # getter for: Lcom/gen5w/launcher/render/RpmMode;->rpmTarget:F
    invoke-static {}, Lcom/gen5w/launcher/render/RpmMode;->access$400()F

    move-result v0

    :goto_7f
    invoke-static {v4, v0}, Lcom/gen5w/launcher/render/RpmMode;->tens(FF)F
    :try_end_82
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_82} :catch_6e
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_82} :catch_89

    move-result v0

    goto :goto_37

    :cond_84
    const/high16 v0, -0x40800000    # -1.0f

    goto :goto_7f

    :cond_87
    move v0, v2

    .line 321
    goto :goto_3f

    .line 325
    :catch_89
    move-exception v0

    goto/16 :goto_3
.end method
