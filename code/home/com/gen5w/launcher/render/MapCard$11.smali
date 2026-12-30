.class Lcom/gen5w/launcher/render/MapCard$11;
.super Ljava/lang/Object;
.source "MapCard.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/MapCard;->note(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/render/MapCard;

.field final synthetic val$s:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/render/MapCard;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 460
    iput-object p1, p0, Lcom/gen5w/launcher/render/MapCard$11;->this$0:Lcom/gen5w/launcher/render/MapCard;

    iput-object p2, p0, Lcom/gen5w/launcher/render/MapCard$11;->val$s:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 9

    .prologue
    .line 463
    :try_start_0
    new-instance v1, Ljava/io/File;

    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard$11;->this$0:Lcom/gen5w/launcher/render/MapCard;

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/MapCard;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    const-string v2, "km-map.txt"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 464
    new-instance v2, Ljava/io/FileWriter;

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v4

    const-wide/32 v6, 0x10000

    cmp-long v0, v4, v6

    if-gez v0, :cond_55

    const/4 v0, 0x1

    :goto_20
    invoke-direct {v2, v1, v0}, Ljava/io/FileWriter;-><init>(Ljava/io/File;Z)V

    .line 465
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v3, "MM-dd HH:mm:ss "

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v1, v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v3, Ljava/util/Date;

    invoke-direct {v3}, Ljava/util/Date;-><init>()V

    invoke-virtual {v1, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/gen5w/launcher/render/MapCard$11;->val$s:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/io/FileWriter;->write(Ljava/lang/String;)V

    .line 466
    invoke-virtual {v2}, Ljava/io/FileWriter;->close()V
    :try_end_54
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_54} :catch_57

    .line 468
    :goto_54
    return-void

    .line 464
    :cond_55
    const/4 v0, 0x0

    goto :goto_20

    .line 467
    :catch_57
    move-exception v0

    goto :goto_54
.end method
