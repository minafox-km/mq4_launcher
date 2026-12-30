.class Lcom/gen5w/launcher/svc/KmPhone$2;
.super Ljava/lang/Object;
.source "KmPhone.java"

# interfaces
.implements Lcom/gen5w/launcher/svc/KmCaller$Told;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/svc/KmPhone;->step(JLcom/gen5w/launcher/svc/KmCall$Top;Lcom/gen5w/launcher/svc/KmCall$Top;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 296
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public name(Ljava/lang/String;J)V
    .registers 8

    .prologue
    .line 299
    # getter for: Lcom/gen5w/launcher/svc/KmPhone;->SMALL:Lcom/gen5w/launcher/svc/KmPhone$Small;
    invoke-static {}, Lcom/gen5w/launcher/svc/KmPhone;->access$500()Lcom/gen5w/launcher/svc/KmPhone$Small;

    move-result-object v0

    iget-boolean v0, v0, Lcom/gen5w/launcher/svc/KmPhone$Small;->asking:Z

    if-eqz v0, :cond_2f

    .line 300
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-wide/16 v2, 0x0

    cmp-long v0, p2, v2

    if-nez v0, :cond_30

    const-string v0, "name|"

    :goto_15
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    # invokes: Lcom/gen5w/launcher/svc/KmPhone;->send(Ljava/lang/String;)V
    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmPhone;->access$600(Ljava/lang/String;)V

    .line 301
    const-wide/16 v0, 0x5dc

    invoke-static {v0, v1}, Lcom/gen5w/launcher/svc/KmPhone;->quiet(J)V

    .line 303
    :cond_2f
    return-void

    .line 300
    :cond_30
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "num|"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "|"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_15
.end method
