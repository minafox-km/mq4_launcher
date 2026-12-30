.class Lcom/gen5w/launcher/render/ObdPage$9;
.super Ljava/lang/Thread;
.source "ObdPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/ObdPage;->again(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 962
    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 963
    const v0, 0xbad6

    const/16 v1, 0x3e8

    # invokes: Lcom/gen5w/launcher/render/ObdPage;->talk(II)Ljava/lang/String;
    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/ObdPage;->access$3100(II)Ljava/lang/String;

    return-void
.end method
