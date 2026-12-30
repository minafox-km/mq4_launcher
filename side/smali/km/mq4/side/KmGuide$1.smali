.class Lkm/mq4/side/KmGuide$1;
.super Ljava/lang/Thread;
.source "KmGuide.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkm/mq4/side/KmGuide;->want(Landroid/view/View;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 115
    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 1

    .prologue
    .line 118
    # invokes: Lkm/mq4/side/KmGuide;->follow(Ljava/lang/Thread;)V
    invoke-static {p0}, Lkm/mq4/side/KmGuide;->access$000(Ljava/lang/Thread;)V

    .line 119
    return-void
.end method
