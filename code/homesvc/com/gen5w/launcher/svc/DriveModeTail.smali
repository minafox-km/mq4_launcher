.class final Lcom/gen5w/launcher/svc/DriveModeTail;
.super Ljava/lang/Object;
.source "DriveModeTail.java"


# static fields
.field private static final MARK:Ljava/lang/String; = "SYS_DRIVE_MODE_DATA_M_RESP:"

.field private static final SAVE:Ljava/lang/String; = "/data/local/tmp/km-drive-mode"

.field private static volatile lastCode:I

.field private static volatile live:Z

.field private static volatile seq:J

.field private static thread:Ljava/lang/Thread;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .prologue
    .line 15
    const/4 v0, -0x1

    sput v0, Lcom/gen5w/launcher/svc/DriveModeTail;->lastCode:I

    .line 20
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/gen5w/launcher/svc/DriveModeTail;->seq:J

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    return-void
.end method

.method static synthetic access$000()I
    .registers 1

    .prologue
    .line 13
    sget v0, Lcom/gen5w/launcher/svc/DriveModeTail;->lastCode:I

    return v0
.end method

.method static synthetic access$002(I)I
    .registers 1

    .prologue
    .line 13
    sput p0, Lcom/gen5w/launcher/svc/DriveModeTail;->lastCode:I

    return p0
.end method

.method static synthetic access$102(Z)Z
    .registers 1

    .prologue
    .line 13
    sput-boolean p0, Lcom/gen5w/launcher/svc/DriveModeTail;->live:Z

    return p0
.end method

.method static synthetic access$208()J
    .registers 4

    .prologue
    .line 13
    sget-wide v0, Lcom/gen5w/launcher/svc/DriveModeTail;->seq:J

    const-wide/16 v2, 0x1

    add-long/2addr v2, v0

    sput-wide v2, Lcom/gen5w/launcher/svc/DriveModeTail;->seq:J

    return-wide v0
.end method

.method static synthetic access$300(I)V
    .registers 1

    .prologue
    .line 13
    invoke-static {p0}, Lcom/gen5w/launcher/svc/DriveModeTail;->save(I)V

    return-void
.end method

.method static ensureStarted()V
    .registers 0

    return-void
.end method

.method static lastCode()I
    .registers 1

    # KM: the vehicle network says it (KmRoad.Hold); the message this class waits for has no mode in this car
    sget v0, Lcom/gen5w/launcher/svc/KmRoad$Hold;->drive:I

    return v0
.end method

.method static live()Z
    .registers 1

    const/4 v0, 0x1

    return v0
.end method

.method static name(I)Ljava/lang/String;
    .registers 2

    .prologue
    .line 88
    packed-switch p0, :pswitch_data_12

    .line 93
    :pswitch_3
    const/4 v0, 0x0

    :goto_4
    return-object v0

    .line 89
    :pswitch_5
    const-string v0, "NORMAL"

    goto :goto_4

    .line 90
    :pswitch_8
    const-string v0, "ECO"

    goto :goto_4

    .line 91
    :pswitch_b
    const-string v0, "SPORT"

    goto :goto_4

    .line 92
    :pswitch_e
    const-string v0, "SMART"

    goto :goto_4

    .line 88
    nop

    :pswitch_data_12
    .packed-switch 0x1
        :pswitch_5
        :pswitch_8
        :pswitch_b
        :pswitch_3
        :pswitch_e
    .end packed-switch
.end method

.method static parseThirdByte(Ljava/lang/String;)I
    .registers 5

    .prologue
    const/4 v0, -0x1

    .line 76
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    const-string v2, "\\s+"

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 77
    array-length v2, v1

    const/4 v3, 0x3

    if-ge v2, v3, :cond_10

    .line 83
    :goto_f
    return v0

    .line 79
    :cond_10
    const/4 v2, 0x2

    :try_start_11
    aget-object v1, v1, v2

    .line 80
    const-string v2, "0x"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_23

    const-string v2, "0X"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_28

    :cond_23
    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 81
    :cond_28
    const/16 v2, 0x10

    invoke-static {v1, v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I
    :try_end_2d
    .catch Ljava/lang/NumberFormatException; {:try_start_11 .. :try_end_2d} :catch_2f

    move-result v0

    goto :goto_f

    .line 82
    :catch_2f
    move-exception v1

    goto :goto_f
.end method

.method private static save(I)V
    .registers 4

    .prologue
    .line 107
    :try_start_0
    new-instance v1, Ljava/io/FileOutputStream;

    const-string v0, "/data/local/tmp/km-drive-mode"

    invoke-direct {v1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V
    :try_end_7
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_7} :catch_2c

    .line 109
    :try_start_7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "UTF-8"

    invoke-virtual {v0, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_23
    .catchall {:try_start_7 .. :try_end_23} :catchall_27

    .line 111
    :try_start_23
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    .line 115
    :goto_26
    return-void

    .line 111
    :catchall_27
    move-exception v0

    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    .line 112
    throw v0
    :try_end_2c
    .catch Ljava/lang/Throwable; {:try_start_23 .. :try_end_2c} :catch_2c

    .line 113
    :catch_2c
    move-exception v0

    goto :goto_26
.end method
