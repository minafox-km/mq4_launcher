.class Lcom/gen5w/launcher/svc/HomeSwitcher$4;
.super Ljava/lang/Object;
.source "HomeSwitcher.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/svc/HomeSwitcher;->syncModApkIfNeededAsync()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

.field final synthetic val$apk:Ljava/io/File;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/svc/HomeSwitcher;Ljava/io/File;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 1113
    iput-object p1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$4;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    iput-object p2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$4;->val$apk:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 1117
    :try_start_2
    iget-object v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$4;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    # getter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->pmHelper:Lcom/gen5w/launcher/svc/PreferredHomeHelper;
    invoke-static {v2}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$400(Lcom/gen5w/launcher/svc/HomeSwitcher;)Lcom/gen5w/launcher/svc/PreferredHomeHelper;

    move-result-object v2

    const-string v3, "com.gen5w.launcher"

    invoke-virtual {v2, v3}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->getPackageVersionCode(Ljava/lang/String;)I

    move-result v2

    .line 1118
    iget-object v3, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$4;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    iget-object v4, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$4;->val$apk:Ljava/io/File;

    # invokes: Lcom/gen5w/launcher/svc/HomeSwitcher;->needsApkSync(Ljava/io/File;)Z
    invoke-static {v3, v4}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$900(Lcom/gen5w/launcher/svc/HomeSwitcher;Ljava/io/File;)Z

    move-result v3

    if-eqz v3, :cond_10d

    .line 1119
    iget-object v3, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$4;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    # invokes: Lcom/gen5w/launcher/svc/HomeSwitcher;->isCustomHomePreferred()Z
    invoke-static {v3}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$1000(Lcom/gen5w/launcher/svc/HomeSwitcher;)Z

    move-result v3

    .line 1120
    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "[HomeSwitcher] syncing Gen5WLauncher APK ("

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " -> "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v5, 0x27

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, ")"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1121
    iget-object v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$4;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    # operator++ for: Lcom/gen5w/launcher/svc/HomeSwitcher;->apkTries:I
    invoke-static {v2}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$1108(Lcom/gen5w/launcher/svc/HomeSwitcher;)I

    .line 1122
    iget-object v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$4;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    # getter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->pmHelper:Lcom/gen5w/launcher/svc/PreferredHomeHelper;
    invoke-static {v2}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$400(Lcom/gen5w/launcher/svc/HomeSwitcher;)Lcom/gen5w/launcher/svc/PreferredHomeHelper;

    move-result-object v2

    iget-object v4, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$4;->val$apk:Ljava/io/File;

    invoke-virtual {v2, v4}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->installApkReplace(Ljava/io/File;)Z

    move-result v2

    .line 1123
    if-eqz v2, :cond_113

    const-string v4, "com.gen5w.launcher"

    invoke-static {v4}, Lcom/gen5w/launcher/svc/KmKeep;->back(Ljava/lang/String;)Z

    iget-object v4, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$4;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    # getter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->pmHelper:Lcom/gen5w/launcher/svc/PreferredHomeHelper;
    invoke-static {v4}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$400(Lcom/gen5w/launcher/svc/HomeSwitcher;)Lcom/gen5w/launcher/svc/PreferredHomeHelper;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "MQ4 \ud648\ub7f0\ucc98 "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$4;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    # invokes: Lcom/gen5w/launcher/svc/HomeSwitcher;->packageVersion()Ljava/lang/String;
    invoke-static {v6}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$1200(Lcom/gen5w/launcher/svc/HomeSwitcher;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " \uc5c5\ub370\uc774\ud2b8 \uc644\ub8cc"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->showToast(Ljava/lang/String;)V

    .line 1125
    :cond_83
    :goto_83
    if-eqz v2, :cond_10d

    .line 1128
    iget-object v4, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$4;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    monitor-enter v4
    :try_end_88
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_88} :catch_12a
    .catchall {:try_start_2 .. :try_end_88} :catchall_151

    .line 1129
    :try_start_88
    iget-object v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$4;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    # getter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->procWatch:Lcom/gen5w/launcher/svc/ProcessWatchHelper;
    invoke-static {v2}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$1300(Lcom/gen5w/launcher/svc/HomeSwitcher;)Lcom/gen5w/launcher/svc/ProcessWatchHelper;

    move-result-object v2

    invoke-virtual {v2}, Lcom/gen5w/launcher/svc/ProcessWatchHelper;->resetWatch()V

    .line 1130
    if-nez v3, :cond_bd

    iget-object v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$4;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    .line 1131
    # getter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;
    invoke-static {v2}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$500(Lcom/gen5w/launcher/svc/HomeSwitcher;)Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    move-result-object v2

    iget-boolean v2, v2, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->homeEnabled:Z

    if-eqz v2, :cond_149

    iget-object v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$4;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    # getter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;
    invoke-static {v2}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$500(Lcom/gen5w/launcher/svc/HomeSwitcher;)Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    move-result-object v2

    iget-boolean v2, v2, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->userChoseStock:Z

    if-nez v2, :cond_149

    iget-object v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$4;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    # getter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;
    invoke-static {v2}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$500(Lcom/gen5w/launcher/svc/HomeSwitcher;)Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    move-result-object v2

    iget-object v2, v2, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->trippedReason:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_149

    iget-object v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$4;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    .line 1132
    # invokes: Lcom/gen5w/launcher/svc/HomeSwitcher;->isAutoActivateAllowedByModSetting()Z
    invoke-static {v2}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$1400(Lcom/gen5w/launcher/svc/HomeSwitcher;)Z

    move-result v2

    if-eqz v2, :cond_149

    :cond_bd
    move v2, v0

    .line 1133
    :goto_be
    if-nez v2, :cond_14c

    iget-object v3, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$4;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    .line 1134
    # getter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;
    invoke-static {v3}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$500(Lcom/gen5w/launcher/svc/HomeSwitcher;)Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    move-result-object v3

    iget-boolean v3, v3, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->userChoseStock:Z

    if-nez v3, :cond_14c

    iget-object v3, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$4;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    .line 1135
    # getter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;
    invoke-static {v3}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$500(Lcom/gen5w/launcher/svc/HomeSwitcher;)Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    move-result-object v3

    iget-object v3, v3, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->trippedReason:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_14c

    .line 1136
    :goto_d8
    monitor-exit v4
    :try_end_d9
    .catchall {:try_start_88 .. :try_end_d9} :catchall_14e

    .line 1137
    if-eqz v2, :cond_15b

    .line 1138
    :try_start_db
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$4;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    # getter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->pmHelper:Lcom/gen5w/launcher/svc/PreferredHomeHelper;
    invoke-static {v0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$400(Lcom/gen5w/launcher/svc/HomeSwitcher;)Lcom/gen5w/launcher/svc/PreferredHomeHelper;

    move-result-object v0

    sget-object v2, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->CUSTOM_HOME:Landroid/content/ComponentName;

    invoke-virtual {v0, v2}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->setPreferredHome(Landroid/content/ComponentName;)Z

    move-result v0

    if-eqz v0, :cond_10d

    .line 1139
    iget-object v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$4;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    monitor-enter v2
    :try_end_ec
    .catch Ljava/lang/Throwable; {:try_start_db .. :try_end_ec} :catch_12a
    .catchall {:try_start_db .. :try_end_ec} :catchall_151

    .line 1140
    :try_start_ec
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$4;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    # getter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->procWatch:Lcom/gen5w/launcher/svc/ProcessWatchHelper;
    invoke-static {v0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$1300(Lcom/gen5w/launcher/svc/HomeSwitcher;)Lcom/gen5w/launcher/svc/ProcessWatchHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gen5w/launcher/svc/ProcessWatchHelper;->resetWatch()V

    .line 1141
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$4;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    const/4 v3, 0x0

    # setter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->chooserArmed:Z
    invoke-static {v0, v3}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$1502(Lcom/gen5w/launcher/svc/HomeSwitcher;Z)Z

    .line 1142
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$4;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    const/4 v3, 0x0

    # setter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->needsInitialChooserReset:Z
    invoke-static {v0, v3}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$1602(Lcom/gen5w/launcher/svc/HomeSwitcher;Z)Z

    .line 1143
    monitor-exit v2
    :try_end_102
    .catchall {:try_start_ec .. :try_end_102} :catchall_158

    .line 1144
    :try_start_102
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$4;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    # getter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->pmHelper:Lcom/gen5w/launcher/svc/PreferredHomeHelper;
    invoke-static {v0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$400(Lcom/gen5w/launcher/svc/HomeSwitcher;)Lcom/gen5w/launcher/svc/PreferredHomeHelper;

    move-result-object v0

    sget-object v2, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->CUSTOM_HOME:Landroid/content/ComponentName;

    invoke-virtual {v0, v2}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->bringHomeToFront(Landroid/content/ComponentName;)Z
    :try_end_10d
    .catch Ljava/lang/Throwable; {:try_start_102 .. :try_end_10d} :catch_12a
    .catchall {:try_start_102 .. :try_end_10d} :catchall_151

    .line 1161
    :cond_10d
    :goto_10d
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$4;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    # setter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->apkSyncInProgress:Z
    invoke-static {v0, v1}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$2002(Lcom/gen5w/launcher/svc/HomeSwitcher;Z)Z

    .line 1163
    :goto_112
    return-void

    .line 1124
    :cond_113
    :try_start_113
    iget-object v4, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$4;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    # getter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->apkTries:I
    invoke-static {v4}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$1100(Lcom/gen5w/launcher/svc/HomeSwitcher;)I

    move-result v4

    const/16 v5, 0x8

    if-ne v4, v5, :cond_83

    iget-object v4, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$4;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    # getter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->pmHelper:Lcom/gen5w/launcher/svc/PreferredHomeHelper;
    invoke-static {v4}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$400(Lcom/gen5w/launcher/svc/HomeSwitcher;)Lcom/gen5w/launcher/svc/PreferredHomeHelper;

    move-result-object v4

    const-string v5, "MQ4 \ud648\ub7f0\ucc98: \uc571 \uc5c5\ub370\uc774\ud2b8\ub97c \ubabb \ud588\uc5b4\uc694. \uc7ac\ubd80\ud305\ud574 \uc8fc\uc138\uc694"

    invoke-virtual {v4, v5}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->showToast(Ljava/lang/String;)V
    :try_end_128
    .catch Ljava/lang/Throwable; {:try_start_113 .. :try_end_128} :catch_12a
    .catchall {:try_start_113 .. :try_end_128} :catchall_151

    goto/16 :goto_83

    .line 1158
    :catch_12a
    move-exception v0

    .line 1159
    :try_start_12b
    sget-object v2, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[HomeSwitcher] syncModApkIfNeeded error: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_143
    .catchall {:try_start_12b .. :try_end_143} :catchall_151

    .line 1161
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$4;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    # setter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->apkSyncInProgress:Z
    invoke-static {v0, v1}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$2002(Lcom/gen5w/launcher/svc/HomeSwitcher;Z)Z

    goto :goto_112

    :cond_149
    move v2, v1

    .line 1132
    goto/16 :goto_be

    :cond_14c
    move v0, v1

    .line 1135
    goto :goto_d8

    .line 1136
    :catchall_14e
    move-exception v0

    :try_start_14f
    monitor-exit v4
    :try_end_150
    .catchall {:try_start_14f .. :try_end_150} :catchall_14e

    :try_start_150
    throw v0
    :try_end_151
    .catch Ljava/lang/Throwable; {:try_start_150 .. :try_end_151} :catch_12a
    .catchall {:try_start_150 .. :try_end_151} :catchall_151

    .line 1161
    :catchall_151
    move-exception v0

    iget-object v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$4;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    # setter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->apkSyncInProgress:Z
    invoke-static {v2, v1}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$2002(Lcom/gen5w/launcher/svc/HomeSwitcher;Z)Z

    .line 1162
    throw v0

    .line 1143
    :catchall_158
    move-exception v0

    :try_start_159
    monitor-exit v2
    :try_end_15a
    .catchall {:try_start_159 .. :try_end_15a} :catchall_158

    :try_start_15a
    throw v0

    .line 1146
    :cond_15b
    if-eqz v0, :cond_10d

    .line 1147
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$4;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    # getter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->pmHelper:Lcom/gen5w/launcher/svc/PreferredHomeHelper;
    invoke-static {v0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$400(Lcom/gen5w/launcher/svc/HomeSwitcher;)Lcom/gen5w/launcher/svc/PreferredHomeHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->clearHomePreferredActivities()Z

    move-result v0

    .line 1148
    iget-object v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$4;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    monitor-enter v2
    :try_end_16a
    .catch Ljava/lang/Throwable; {:try_start_15a .. :try_end_16a} :catch_12a
    .catchall {:try_start_15a .. :try_end_16a} :catchall_151

    .line 1149
    :try_start_16a
    iget-object v3, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$4;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    # setter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->chooserReady:Z
    invoke-static {v3, v0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$1702(Lcom/gen5w/launcher/svc/HomeSwitcher;Z)Z

    .line 1150
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$4;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    const/4 v3, 0x0

    # setter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->chooserRetries:I
    invoke-static {v0, v3}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$1802(Lcom/gen5w/launcher/svc/HomeSwitcher;I)I

    .line 1151
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$4;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    # setter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->lastChooserRetryMs:J
    invoke-static {v0, v4, v5}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$1902(Lcom/gen5w/launcher/svc/HomeSwitcher;J)J

    .line 1152
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$4;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    const/4 v3, 0x1

    # setter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->chooserArmed:Z
    invoke-static {v0, v3}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$1502(Lcom/gen5w/launcher/svc/HomeSwitcher;Z)Z

    .line 1153
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$4;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    const/4 v3, 0x0

    # setter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->needsInitialChooserReset:Z
    invoke-static {v0, v3}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$1602(Lcom/gen5w/launcher/svc/HomeSwitcher;Z)Z

    .line 1154
    monitor-exit v2

    goto :goto_10d

    :catchall_18c
    move-exception v0

    monitor-exit v2
    :try_end_18e
    .catchall {:try_start_16a .. :try_end_18e} :catchall_18c

    :try_start_18e
    throw v0
    :try_end_18f
    .catch Ljava/lang/Throwable; {:try_start_18e .. :try_end_18f} :catch_12a
    .catchall {:try_start_18e .. :try_end_18f} :catchall_151
.end method
