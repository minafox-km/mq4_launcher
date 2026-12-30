.class Lcom/gen5w/launcher/render/KmTop$1;
.super Ljava/lang/Thread;
.source "KmTop.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/KmTop;->want(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$c:Landroid/content/Context;


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/content/Context;)V
    .registers 3

    .prologue
    .line 116
    iput-object p2, p0, Lcom/gen5w/launcher/render/KmTop$1;->val$c:Landroid/content/Context;

    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 119
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmTop$1;->val$c:Landroid/content/Context;

    # invokes: Lcom/gen5w/launcher/render/KmTop;->follow(Landroid/content/Context;)V
    invoke-static {v0}, Lcom/gen5w/launcher/render/KmTop;->access$000(Landroid/content/Context;)V

    .line 120
    return-void
.end method
