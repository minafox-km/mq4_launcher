.class Lkm/mq4/side/MusicFace$2;
.super Ljava/lang/Thread;
.source "MusicFace.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkm/mq4/side/MusicFace;->startFeed()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkm/mq4/side/MusicFace;


# direct methods
.method constructor <init>(Lkm/mq4/side/MusicFace;Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 130
    iput-object p1, p0, Lkm/mq4/side/MusicFace$2;->this$0:Lkm/mq4/side/MusicFace;

    invoke-direct {p0, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 23

    .prologue
    .line 132
    const/4 v2, 0x0

    .line 133
    const-wide/16 v10, 0x0

    const-wide/16 v6, 0x0

    .line 134
    const/4 v3, -0x1

    .line 135
    const/16 v4, 0x30

    new-array v12, v4, [F

    move-object v5, v2

    .line 138
    :cond_b
    :goto_b
    const-wide/16 v8, 0x28

    :try_start_d
    invoke-static {v8, v9}, Ljava/lang/Thread;->sleep(J)V

    .line 139
    move-object/from16 v0, p0

    iget-object v2, v0, Lkm/mq4/side/MusicFace$2;->this$0:Lkm/mq4/side/MusicFace;

    # getter for: Lkm/mq4/side/MusicFace;->vizOn:Z
    invoke-static {v2}, Lkm/mq4/side/MusicFace;->access$000(Lkm/mq4/side/MusicFace;)Z

    move-result v2

    if-eqz v2, :cond_3b

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v8

    move-object/from16 v0, p0

    iget-object v2, v0, Lkm/mq4/side/MusicFace$2;->this$0:Lkm/mq4/side/MusicFace;

    # getter for: Lkm/mq4/side/MusicFace;->lastDraw:J
    invoke-static {v2}, Lkm/mq4/side/MusicFace;->access$100(Lkm/mq4/side/MusicFace;)J

    move-result-wide v14

    sub-long/2addr v8, v14

    const-wide/16 v14, 0x9c4

    cmp-long v2, v8, v14

    if-lez v2, :cond_3b

    .line 140
    move-object/from16 v0, p0

    iget-object v2, v0, Lkm/mq4/side/MusicFace$2;->this$0:Lkm/mq4/side/MusicFace;

    new-instance v4, Lkm/mq4/side/MusicFace$2$1;

    move-object/from16 v0, p0

    invoke-direct {v4, v0}, Lkm/mq4/side/MusicFace$2$1;-><init>(Lkm/mq4/side/MusicFace$2;)V

    invoke-virtual {v2, v4}, Lkm/mq4/side/MusicFace;->post(Ljava/lang/Runnable;)Z

    .line 142
    :cond_3b
    invoke-static {}, Lkm/mq4/side/MediaFeed;->now()Lkm/mq4/side/MediaFeed$Src;

    move-result-object v2

    .line 143
    move-object/from16 v0, p0

    iget-object v4, v0, Lkm/mq4/side/MusicFace$2;->this$0:Lkm/mq4/side/MusicFace;

    # getter for: Lkm/mq4/side/MusicFace;->wanted:Z
    invoke-static {v4}, Lkm/mq4/side/MusicFace;->access$300(Lkm/mq4/side/MusicFace;)Z

    move-result v4

    if-eqz v4, :cond_59

    if-eqz v2, :cond_59

    iget-boolean v4, v2, Lkm/mq4/side/MediaFeed$Src;->playing:Z

    if-eqz v4, :cond_59

    const-string v4, "carplay"

    iget-object v2, v2, Lkm/mq4/side/MediaFeed$Src;->id:Ljava/lang/String;

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_61

    .line 144
    :cond_59
    const-wide/16 v8, 0x12c

    invoke-static {v8, v9}, Ljava/lang/Thread;->sleep(J)V

    goto :goto_b

    .line 188
    :catch_5f
    move-exception v2

    .line 189
    return-void

    .line 147
    :cond_61
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J
    :try_end_64
    .catch Ljava/lang/InterruptedException; {:try_start_d .. :try_end_64} :catch_5f
    .catch Ljava/lang/Throwable; {:try_start_d .. :try_end_64} :catch_1af

    move-result-wide v8

    .line 148
    sub-long v14, v8, v6

    const-wide/16 v16, 0x3e8

    cmp-long v2, v14, v16

    if-lez v2, :cond_74

    .line 150
    :try_start_6d
    const-string v2, "KM|eqlive"

    const/4 v4, 0x0

    invoke-static {v2, v4}, Lkm/mq4/side/KmDaemon;->send(Ljava/lang/String;Lkm/mq4/side/KmDaemon$Answer;)V
    :try_end_73
    .catch Ljava/lang/InterruptedException; {:try_start_6d .. :try_end_73} :catch_5f
    .catch Ljava/lang/Throwable; {:try_start_6d .. :try_end_73} :catch_1b5

    move-wide v6, v8

    .line 152
    :cond_74
    if-nez v5, :cond_1c0

    .line 153
    sub-long v14, v8, v10

    const-wide/16 v16, 0xbb8

    cmp-long v2, v14, v16

    if-ltz v2, :cond_b

    .line 155
    :try_start_7e
    # invokes: Lkm/mq4/side/MusicFace;->map()Ljava/nio/MappedByteBuffer;
    invoke-static {}, Lkm/mq4/side/MusicFace;->access$400()Ljava/nio/MappedByteBuffer;
    :try_end_81
    .catch Ljava/lang/InterruptedException; {:try_start_7e .. :try_end_81} :catch_5f
    .catch Ljava/lang/Throwable; {:try_start_7e .. :try_end_81} :catch_1b9

    move-result-object v2

    .line 156
    if-nez v2, :cond_87

    move-wide v10, v8

    move-object v5, v2

    goto :goto_b

    :cond_87
    move-wide v10, v8

    .line 158
    :goto_88
    :try_start_88
    sget-object v4, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v2, v4}, Ljava/nio/MappedByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 159
    const/16 v4, 0x8

    invoke-virtual {v2, v4}, Ljava/nio/MappedByteBuffer;->getInt(I)I

    move-result v13

    .line 160
    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Ljava/nio/MappedByteBuffer;->getInt(I)I

    move-result v4

    const v5, 0x314c5043

    if-ne v4, v5, :cond_a1

    and-int/lit8 v4, v13, 0x1

    if-eqz v4, :cond_a4

    :cond_a1
    move-object v5, v2

    goto/16 :goto_b

    .line 161
    :cond_a4
    const/16 v4, 0x10

    invoke-virtual {v2, v4}, Ljava/nio/MappedByteBuffer;->getInt(I)I

    move-result v14

    const/16 v4, 0x24

    invoke-virtual {v2, v4}, Ljava/nio/MappedByteBuffer;->getInt(I)I

    move-result v15

    const/16 v4, 0x2c

    invoke-virtual {v2, v4}, Ljava/nio/MappedByteBuffer;->getInt(I)I

    .line 162
    const/16 v4, 0x50

    invoke-virtual {v2, v4}, Ljava/nio/MappedByteBuffer;->getInt(I)I

    move-result v4

    const/16 v5, 0x54

    invoke-virtual {v2, v5}, Ljava/nio/MappedByteBuffer;->getInt(I)I

    move-result v16

    .line 163
    const/4 v5, 0x0

    :goto_c2
    const/16 v17, 0x30

    move/from16 v0, v17

    if-ge v5, v0, :cond_e0

    mul-int/lit8 v17, v5, 0x4

    add-int/lit8 v17, v17, 0x58

    move/from16 v0, v17

    invoke-virtual {v2, v0}, Ljava/nio/MappedByteBuffer;->getInt(I)I

    move-result v17

    move/from16 v0, v17

    int-to-float v0, v0

    move/from16 v17, v0

    const/high16 v18, 0x42c80000    # 100.0f

    div-float v17, v17, v18

    aput v17, v12, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_c2

    .line 164
    :cond_e0
    const/16 v5, 0x8

    invoke-virtual {v2, v5}, Ljava/nio/MappedByteBuffer;->getInt(I)I

    move-result v5

    if-eq v5, v13, :cond_eb

    move-object v5, v2

    goto/16 :goto_b

    .line 165
    :cond_eb
    long-to-int v13, v8

    .line 166
    if-eqz v4, :cond_120

    sub-int v5, v13, v16

    const/16 v16, 0x258

    move/from16 v0, v16

    if-ge v5, v0, :cond_120

    const/4 v5, 0x1

    .line 167
    :goto_f7
    const/16 v16, 0x2

    move/from16 v0, v16

    if-ne v14, v0, :cond_102

    sub-int/2addr v13, v15

    const/16 v14, 0x258

    if-ge v13, v14, :cond_102

    .line 168
    :cond_102
    if-nez v5, :cond_122

    .line 169
    move-object/from16 v0, p0

    iget-object v4, v0, Lkm/mq4/side/MusicFace$2;->this$0:Lkm/mq4/side/MusicFace;

    # getter for: Lkm/mq4/side/MusicFace;->liveAt:J
    invoke-static {v4}, Lkm/mq4/side/MusicFace;->access$500(Lkm/mq4/side/MusicFace;)J
    :try_end_10b
    .catch Ljava/lang/InterruptedException; {:try_start_88 .. :try_end_10b} :catch_5f
    .catch Ljava/lang/Throwable; {:try_start_88 .. :try_end_10b} :catch_1af

    move-result-wide v4

    sub-long v4, v8, v4

    const-wide/16 v14, 0xbb8

    cmp-long v4, v4, v14

    if-lez v4, :cond_11d

    sub-long v4, v8, v10

    const-wide/16 v8, 0xbb8

    cmp-long v4, v4, v8

    if-lez v4, :cond_11d

    const/4 v2, 0x0

    :cond_11d
    move-object v5, v2

    .line 170
    goto/16 :goto_b

    .line 166
    :cond_120
    const/4 v5, 0x0

    goto :goto_f7

    .line 172
    :cond_122
    if-eqz v5, :cond_19a

    if-eq v4, v3, :cond_19a

    .line 174
    const/4 v3, 0x0

    :goto_127
    const/16 v5, 0x1e

    if-ge v3, v5, :cond_19d

    .line 175
    const-wide/high16 v14, 0x4049000000000000L    # 50.0

    const-wide v16, 0x4071800000000000L    # 280.0

    int-to-double v0, v3

    move-wide/from16 v18, v0

    const-wide/high16 v20, 0x403d000000000000L    # 29.0

    div-double v18, v18, v20

    :try_start_139
    invoke-static/range {v16 .. v19}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v16

    mul-double v14, v14, v16

    .line 176
    const-wide/high16 v16, 0x4034000000000000L    # 20.0

    div-double v14, v14, v16

    invoke-static {v14, v15}, Ljava/lang/Math;->log(D)D

    move-result-wide v14

    const-wide v16, 0x408f400000000000L    # 1000.0

    invoke-static/range {v16 .. v17}, Ljava/lang/Math;->log(D)D

    move-result-wide v16

    div-double v14, v14, v16

    const-wide v16, 0x4047800000000000L    # 47.0

    mul-double v14, v14, v16

    .line 177
    const/4 v5, 0x0

    const/16 v13, 0x2e

    double-to-int v0, v14

    move/from16 v16, v0

    move/from16 v0, v16

    invoke-static {v13, v0}, Ljava/lang/Math;->min(II)I

    move-result v13

    invoke-static {v5, v13}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 178
    int-to-double v0, v5

    move-wide/from16 v16, v0

    sub-double v14, v14, v16

    .line 179
    aget v13, v12, v5

    float-to-double v0, v13

    move-wide/from16 v16, v0

    const-wide/high16 v18, 0x3ff0000000000000L    # 1.0

    sub-double v18, v18, v14

    mul-double v16, v16, v18

    add-int/lit8 v5, v5, 0x1

    aget v5, v12, v5

    float-to-double v0, v5

    move-wide/from16 v18, v0

    mul-double v14, v14, v18

    add-double v14, v14, v16

    .line 180
    move-object/from16 v0, p0

    iget-object v5, v0, Lkm/mq4/side/MusicFace$2;->this$0:Lkm/mq4/side/MusicFace;

    const-wide v16, 0x4050800000000000L    # 66.0

    add-double v14, v14, v16

    const-wide/high16 v16, 0x404b000000000000L    # 54.0

    div-double v14, v14, v16

    double-to-float v13, v14

    # invokes: Lkm/mq4/side/MusicFace;->put(IF)V
    invoke-static {v5, v3, v13}, Lkm/mq4/side/MusicFace;->access$600(Lkm/mq4/side/MusicFace;IF)V

    .line 174
    add-int/lit8 v3, v3, 0x1

    goto :goto_127

    :cond_19a
    move-object v5, v2

    .line 184
    goto/16 :goto_b

    .line 186
    :cond_19d
    move-object/from16 v0, p0

    iget-object v3, v0, Lkm/mq4/side/MusicFace$2;->this$0:Lkm/mq4/side/MusicFace;

    # setter for: Lkm/mq4/side/MusicFace;->liveAt:J
    invoke-static {v3, v8, v9}, Lkm/mq4/side/MusicFace;->access$502(Lkm/mq4/side/MusicFace;J)J

    .line 187
    move-object/from16 v0, p0

    iget-object v3, v0, Lkm/mq4/side/MusicFace$2;->this$0:Lkm/mq4/side/MusicFace;

    invoke-virtual {v3}, Lkm/mq4/side/MusicFace;->postInvalidate()V
    :try_end_1ab
    .catch Ljava/lang/InterruptedException; {:try_start_139 .. :try_end_1ab} :catch_5f
    .catch Ljava/lang/Throwable; {:try_start_139 .. :try_end_1ab} :catch_1bd

    move v3, v4

    move-object v5, v2

    .line 192
    goto/16 :goto_b

    .line 190
    :catch_1af
    move-exception v2

    move v2, v3

    .line 191
    :goto_1b1
    const/4 v5, 0x0

    move v3, v2

    .line 192
    goto/16 :goto_b

    .line 190
    :catch_1b5
    move-exception v2

    move v2, v3

    move-wide v6, v8

    goto :goto_1b1

    :catch_1b9
    move-exception v2

    move v2, v3

    move-wide v10, v8

    goto :goto_1b1

    :catch_1bd
    move-exception v2

    move v2, v4

    goto :goto_1b1

    :cond_1c0
    move-object v2, v5

    goto/16 :goto_88
.end method
