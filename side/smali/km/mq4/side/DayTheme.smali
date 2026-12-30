.class final Lkm/mq4/side/DayTheme;
.super Ljava/lang/Object;
.source "DayTheme.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .prologue
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static isDay()Z
    .registers 1

    .prologue
    .line 8
    invoke-static {}, Lkm/mq4/side/Theme;->isDay()Z

    move-result v0

    return v0
.end method

.method static map(I)I
    .registers 1

    .prologue
    .line 12
    return p0
.end method
