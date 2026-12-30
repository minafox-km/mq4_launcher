.class Lcom/gen5w/launcher/svc/KmMark$2;
.super Ljava/lang/Thread;
.source "KmMark.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/svc/KmMark;->hold(Landroid/net/LocalSocket;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$s:Landroid/net/LocalSocket;


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/net/LocalSocket;)V
    .registers 3

    .prologue
    .line 118
    iput-object p2, p0, Lcom/gen5w/launcher/svc/KmMark$2;->val$s:Landroid/net/LocalSocket;

    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 22

    .prologue
    .line 121
    const/4 v13, 0x0

    .line 122
    const/4 v12, 0x0

    .line 123
    const/4 v11, 0x0

    .line 124
    const-string v4, ""

    .line 125
    const/4 v14, 0x0

    .line 127
    const/4 v10, 0x1

    .line 129
    const/4 v9, 0x0

    .line 130
    const/4 v5, 0x0

    .line 131
    const-wide/16 v6, 0x0

    move-object v15, v4

    .line 133
    :goto_c
    :try_start_c
    # getter for: Lcom/gen5w/launcher/svc/KmMark;->now:Landroid/net/LocalSocket;
    invoke-static {}, Lcom/gen5w/launcher/svc/KmMark;->access$200()Landroid/net/LocalSocket;

    move-result-object v4

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/gen5w/launcher/svc/KmMark$2;->val$s:Landroid/net/LocalSocket;
    :try_end_14
    .catch Ljava/lang/Throwable; {:try_start_c .. :try_end_14} :catch_260

    if-ne v4, v8, :cond_287

    .line 136
    :try_start_16
    # getter for: Lcom/gen5w/launcher/svc/KmMark;->found:Lcom/gen5w/launcher/svc/KmMark$Found;
    invoke-static {}, Lcom/gen5w/launcher/svc/KmMark;->access$400()Lcom/gen5w/launcher/svc/KmMark$Found;

    move-result-object v8

    .line 137
    if-eqz v8, :cond_22

    invoke-virtual {v8}, Lcom/gen5w/launcher/svc/KmMark$Found;->alive()Z

    move-result v4

    if-nez v4, :cond_71

    .line 138
    :cond_22
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v16

    .line 139
    # invokes: Lcom/gen5w/launcher/svc/KmMark;->pid()I
    invoke-static {}, Lcom/gen5w/launcher/svc/KmMark;->access$500()I

    move-result v4

    const-string v8, "HKMC_Navi_ExSL"

    const-string v18, "dalvik"

    const-string v19, "Lcom/mnsoft/navi/b/i;|Lcom/mnsoft/navi/util/NaviConfig;"

    const-string v20, "hL|hU"

    move-object/from16 v0, v18

    move-object/from16 v1, v19

    move-object/from16 v2, v20

    invoke-static {v4, v8, v0, v1, v2}, Lcom/gen5w/launcher/svc/KmMark;->find(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/svc/KmMark$Found;

    move-result-object v8

    .line 140
    # setter for: Lcom/gen5w/launcher/svc/KmMark;->found:Lcom/gen5w/launcher/svc/KmMark$Found;
    invoke-static {v8}, Lcom/gen5w/launcher/svc/KmMark;->access$402(Lcom/gen5w/launcher/svc/KmMark$Found;)Lcom/gen5w/launcher/svc/KmMark$Found;

    .line 141
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v18, "found in "

    move-object/from16 v0, v18

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v18

    sub-long v16, v18, v16

    move-wide/from16 v0, v16

    invoke-virtual {v4, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v16, " ms:"

    move-object/from16 v0, v16

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    # getter for: Lcom/gen5w/launcher/svc/KmMark;->why:Ljava/lang/StringBuilder;
    invoke-static {}, Lcom/gen5w/launcher/svc/KmMark;->access$600()Ljava/lang/StringBuilder;

    move-result-object v16

    move-object/from16 v0, v16

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/gen5w/launcher/svc/KmMark;->note(Ljava/lang/String;)V

    .line 143
    :cond_71
    iget-object v4, v8, Lcom/gen5w/launcher/svc/KmMark$Found;->gate:Lcom/gen5w/launcher/svc/KmMark$Gate;

    if-nez v4, :cond_16d

    .line 144
    new-instance v4, Ljava/io/IOException;

    const-string v8, "no table"

    invoke-direct {v4, v8}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v4
    :try_end_7d
    .catch Ljava/lang/Throwable; {:try_start_16 .. :try_end_7d} :catch_7d

    .line 183
    :catch_7d
    move-exception v4

    .line 184
    :goto_7e
    const/4 v8, 0x0

    :try_start_7f
    # setter for: Lcom/gen5w/launcher/svc/KmMark;->found:Lcom/gen5w/launcher/svc/KmMark$Found;
    invoke-static {v8}, Lcom/gen5w/launcher/svc/KmMark;->access$402(Lcom/gen5w/launcher/svc/KmMark$Found;)Lcom/gen5w/launcher/svc/KmMark$Found;

    .line 185
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v16, "0 "

    move-object/from16 v0, v16

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v4}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 186
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v16, ":"

    move-object/from16 v0, v16

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    # getter for: Lcom/gen5w/launcher/svc/KmMark;->why:Ljava/lang/StringBuilder;
    invoke-static {}, Lcom/gen5w/launcher/svc/KmMark;->access$600()Ljava/lang/StringBuilder;

    move-result-object v16

    move-object/from16 v0, v16

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 187
    # getter for: Lcom/gen5w/launcher/svc/KmMark;->told:Ljava/lang/String;
    invoke-static {}, Lcom/gen5w/launcher/svc/KmMark;->access$800()Ljava/lang/String;

    move-result-object v16

    move-object/from16 v0, v16

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v16

    if-nez v16, :cond_cc

    .line 188
    # setter for: Lcom/gen5w/launcher/svc/KmMark;->told:Ljava/lang/String;
    invoke-static {v8}, Lcom/gen5w/launcher/svc/KmMark;->access$802(Ljava/lang/String;)Ljava/lang/String;

    .line 189
    invoke-static {v8}, Lcom/gen5w/launcher/svc/KmMark;->note(Ljava/lang/String;)V

    .line 192
    :cond_cc
    :goto_cc
    invoke-virtual {v4, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_281

    .line 193
    invoke-static {v4}, Lcom/gen5w/launcher/svc/KmMark;->note(Ljava/lang/String;)V

    .line 195
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/gen5w/launcher/svc/KmMark$2;->val$s:Landroid/net/LocalSocket;

    invoke-virtual {v8}, Landroid/net/LocalSocket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v8

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    const-string v16, "\n"

    invoke-virtual/range {v15 .. v16}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    const-string v16, "UTF-8"

    invoke-virtual/range {v15 .. v16}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v15

    invoke-virtual {v8, v15}, Ljava/io/OutputStream;->write([B)V

    move-object v8, v4

    .line 197
    :goto_fa
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/gen5w/launcher/svc/KmMark$2;->val$s:Landroid/net/LocalSocket;

    const-string v16, "1"

    move-object/from16 v0, v16

    invoke-virtual {v4, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_245

    const/16 v4, 0xc8

    :goto_10a
    # invokes: Lcom/gen5w/launcher/svc/KmMark;->word(Landroid/net/LocalSocket;I)I
    invoke-static {v15, v4}, Lcom/gen5w/launcher/svc/KmMark;->access$900(Landroid/net/LocalSocket;I)I

    move-result v15

    .line 198
    const/16 v4, 0x65

    if-eq v15, v4, :cond_116

    const/16 v4, 0x72

    if-ne v15, v4, :cond_250

    .line 200
    :cond_116
    # getter for: Lcom/gen5w/launcher/svc/KmMark;->found:Lcom/gen5w/launcher/svc/KmMark$Found;
    invoke-static {}, Lcom/gen5w/launcher/svc/KmMark;->access$400()Lcom/gen5w/launcher/svc/KmMark$Found;

    move-result-object v5

    .line 201
    # getter for: Lcom/gen5w/launcher/svc/KmMark;->now:Landroid/net/LocalSocket;
    invoke-static {}, Lcom/gen5w/launcher/svc/KmMark;->access$200()Landroid/net/LocalSocket;

    move-result-object v4

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/gen5w/launcher/svc/KmMark$2;->val$s:Landroid/net/LocalSocket;

    if-ne v4, v6, :cond_13d

    if-eqz v5, :cond_13d

    invoke-virtual {v5}, Lcom/gen5w/launcher/svc/KmMark$Found;->alive()Z

    move-result v4

    if-eqz v4, :cond_13d

    iget-object v4, v5, Lcom/gen5w/launcher/svc/KmMark$Found;->gate:Lcom/gen5w/launcher/svc/KmMark$Gate;

    if-eqz v4, :cond_13d

    .line 202
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/gen5w/launcher/svc/KmMark$2;->val$s:Landroid/net/LocalSocket;

    const/16 v4, 0x65

    if-ne v15, v4, :cond_249

    const-string v4, "E"

    :goto_13a
    # invokes: Lcom/gen5w/launcher/svc/KmMark;->send(Lcom/gen5w/launcher/svc/KmMark$Found;Landroid/net/LocalSocket;Ljava/lang/String;)I
    invoke-static {v5, v6, v4}, Lcom/gen5w/launcher/svc/KmMark;->access$700(Lcom/gen5w/launcher/svc/KmMark$Found;Landroid/net/LocalSocket;Ljava/lang/String;)I

    .line 204
    :cond_13d
    const/16 v4, 0x65

    if-ne v15, v4, :cond_24d

    const/4 v4, 0x1

    .line 213
    :goto_142
    # getter for: Lcom/gen5w/launcher/svc/KmMark;->found:Lcom/gen5w/launcher/svc/KmMark$Found;
    invoke-static {}, Lcom/gen5w/launcher/svc/KmMark;->access$400()Lcom/gen5w/launcher/svc/KmMark$Found;

    move-result-object v5

    .line 214
    if-eqz v4, :cond_165

    # getter for: Lcom/gen5w/launcher/svc/KmMark;->now:Landroid/net/LocalSocket;
    invoke-static {}, Lcom/gen5w/launcher/svc/KmMark;->access$200()Landroid/net/LocalSocket;

    move-result-object v4

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/gen5w/launcher/svc/KmMark$2;->val$s:Landroid/net/LocalSocket;

    if-ne v4, v6, :cond_165

    if-eqz v5, :cond_165

    invoke-virtual {v5}, Lcom/gen5w/launcher/svc/KmMark$Found;->alive()Z

    move-result v4

    if-eqz v4, :cond_165

    invoke-virtual {v5}, Lcom/gen5w/launcher/svc/KmMark$Found;->get()I

    move-result v4

    const/4 v6, 0x1

    if-ne v4, v6, :cond_165

    .line 215
    const/4 v4, 0x0

    invoke-virtual {v5, v4}, Lcom/gen5w/launcher/svc/KmMark$Found;->set(I)V
    :try_end_165
    .catch Ljava/lang/Throwable; {:try_start_7f .. :try_end_165} :catch_260

    .line 220
    :cond_165
    :goto_165
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/gen5w/launcher/svc/KmMark$2;->val$s:Landroid/net/LocalSocket;

    invoke-static {v4}, Lcom/gen5w/launcher/svc/HomeSwitcher;->closeSocketQuietly(Landroid/net/LocalSocket;)V

    .line 221
    return-void

    .line 146
    :cond_16d
    if-eq v8, v5, :cond_178

    .line 148
    const/4 v9, 0x0

    .line 149
    const-wide/16 v6, 0x0

    .line 150
    :try_start_172
    iget v4, v8, Lcom/gen5w/launcher/svc/KmMark$Found;->pid:I

    invoke-static {v4}, Lcom/gen5w/launcher/svc/KmTurn;->wake(I)V
    :try_end_177
    .catch Ljava/lang/Throwable; {:try_start_172 .. :try_end_177} :catch_279

    move-object v5, v8

    .line 152
    :cond_178
    if-nez v9, :cond_190

    :try_start_17a
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v16

    sub-long v16, v16, v6

    const-wide/16 v18, 0x3e8

    cmp-long v4, v16, v18

    if-ltz v4, :cond_190

    .line 153
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    .line 154
    iget v4, v8, Lcom/gen5w/launcher/svc/KmMark$Found;->pid:I

    invoke-static {v4}, Lcom/gen5w/launcher/svc/KmTurn;->put(I)Ljava/lang/String;

    move-result-object v9

    .line 156
    :cond_190
    invoke-virtual {v8}, Lcom/gen5w/launcher/svc/KmMark$Found;->get()I

    move-result v4

    if-nez v4, :cond_1bc

    .line 157
    const/4 v4, 0x1

    invoke-virtual {v8, v4}, Lcom/gen5w/launcher/svc/KmMark$Found;->set(I)V

    .line 158
    const/4 v10, 0x1

    .line 159
    add-int/lit8 v13, v13, 0x1

    .line 160
    const/4 v4, 0x5

    if-le v13, v4, :cond_1a4

    rem-int/lit8 v4, v13, 0x64

    if-nez v4, :cond_1bc

    .line 161
    :cond_1a4
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v16, "on, "

    move-object/from16 v0, v16

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/gen5w/launcher/svc/KmMark;->note(Ljava/lang/String;)V

    .line 164
    :cond_1bc
    if-eqz v10, :cond_284

    .line 165
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/gen5w/launcher/svc/KmMark$2;->val$s:Landroid/net/LocalSocket;

    const-string v16, "S"

    move-object/from16 v0, v16

    # invokes: Lcom/gen5w/launcher/svc/KmMark;->send(Lcom/gen5w/launcher/svc/KmMark$Found;Landroid/net/LocalSocket;Ljava/lang/String;)I
    invoke-static {v8, v4, v0}, Lcom/gen5w/launcher/svc/KmMark;->access$700(Lcom/gen5w/launcher/svc/KmMark$Found;Landroid/net/LocalSocket;Ljava/lang/String;)I
    :try_end_1c9
    .catch Ljava/lang/Throwable; {:try_start_17a .. :try_end_1c9} :catch_7d

    move-result v4

    .line 166
    const/4 v8, -0x1

    if-ne v4, v8, :cond_1d0

    move v4, v14

    .line 167
    goto/16 :goto_142

    .line 169
    :cond_1d0
    const/16 v8, 0x73

    if-ne v4, v8, :cond_202

    .line 170
    const/4 v8, 0x0

    .line 171
    const/4 v11, 0x0

    .line 172
    add-int/lit8 v12, v12, 0x1

    .line 173
    const/4 v4, 0x5

    if-le v12, v4, :cond_1df

    :try_start_1db
    rem-int/lit8 v4, v12, 0x64

    if-nez v4, :cond_1f5

    .line 174
    :cond_1df
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "engine told, "

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/gen5w/launcher/svc/KmMark;->note(Ljava/lang/String;)V

    .line 182
    :cond_1f5
    :goto_1f5
    if-eqz v9, :cond_1fd

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_231

    :cond_1fd
    const-string v4, "1"
    :try_end_1ff
    .catch Ljava/lang/Throwable; {:try_start_1db .. :try_end_1ff} :catch_27d

    :goto_1ff
    move v10, v8

    .line 191
    goto/16 :goto_cc

    .line 176
    :cond_202
    add-int/lit8 v8, v11, 0x1

    const/4 v11, 0x3

    if-lt v8, v11, :cond_22e

    .line 177
    :try_start_207
    new-instance v11, Ljava/io/IOException;

    new-instance v16, Ljava/lang/StringBuilder;

    invoke-direct/range {v16 .. v16}, Ljava/lang/StringBuilder;-><init>()V

    const-string v17, "engine not told ("

    invoke-virtual/range {v16 .. v17}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v16

    move-object/from16 v0, v16

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v16, ")"

    move-object/from16 v0, v16

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v11, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v11
    :try_end_22a
    .catch Ljava/lang/Throwable; {:try_start_207 .. :try_end_22a} :catch_22a

    .line 183
    :catch_22a
    move-exception v4

    move v11, v8

    goto/16 :goto_7e

    :cond_22e
    move v11, v8

    .line 179
    goto/16 :goto_c

    .line 182
    :cond_231
    :try_start_231
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "1 "

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_243
    .catch Ljava/lang/Throwable; {:try_start_231 .. :try_end_243} :catch_27d

    move-result-object v4

    goto :goto_1ff

    .line 197
    :cond_245
    const/16 v4, 0x1388

    goto/16 :goto_10a

    .line 202
    :cond_249
    :try_start_249
    const-string v4, "R"
    :try_end_24b
    .catch Ljava/lang/Throwable; {:try_start_249 .. :try_end_24b} :catch_260

    goto/16 :goto_13a

    .line 204
    :cond_24d
    const/4 v4, 0x0

    goto/16 :goto_142

    .line 207
    :cond_250
    const/4 v4, -0x1

    if-lt v15, v4, :cond_25d

    .line 209
    const/16 v4, 0x30

    if-ne v15, v4, :cond_25a

    const/4 v4, 0x1

    goto/16 :goto_142

    :cond_25a
    const/4 v4, 0x0

    goto/16 :goto_142

    :cond_25d
    move-object v15, v8

    .line 212
    goto/16 :goto_c

    .line 217
    :catch_260
    move-exception v4

    .line 218
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, ""

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/gen5w/launcher/svc/KmMark;->note(Ljava/lang/String;)V

    goto/16 :goto_165

    .line 183
    :catch_279
    move-exception v4

    move-object v5, v8

    goto/16 :goto_7e

    :catch_27d
    move-exception v4

    move v10, v8

    goto/16 :goto_7e

    :cond_281
    move-object v8, v15

    goto/16 :goto_fa

    :cond_284
    move v8, v10

    goto/16 :goto_1f5

    :cond_287
    move v4, v14

    goto/16 :goto_142
.end method
