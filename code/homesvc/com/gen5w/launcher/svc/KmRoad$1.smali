.class Lcom/gen5w/launcher/svc/KmRoad$1;
.super Ljava/lang/Object;
.source "KmRoad.java"

# interfaces
.implements Lcom/gen5w/launcher/svc/KmAsk$Home;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/svc/KmRoad;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public call()Z
    .registers 2

    .prologue
    .line 46
    invoke-static {}, Lcom/gen5w/launcher/svc/KmCall;->calling()Z

    move-result v0

    return v0
.end method

.method public leave(ZLjava/lang/String;)V
    .registers 4

    .prologue
    .line 41
    if-eqz p1, :cond_8

    const-string v0, "sys.km.back"

    :goto_4
    invoke-static {v0, p2}, Lcom/gen5w/launcher/svc/KmFast;->prop(Ljava/lang/String;Ljava/lang/String;)V

    .line 42
    return-void

    .line 41
    :cond_8
    const-string v0, "sys.km.may"

    goto :goto_4
.end method

.method public send(Ljava/lang/String;)Z
    .registers 3

    .prologue
    .line 36
    # invokes: Lcom/gen5w/launcher/svc/KmRoad;->home(Ljava/lang/String;)Z
    invoke-static {p1}, Lcom/gen5w/launcher/svc/KmRoad;->access$000(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method
