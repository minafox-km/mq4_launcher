.class final Lcom/gen5w/launcher/EngineRemote;
.super Ljava/lang/Object;
.source "EngineRemote.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/EngineRemote$Panel;,
        Lcom/gen5w/launcher/EngineRemote$Led;
    }
.end annotation


# static fields
.field static final ACTION_CMD:Ljava/lang/String; = "com.mq4.sidewidget.ENGINE_CMD"

.field static final ACTION_QUERY:Ljava/lang/String; = "com.mq4.sidewidget.ENGINE_QUERY"

.field static final ACTION_STATE:Ljava/lang/String; = "com.mq4.sidewidget.ENGINE_STATE"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static query(Landroid/content/Context;)V
    .registers 3

    .line 31
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.mq4.sidewidget.ENGINE_QUERY"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method

.method static sendBool(Landroid/content/Context;Ljava/lang/String;Z)V
    .registers 5

    .line 35
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.mq4.sidewidget.ENGINE_CMD"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method

.method static sendInt(Landroid/content/Context;Ljava/lang/String;I)V
    .registers 5

    .line 39
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.mq4.sidewidget.ENGINE_CMD"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method

.method static sendStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 43
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.mq4.sidewidget.ENGINE_CMD"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method
