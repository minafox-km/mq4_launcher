.class final Lcom/gen5w/launcher/svc/UsbSafetyMonitor;
.super Ljava/lang/Object;
.source "UsbSafetyMonitor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/svc/UsbSafetyMonitor$Signal;
    }
.end annotation


# static fields
.field private static final FIXED_USB_ROOTS:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .prologue
    .line 21
    const/16 v0, 0x8

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "/storage/usb0"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "/storage/usb1"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "/storage/usb2"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "/mnt/media_rw/usb0"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "/mnt/media_rw/usb1"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "/mnt/media_rw/usb2"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "/mnt/usb0"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "/mnt/usb1"

    aput-object v2, v0, v1

    sput-object v0, Lcom/gen5w/launcher/svc/UsbSafetyMonitor;->FIXED_USB_ROOTS:[Ljava/lang/String;

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .prologue
    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method scan()Lcom/gen5w/launcher/svc/UsbSafetyMonitor$Signal;
    .registers 13

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 33
    new-instance v4, Ljava/util/LinkedHashSet;

    invoke-direct {v4}, Ljava/util/LinkedHashSet;-><init>()V

    .line 34
    sget-object v5, Lcom/gen5w/launcher/svc/UsbSafetyMonitor;->FIXED_USB_ROOTS:[Ljava/lang/String;

    array-length v6, v5

    move v1, v2

    :goto_b
    if-ge v1, v6, :cond_43

    aget-object v0, v5, v1

    .line 35
    new-instance v7, Ljava/io/File;

    invoke-direct {v7, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 36
    invoke-virtual {v7}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_3f

    .line 37
    invoke-interface {v4, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 38
    const/4 v0, 0x2

    new-array v8, v0, [Ljava/lang/String;

    const-string v0, "HomeLauncher"

    aput-object v0, v8, v2

    const-string v0, "Gen5WLauncher"

    aput-object v0, v8, v3

    array-length v9, v8

    move v0, v2

    :goto_2a
    if-ge v0, v9, :cond_3f

    aget-object v10, v8, v0

    .line 39
    new-instance v11, Ljava/io/File;

    invoke-direct {v11, v7, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 40
    invoke-virtual {v11}, Ljava/io/File;->isDirectory()Z

    move-result v10

    if-eqz v10, :cond_3c

    .line 41
    invoke-interface {v4, v11}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 38
    :cond_3c
    add-int/lit8 v0, v0, 0x1

    goto :goto_2a

    .line 34
    :cond_3f
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_b

    .line 48
    :cond_43
    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    move v1, v2

    :cond_48
    :goto_48
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8c

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    .line 49
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v6

    .line 50
    if-eqz v6, :cond_48

    .line 53
    array-length v7, v6

    move v4, v2

    move v0, v1

    :goto_5d
    if-ge v4, v7, :cond_8a

    aget-object v1, v6, v4

    .line 54
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v8

    if-nez v8, :cond_6b

    .line 53
    :cond_67
    :goto_67
    add-int/lit8 v1, v4, 0x1

    move v4, v1

    goto :goto_5d

    .line 57
    :cond_6b
    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    sget-object v8, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v1, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 58
    const-string v8, "revert_launcher"

    invoke-virtual {v1, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_80

    .line 59
    sget-object v0, Lcom/gen5w/launcher/svc/UsbSafetyMonitor$Signal;->REVERT:Lcom/gen5w/launcher/svc/UsbSafetyMonitor$Signal;

    .line 66
    :goto_7f
    return-object v0

    .line 61
    :cond_80
    const-string v8, "safe_mode"

    invoke-virtual {v1, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_67

    move v0, v3

    .line 62
    goto :goto_67

    :cond_8a
    move v1, v0

    .line 65
    goto :goto_48

    .line 66
    :cond_8c
    if-eqz v1, :cond_91

    sget-object v0, Lcom/gen5w/launcher/svc/UsbSafetyMonitor$Signal;->SAFE_MODE:Lcom/gen5w/launcher/svc/UsbSafetyMonitor$Signal;

    goto :goto_7f

    :cond_91
    sget-object v0, Lcom/gen5w/launcher/svc/UsbSafetyMonitor$Signal;->NONE:Lcom/gen5w/launcher/svc/UsbSafetyMonitor$Signal;

    goto :goto_7f
.end method
