.class final Lcom/gen5w/launcher/svc/KmPath$Ahead;
.super Ljava/lang/Object;
.source "KmPath.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/svc/KmPath;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Ahead"
.end annotation


# static fields
.field static final FAR:I = 0x7d0

.field private static final POS:Ljava/util/regex/Pattern;

.field private static final QUIET:J = 0x2328L

.field private static final STUB:Ljava/util/regex/Pattern;


# instance fields
.field private gone:D

.field private guides:Z

.field private posAt:J

.field private stubAt:J

.field private final stubs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<[I>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 84
    const-string v0, "updateSTD_POS_P_Info\\(\\) offset: (\\d+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/gen5w/launcher/svc/KmPath$Ahead;->POS:Ljava/util/regex/Pattern;

    .line 85
    const-string v0, "updateSTD_STUB_E_Info\\(\\) offset: (\\d+) .*?calculatedRoute: (\\d+) turnAngle: (\\d+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/gen5w/launcher/svc/KmPath$Ahead;->STUB:Ljava/util/regex/Pattern;

    return-void
.end method

.method constructor <init>()V
    .registers 2

    .prologue
    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 86
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/svc/KmPath$Ahead;->stubs:Ljava/util/List;

    return-void
.end method


# virtual methods
.method declared-synchronized clear()V
    .registers 3

    .prologue
    .line 94
    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmPath$Ahead;->stubs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 95
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/KmPath$Ahead;->guides:Z

    .line 96
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/gen5w/launcher/svc/KmPath$Ahead;->gone:D

    .line 97
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/gen5w/launcher/svc/KmPath$Ahead;->stubAt:J

    iput-wide v0, p0, Lcom/gen5w/launcher/svc/KmPath$Ahead;->posAt:J
    :try_end_13
    .catchall {:try_start_1 .. :try_end_13} :catchall_15

    .line 98
    monitor-exit p0

    return-void

    .line 94
    :catchall_15
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized line(Ljava/lang/String;J)V
    .registers 12

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 101
    monitor-enter p0

    :try_start_3
    const-string v0, "updateSTD_"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    :try_end_8
    .catchall {:try_start_3 .. :try_end_8} :catchall_53

    move-result v0

    if-nez v0, :cond_d

    .line 133
    :cond_b
    :goto_b
    monitor-exit p0

    return-void

    .line 104
    :cond_d
    :try_start_d
    sget-object v0, Lcom/gen5w/launcher/svc/KmPath$Ahead;->POS:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 105
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-eqz v3, :cond_56

    .line 106
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 107
    const/16 v1, 0x5a

    if-gt v0, v1, :cond_2c

    .line 108
    iget-wide v2, p0, Lcom/gen5w/launcher/svc/KmPath$Ahead;->gone:D

    int-to-double v0, v0

    add-double/2addr v0, v2

    iput-wide v0, p0, Lcom/gen5w/launcher/svc/KmPath$Ahead;->gone:D

    .line 110
    :cond_2c
    iput-wide p2, p0, Lcom/gen5w/launcher/svc/KmPath$Ahead;->posAt:J

    .line 111
    :goto_2e
    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmPath$Ahead;->stubs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmPath$Ahead;->stubs:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    const/4 v1, 0x0

    aget v0, v0, v1

    int-to-double v0, v0

    iget-wide v2, p0, Lcom/gen5w/launcher/svc/KmPath$Ahead;->gone:D

    const-wide/high16 v4, 0x404e000000000000L    # 60.0

    sub-double/2addr v2, v4

    cmpg-double v0, v0, v2

    if-gez v0, :cond_b

    .line 112
    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmPath$Ahead;->stubs:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;
    :try_end_52
    .catchall {:try_start_d .. :try_end_52} :catchall_53

    goto :goto_2e

    .line 101
    :catchall_53
    move-exception v0

    monitor-exit p0

    throw v0

    .line 116
    :cond_56
    :try_start_56
    sget-object v0, Lcom/gen5w/launcher/svc/KmPath$Ahead;->STUB:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    .line 117
    invoke-virtual {v3}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 118
    const/4 v0, 0x3

    invoke-virtual {v3, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    .line 119
    const/4 v0, 0x1

    invoke-virtual {v3, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 120
    const/16 v5, 0xfd

    if-gt v4, v5, :cond_b

    const/16 v5, 0x834

    if-gt v0, v5, :cond_b

    .line 123
    iget-wide v6, p0, Lcom/gen5w/launcher/svc/KmPath$Ahead;->gone:D

    double-to-int v5, v6

    add-int/2addr v5, v0

    .line 125
    :goto_80
    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmPath$Ahead;->stubs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_ad

    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmPath$Ahead;->stubs:Ljava/util/List;

    iget-object v6, p0, Lcom/gen5w/launcher/svc/KmPath$Ahead;->stubs:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    add-int/lit8 v6, v6, -0x1

    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    const/4 v6, 0x0

    aget v0, v0, v6

    add-int/lit8 v6, v5, -0xc

    if-le v0, v6, :cond_ad

    .line 126
    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmPath$Ahead;->stubs:Ljava/util/List;

    iget-object v6, p0, Lcom/gen5w/launcher/svc/KmPath$Ahead;->stubs:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    add-int/lit8 v6, v6, -0x1

    invoke-interface {v0, v6}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_80

    .line 128
    :cond_ad
    int-to-float v0, v4

    const/high16 v4, 0x43b40000    # 360.0f

    mul-float/2addr v0, v4

    const/high16 v4, 0x437e0000    # 254.0f

    div-float/2addr v0, v4

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 129
    iget-object v4, p0, Lcom/gen5w/launcher/svc/KmPath$Ahead;->stubs:Ljava/util/List;

    const/4 v6, 0x3

    new-array v6, v6, [I

    const/4 v7, 0x0

    aput v5, v6, v7

    const/4 v5, 0x1

    const/16 v7, 0xb4

    if-le v0, v7, :cond_c7

    add-int/lit16 v0, v0, -0x168

    :cond_c7
    aput v0, v6, v5

    const/4 v5, 0x2

    const/4 v0, 0x2

    invoke-virtual {v3, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    const-string v7, "1"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ee

    move v0, v1

    :goto_d8
    aput v0, v6, v5

    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 130
    iput-wide p2, p0, Lcom/gen5w/launcher/svc/KmPath$Ahead;->stubAt:J

    .line 131
    const/4 v0, 0x2

    invoke-virtual {v3, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/KmPath$Ahead;->guides:Z
    :try_end_ec
    .catchall {:try_start_56 .. :try_end_ec} :catchall_53

    goto/16 :goto_b

    :cond_ee
    move v0, v2

    .line 129
    goto :goto_d8
.end method

.method declared-synchronized told(J)Ljava/lang/String;
    .registers 16

    .prologue
    const/4 v1, 0x0

    const/4 v12, 0x1

    const/4 v4, -0x1

    const/4 v0, 0x0

    .line 139
    monitor-enter p0

    :try_start_5
    iget-wide v2, p0, Lcom/gen5w/launcher/svc/KmPath$Ahead;->posAt:J

    const-wide/16 v6, 0x0

    cmp-long v2, v2, v6

    if-eqz v2, :cond_17

    iget-wide v2, p0, Lcom/gen5w/launcher/svc/KmPath$Ahead;->posAt:J
    :try_end_f
    .catchall {:try_start_5 .. :try_end_f} :catchall_c0

    sub-long v2, p1, v2

    const-wide/16 v6, 0x2328

    cmp-long v2, v2, v6

    if-lez v2, :cond_1a

    :cond_17
    move-object v0, v1

    .line 167
    :goto_18
    monitor-exit p0

    return-object v0

    .line 142
    :cond_1a
    :try_start_1a
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    .line 147
    iget-object v2, p0, Lcom/gen5w/launcher/svc/KmPath$Ahead;->stubs:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    move v5, v4

    move v6, v0

    move v2, v0

    :cond_28
    :goto_28
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_c3

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    .line 148
    const/4 v3, 0x0

    aget v3, v0, v3

    iget-wide v10, p0, Lcom/gen5w/launcher/svc/KmPath$Ahead;->gone:D

    double-to-int v7, v10

    sub-int/2addr v3, v7

    .line 149
    const/16 v7, -0xf

    if-lt v3, v7, :cond_28

    add-int/lit8 v7, v6, 0x1

    const/16 v10, 0x5a

    if-le v6, v10, :cond_47

    move v6, v7

    .line 150
    goto :goto_28

    .line 152
    :cond_47
    if-gez v5, :cond_6c

    .line 153
    const/4 v2, 0x2

    aget v2, v0, v2

    move v5, v2

    .line 158
    :cond_4d
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-nez v2, :cond_81

    const-string v2, ""

    :goto_55
    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v6, 0x3a

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    const/4 v6, 0x1

    aget v0, v0, v6

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move v6, v7

    move v2, v3

    .line 160
    goto :goto_28

    .line 154
    :cond_6c
    if-ne v5, v12, :cond_4d

    const/4 v6, 0x2

    aget v6, v0, v6

    if-nez v6, :cond_4d

    move v0, v3

    .line 161
    :goto_74
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-nez v3, :cond_86

    .line 164
    iget-boolean v0, p0, Lcom/gen5w/launcher/svc/KmPath$Ahead;->guides:Z

    if-eqz v0, :cond_84

    const-string v0, "P|2000|2500:0|1"

    goto :goto_18

    .line 158
    :cond_81
    const-string v2, ","

    goto :goto_55

    :cond_84
    move-object v0, v1

    .line 164
    goto :goto_18

    .line 167
    :cond_86
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "P|"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-ltz v0, :cond_b1

    :goto_93
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_18

    :cond_b1
    iget-wide v6, p0, Lcom/gen5w/launcher/svc/KmPath$Ahead;->stubAt:J
    :try_end_b3
    .catchall {:try_start_1a .. :try_end_b3} :catchall_c0

    sub-long v6, p1, v6

    const-wide/16 v10, 0x9c4

    cmp-long v0, v6, v10

    if-lez v0, :cond_be

    const/16 v0, 0x7d0

    goto :goto_93

    :cond_be
    move v0, v2

    goto :goto_93

    .line 139
    :catchall_c0
    move-exception v0

    monitor-exit p0

    throw v0

    :cond_c3
    move v0, v4

    goto :goto_74
.end method
