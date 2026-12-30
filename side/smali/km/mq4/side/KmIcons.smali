.class final Lkm/mq4/side/KmIcons;
.super Ljava/lang/Object;
.source "KmIcons.java"


# static fields
.field private static final P:Landroid/graphics/Paint;

.field private static final PATHS:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "[",
            "Landroid/graphics/Path;",
            ">;"
        }
    .end annotation
.end field

.field private static final ROLES:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "[I>;"
        }
    .end annotation
.end field

.field private static dark:Z


# direct methods
.method static constructor <clinit>()V
    .registers 9

    .prologue
    const/4 v8, 0x4

    const/4 v7, 0x0

    const/4 v6, 0x1

    const/4 v5, 0x3

    const/4 v4, 0x2

    .line 15
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lkm/mq4/side/KmIcons;->ROLES:Ljava/util/HashMap;

    .line 16
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lkm/mq4/side/KmIcons;->PATHS:Ljava/util/HashMap;

    .line 17
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v6}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Lkm/mq4/side/KmIcons;->P:Landroid/graphics/Paint;

    .line 19
    sget-object v0, Lkm/mq4/side/KmIcons;->P:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 20
    sget-object v0, Lkm/mq4/side/KmIcons;->P:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 21
    sget-object v0, Lkm/mq4/side/KmIcons;->P:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 22
    const-string v0, "seat"

    new-array v1, v5, [I

    fill-array-data v1, :array_184

    new-array v2, v5, [Ljava/lang/String;

    const-string v3, "M7 16 V4.6 C7 3.7 7.7 3 8.6 3 H9.4 C10.3 3 10.9 3.8 10.8 4.7 L10.1 11.5 H17.2 C18.2 11.5 19 12.3 19 13.3 V15.2 C19 16.2 18.2 17 17.2 17 H8 C7.4 17 7 16.6 7 16 Z"

    aput-object v3, v2, v7

    const-string v3, "M9 20.5 H17"

    aput-object v3, v2, v6

    const-string v3, "M13.5 9.5 C11.9 8.525 11.9 7.225 13.5 6.25 C15.1 5.275 15.1 3.975 13.5 3 M17 9.5 C15.4 8.525 15.4 7.225 17 6.25 C18.6 5.275 18.6 3.975 17 3"

    aput-object v3, v2, v4

    invoke-static {v0, v1, v2}, Lkm/mq4/side/KmIcons;->put(Ljava/lang/String;[I[Ljava/lang/String;)V

    .line 23
    const-string v0, "seat_vent"

    new-array v1, v5, [I

    fill-array-data v1, :array_18e

    new-array v2, v5, [Ljava/lang/String;

    const-string v3, "M7 16 V4.6 C7 3.7 7.7 3 8.6 3 H9.4 C10.3 3 10.9 3.8 10.8 4.7 L10.1 11.5 H17.2 C18.2 11.5 19 12.3 19 13.3 V15.2 C19 16.2 18.2 17 17.2 17 H8 C7.4 17 7 16.6 7 16 Z"

    aput-object v3, v2, v7

    const-string v3, "M9 20.5 H17"

    aput-object v3, v2, v6

    const-string v3, "M13.5 9.5 V3.5 M12.2 4.8 L13.5 3.5 L14.8 4.8 M17 9.5 V3.5 M15.7 4.8 L17 3.5 L18.3 4.8"

    aput-object v3, v2, v4

    invoke-static {v0, v1, v2}, Lkm/mq4/side/KmIcons;->put(Ljava/lang/String;[I[Ljava/lang/String;)V

    .line 24
    const-string v0, "steering"

    new-array v1, v8, [I

    fill-array-data v1, :array_198

    new-array v2, v8, [Ljava/lang/String;

    const-string v3, "M12 8 C15.6 8 18.5 10.9 18.5 14.5 C18.5 18.1 15.6 21 12 21 C8.4 21 5.5 18.1 5.5 14.5 C5.5 10.9 8.4 8 12 8 Z"

    aput-object v3, v2, v7

    const-string v3, "M5.7 13.6 L10.3 14.2 M18.3 13.6 L13.7 14.2 M12 16.2 V20.8"

    aput-object v3, v2, v6

    const-string v3, "M12 12.8 C12.9 12.8 13.7 13.6 13.7 14.5 C13.7 15.4 12.9 16.2 12 16.2 C11.1 16.2 10.3 15.4 10.3 14.5 C10.3 13.6 11.1 12.8 12 12.8 Z"

    aput-object v3, v2, v4

    const-string v3, "M8.5 6 C6.9 5.37 6.9 4.53 8.5 3.9 C10.1 3.27 10.1 2.43 8.5 1.8 M12 6 C10.4 5.37 10.4 4.53 12 3.9 C13.6 3.27 13.6 2.43 12 1.8 M15.5 6 C13.9 5.37 13.9 4.53 15.5 3.9 C17.1 3.27 17.1 2.43 15.5 1.8"

    aput-object v3, v2, v5

    invoke-static {v0, v1, v2}, Lkm/mq4/side/KmIcons;->put(Ljava/lang/String;[I[Ljava/lang/String;)V

    .line 25
    const-string v0, "rear_defrost"

    new-array v1, v5, [I

    fill-array-data v1, :array_1a4

    new-array v2, v5, [Ljava/lang/String;

    const-string v3, "M5.5 4 H18.5 C19.9 4 21 5.1 21 6.5 V15.5 C21 16.9 19.9 18 18.5 18 H5.5 C4.1 18 3 16.9 3 15.5 V6.5 C3 5.1 4.1 4 5.5 4 Z"

    aput-object v3, v2, v7

    const-string v3, "M8 21 H16"

    aput-object v3, v2, v6

    const-string v3, "M8.5 15 C6.9 13.8 6.9 12.2 8.5 11 C10.1 9.8 10.1 8.2 8.5 7 M12 15 C10.4 13.8 10.4 12.2 12 11 C13.6 9.8 13.6 8.2 12 7 M15.5 15 C13.9 13.8 13.9 12.2 15.5 11 C17.1 9.8 17.1 8.2 15.5 7"

    aput-object v3, v2, v4

    invoke-static {v0, v1, v2}, Lkm/mq4/side/KmIcons;->put(Ljava/lang/String;[I[Ljava/lang/String;)V

    .line 26
    const-string v0, "front_defrost"

    new-array v1, v4, [I

    fill-array-data v1, :array_1ae

    new-array v2, v4, [Ljava/lang/String;

    const-string v3, "M3 18 C3.4 12.4 7.2 9.5 12 9.5 C16.8 9.5 20.6 12.4 21 18 Z"

    aput-object v3, v2, v7

    const-string v3, "M8.5 16 C6.9 14.65 6.9 12.85 8.5 11.5 C10.1 10.15 10.1 8.35 8.5 7 M12 16 C10.4 14.35 10.4 12.15 12 10.5 C13.6 8.85 13.6 6.65 12 5 M15.5 16 C13.9 14.65 13.9 12.85 15.5 11.5 C17.1 10.15 17.1 8.35 15.5 7"

    aput-object v3, v2, v6

    invoke-static {v0, v1, v2}, Lkm/mq4/side/KmIcons;->put(Ljava/lang/String;[I[Ljava/lang/String;)V

    .line 27
    const-string v0, "ac"

    new-array v1, v4, [I

    fill-array-data v1, :array_1b6

    new-array v2, v4, [Ljava/lang/String;

    const-string v3, "M12 3 V21 M4.2 7.5 L19.8 16.5 M4.2 16.5 L19.8 7.5"

    aput-object v3, v2, v7

    const-string v3, "M9.8 4.6 L12 6.4 L14.2 4.6 M9.8 19.4 L12 17.6 L14.2 19.4 M4.6 10.6 L6.6 9.6 L6.2 7.2 M19.4 13.4 L17.4 14.4 L17.8 16.8 M4.6 13.4 L6.6 14.4 L6.2 16.8 M19.4 10.6 L17.4 9.6 L17.8 7.2"

    aput-object v3, v2, v6

    invoke-static {v0, v1, v2}, Lkm/mq4/side/KmIcons;->put(Ljava/lang/String;[I[Ljava/lang/String;)V

    .line 28
    const-string v0, "climate"

    new-array v1, v4, [I

    fill-array-data v1, :array_1be

    new-array v2, v4, [Ljava/lang/String;

    const-string v3, "M12 10.2 C11.4 6.6 12.4 3.6 15 3.2 C17.4 2.9 18.2 5.6 16.2 7.6 C15.1 8.7 13.6 9.6 12 10.2 Z M13.6 12.8 C16.4 15.1 17.4 18.1 15.6 20 C13.9 21.8 11.8 19.9 12.4 17.1 C12.8 15.6 13.3 14.1 13.6 12.8 Z M10.4 13 C7 14.3 3.9 13.7 3.2 11.2 C2.6 8.9 5.3 8 7.3 9.6 C8.5 10.6 9.6 11.8 10.4 13 Z"

    aput-object v3, v2, v7

    const-string v3, "M12 10.4 C12.9 10.4 13.6 11.1 13.6 12 C13.6 12.9 12.9 13.6 12 13.6 C11.1 13.6 10.4 12.9 10.4 12 C10.4 11.1 11.1 10.4 12 10.4 Z"

    aput-object v3, v2, v6

    invoke-static {v0, v1, v2}, Lkm/mq4/side/KmIcons;->put(Ljava/lang/String;[I[Ljava/lang/String;)V

    .line 29
    const-string v0, "recirc"

    new-array v1, v4, [I

    fill-array-data v1, :array_1c6

    new-array v2, v4, [Ljava/lang/String;

    const-string v3, "M3 17 V13.6 L5.4 9 C5.8 8.4 6.4 8 7.1 8 H16.9 C17.6 8 18.2 8.4 18.6 9 L21 13.6 V17 Z M6.5 17 V19 M17.5 17 V19"

    aput-object v3, v2, v7

    const-string v3, "M8.5 13.8 C8.5 11.9 10.1 10.8 12 10.8 C13.9 10.8 15.5 11.9 15.5 13.8 M14 12.6 L15.5 13.9 L16.8 12.4"

    aput-object v3, v2, v6

    invoke-static {v0, v1, v2}, Lkm/mq4/side/KmIcons;->put(Ljava/lang/String;[I[Ljava/lang/String;)V

    .line 30
    const-string v0, "door_lock"

    new-array v1, v5, [I

    fill-array-data v1, :array_1ce

    new-array v2, v5, [Ljava/lang/String;

    const-string v3, "M6.5 11 H17.5 C18.3 11 19 11.7 19 12.5 V19 C19 19.8 18.3 20.5 17.5 20.5 H6.5 C5.7 20.5 5 19.8 5 19 V12.5 C5 11.7 5.7 11 6.5 11 Z"

    aput-object v3, v2, v7

    const-string v3, "M8 11 V8 C8 5.8 9.8 4 12 4 C14.2 4 16 5.8 16 8 V11"

    aput-object v3, v2, v6

    const-string v3, "M12 14.3 V17.2"

    aput-object v3, v2, v4

    invoke-static {v0, v1, v2}, Lkm/mq4/side/KmIcons;->put(Ljava/lang/String;[I[Ljava/lang/String;)V

    .line 31
    const-string v0, "door_unlock"

    new-array v1, v5, [I

    fill-array-data v1, :array_1d8

    new-array v2, v5, [Ljava/lang/String;

    const-string v3, "M6.5 11 H17.5 C18.3 11 19 11.7 19 12.5 V19 C19 19.8 18.3 20.5 17.5 20.5 H6.5 C5.7 20.5 5 19.8 5 19 V12.5 C5 11.7 5.7 11 6.5 11 Z"

    aput-object v3, v2, v7

    const-string v3, "M8 11 V8 C8 5.8 9.8 4 12 4 C13.6 4 15 5 15.6 6.3"

    aput-object v3, v2, v6

    const-string v3, "M12 14.3 V17.2"

    aput-object v3, v2, v4

    invoke-static {v0, v1, v2}, Lkm/mq4/side/KmIcons;->put(Ljava/lang/String;[I[Ljava/lang/String;)V

    .line 32
    const-string v0, "trunk"

    new-array v1, v5, [I

    fill-array-data v1, :array_1e2

    new-array v2, v5, [Ljava/lang/String;

    const-string v3, "M4 20 V13 C4 12.1 4.6 11.3 5.4 11 L7.2 10.2 H16.8 L18.6 11 C19.4 11.3 20 12.1 20 13 V20 Z M4 17 H20"

    aput-object v3, v2, v7

    const-string v3, "M7.2 10.2 L8.6 3.5 H15.4 L16.8 10.2"

    aput-object v3, v2, v6

    const-string v3, "M12 15 V12.8 M10.7 14 L12 12.7 L13.3 14"

    aput-object v3, v2, v4

    invoke-static {v0, v1, v2}, Lkm/mq4/side/KmIcons;->put(Ljava/lang/String;[I[Ljava/lang/String;)V

    .line 33
    const-string v0, "window_open"

    new-array v1, v4, [I

    fill-array-data v1, :array_1ec

    new-array v2, v4, [Ljava/lang/String;

    const-string v3, "M4 18 V10.5 L9.5 5 H20 V18 Z"

    aput-object v3, v2, v7

    const-string v3, "M14 8.5 V15 M11.8 12.8 L14 15 L16.2 12.8"

    aput-object v3, v2, v6

    invoke-static {v0, v1, v2}, Lkm/mq4/side/KmIcons;->put(Ljava/lang/String;[I[Ljava/lang/String;)V

    .line 34
    const-string v0, "window_close"

    new-array v1, v4, [I

    fill-array-data v1, :array_1f4

    new-array v2, v4, [Ljava/lang/String;

    const-string v3, "M4 18 V10.5 L9.5 5 H20 V18 Z"

    aput-object v3, v2, v7

    const-string v3, "M14 15 V8.5 M11.8 10.7 L14 8.5 L16.2 10.7"

    aput-object v3, v2, v6

    invoke-static {v0, v1, v2}, Lkm/mq4/side/KmIcons;->put(Ljava/lang/String;[I[Ljava/lang/String;)V

    .line 35
    const-string v0, "window_half"

    new-array v1, v5, [I

    fill-array-data v1, :array_1fc

    new-array v2, v5, [Ljava/lang/String;

    const-string v3, "M4 18 V10.5 L9.5 5 H20 V18 Z"

    aput-object v3, v2, v7

    const-string v3, "M5 12 H19"

    aput-object v3, v2, v6

    const-string v3, "M14 6.8 V10 M12.4 8.4 L14 10 L15.6 8.4"

    aput-object v3, v2, v4

    invoke-static {v0, v1, v2}, Lkm/mq4/side/KmIcons;->put(Ljava/lang/String;[I[Ljava/lang/String;)V

    .line 36
    const-string v0, "window_vent"

    new-array v1, v5, [I

    fill-array-data v1, :array_206

    new-array v2, v5, [Ljava/lang/String;

    const-string v3, "M4 18 V10.5 L9.5 5 H20 V18 Z"

    aput-object v3, v2, v7

    const-string v3, "M8.2 8 H19"

    aput-object v3, v2, v6

    const-string v3, "M9 13 C10.5 12 12 14 13.5 13 C15 12 16.5 14 18 13 M9 15.8 C10.5 14.8 12 16.8 13.5 15.8 C15 14.8 16.5 16.8 18 15.8"

    aput-object v3, v2, v4

    invoke-static {v0, v1, v2}, Lkm/mq4/side/KmIcons;->put(Ljava/lang/String;[I[Ljava/lang/String;)V

    .line 37
    return-void

    .line 22
    :array_184
    .array-data 4
        0x0
        0x1
        0x2
    .end array-data

    .line 23
    :array_18e
    .array-data 4
        0x0
        0x1
        0x3
    .end array-data

    .line 24
    :array_198
    .array-data 4
        0x0
        0x1
        0x0
        0x2
    .end array-data

    .line 25
    :array_1a4
    .array-data 4
        0x0
        0x1
        0x2
    .end array-data

    .line 26
    :array_1ae
    .array-data 4
        0x0
        0x2
    .end array-data

    .line 27
    :array_1b6
    .array-data 4
        0x0
        0x3
    .end array-data

    .line 28
    :array_1be
    .array-data 4
        0x0
        0x1
    .end array-data

    .line 29
    :array_1c6
    .array-data 4
        0x0
        0x3
    .end array-data

    .line 30
    :array_1ce
    .array-data 4
        0x0
        0x0
        0x3
    .end array-data

    .line 31
    :array_1d8
    .array-data 4
        0x0
        0x0
        0x2
    .end array-data

    .line 32
    :array_1e2
    .array-data 4
        0x0
        0x1
        0x3
    .end array-data

    .line 33
    :array_1ec
    .array-data 4
        0x0
        0x3
    .end array-data

    .line 34
    :array_1f4
    .array-data 4
        0x0
        0x3
    .end array-data

    .line 35
    :array_1fc
    .array-data 4
        0x0
        0x1
        0x3
    .end array-data

    .line 36
    :array_206
    .array-data 4
        0x0
        0x1
        0x3
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static color(IZ)I
    .registers 3

    .prologue
    .line 49
    packed-switch p0, :pswitch_data_2c

    .line 53
    if-eqz p1, :cond_27

    const v0, -0xfd7b39

    :goto_8
    return v0

    .line 50
    :pswitch_9
    if-eqz p1, :cond_f

    const v0, -0xe1dad3

    goto :goto_8

    :cond_f
    const v0, -0xd0a08

    goto :goto_8

    .line 51
    :pswitch_13
    if-eqz p1, :cond_19

    const v0, -0x948b80

    goto :goto_8

    :cond_19
    const v0, -0x65594e

    goto :goto_8

    .line 52
    :pswitch_1d
    if-eqz p1, :cond_23

    const v0, -0x2688fa

    goto :goto_8

    :cond_23
    const v0, -0x440dc

    goto :goto_8

    .line 53
    :cond_27
    const v0, -0xc74208

    goto :goto_8

    .line 49
    nop

    :pswitch_data_2c
    .packed-switch 0x0
        :pswitch_9
        :pswitch_13
        :pswitch_1d
    .end packed-switch
.end method

.method static draw(Landroid/graphics/Canvas;Ljava/lang/String;FFFZ)V
    .registers 14

    .prologue
    const/4 v3, 0x0

    const/high16 v7, 0x41400000    # 12.0f

    const/high16 v6, 0x40000000    # 2.0f

    .line 68
    sget-object v0, Lkm/mq4/side/KmIcons;->PATHS:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/graphics/Path;

    .line 69
    if-nez v0, :cond_10

    .line 83
    :goto_f
    return-void

    .line 70
    :cond_10
    sget-object v1, Lkm/mq4/side/KmIcons;->ROLES:Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    .line 71
    invoke-static {}, Lkm/mq4/side/Theme;->isDay()Z

    move-result v2

    if-eqz v2, :cond_61

    sget-boolean v2, Lkm/mq4/side/KmIcons;->dark:Z

    if-nez v2, :cond_61

    const/4 v2, 0x1

    .line 72
    :goto_23
    const/high16 v4, 0x41c00000    # 24.0f

    div-float v4, p4, v4

    .line 73
    invoke-virtual {p0}, Landroid/graphics/Canvas;->save()I

    .line 74
    div-float v5, p4, v6

    sub-float v5, p2, v5

    div-float v6, p4, v6

    sub-float v6, p3, v6

    invoke-virtual {p0, v5, v6}, Landroid/graphics/Canvas;->translate(FF)V

    .line 75
    invoke-virtual {p0, v4, v4}, Landroid/graphics/Canvas;->scale(FF)V

    .line 76
    if-eqz p5, :cond_41

    const/high16 v4, -0x40800000    # -1.0f

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-virtual {p0, v4, v5, v7, v7}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 77
    :cond_41
    sget-object v4, Lkm/mq4/side/KmIcons;->P:Landroid/graphics/Paint;

    const v5, 0x3fcccccd    # 1.6f

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 78
    :goto_49
    array-length v4, v0

    if-ge v3, v4, :cond_63

    .line 79
    sget-object v4, Lkm/mq4/side/KmIcons;->P:Landroid/graphics/Paint;

    aget v5, v1, v3

    invoke-static {v5, v2}, Lkm/mq4/side/KmIcons;->color(IZ)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 80
    aget-object v4, v0, v3

    sget-object v5, Lkm/mq4/side/KmIcons;->P:Landroid/graphics/Paint;

    invoke-virtual {p0, v4, v5}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 78
    add-int/lit8 v3, v3, 0x1

    goto :goto_49

    :cond_61
    move v2, v3

    .line 71
    goto :goto_23

    .line 82
    :cond_63
    invoke-virtual {p0}, Landroid/graphics/Canvas;->restore()V

    goto :goto_f
.end method

.method private static f(Ljava/lang/String;)F
    .registers 2

    .prologue
    .line 125
    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    return v0
.end method

.method static night(Landroid/graphics/Canvas;Ljava/lang/String;FFF)V
    .registers 11

    .prologue
    const/4 v5, 0x0

    .line 61
    const/4 v0, 0x1

    sput-boolean v0, Lkm/mq4/side/KmIcons;->dark:Z

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    .line 62
    invoke-static/range {v0 .. v5}, Lkm/mq4/side/KmIcons;->draw(Landroid/graphics/Canvas;Ljava/lang/String;FFFZ)V

    .line 63
    sput-boolean v5, Lkm/mq4/side/KmIcons;->dark:Z

    .line 64
    return-void
.end method

.method static page1(Landroid/graphics/Canvas;IFFF)V
    .registers 12

    .prologue
    const/4 v6, 0x5

    const/4 v5, 0x1

    const/4 v0, 0x0

    .line 87
    const/4 v1, 0x6

    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "climate"

    aput-object v2, v1, v0

    const-string v2, "ac"

    aput-object v2, v1, v5

    const/4 v2, 0x2

    const-string v3, "steering"

    aput-object v3, v1, v2

    const/4 v2, 0x3

    const-string v3, "rear_defrost"

    aput-object v3, v1, v2

    const/4 v2, 0x4

    const-string v3, "seat"

    aput-object v3, v1, v2

    const-string v2, "seat"

    aput-object v2, v1, v6

    .line 88
    if-ltz p1, :cond_26

    array-length v2, v1

    if-lt p1, v2, :cond_27

    .line 90
    :cond_26
    :goto_26
    return-void

    .line 89
    :cond_27
    aget-object v1, v1, p1

    const v2, 0x3f6b851f    # 0.92f

    mul-float v4, p4, v2

    if-ne p1, v6, :cond_37

    :goto_30
    move-object v0, p0

    move v2, p2

    move v3, p3

    invoke-static/range {v0 .. v5}, Lkm/mq4/side/KmIcons;->draw(Landroid/graphics/Canvas;Ljava/lang/String;FFFZ)V

    goto :goto_26

    :cond_37
    move v5, v0

    goto :goto_30
.end method

.method private static parse(Ljava/lang/String;)Landroid/graphics/Path;
    .registers 14

    .prologue
    const/4 v7, 0x0

    const/4 v2, 0x0

    .line 93
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    .line 94
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    const-string v3, "[\\s,]+"

    invoke-virtual {v1, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v12

    .line 95
    const/16 v3, 0x4d

    move v1, v7

    move v8, v2

    move v9, v2

    move v4, v2

    move v5, v2

    move v6, v3

    .line 98
    :goto_19
    array-length v2, v12

    if-ge v1, v2, :cond_d9

    .line 99
    aget-object v3, v12, v1

    .line 100
    invoke-virtual {v3, v7}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 101
    invoke-static {v2}, Ljava/lang/Character;->isLetter(C)Z

    move-result v10

    if-eqz v10, :cond_da

    .line 103
    const/4 v6, 0x1

    invoke-virtual {v3, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    .line 104
    const/16 v6, 0x5a

    if-ne v2, v6, :cond_3a

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    add-int/lit8 v1, v1, 0x1

    move v4, v8

    move v5, v9

    move v6, v2

    goto :goto_19

    .line 105
    :cond_3a
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :cond_44

    add-int/lit8 v1, v1, 0x1

    move v6, v2

    goto :goto_19

    .line 106
    :cond_44
    aput-object v3, v12, v1

    move v10, v2

    .line 108
    :goto_47
    sparse-switch v10, :sswitch_data_de

    .line 119
    add-int/lit8 v1, v1, 0x1

    move v2, v8

    move v3, v9

    :goto_4e
    move v8, v2

    move v9, v3

    move v6, v10

    .line 121
    goto :goto_19

    .line 109
    :sswitch_52
    add-int/lit8 v2, v1, 0x1

    aget-object v1, v12, v1

    invoke-static {v1}, Lkm/mq4/side/KmIcons;->f(Ljava/lang/String;)F

    move-result v9

    add-int/lit8 v1, v2, 0x1

    aget-object v2, v12, v2

    invoke-static {v2}, Lkm/mq4/side/KmIcons;->f(Ljava/lang/String;)F

    move-result v8

    invoke-virtual {v0, v9, v8}, Landroid/graphics/Path;->moveTo(FF)V

    const/16 v10, 0x4c

    move v2, v8

    move v3, v9

    move v4, v8

    move v5, v9

    goto :goto_4e

    .line 110
    :sswitch_6c
    add-int/lit8 v2, v1, 0x1

    aget-object v1, v12, v1

    invoke-static {v1}, Lkm/mq4/side/KmIcons;->f(Ljava/lang/String;)F

    move-result v5

    add-int/lit8 v1, v2, 0x1

    aget-object v2, v12, v2

    invoke-static {v2}, Lkm/mq4/side/KmIcons;->f(Ljava/lang/String;)F

    move-result v4

    invoke-virtual {v0, v5, v4}, Landroid/graphics/Path;->lineTo(FF)V

    move v2, v8

    move v3, v9

    goto :goto_4e

    .line 111
    :sswitch_82
    add-int/lit8 v6, v1, 0x1

    aget-object v1, v12, v1

    invoke-static {v1}, Lkm/mq4/side/KmIcons;->f(Ljava/lang/String;)F

    move-result v5

    invoke-virtual {v0, v5, v4}, Landroid/graphics/Path;->lineTo(FF)V

    move v1, v6

    move v2, v8

    move v3, v9

    goto :goto_4e

    .line 112
    :sswitch_91
    add-int/lit8 v6, v1, 0x1

    aget-object v1, v12, v1

    invoke-static {v1}, Lkm/mq4/side/KmIcons;->f(Ljava/lang/String;)F

    move-result v4

    invoke-virtual {v0, v5, v4}, Landroid/graphics/Path;->lineTo(FF)V

    move v1, v6

    move v2, v8

    move v3, v9

    goto :goto_4e

    .line 114
    :sswitch_a0
    add-int/lit8 v2, v1, 0x1

    aget-object v1, v12, v1

    invoke-static {v1}, Lkm/mq4/side/KmIcons;->f(Ljava/lang/String;)F

    move-result v1

    add-int/lit8 v3, v2, 0x1

    aget-object v2, v12, v2

    invoke-static {v2}, Lkm/mq4/side/KmIcons;->f(Ljava/lang/String;)F

    move-result v2

    add-int/lit8 v4, v3, 0x1

    aget-object v3, v12, v3

    invoke-static {v3}, Lkm/mq4/side/KmIcons;->f(Ljava/lang/String;)F

    move-result v3

    add-int/lit8 v5, v4, 0x1

    aget-object v4, v12, v4

    invoke-static {v4}, Lkm/mq4/side/KmIcons;->f(Ljava/lang/String;)F

    move-result v4

    .line 115
    add-int/lit8 v6, v5, 0x1

    aget-object v5, v12, v5

    invoke-static {v5}, Lkm/mq4/side/KmIcons;->f(Ljava/lang/String;)F

    move-result v5

    add-int/lit8 v11, v6, 0x1

    aget-object v6, v12, v6

    invoke-static {v6}, Lkm/mq4/side/KmIcons;->f(Ljava/lang/String;)F

    move-result v6

    .line 116
    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    move v1, v11

    move v2, v8

    move v3, v9

    move v4, v6

    .line 117
    goto/16 :goto_4e

    .line 122
    :cond_d9
    return-object v0

    :cond_da
    move v10, v6

    goto/16 :goto_47

    .line 108
    nop

    :sswitch_data_de
    .sparse-switch
        0x43 -> :sswitch_a0
        0x48 -> :sswitch_82
        0x4c -> :sswitch_6c
        0x4d -> :sswitch_52
        0x56 -> :sswitch_91
    .end sparse-switch
.end method

.method private static put(Ljava/lang/String;[I[Ljava/lang/String;)V
    .registers 6

    .prologue
    .line 42
    array-length v0, p2

    new-array v1, v0, [Landroid/graphics/Path;

    .line 43
    const/4 v0, 0x0

    :goto_4
    array-length v2, p2

    if-ge v0, v2, :cond_12

    aget-object v2, p2, v0

    invoke-static {v2}, Lkm/mq4/side/KmIcons;->parse(Ljava/lang/String;)Landroid/graphics/Path;

    move-result-object v2

    aput-object v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    .line 44
    :cond_12
    sget-object v0, Lkm/mq4/side/KmIcons;->ROLES:Ljava/util/HashMap;

    invoke-virtual {v0, p0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 45
    sget-object v0, Lkm/mq4/side/KmIcons;->PATHS:Ljava/util/HashMap;

    invoke-virtual {v0, p0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 46
    return-void
.end method
