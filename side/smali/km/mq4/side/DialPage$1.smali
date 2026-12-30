.class Lkm/mq4/side/DialPage$1;
.super Ljava/lang/Object;
.source "DialPage.java"

# interfaces
.implements Lkm/mq4/side/Deck$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkm/mq4/side/DialPage;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkm/mq4/side/DialPage;


# direct methods
.method constructor <init>(Lkm/mq4/side/DialPage;)V
    .registers 2

    .prologue
    .line 41
    iput-object p1, p0, Lkm/mq4/side/DialPage$1;->this$0:Lkm/mq4/side/DialPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPage(I)V
    .registers 4

    .prologue
    .line 43
    iget-object v0, p0, Lkm/mq4/side/DialPage$1;->this$0:Lkm/mq4/side/DialPage;

    # invokes: Lkm/mq4/side/DialPage;->prefs()Landroid/content/SharedPreferences;
    invoke-static {v0}, Lkm/mq4/side/DialPage;->access$000(Lkm/mq4/side/DialPage;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "dial"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 44
    if-eqz p1, :cond_17

    const-string v1, "gauge"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 45
    :cond_17
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 46
    iget-object v0, p0, Lkm/mq4/side/DialPage$1;->this$0:Lkm/mq4/side/DialPage;

    # invokes: Lkm/mq4/side/DialPage;->want()V
    invoke-static {v0}, Lkm/mq4/side/DialPage;->access$100(Lkm/mq4/side/DialPage;)V

    .line 47
    return-void
.end method
