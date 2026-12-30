.class Lkm/mq4/side/CarPage$1;
.super Ljava/lang/Object;
.source "CarPage.java"

# interfaces
.implements Lkm/mq4/side/Deck$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkm/mq4/side/CarPage;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkm/mq4/side/CarPage;


# direct methods
.method constructor <init>(Lkm/mq4/side/CarPage;)V
    .registers 2

    .prologue
    .line 87
    iput-object p1, p0, Lkm/mq4/side/CarPage$1;->this$0:Lkm/mq4/side/CarPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPage(I)V
    .registers 4

    .prologue
    .line 88
    iget-object v0, p0, Lkm/mq4/side/CarPage$1;->this$0:Lkm/mq4/side/CarPage;

    # invokes: Lkm/mq4/side/CarPage;->prefs()Landroid/content/SharedPreferences;
    invoke-static {v0}, Lkm/mq4/side/CarPage;->access$000(Lkm/mq4/side/CarPage;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "car"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method
