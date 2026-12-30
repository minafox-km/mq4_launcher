.class Lcom/gen5w/launcher/svc/KmPath$1;
.super Ljava/lang/Thread;
.source "KmPath.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/svc/KmPath;->want()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 28
    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 1

    .prologue
    .line 31
    # invokes: Lcom/gen5w/launcher/svc/KmPath;->follow()V
    invoke-static {}, Lcom/gen5w/launcher/svc/KmPath;->access$000()V

    .line 32
    return-void
.end method
