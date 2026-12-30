.class Lcom/gen5w/launcher/svc/KmRoad$4;
.super Ljava/lang/Thread;
.source "KmRoad.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/svc/KmRoad;->watch()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 156
    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 1

    .prologue
    .line 159
    # invokes: Lcom/gen5w/launcher/svc/KmRoad;->loop()V
    invoke-static {}, Lcom/gen5w/launcher/svc/KmRoad;->access$700()V

    .line 160
    return-void
.end method
