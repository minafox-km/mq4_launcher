.class final Lcom/gen5w/launcher/svc/KmMark$Part;
.super Ljava/lang/Object;
.source "KmMark.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/svc/KmMark;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Part"
.end annotation


# instance fields
.field from:J

.field name:Ljava/lang/String;

.field to:J

.field writes:Z


# direct methods
.method private constructor <init>()V
    .registers 1

    .prologue
    .line 444
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/gen5w/launcher/svc/KmMark$1;)V
    .registers 2

    .prologue
    .line 444
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/KmMark$Part;-><init>()V

    return-void
.end method
