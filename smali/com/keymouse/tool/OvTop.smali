.class final Lcom/keymouse/tool/OvTop;
.super Ljava/lang/Object;
.source "OvTop.java"


# static fields
.field private static badFor:Lcom/keymouse/tool/CursorA11yService;

.field private static curType:I

.field private static lastRebuild:J

.field private static sApp:Landroid/content/Context;

.field private static usedSvc:Lcom/keymouse/tool/CursorA11yService;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .prologue
    .line 28
    const/16 v0, 0x7f6

    sput v0, Lcom/keymouse/tool/OvTop;->curType:I

    .line 32
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/keymouse/tool/OvTop;->lastRebuild:J

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    return-void
.end method

.method private static log(Ljava/lang/String;)V
    .registers 5

    .prologue
    .line 86
    :try_start_0
    sget-object v0, Lcom/keymouse/tool/OvTop;->sApp:Landroid/content/Context;

    if-nez v0, :cond_5

    .line 94
    :goto_4
    return-void

    .line 87
    :cond_5
    new-instance v0, Ljava/io/FileOutputStream;

    new-instance v1, Ljava/io/File;

    sget-object v2, Lcom/keymouse/tool/OvTop;->sApp:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "keymouse.log"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    .line 88
    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v2, "HH:mm:ss"

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v1, v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    invoke-virtual {v1, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    .line 89
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "] [ovtop] "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "UTF-8"

    invoke-virtual {v1, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/FileOutputStream;->write([B)V

    .line 90
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_59
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_59} :catch_5a

    goto :goto_4

    .line 91
    :catch_5a
    move-exception v0

    goto :goto_4
.end method

.method static needRebuild()Z
    .registers 8

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 69
    sget-object v0, Lcom/keymouse/tool/OvTop;->sApp:Landroid/content/Context;

    if-nez v0, :cond_7

    .line 74
    :cond_6
    :goto_6
    return v2

    .line 70
    :cond_7
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    sget-wide v6, Lcom/keymouse/tool/OvTop;->lastRebuild:J

    sub-long/2addr v4, v6

    const-wide/16 v6, 0x7d0

    cmp-long v0, v4, v6

    if-ltz v0, :cond_6

    .line 71
    sget-object v3, Lcom/keymouse/tool/CursorHit;->svc:Lcom/keymouse/tool/CursorA11yService;

    .line 72
    if-eqz v3, :cond_2b

    sget-object v0, Lcom/keymouse/tool/OvTop;->badFor:Lcom/keymouse/tool/CursorA11yService;

    if-eq v3, v0, :cond_2b

    move v0, v1

    .line 73
    :goto_1d
    sget v4, Lcom/keymouse/tool/OvTop;->curType:I

    const/16 v5, 0x7f0

    if-ne v4, v5, :cond_2d

    if-eqz v0, :cond_29

    sget-object v0, Lcom/keymouse/tool/OvTop;->usedSvc:Lcom/keymouse/tool/CursorA11yService;

    if-eq v3, v0, :cond_6

    :cond_29
    move v2, v1

    goto :goto_6

    :cond_2b
    move v0, v2

    .line 72
    goto :goto_1d

    :cond_2d
    move v2, v0

    .line 74
    goto :goto_6
.end method

.method static rebuild()V
    .registers 2

    .prologue
    .line 78
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/keymouse/tool/OvTop;->lastRebuild:J

    .line 79
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u91cd\u5efa\u5149\u6807\u7a97\u53e3(\u5f53\u524d\u7c7b\u578b="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lcom/keymouse/tool/OvTop;->curType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/keymouse/tool/OvTop;->log(Ljava/lang/String;)V

    .line 80
    invoke-static {}, Lcom/keymouse/tool/PosDot;->stop()V

    .line 81
    sget-object v0, Lcom/keymouse/tool/OvTop;->sApp:Landroid/content/Context;

    invoke-static {v0}, Lcom/keymouse/tool/PosDot;->start(Landroid/content/Context;)V

    .line 82
    return-void
.end method

.method static type()I
    .registers 1

    .prologue
    .line 64
    sget v0, Lcom/keymouse/tool/OvTop;->curType:I

    return v0
.end method

.method static wm(Landroid/content/Context;)Ljava/lang/Object;
    .registers 11

    .prologue
    .line 39
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_a

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 40
    :cond_a
    sput-object p0, Lcom/keymouse/tool/OvTop;->sApp:Landroid/content/Context;

    .line 41
    sget-object v8, Lcom/keymouse/tool/CursorHit;->svc:Lcom/keymouse/tool/CursorA11yService;

    .line 42
    if-eqz v8, :cond_5a

    sget-object v1, Lcom/keymouse/tool/OvTop;->badFor:Lcom/keymouse/tool/CursorA11yService;

    if-eq v8, v1, :cond_5a

    .line 44
    :try_start_14
    const-string v1, "window"

    invoke-virtual {v8, v1}, Lcom/keymouse/tool/CursorA11yService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    move-object v0, v1

    check-cast v0, Landroid/view/WindowManager;

    move-object v7, v0

    .line 45
    new-instance v9, Landroid/view/View;

    invoke-direct {v9, v8}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 46
    new-instance v1, Landroid/view/WindowManager$LayoutParams;

    const/4 v2, 0x1

    const/4 v3, 0x1

    const/16 v4, 0x7f0

    const/16 v5, 0x318

    const/4 v6, -0x3

    invoke-direct/range {v1 .. v6}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 47
    invoke-interface {v7, v9, v1}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 48
    invoke-interface {v7, v9}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    .line 49
    const/16 v1, 0x7f0

    sput v1, Lcom/keymouse/tool/OvTop;->curType:I

    .line 50
    sput-object v8, Lcom/keymouse/tool/OvTop;->usedSvc:Lcom/keymouse/tool/CursorA11yService;

    .line 51
    const-string v1, "\u5149\u6807\u7a97\u53e3\u7528 TYPE_ACCESSIBILITY_OVERLAY(2032): \u753b\u5728\u5c0f\u7a97/\u60ac\u6d6e\u7a97\u4e0a\u9762"

    invoke-static {v1}, Lcom/keymouse/tool/OvTop;->log(Ljava/lang/String;)V
    :try_end_40
    .catch Ljava/lang/Throwable; {:try_start_14 .. :try_end_40} :catch_41

    .line 60
    :goto_40
    return-object v7

    .line 53
    :catch_41
    move-exception v1

    .line 54
    sput-object v8, Lcom/keymouse/tool/OvTop;->badFor:Lcom/keymouse/tool/CursorA11yService;

    .line 55
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "2032 \u8bd5\u5efa\u5931\u8d25\uff0c\u9000\u56de 2038: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/keymouse/tool/OvTop;->log(Ljava/lang/String;)V

    .line 58
    :cond_5a
    const/16 v1, 0x7f6

    sput v1, Lcom/keymouse/tool/OvTop;->curType:I

    .line 59
    const/4 v1, 0x0

    sput-object v1, Lcom/keymouse/tool/OvTop;->usedSvc:Lcom/keymouse/tool/CursorA11yService;

    .line 60
    const-string v1, "window"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    goto :goto_40
.end method
