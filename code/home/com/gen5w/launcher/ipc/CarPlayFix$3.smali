.class Lcom/gen5w/launcher/ipc/CarPlayFix$3;
.super Ljava/lang/Thread;
.source "CarPlayFix.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/ipc/CarPlayFix;->startEqFeed()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 210
    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 19

    .prologue
    .line 212
    const/4 v0, 0x0

    .line 213
    const-wide/16 v4, 0x0

    .line 214
    const/4 v1, -0x1

    move-object v3, v0

    .line 217
    :cond_5
    :goto_5
    const-wide/16 v6, 0x28

    :try_start_7
    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V

    .line 219
    const-string v0, "carplay"

    invoke-static {}, Lcom/gen5w/launcher/ipc/MediaInfoStore;->currentSource()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_20

    sget-boolean v0, Lcom/gen5w/launcher/ipc/CarPlayFix;->carplayPlaying:Z

    if-eqz v0, :cond_20

    .line 220
    invoke-static {}, Lcom/gen5w/launcher/render/RpmMode;->visible()Z

    move-result v0

    if-nez v0, :cond_28

    .line 221
    :cond_20
    const-wide/16 v6, 0x190

    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V

    goto :goto_5

    .line 266
    :catch_26
    move-exception v0

    .line 267
    return-void

    .line 224
    :cond_28
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    .line 225
    # getter for: Lcom/gen5w/launcher/ipc/CarPlayFix;->wantWritten:J
    invoke-static {}, Lcom/gen5w/launcher/ipc/CarPlayFix;->access$400()J

    move-result-wide v8

    sub-long v8, v6, v8

    const-wide/16 v10, 0x3e8

    cmp-long v0, v8, v10

    if-lez v0, :cond_3e

    .line 226
    # setter for: Lcom/gen5w/launcher/ipc/CarPlayFix;->wantWritten:J
    invoke-static {v6, v7}, Lcom/gen5w/launcher/ipc/CarPlayFix;->access$402(J)J

    .line 227
    # invokes: Lcom/gen5w/launcher/ipc/CarPlayFix;->writeWant(J)V
    invoke-static {v6, v7}, Lcom/gen5w/launcher/ipc/CarPlayFix;->access$500(J)V
    :try_end_3e
    .catch Ljava/lang/InterruptedException; {:try_start_7 .. :try_end_3e} :catch_26
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_3e} :catch_147

    .line 229
    :cond_3e
    if-nez v3, :cond_154

    .line 230
    sub-long v8, v6, v4

    const-wide/16 v10, 0xbb8

    cmp-long v0, v8, v10

    if-ltz v0, :cond_5

    .line 232
    :try_start_48
    # invokes: Lcom/gen5w/launcher/ipc/CarPlayFix;->map()Ljava/nio/MappedByteBuffer;
    invoke-static {}, Lcom/gen5w/launcher/ipc/CarPlayFix;->access$600()Ljava/nio/MappedByteBuffer;
    :try_end_4b
    .catch Ljava/lang/InterruptedException; {:try_start_48 .. :try_end_4b} :catch_26
    .catch Ljava/lang/Throwable; {:try_start_48 .. :try_end_4b} :catch_14d

    move-result-object v0

    .line 233
    if-nez v0, :cond_51

    move-wide v4, v6

    move-object v3, v0

    goto :goto_5

    :cond_51
    move-wide v4, v6

    .line 235
    :goto_52
    :try_start_52
    sget-object v2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v2}, Ljava/nio/MappedByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 236
    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Ljava/nio/MappedByteBuffer;->getInt(I)I

    move-result v8

    .line 237
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljava/nio/MappedByteBuffer;->getInt(I)I

    move-result v2

    const v3, 0x314c5043

    if-ne v2, v3, :cond_6b

    and-int/lit8 v2, v8, 0x1

    if-eqz v2, :cond_6d

    :cond_6b
    move-object v3, v0

    goto :goto_5

    .line 238
    :cond_6d
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Ljava/nio/MappedByteBuffer;->getInt(I)I

    move-result v9

    const/16 v2, 0x24

    invoke-virtual {v0, v2}, Ljava/nio/MappedByteBuffer;->getInt(I)I

    move-result v10

    const/16 v2, 0x2c

    invoke-virtual {v0, v2}, Ljava/nio/MappedByteBuffer;->getInt(I)I

    .line 239
    const/16 v2, 0x50

    invoke-virtual {v0, v2}, Ljava/nio/MappedByteBuffer;->getInt(I)I

    move-result v2

    const/16 v3, 0x54

    invoke-virtual {v0, v3}, Ljava/nio/MappedByteBuffer;->getInt(I)I

    move-result v11

    .line 240
    # getter for: Lcom/gen5w/launcher/ipc/CarPlayFix;->SPEC:[F
    invoke-static {}, Lcom/gen5w/launcher/ipc/CarPlayFix;->access$700()[F

    move-result-object v12

    .line 241
    const/4 v3, 0x0

    :goto_8f
    const/16 v13, 0x30

    if-ge v3, v13, :cond_a4

    mul-int/lit8 v13, v3, 0x4

    add-int/lit8 v13, v13, 0x58

    invoke-virtual {v0, v13}, Ljava/nio/MappedByteBuffer;->getInt(I)I

    move-result v13

    int-to-float v13, v13

    const/high16 v14, 0x42c80000    # 100.0f

    div-float/2addr v13, v14

    aput v13, v12, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_8f

    .line 242
    :cond_a4
    const/16 v3, 0x8

    invoke-virtual {v0, v3}, Ljava/nio/MappedByteBuffer;->getInt(I)I

    move-result v3

    if-eq v3, v8, :cond_af

    move-object v3, v0

    goto/16 :goto_5

    .line 243
    :cond_af
    long-to-int v8, v6

    .line 244
    if-eqz v2, :cond_db

    sub-int v3, v8, v11

    const/16 v11, 0x258

    if-ge v3, v11, :cond_db

    const/4 v3, 0x1

    .line 245
    :goto_b9
    const/4 v11, 0x2

    if-ne v9, v11, :cond_c1

    sub-int/2addr v8, v10

    const/16 v9, 0x258

    if-ge v8, v9, :cond_c1

    .line 246
    :cond_c1
    if-nez v3, :cond_dd

    .line 247
    # getter for: Lcom/gen5w/launcher/ipc/CarPlayFix;->freshAt:J
    invoke-static {}, Lcom/gen5w/launcher/ipc/CarPlayFix;->access$800()J
    :try_end_c6
    .catch Ljava/lang/InterruptedException; {:try_start_52 .. :try_end_c6} :catch_26
    .catch Ljava/lang/Throwable; {:try_start_52 .. :try_end_c6} :catch_147

    move-result-wide v2

    sub-long v2, v6, v2

    const-wide/16 v8, 0xbb8

    cmp-long v2, v2, v8

    if-lez v2, :cond_d8

    sub-long v2, v6, v4

    const-wide/16 v6, 0xbb8

    cmp-long v2, v2, v6

    if-lez v2, :cond_d8

    const/4 v0, 0x0

    :cond_d8
    move-object v3, v0

    .line 248
    goto/16 :goto_5

    .line 244
    :cond_db
    const/4 v3, 0x0

    goto :goto_b9

    .line 250
    :cond_dd
    if-eqz v3, :cond_13a

    if-eq v2, v1, :cond_13a

    .line 252
    const/4 v1, 0x0

    :goto_e2
    const/16 v3, 0x1e

    if-ge v1, v3, :cond_13d

    .line 253
    const-wide/high16 v8, 0x4049000000000000L    # 50.0

    const-wide v10, 0x4071800000000000L    # 280.0

    int-to-double v14, v1

    const-wide/high16 v16, 0x403d000000000000L    # 29.0

    div-double v14, v14, v16

    :try_start_f2
    invoke-static {v10, v11, v14, v15}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v10

    mul-double/2addr v8, v10

    .line 254
    const-wide/high16 v10, 0x4034000000000000L    # 20.0

    div-double/2addr v8, v10

    invoke-static {v8, v9}, Ljava/lang/Math;->log(D)D

    move-result-wide v8

    const-wide v10, 0x408f400000000000L    # 1000.0

    invoke-static {v10, v11}, Ljava/lang/Math;->log(D)D

    move-result-wide v10

    div-double/2addr v8, v10

    const-wide v10, 0x4047800000000000L    # 47.0

    mul-double/2addr v8, v10

    .line 255
    const/4 v3, 0x0

    const/16 v10, 0x2e

    double-to-int v11, v8

    invoke-static {v10, v11}, Ljava/lang/Math;->min(II)I

    move-result v10

    invoke-static {v3, v10}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 256
    int-to-double v10, v3

    sub-double/2addr v8, v10

    .line 257
    aget v10, v12, v3

    float-to-double v10, v10

    const-wide/high16 v14, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v14, v8

    mul-double/2addr v10, v14

    add-int/lit8 v3, v3, 0x1

    aget v3, v12, v3

    float-to-double v14, v3

    mul-double/2addr v8, v14

    add-double/2addr v8, v10

    .line 258
    const-wide v10, 0x4050800000000000L    # 66.0

    add-double/2addr v8, v10

    const-wide/high16 v10, 0x404b000000000000L    # 54.0

    div-double/2addr v8, v10

    double-to-float v3, v8

    # invokes: Lcom/gen5w/launcher/ipc/CarPlayFix;->put(IF)V
    invoke-static {v1, v3}, Lcom/gen5w/launcher/ipc/CarPlayFix;->access$900(IF)V

    .line 252
    add-int/lit8 v1, v1, 0x1

    goto :goto_e2

    :cond_13a
    move-object v3, v0

    .line 262
    goto/16 :goto_5

    .line 264
    :cond_13d
    # setter for: Lcom/gen5w/launcher/ipc/CarPlayFix;->freshAt:J
    invoke-static {v6, v7}, Lcom/gen5w/launcher/ipc/CarPlayFix;->access$802(J)J

    .line 265
    # invokes: Lcom/gen5w/launcher/ipc/CarPlayFix;->dispatch()V
    invoke-static {}, Lcom/gen5w/launcher/ipc/CarPlayFix;->access$1000()V
    :try_end_143
    .catch Ljava/lang/InterruptedException; {:try_start_f2 .. :try_end_143} :catch_26
    .catch Ljava/lang/Throwable; {:try_start_f2 .. :try_end_143} :catch_151

    move v1, v2

    move-object v3, v0

    .line 270
    goto/16 :goto_5

    .line 268
    :catch_147
    move-exception v0

    move v0, v1

    .line 269
    :goto_149
    const/4 v3, 0x0

    move v1, v0

    .line 270
    goto/16 :goto_5

    .line 268
    :catch_14d
    move-exception v0

    move v0, v1

    move-wide v4, v6

    goto :goto_149

    :catch_151
    move-exception v0

    move v0, v2

    goto :goto_149

    :cond_154
    move-object v0, v3

    goto/16 :goto_52
.end method
