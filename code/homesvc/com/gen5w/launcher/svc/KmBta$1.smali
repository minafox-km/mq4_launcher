.class Lcom/gen5w/launcher/svc/KmBta$1;
.super Ljava/lang/Thread;
.source "KmBta.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/svc/KmBta;->start()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 46
    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 16

    .prologue
    const/4 v10, 0x4

    const/4 v11, 0x3

    const/4 v14, 0x2

    const/4 v8, 0x1

    const/4 v9, 0x0

    .line 49
    move v0, v9

    move v1, v9

    move v7, v9

    .line 54
    :goto_8
    :try_start_8
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v12

    .line 56
    # getter for: Lcom/gen5w/launcher/svc/KmBta;->RULE:Lcom/gen5w/launcher/svc/KmBta$Rule;
    invoke-static {}, Lcom/gen5w/launcher/svc/KmBta;->access$000()Lcom/gen5w/launcher/svc/KmBta$Rule;

    move-result-object v4

    monitor-enter v4
    :try_end_11
    .catch Ljava/lang/Throwable; {:try_start_8 .. :try_end_11} :catch_ca

    .line 58
    const/4 v5, 0x0

    :try_start_12
    const-string v6, "com.daudio.av.app.btaudio.ui"

    # getter for: Lcom/gen5w/launcher/svc/KmBta;->RULE:Lcom/gen5w/launcher/svc/KmBta$Rule;
    invoke-static {}, Lcom/gen5w/launcher/svc/KmBta;->access$000()Lcom/gen5w/launcher/svc/KmBta$Rule;

    move-result-object v2

    # getter for: Lcom/gen5w/launcher/svc/KmBta$Rule;->none:Z
    invoke-static {v2}, Lcom/gen5w/launcher/svc/KmBta$Rule;->access$100(Lcom/gen5w/launcher/svc/KmBta$Rule;)Z

    move-result v2

    if-eqz v2, :cond_c3

    const-wide/16 v2, 0x64

    :goto_20
    invoke-static {v6, v2, v3}, Lcom/gen5w/launcher/svc/KmProc;->of(Ljava/lang/String;J)I

    move-result v2

    invoke-static {v5, v2}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 59
    monitor-exit v4
    :try_end_29
    .catchall {:try_start_12 .. :try_end_29} :catchall_c7

    .line 60
    if-eqz v7, :cond_2d

    if-eq v6, v7, :cond_21f

    .line 63
    :cond_2d
    :try_start_2d
    # getter for: Lcom/gen5w/launcher/svc/KmBta;->RULE:Lcom/gen5w/launcher/svc/KmBta$Rule;
    invoke-static {}, Lcom/gen5w/launcher/svc/KmBta;->access$000()Lcom/gen5w/launcher/svc/KmBta$Rule;

    move-result-object v3

    monitor-enter v3
    :try_end_32
    .catch Ljava/lang/Throwable; {:try_start_2d .. :try_end_32} :catch_f2

    .line 64
    :try_start_32
    # getter for: Lcom/gen5w/launcher/svc/KmBta;->RULE:Lcom/gen5w/launcher/svc/KmBta$Rule;
    invoke-static {}, Lcom/gen5w/launcher/svc/KmBta;->access$000()Lcom/gen5w/launcher/svc/KmBta$Rule;

    move-result-object v2

    invoke-virtual {v2, v12, v13, v7, v6}, Lcom/gen5w/launcher/svc/KmBta$Rule;->process(JII)V

    .line 65
    monitor-exit v3
    :try_end_3a
    .catchall {:try_start_32 .. :try_end_3a} :catchall_ef

    move v2, v6

    .line 68
    :goto_3b
    :try_start_3b
    # getter for: Lcom/gen5w/launcher/svc/KmBta;->RULE:Lcom/gen5w/launcher/svc/KmBta$Rule;
    invoke-static {}, Lcom/gen5w/launcher/svc/KmBta;->access$000()Lcom/gen5w/launcher/svc/KmBta$Rule;

    move-result-object v4

    monitor-enter v4
    :try_end_40
    .catch Ljava/lang/Throwable; {:try_start_3b .. :try_end_40} :catch_fd

    .line 69
    :try_start_40
    # getter for: Lcom/gen5w/launcher/svc/KmBta;->RULE:Lcom/gen5w/launcher/svc/KmBta$Rule;
    invoke-static {}, Lcom/gen5w/launcher/svc/KmBta;->access$000()Lcom/gen5w/launcher/svc/KmBta$Rule;

    move-result-object v5

    if-ne v1, v2, :cond_f7

    move v3, v8

    :goto_47
    invoke-virtual {v5, v12, v13, v2, v3}, Lcom/gen5w/launcher/svc/KmBta$Rule;->what(JIZ)I

    move-result v3

    .line 70
    monitor-exit v4
    :try_end_4c
    .catchall {:try_start_40 .. :try_end_4c} :catchall_fa

    .line 71
    if-ne v3, v8, :cond_120

    .line 72
    :try_start_4e
    invoke-static {v2}, Lcom/gen5w/launcher/svc/KmBta;->help(I)Ljava/lang/String;
    :try_end_51
    .catch Ljava/lang/Throwable; {:try_start_4e .. :try_end_51} :catch_fd

    move-result-object v3

    .line 73
    if-eqz v3, :cond_84

    .line 75
    add-int/lit8 v0, v0, 0x1

    const/16 v1, 0x8

    if-gt v0, v1, :cond_76

    .line 76
    :try_start_5a
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_102

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "helped "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_73
    # invokes: Lcom/gen5w/launcher/svc/KmBta;->note(Ljava/lang/String;)V
    invoke-static {v1}, Lcom/gen5w/launcher/svc/KmBta;->access$200(Ljava/lang/String;)V

    .line 78
    :cond_76
    # getter for: Lcom/gen5w/launcher/svc/KmBta;->RULE:Lcom/gen5w/launcher/svc/KmBta$Rule;
    invoke-static {}, Lcom/gen5w/launcher/svc/KmBta;->access$000()Lcom/gen5w/launcher/svc/KmBta$Rule;

    move-result-object v3

    monitor-enter v3
    :try_end_7b
    .catch Ljava/lang/Throwable; {:try_start_5a .. :try_end_7b} :catch_11a

    .line 79
    :try_start_7b
    # getter for: Lcom/gen5w/launcher/svc/KmBta;->RULE:Lcom/gen5w/launcher/svc/KmBta$Rule;
    invoke-static {}, Lcom/gen5w/launcher/svc/KmBta;->access$000()Lcom/gen5w/launcher/svc/KmBta$Rule;

    move-result-object v1

    invoke-virtual {v1}, Lcom/gen5w/launcher/svc/KmBta$Rule;->found()V

    .line 80
    monitor-exit v3
    :try_end_83
    .catchall {:try_start_7b .. :try_end_83} :catchall_117

    move v1, v2

    :cond_84
    move v4, v0

    .line 117
    :goto_85
    :try_start_85
    # getter for: Lcom/gen5w/launcher/svc/KmBta;->RULE:Lcom/gen5w/launcher/svc/KmBta$Rule;
    invoke-static {}, Lcom/gen5w/launcher/svc/KmBta;->access$000()Lcom/gen5w/launcher/svc/KmBta$Rule;

    move-result-object v3

    monitor-enter v3
    :try_end_8a
    .catch Ljava/lang/Throwable; {:try_start_85 .. :try_end_8a} :catch_219

    .line 118
    :try_start_8a
    # getter for: Lcom/gen5w/launcher/svc/KmBta;->RULE:Lcom/gen5w/launcher/svc/KmBta$Rule;
    invoke-static {}, Lcom/gen5w/launcher/svc/KmBta;->access$000()Lcom/gen5w/launcher/svc/KmBta$Rule;

    move-result-object v5

    if-ne v1, v2, :cond_210

    move v0, v8

    :goto_91
    invoke-virtual {v5, v12, v13, v2, v0}, Lcom/gen5w/launcher/svc/KmBta$Rule;->rest(JIZ)J

    move-result-wide v6

    .line 119
    if-eq v1, v2, :cond_213

    # getter for: Lcom/gen5w/launcher/svc/KmBta;->RULE:Lcom/gen5w/launcher/svc/KmBta$Rule;
    invoke-static {}, Lcom/gen5w/launcher/svc/KmBta;->access$000()Lcom/gen5w/launcher/svc/KmBta$Rule;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/gen5w/launcher/svc/KmBta$Rule;->gaveUp(I)Z

    move-result v0

    if-eqz v0, :cond_213

    move v0, v8

    .line 120
    :goto_a2
    monitor-exit v3
    :try_end_a3
    .catchall {:try_start_8a .. :try_end_a3} :catchall_216

    .line 121
    if-eqz v0, :cond_bc

    .line 123
    :try_start_a5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "given up: no program found in "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    # invokes: Lcom/gen5w/launcher/svc/KmBta;->note(Ljava/lang/String;)V
    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmBta;->access$200(Ljava/lang/String;)V

    move v1, v2

    .line 126
    :cond_bc
    invoke-static {v6, v7}, Landroid/os/SystemClock;->sleep(J)V
    :try_end_bf
    .catch Ljava/lang/Throwable; {:try_start_a5 .. :try_end_bf} :catch_219

    move v0, v4

    move v7, v2

    .line 130
    goto/16 :goto_8

    .line 58
    :cond_c3
    const-wide/16 v2, 0x3e8

    goto/16 :goto_20

    .line 59
    :catchall_c7
    move-exception v2

    :try_start_c8
    monitor-exit v4
    :try_end_c9
    .catchall {:try_start_c8 .. :try_end_c9} :catchall_c7

    :try_start_c9
    throw v2
    :try_end_ca
    .catch Ljava/lang/Throwable; {:try_start_c9 .. :try_end_ca} :catch_ca

    .line 127
    :catch_ca
    move-exception v2

    move-object v3, v2

    move v4, v0

    move v5, v1

    move v6, v7

    .line 128
    :goto_cf
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    # invokes: Lcom/gen5w/launcher/svc/KmBta;->note(Ljava/lang/String;)V
    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmBta;->access$200(Ljava/lang/String;)V

    .line 129
    const-wide/16 v0, 0x1388

    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    move v0, v4

    move v1, v5

    move v7, v6

    .line 130
    goto/16 :goto_8

    .line 65
    :catchall_ef
    move-exception v2

    :try_start_f0
    monitor-exit v3
    :try_end_f1
    .catchall {:try_start_f0 .. :try_end_f1} :catchall_ef

    :try_start_f1
    throw v2
    :try_end_f2
    .catch Ljava/lang/Throwable; {:try_start_f1 .. :try_end_f2} :catch_f2

    .line 127
    :catch_f2
    move-exception v2

    move-object v3, v2

    move v4, v0

    move v5, v1

    goto :goto_cf

    :cond_f7
    move v3, v9

    .line 69
    goto/16 :goto_47

    .line 70
    :catchall_fa
    move-exception v3

    :try_start_fb
    monitor-exit v4
    :try_end_fc
    .catchall {:try_start_fb .. :try_end_fc} :catchall_fa

    :try_start_fc
    throw v3
    :try_end_fd
    .catch Ljava/lang/Throwable; {:try_start_fc .. :try_end_fd} :catch_fd

    .line 127
    :catch_fd
    move-exception v3

    move v4, v0

    move v5, v1

    move v6, v2

    goto :goto_cf

    .line 76
    :cond_102
    :try_start_102
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "not helped: "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_114
    .catch Ljava/lang/Throwable; {:try_start_102 .. :try_end_114} :catch_11a

    move-result-object v1

    goto/16 :goto_73

    .line 80
    :catchall_117
    move-exception v1

    :try_start_118
    monitor-exit v3
    :try_end_119
    .catchall {:try_start_118 .. :try_end_119} :catchall_117

    :try_start_119
    throw v1
    :try_end_11a
    .catch Ljava/lang/Throwable; {:try_start_119 .. :try_end_11a} :catch_11a

    .line 127
    :catch_11a
    move-exception v1

    move-object v3, v1

    move v4, v0

    move v5, v2

    move v6, v2

    goto :goto_cf

    .line 82
    :cond_120
    if-ne v3, v11, :cond_1f7

    .line 84
    :try_start_122
    # getter for: Lcom/gen5w/launcher/svc/KmBta;->RULE:Lcom/gen5w/launcher/svc/KmBta$Rule;
    invoke-static {}, Lcom/gen5w/launcher/svc/KmBta;->access$000()Lcom/gen5w/launcher/svc/KmBta$Rule;

    move-result-object v4

    monitor-enter v4
    :try_end_127
    .catch Ljava/lang/Throwable; {:try_start_122 .. :try_end_127} :catch_fd

    .line 85
    :try_start_127
    # getter for: Lcom/gen5w/launcher/svc/KmBta;->RULE:Lcom/gen5w/launcher/svc/KmBta$Rule;
    invoke-static {}, Lcom/gen5w/launcher/svc/KmBta;->access$000()Lcom/gen5w/launcher/svc/KmBta$Rule;

    move-result-object v3

    iget-boolean v5, v3, Lcom/gen5w/launcher/svc/KmBta$Rule;->opening:Z

    .line 86
    monitor-exit v4
    :try_end_12e
    .catchall {:try_start_127 .. :try_end_12e} :catchall_173

    .line 87
    :try_start_12e
    # invokes: Lcom/gen5w/launcher/svc/KmBta;->hinder()Ljava/lang/String;
    invoke-static {}, Lcom/gen5w/launcher/svc/KmBta;->access$300()Ljava/lang/String;

    move-result-object v3

    .line 88
    if-nez v5, :cond_176

    invoke-static {}, Lcom/gen5w/launcher/svc/KmPlay;->before()Z

    move-result v4

    if-nez v4, :cond_176

    move v4, v10

    .line 89
    :goto_13b
    if-ne v4, v8, :cond_184

    .line 90
    # invokes: Lcom/gen5w/launcher/svc/KmBta;->tend()V
    invoke-static {}, Lcom/gen5w/launcher/svc/KmBta;->access$500()V

    .line 94
    :cond_140
    :goto_140
    if-eq v4, v14, :cond_144

    if-ne v4, v10, :cond_1b6

    .line 95
    :cond_144
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v5, :cond_18b

    const-string v3, "its screen once"

    :goto_14d
    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    if-ne v4, v14, :cond_18e

    const-string v3, ""

    :goto_155
    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    # invokes: Lcom/gen5w/launcher/svc/KmBta;->note(Ljava/lang/String;)V
    invoke-static {v3}, Lcom/gen5w/launcher/svc/KmBta;->access$200(Ljava/lang/String;)V

    .line 96
    # getter for: Lcom/gen5w/launcher/svc/KmBta;->RULE:Lcom/gen5w/launcher/svc/KmBta$Rule;
    invoke-static {}, Lcom/gen5w/launcher/svc/KmBta;->access$000()Lcom/gen5w/launcher/svc/KmBta$Rule;

    move-result-object v5

    monitor-enter v5
    :try_end_165
    .catch Ljava/lang/Throwable; {:try_start_12e .. :try_end_165} :catch_fd

    .line 97
    :try_start_165
    # getter for: Lcom/gen5w/launcher/svc/KmBta;->RULE:Lcom/gen5w/launcher/svc/KmBta$Rule;
    invoke-static {}, Lcom/gen5w/launcher/svc/KmBta;->access$000()Lcom/gen5w/launcher/svc/KmBta$Rule;

    move-result-object v6

    if-ne v4, v14, :cond_1b1

    move v3, v8

    :goto_16c
    invoke-virtual {v6, v3}, Lcom/gen5w/launcher/svc/KmBta$Rule;->over(Z)V

    .line 98
    monitor-exit v5
    :try_end_170
    .catchall {:try_start_165 .. :try_end_170} :catchall_1b3

    move v4, v0

    goto/16 :goto_85

    .line 86
    :catchall_173
    move-exception v3

    :try_start_174
    monitor-exit v4
    :try_end_175
    .catchall {:try_start_174 .. :try_end_175} :catchall_173

    :try_start_175
    throw v3

    .line 88
    :cond_176
    if-eqz v3, :cond_17a

    move v4, v11

    goto :goto_13b

    :cond_17a
    const/4 v4, 0x2

    # invokes: Lcom/gen5w/launcher/svc/KmBta;->until()J
    invoke-static {}, Lcom/gen5w/launcher/svc/KmBta;->access$400()J

    move-result-wide v6

    invoke-static {v4, v6, v7}, Lcom/gen5w/launcher/svc/KmRoad;->music(IJ)I

    move-result v4

    goto :goto_13b

    .line 91
    :cond_184
    if-eqz v3, :cond_140

    .line 92
    const/4 v6, 0x2

    invoke-static {v6}, Lcom/gen5w/launcher/svc/KmRoad;->noMusic(I)V

    goto :goto_140

    .line 95
    :cond_18b
    const-string v3, "music asked for"

    goto :goto_14d

    :cond_18e
    if-nez v5, :cond_199

    invoke-static {}, Lcom/gen5w/launcher/svc/KmPlay;->before()Z

    move-result v3

    if-nez v3, :cond_199

    const-string v3, ": no music before"

    goto :goto_155

    :cond_199
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, ": "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Lcom/gen5w/launcher/svc/KmRoad;->said()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_1af
    .catch Ljava/lang/Throwable; {:try_start_175 .. :try_end_1af} :catch_fd

    move-result-object v3

    goto :goto_155

    :cond_1b1
    move v3, v9

    .line 97
    goto :goto_16c

    .line 98
    :catchall_1b3
    move-exception v3

    :try_start_1b4
    monitor-exit v5
    :try_end_1b5
    .catchall {:try_start_1b4 .. :try_end_1b5} :catchall_1b3

    :try_start_1b5
    throw v3

    .line 100
    :cond_1b6
    if-eqz v3, :cond_1fa

    .line 101
    :goto_1b8
    # getter for: Lcom/gen5w/launcher/svc/KmBta;->waits:Ljava/lang/String;
    invoke-static {}, Lcom/gen5w/launcher/svc/KmBta;->access$600()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1db

    .line 102
    # setter for: Lcom/gen5w/launcher/svc/KmBta;->waits:Ljava/lang/String;
    invoke-static {v3}, Lcom/gen5w/launcher/svc/KmBta;->access$602(Ljava/lang/String;)Ljava/lang/String;

    .line 103
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "waits: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    # invokes: Lcom/gen5w/launcher/svc/KmBta;->note(Ljava/lang/String;)V
    invoke-static {v3}, Lcom/gen5w/launcher/svc/KmBta;->access$200(Ljava/lang/String;)V

    .line 106
    :cond_1db
    # getter for: Lcom/gen5w/launcher/svc/KmBta;->RULE:Lcom/gen5w/launcher/svc/KmBta$Rule;
    invoke-static {}, Lcom/gen5w/launcher/svc/KmBta;->access$000()Lcom/gen5w/launcher/svc/KmBta$Rule;

    move-result-object v4

    monitor-enter v4
    :try_end_1e0
    .catch Ljava/lang/Throwable; {:try_start_1b5 .. :try_end_1e0} :catch_fd

    .line 107
    :try_start_1e0
    # getter for: Lcom/gen5w/launcher/svc/KmBta;->RULE:Lcom/gen5w/launcher/svc/KmBta$Rule;
    invoke-static {}, Lcom/gen5w/launcher/svc/KmBta;->access$000()Lcom/gen5w/launcher/svc/KmBta$Rule;

    move-result-object v3

    invoke-virtual {v3, v12, v13}, Lcom/gen5w/launcher/svc/KmBta$Rule;->later(J)Z

    move-result v3

    if-nez v3, :cond_20b

    move v3, v8

    .line 108
    :goto_1eb
    monitor-exit v4
    :try_end_1ec
    .catchall {:try_start_1e0 .. :try_end_1ec} :catchall_20d

    .line 109
    if-eqz v3, :cond_1f7

    .line 110
    const/4 v3, 0x2

    :try_start_1ef
    invoke-static {v3}, Lcom/gen5w/launcher/svc/KmRoad;->noMusic(I)V

    .line 111
    const-string v3, "too late for it"

    # invokes: Lcom/gen5w/launcher/svc/KmBta;->note(Ljava/lang/String;)V
    invoke-static {v3}, Lcom/gen5w/launcher/svc/KmBta;->access$200(Ljava/lang/String;)V

    :cond_1f7
    move v4, v0

    goto/16 :goto_85

    .line 100
    :cond_1fa
    if-ne v4, v11, :cond_201

    invoke-static {}, Lcom/gen5w/launcher/svc/KmRoad;->said()Ljava/lang/String;

    move-result-object v3

    goto :goto_1b8

    :cond_201
    if-nez v4, :cond_206

    const-string v3, "the home screen is not in front"

    goto :goto_1b8

    :cond_206
    # getter for: Lcom/gen5w/launcher/svc/KmBta;->waits:Ljava/lang/String;
    invoke-static {}, Lcom/gen5w/launcher/svc/KmBta;->access$600()Ljava/lang/String;
    :try_end_209
    .catch Ljava/lang/Throwable; {:try_start_1ef .. :try_end_209} :catch_fd

    move-result-object v3

    goto :goto_1b8

    :cond_20b
    move v3, v9

    .line 107
    goto :goto_1eb

    .line 108
    :catchall_20d
    move-exception v3

    :try_start_20e
    monitor-exit v4
    :try_end_20f
    .catchall {:try_start_20e .. :try_end_20f} :catchall_20d

    :try_start_20f
    throw v3
    :try_end_210
    .catch Ljava/lang/Throwable; {:try_start_20f .. :try_end_210} :catch_fd

    :cond_210
    move v0, v9

    .line 118
    goto/16 :goto_91

    :cond_213
    move v0, v9

    .line 119
    goto/16 :goto_a2

    .line 120
    :catchall_216
    move-exception v0

    :try_start_217
    monitor-exit v3
    :try_end_218
    .catchall {:try_start_217 .. :try_end_218} :catchall_216

    :try_start_218
    throw v0
    :try_end_219
    .catch Ljava/lang/Throwable; {:try_start_218 .. :try_end_219} :catch_219

    .line 127
    :catch_219
    move-exception v0

    move-object v3, v0

    move v5, v1

    move v6, v2

    goto/16 :goto_cf

    :cond_21f
    move v2, v7

    goto/16 :goto_3b
.end method
