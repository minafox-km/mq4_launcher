.class Lcom/gen5w/launcher/render/KmDial$1;
.super Ljava/lang/Thread;
.source "KmDial.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/KmDial;->start(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 87
    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 1

    .prologue
    .line 90
    # invokes: Lcom/gen5w/launcher/render/KmDial;->follow()V
    invoke-static {}, Lcom/gen5w/launcher/render/KmDial;->access$000()V

    .line 91
    return-void
.end method
