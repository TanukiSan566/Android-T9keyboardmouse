.class public final Lcom/keymouse/tool/RingPicker;
.super Landroid/view/View;
.source "RingPicker.java"


# static fields
.field private static final COLORS:[I

.field private static final DISMISS:Ljava/lang/Runnable;

.field static final DWELL_MS:I = 0x15e

.field static final FLASH_MS:I = 0x140

.field private static final GROW:F = 1.22f

.field private static final H:Landroid/os/Handler;

.field private static final HOVER_SCALE:F = 1.06f

.field static final IDLE_MS:I = 0x7d0

.field private static final RING_FRAC:F = 0.64f

.field private static final START:[F

.field private static final VALUES:[I

.field private static sRing:Lcom/keymouse/tool/RingPicker;

.field private static sWm:Landroid/view/WindowManager;


# instance fields
.field private armed:Z

.field private final cx:F

.field private final cy:F

.field private done:Z

.field private final dwell:Ljava/lang/Runnable;

.field private final fill:Landroid/graphics/Paint;

.field private haveOrigin:Z

.field private hover:I

.field private final labels:[Ljava/lang/String;

.field private ox:F

.field private oy:F

.field private final rCenter:F

.field private final rHit:F

.field private final rIn:F

.field private final rOut:F

.field private final rotPath:Ljava/lang/String;

.field private final txt:Landroid/graphics/Paint;

.field private final zh:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .prologue
    const/4 v1, 0x5

    .line 48
    new-array v0, v1, [I

    fill-array-data v0, :array_2a

    sput-object v0, Lcom/keymouse/tool/RingPicker;->COLORS:[I

    .line 50
    new-array v0, v1, [F

    fill-array-data v0, :array_38

    sput-object v0, Lcom/keymouse/tool/RingPicker;->START:[F

    .line 51
    new-array v0, v1, [I

    fill-array-data v0, :array_46

    sput-object v0, Lcom/keymouse/tool/RingPicker;->VALUES:[I

    .line 53
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/keymouse/tool/RingPicker;->H:Landroid/os/Handler;

    .line 57
    new-instance v0, Lcom/keymouse/tool/RingPicker$1;

    invoke-direct {v0}, Lcom/keymouse/tool/RingPicker$1;-><init>()V

    sput-object v0, Lcom/keymouse/tool/RingPicker;->DISMISS:Ljava/lang/Runnable;

    return-void

    .line 48
    nop

    :array_2a
    .array-data 4
        -0x879451
        -0x50be7c
        -0x107ba4
        -0xb0564b
        -0xbc7585
    .end array-data

    .line 50
    :array_38
    .array-data 4
        0x0
        0x43610000    # 225.0f
        0x439d8000    # 315.0f
        0x42340000    # 45.0f
        0x43070000    # 135.0f
    .end array-data

    .line 51
    :array_46
    .array-data 4
        -0x1
        0x0
        0x3
        0x2
        0x1
    .end array-data
.end method

.method private constructor <init>(Landroid/content/Context;IZLjava/lang/String;)V
    .registers 12

    .prologue
    const/4 v6, 0x3

    const/4 v5, 0x2

    const/high16 v4, 0x40000000    # 2.0f

    const/4 v2, 0x0

    const/4 v3, 0x1

    .line 135
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 67
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/keymouse/tool/RingPicker;->fill:Landroid/graphics/Paint;

    .line 68
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/keymouse/tool/RingPicker;->txt:Landroid/graphics/Paint;

    .line 70
    iput-boolean v2, p0, Lcom/keymouse/tool/RingPicker;->armed:Z

    .line 71
    iput-boolean v2, p0, Lcom/keymouse/tool/RingPicker;->haveOrigin:Z

    .line 73
    iput-boolean v2, p0, Lcom/keymouse/tool/RingPicker;->done:Z

    .line 74
    new-instance v0, Lcom/keymouse/tool/RingPicker$2;

    invoke-direct {v0, p0}, Lcom/keymouse/tool/RingPicker$2;-><init>(Lcom/keymouse/tool/RingPicker;)V

    iput-object v0, p0, Lcom/keymouse/tool/RingPicker;->dwell:Ljava/lang/Runnable;

    .line 136
    iput-boolean p3, p0, Lcom/keymouse/tool/RingPicker;->zh:Z

    .line 137
    iput-object p4, p0, Lcom/keymouse/tool/RingPicker;->rotPath:Ljava/lang/String;

    .line 138
    if-eqz p3, :cond_9a

    .line 139
    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "\u81ea\u52a8"

    aput-object v1, v0, v2

    const-string v1, "\u7ad6\u5c4f\u6b63"

    aput-object v1, v0, v3

    const-string v1, "\u6a2a\u5c4f\u5012"

    aput-object v1, v0, v5

    const-string v1, "\u7ad6\u5c4f\u5012"

    aput-object v1, v0, v6

    const/4 v1, 0x4

    const-string v2, "\u6a2a\u5c4f\u6b63"

    aput-object v2, v0, v1

    .line 140
    :goto_42
    iput-object v0, p0, Lcom/keymouse/tool/RingPicker;->labels:[Ljava/lang/String;

    .line 141
    int-to-float v0, p2

    div-float/2addr v0, v4

    iput v0, p0, Lcom/keymouse/tool/RingPicker;->cx:F

    .line 142
    int-to-float v0, p2

    div-float/2addr v0, v4

    iput v0, p0, Lcom/keymouse/tool/RingPicker;->cy:F

    .line 143
    int-to-float v0, p2

    div-float/2addr v0, v4

    const v1, 0x3f9c28f6    # 1.22f

    div-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v0, v1

    iput v0, p0, Lcom/keymouse/tool/RingPicker;->rOut:F

    .line 144
    iget v0, p0, Lcom/keymouse/tool/RingPicker;->rOut:F

    const v1, 0x3f39db23    # 0.726f

    mul-float/2addr v0, v1

    iput v0, p0, Lcom/keymouse/tool/RingPicker;->rIn:F

    .line 145
    iget v0, p0, Lcom/keymouse/tool/RingPicker;->rOut:F

    const v1, 0x3f1cac08    # 0.612f

    mul-float/2addr v0, v1

    iput v0, p0, Lcom/keymouse/tool/RingPicker;->rCenter:F

    .line 146
    iget v0, p0, Lcom/keymouse/tool/RingPicker;->rOut:F

    const v1, 0x3f28f5c3    # 0.66f

    mul-float/2addr v0, v1

    iput v0, p0, Lcom/keymouse/tool/RingPicker;->rHit:F

    .line 147
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->txt:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 148
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->txt:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 149
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->txt:Landroid/graphics/Paint;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    .line 150
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->txt:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 151
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->fill:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 152
    const/4 v0, 0x0

    invoke-virtual {p0, v3, v0}, Lcom/keymouse/tool/RingPicker;->setLayerType(ILandroid/graphics/Paint;)V

    .line 153
    invoke-direct {p0}, Lcom/keymouse/tool/RingPicker;->storedSlot()I

    move-result v0

    iput v0, p0, Lcom/keymouse/tool/RingPicker;->hover:I

    .line 154
    return-void

    .line 140
    :cond_9a
    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "Auto"

    aput-object v1, v0, v2

    const-string v1, "Port"

    aput-object v1, v0, v3

    const-string v1, "Land180"

    aput-object v1, v0, v5

    const-string v1, "Port180"

    aput-object v1, v0, v6

    const/4 v1, 0x4

    const-string v2, "Land"

    aput-object v2, v0, v1

    goto :goto_42
.end method

.method static synthetic access$000(Lcom/keymouse/tool/RingPicker;)Z
    .registers 2

    .prologue
    .line 38
    iget-boolean v0, p0, Lcom/keymouse/tool/RingPicker;->armed:Z

    return v0
.end method

.method static synthetic access$100(Lcom/keymouse/tool/RingPicker;)Z
    .registers 2

    .prologue
    .line 38
    iget-boolean v0, p0, Lcom/keymouse/tool/RingPicker;->done:Z

    return v0
.end method

.method static synthetic access$200(Lcom/keymouse/tool/RingPicker;)I
    .registers 2

    .prologue
    .line 38
    iget v0, p0, Lcom/keymouse/tool/RingPicker;->hover:I

    return v0
.end method

.method static synthetic access$300(Lcom/keymouse/tool/RingPicker;I)V
    .registers 2

    .prologue
    .line 38
    invoke-direct {p0, p1}, Lcom/keymouse/tool/RingPicker;->choose(I)V

    return-void
.end method

.method private bump()V
    .registers 5

    .prologue
    .line 277
    sget-object v0, Lcom/keymouse/tool/RingPicker;->H:Landroid/os/Handler;

    sget-object v1, Lcom/keymouse/tool/RingPicker;->DISMISS:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 278
    sget-object v0, Lcom/keymouse/tool/RingPicker;->H:Landroid/os/Handler;

    sget-object v1, Lcom/keymouse/tool/RingPicker;->DISMISS:Ljava/lang/Runnable;

    const-wide/16 v2, 0x7d0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 279
    return-void
.end method

.method private choose(I)V
    .registers 6

    .prologue
    .line 345
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/keymouse/tool/RingPicker;->done:Z

    .line 346
    sget-object v0, Lcom/keymouse/tool/RingPicker;->H:Landroid/os/Handler;

    iget-object v1, p0, Lcom/keymouse/tool/RingPicker;->dwell:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 347
    sget-object v0, Lcom/keymouse/tool/RingPicker;->H:Landroid/os/Handler;

    sget-object v1, Lcom/keymouse/tool/RingPicker;->DISMISS:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 349
    :try_start_11
    new-instance v0, Ljava/io/FileOutputStream;

    iget-object v1, p0, Lcom/keymouse/tool/RingPicker;->rotPath:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    .line 350
    sget-object v1, Lcom/keymouse/tool/RingPicker;->VALUES:[I

    aget v1, v1, p1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/FileOutputStream;->write([B)V

    .line 351
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_2a
    .catch Ljava/lang/Throwable; {:try_start_11 .. :try_end_2a} :catch_39

    .line 355
    :goto_2a
    iput p1, p0, Lcom/keymouse/tool/RingPicker;->hover:I

    .line 356
    invoke-virtual {p0}, Lcom/keymouse/tool/RingPicker;->invalidate()V

    .line 357
    sget-object v0, Lcom/keymouse/tool/RingPicker;->H:Landroid/os/Handler;

    sget-object v1, Lcom/keymouse/tool/RingPicker;->DISMISS:Ljava/lang/Runnable;

    const-wide/16 v2, 0x140

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 358
    return-void

    .line 352
    :catch_39
    move-exception v0

    goto :goto_2a
.end method

.method public static dismiss()V
    .registers 3

    .prologue
    .line 121
    sget-object v0, Lcom/keymouse/tool/RingPicker;->H:Landroid/os/Handler;

    sget-object v1, Lcom/keymouse/tool/RingPicker;->DISMISS:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 122
    sget-object v0, Lcom/keymouse/tool/RingPicker;->sRing:Lcom/keymouse/tool/RingPicker;

    .line 123
    const/4 v1, 0x0

    sput-object v1, Lcom/keymouse/tool/RingPicker;->sRing:Lcom/keymouse/tool/RingPicker;

    .line 124
    if-eqz v0, :cond_1e

    .line 125
    sget-object v1, Lcom/keymouse/tool/RingPicker;->H:Landroid/os/Handler;

    iget-object v2, v0, Lcom/keymouse/tool/RingPicker;->dwell:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 127
    :try_start_15
    sget-object v1, Lcom/keymouse/tool/RingPicker;->sWm:Landroid/view/WindowManager;

    if-eqz v1, :cond_1e

    sget-object v1, Lcom/keymouse/tool/RingPicker;->sWm:Landroid/view/WindowManager;

    invoke-interface {v1, v0}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_1e
    .catch Ljava/lang/Throwable; {:try_start_15 .. :try_end_1e} :catch_1f

    .line 132
    :cond_1e
    :goto_1e
    return-void

    .line 128
    :catch_1f
    move-exception v0

    goto :goto_1e
.end method

.method private drawCenter(Landroid/graphics/Canvas;Z)V
    .registers 9

    .prologue
    const/high16 v5, 0x40000000    # 2.0f

    const v2, 0x3f87ae14    # 1.06f

    const/4 v4, 0x0

    .line 202
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 203
    if-eqz p2, :cond_12

    iget v0, p0, Lcom/keymouse/tool/RingPicker;->cx:F

    iget v1, p0, Lcom/keymouse/tool/RingPicker;->cy:F

    invoke-virtual {p1, v2, v2, v0, v1}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 204
    :cond_12
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->fill:Landroid/graphics/Paint;

    sget-object v1, Lcom/keymouse/tool/RingPicker;->COLORS:[I

    aget v1, v1, v4

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 205
    invoke-direct {p0, p2}, Lcom/keymouse/tool/RingPicker;->shadow(Z)V

    .line 206
    iget v0, p0, Lcom/keymouse/tool/RingPicker;->cx:F

    iget v1, p0, Lcom/keymouse/tool/RingPicker;->cy:F

    iget v2, p0, Lcom/keymouse/tool/RingPicker;->rCenter:F

    iget-object v3, p0, Lcom/keymouse/tool/RingPicker;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 207
    invoke-direct {p0, v4}, Lcom/keymouse/tool/RingPicker;->shadow(Z)V

    .line 208
    iget v0, p0, Lcom/keymouse/tool/RingPicker;->rOut:F

    const v1, 0x3e8a3d71    # 0.27f

    mul-float/2addr v1, v0

    .line 209
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->txt:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 210
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->txt:Landroid/graphics/Paint;

    const v2, 0x3d23d70a    # 0.04f

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 211
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->txt:Landroid/graphics/Paint;

    iget-object v2, p0, Lcom/keymouse/tool/RingPicker;->labels:[Ljava/lang/String;

    aget-object v2, v2, v4

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    .line 212
    :goto_49
    iget v2, p0, Lcom/keymouse/tool/RingPicker;->rCenter:F

    const v3, 0x3fcccccd    # 1.6f

    mul-float/2addr v2, v3

    cmpl-float v2, v0, v2

    if-lez v2, :cond_6c

    const/high16 v2, 0x41000000    # 8.0f

    cmpl-float v2, v1, v2

    if-lez v2, :cond_6c

    .line 213
    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v1, v0

    .line 214
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->txt:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 215
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->txt:Landroid/graphics/Paint;

    iget-object v2, p0, Lcom/keymouse/tool/RingPicker;->labels:[Ljava/lang/String;

    aget-object v2, v2, v4

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    goto :goto_49

    .line 217
    :cond_6c
    iget-object v1, p0, Lcom/keymouse/tool/RingPicker;->txt:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v1

    .line 218
    iget-object v2, p0, Lcom/keymouse/tool/RingPicker;->labels:[Ljava/lang/String;

    aget-object v2, v2, v4

    iget v3, p0, Lcom/keymouse/tool/RingPicker;->cx:F

    div-float/2addr v0, v5

    sub-float v0, v3, v0

    iget v3, p0, Lcom/keymouse/tool/RingPicker;->cy:F

    iget v4, v1, Landroid/graphics/Paint$FontMetrics;->ascent:F

    iget v1, v1, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr v1, v4

    div-float/2addr v1, v5

    sub-float v1, v3, v1

    iget-object v3, p0, Lcom/keymouse/tool/RingPicker;->txt:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v0, v1, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 219
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 220
    return-void
.end method

.method private drawSegment(Landroid/graphics/Canvas;IZ)V
    .registers 14

    .prologue
    .line 223
    new-instance v0, Landroid/graphics/RectF;

    iget v1, p0, Lcom/keymouse/tool/RingPicker;->cx:F

    iget v2, p0, Lcom/keymouse/tool/RingPicker;->rOut:F

    sub-float/2addr v1, v2

    iget v2, p0, Lcom/keymouse/tool/RingPicker;->cy:F

    iget v3, p0, Lcom/keymouse/tool/RingPicker;->rOut:F

    sub-float/2addr v2, v3

    iget v3, p0, Lcom/keymouse/tool/RingPicker;->cx:F

    iget v4, p0, Lcom/keymouse/tool/RingPicker;->rOut:F

    add-float/2addr v3, v4

    iget v4, p0, Lcom/keymouse/tool/RingPicker;->cy:F

    iget v5, p0, Lcom/keymouse/tool/RingPicker;->rOut:F

    add-float/2addr v4, v5

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 224
    new-instance v1, Landroid/graphics/RectF;

    iget v2, p0, Lcom/keymouse/tool/RingPicker;->cx:F

    iget v3, p0, Lcom/keymouse/tool/RingPicker;->rIn:F

    sub-float/2addr v2, v3

    iget v3, p0, Lcom/keymouse/tool/RingPicker;->cy:F

    iget v4, p0, Lcom/keymouse/tool/RingPicker;->rIn:F

    sub-float/2addr v3, v4

    iget v4, p0, Lcom/keymouse/tool/RingPicker;->cx:F

    iget v5, p0, Lcom/keymouse/tool/RingPicker;->rIn:F

    add-float/2addr v4, v5

    iget v5, p0, Lcom/keymouse/tool/RingPicker;->cy:F

    iget v6, p0, Lcom/keymouse/tool/RingPicker;->rIn:F

    add-float/2addr v5, v6

    invoke-direct {v1, v2, v3, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 225
    iget v2, p0, Lcom/keymouse/tool/RingPicker;->rOut:F

    iget v3, p0, Lcom/keymouse/tool/RingPicker;->rIn:F

    add-float/2addr v2, v3

    const/high16 v3, 0x40000000    # 2.0f

    div-float v4, v2, v3

    .line 226
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 227
    if-eqz p3, :cond_6b

    .line 229
    sget-object v2, Lcom/keymouse/tool/RingPicker;->START:[F

    aget v2, v2, p2

    const/high16 v3, 0x42340000    # 45.0f

    add-float/2addr v2, v3

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v2

    .line 230
    iget v5, p0, Lcom/keymouse/tool/RingPicker;->cx:F

    iget v6, p0, Lcom/keymouse/tool/RingPicker;->rIn:F

    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v8

    double-to-float v7, v8

    mul-float/2addr v6, v7

    add-float/2addr v5, v6

    .line 231
    iget v6, p0, Lcom/keymouse/tool/RingPicker;->cy:F

    iget v7, p0, Lcom/keymouse/tool/RingPicker;->rIn:F

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    mul-float/2addr v2, v7

    add-float/2addr v2, v6

    .line 232
    const v3, 0x3f87ae14    # 1.06f

    const v6, 0x3f87ae14    # 1.06f

    invoke-virtual {p1, v3, v6, v5, v2}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 234
    :cond_6b
    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    .line 235
    sget-object v3, Lcom/keymouse/tool/RingPicker;->START:[F

    aget v3, v3, p2

    const/high16 v5, 0x42b40000    # 90.0f

    const/4 v6, 0x1

    invoke-virtual {v2, v0, v3, v5, v6}, Landroid/graphics/Path;->arcTo(Landroid/graphics/RectF;FFZ)V

    .line 236
    sget-object v0, Lcom/keymouse/tool/RingPicker;->START:[F

    aget v0, v0, p2

    const/high16 v3, 0x42b40000    # 90.0f

    add-float/2addr v0, v3

    const/high16 v3, -0x3d4c0000    # -90.0f

    const/4 v5, 0x0

    invoke-virtual {v2, v1, v0, v3, v5}, Landroid/graphics/Path;->arcTo(Landroid/graphics/RectF;FFZ)V

    .line 237
    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 238
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->fill:Landroid/graphics/Paint;

    sget-object v1, Lcom/keymouse/tool/RingPicker;->COLORS:[I

    aget v1, v1, p2

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 239
    invoke-direct {p0, p3}, Lcom/keymouse/tool/RingPicker;->shadow(Z)V

    .line 240
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 241
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/keymouse/tool/RingPicker;->shadow(Z)V

    .line 244
    iget v0, p0, Lcom/keymouse/tool/RingPicker;->rOut:F

    const v1, 0x3e428f5c    # 0.19f

    mul-float v2, v0, v1

    .line 245
    iget-boolean v0, p0, Lcom/keymouse/tool/RingPicker;->zh:Z

    if-eqz v0, :cond_ee

    const v0, 0x3f4ccccd    # 0.8f

    .line 246
    :goto_ad
    iget-object v1, p0, Lcom/keymouse/tool/RingPicker;->txt:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 247
    iget-object v1, p0, Lcom/keymouse/tool/RingPicker;->txt:Landroid/graphics/Paint;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 248
    iget-object v1, p0, Lcom/keymouse/tool/RingPicker;->txt:Landroid/graphics/Paint;

    iget-object v3, p0, Lcom/keymouse/tool/RingPicker;->labels:[Ljava/lang/String;

    aget-object v3, v3, p2

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v1

    mul-float v3, v0, v2

    sub-float/2addr v1, v3

    .line 249
    const v3, 0x3fc90fdb

    mul-float/2addr v3, v4

    const v5, 0x3f4ccccd    # 0.8f

    mul-float/2addr v5, v3

    move v3, v1

    .line 250
    :goto_cd
    cmpl-float v1, v3, v5

    if-lez v1, :cond_f2

    const/high16 v1, 0x41000000    # 8.0f

    cmpl-float v1, v2, v1

    if-lez v1, :cond_f2

    .line 251
    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v2, v1

    .line 252
    iget-object v1, p0, Lcom/keymouse/tool/RingPicker;->txt:Landroid/graphics/Paint;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 253
    iget-object v1, p0, Lcom/keymouse/tool/RingPicker;->txt:Landroid/graphics/Paint;

    iget-object v3, p0, Lcom/keymouse/tool/RingPicker;->labels:[Ljava/lang/String;

    aget-object v3, v3, p2

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v1

    mul-float v3, v0, v2

    sub-float/2addr v1, v3

    move v3, v1

    goto :goto_cd

    .line 245
    :cond_ee
    const v0, 0x3d75c28f    # 0.06f

    goto :goto_ad

    .line 255
    :cond_f2
    const/4 v0, 0x3

    if-ne p2, v0, :cond_135

    const/4 v0, 0x1

    move v1, v0

    .line 256
    :goto_f7
    if-eqz v1, :cond_138

    const v0, 0x3eb851ec    # 0.36f

    mul-float/2addr v0, v2

    add-float/2addr v0, v4

    .line 257
    :goto_fe
    new-instance v4, Landroid/graphics/RectF;

    iget v2, p0, Lcom/keymouse/tool/RingPicker;->cx:F

    sub-float/2addr v2, v0

    iget v5, p0, Lcom/keymouse/tool/RingPicker;->cy:F

    sub-float/2addr v5, v0

    iget v6, p0, Lcom/keymouse/tool/RingPicker;->cx:F

    add-float/2addr v6, v0

    iget v7, p0, Lcom/keymouse/tool/RingPicker;->cy:F

    add-float/2addr v7, v0

    invoke-direct {v4, v2, v5, v6, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 258
    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    .line 259
    if-eqz v1, :cond_13f

    const/high16 v1, 0x43070000    # 135.0f

    const/high16 v5, -0x3d4c0000    # -90.0f

    invoke-virtual {v2, v4, v1, v5}, Landroid/graphics/Path;->addArc(Landroid/graphics/RectF;FF)V

    .line 261
    :goto_11d
    const v1, 0x3fc90fdb

    mul-float/2addr v0, v1

    .line 262
    iget-object v1, p0, Lcom/keymouse/tool/RingPicker;->labels:[Ljava/lang/String;

    aget-object v1, v1, p2

    sub-float/2addr v0, v3

    const/high16 v3, 0x40000000    # 2.0f

    div-float v3, v0, v3

    const/4 v4, 0x0

    iget-object v5, p0, Lcom/keymouse/tool/RingPicker;->txt:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawTextOnPath(Ljava/lang/String;Landroid/graphics/Path;FFLandroid/graphics/Paint;)V

    .line 263
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 264
    return-void

    .line 255
    :cond_135
    const/4 v0, 0x0

    move v1, v0

    goto :goto_f7

    .line 256
    :cond_138
    const v0, 0x3eb851ec    # 0.36f

    mul-float/2addr v0, v2

    sub-float v0, v4, v0

    goto :goto_fe

    .line 260
    :cond_13f
    sget-object v1, Lcom/keymouse/tool/RingPicker;->START:[F

    aget v1, v1, p2

    const/high16 v5, 0x42b40000    # 90.0f

    invoke-virtual {v2, v4, v1, v5}, Landroid/graphics/Path;->addArc(Landroid/graphics/RectF;FF)V

    goto :goto_11d
.end method

.method private setHover(I)V
    .registers 3

    .prologue
    .line 269
    iget v0, p0, Lcom/keymouse/tool/RingPicker;->hover:I

    if-eq p1, v0, :cond_9

    .line 270
    iput p1, p0, Lcom/keymouse/tool/RingPicker;->hover:I

    .line 271
    invoke-virtual {p0}, Lcom/keymouse/tool/RingPicker;->invalidate()V

    .line 273
    :cond_9
    return-void
.end method

.method private shadow(Z)V
    .registers 7

    .prologue
    .line 197
    if-eqz p1, :cond_17

    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->fill:Landroid/graphics/Paint;

    iget v1, p0, Lcom/keymouse/tool/RingPicker;->rOut:F

    const v2, 0x3d99999a    # 0.075f

    mul-float/2addr v1, v2

    const/4 v2, 0x0

    iget v3, p0, Lcom/keymouse/tool/RingPicker;->rOut:F

    const v4, 0x3c449ba6    # 0.012f

    mul-float/2addr v3, v4

    const/high16 v4, 0x66000000

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 199
    :goto_16
    return-void

    .line 198
    :cond_17
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->fill:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->clearShadowLayer()V

    goto :goto_16
.end method

.method public static show(Landroid/content/Context;Z)Z
    .registers 12

    .prologue
    const/4 v8, 0x0

    .line 83
    :try_start_1
    invoke-static {}, Lcom/keymouse/tool/RingPicker;->dismiss()V

    .line 84
    const-string v1, "window"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    move-object v0, v1

    check-cast v0, Landroid/view/WindowManager;

    move-object v7, v0

    .line 85
    invoke-interface {v7}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    .line 86
    new-instance v2, Landroid/graphics/Point;

    invoke-direct {v2}, Landroid/graphics/Point;-><init>()V

    .line 87
    invoke-virtual {v1, v2}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    .line 88
    iget v1, v2, Landroid/graphics/Point;->x:I

    iget v2, v2, Landroid/graphics/Point;->y:I

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 89
    if-gtz v1, :cond_26

    move v1, v8

    .line 115
    :goto_25
    return v1

    .line 90
    :cond_26
    const/16 v2, 0x96

    int-to-float v1, v1

    const v3, 0x3f23d70a    # 0.64f

    mul-float/2addr v1, v3

    const v3, 0x3f9c28f6    # 1.22f

    mul-float/2addr v1, v3

    float-to-int v1, v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 92
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    .line 93
    new-instance v3, Ljava/io/File;

    const-string v4, "keymouse_manual_rot.cfg"

    invoke-direct {v3, v1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    .line 94
    new-instance v9, Lcom/keymouse/tool/RingPicker;

    invoke-direct {v9, p0, v2, p1, v1}, Lcom/keymouse/tool/RingPicker;-><init>(Landroid/content/Context;IZLjava/lang/String;)V

    .line 97
    new-instance v1, Landroid/view/WindowManager$LayoutParams;

    const/16 v4, 0x7f6

    const/16 v5, 0x128

    const/4 v6, -0x3

    move v3, v2

    invoke-direct/range {v1 .. v6}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 98
    const/16 v2, 0x11

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 99
    const-string v2, "keymouse-ring"

    invoke-virtual {v1, v2}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    .line 100
    invoke-interface {v7, v9, v1}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 101
    sput-object v7, Lcom/keymouse/tool/RingPicker;->sWm:Landroid/view/WindowManager;

    .line 102
    sput-object v9, Lcom/keymouse/tool/RingPicker;->sRing:Lcom/keymouse/tool/RingPicker;
    :try_end_65
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_65} :catch_70

    .line 106
    :try_start_65
    invoke-static {}, Lcom/keymouse/tool/PosDot;->stop()V

    .line 107
    invoke-static {p0}, Lcom/keymouse/tool/PosDot;->start(Landroid/content/Context;)V
    :try_end_6b
    .catch Ljava/lang/Throwable; {:try_start_65 .. :try_end_6b} :catch_76

    .line 111
    :goto_6b
    :try_start_6b
    invoke-direct {v9}, Lcom/keymouse/tool/RingPicker;->bump()V
    :try_end_6e
    .catch Ljava/lang/Throwable; {:try_start_6b .. :try_end_6e} :catch_70

    .line 112
    const/4 v1, 0x1

    goto :goto_25

    .line 113
    :catch_70
    move-exception v1

    .line 114
    const/4 v1, 0x0

    sput-object v1, Lcom/keymouse/tool/RingPicker;->sRing:Lcom/keymouse/tool/RingPicker;

    move v1, v8

    .line 115
    goto :goto_25

    .line 108
    :catch_76
    move-exception v1

    goto :goto_6b
.end method

.method private slotAt(FF)I
    .registers 9

    .prologue
    .line 173
    iget v0, p0, Lcom/keymouse/tool/RingPicker;->cx:F

    sub-float v0, p1, v0

    iget v1, p0, Lcom/keymouse/tool/RingPicker;->cy:F

    sub-float v1, p2, v1

    .line 174
    mul-float v2, v0, v0

    mul-float v3, v1, v1

    add-float/2addr v2, v3

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    .line 175
    iget v4, p0, Lcom/keymouse/tool/RingPicker;->rOut:F

    const v5, 0x3f87ae14    # 1.06f

    mul-float/2addr v4, v5

    float-to-double v4, v4

    cmpl-double v4, v2, v4

    if-lez v4, :cond_1f

    const/4 v0, -0x1

    .line 182
    :goto_1e
    return v0

    .line 176
    :cond_1f
    iget v4, p0, Lcom/keymouse/tool/RingPicker;->rHit:F

    float-to-double v4, v4

    cmpg-double v2, v2, v4

    if-gtz v2, :cond_28

    const/4 v0, 0x0

    goto :goto_1e

    .line 177
    :cond_28
    float-to-double v2, v1

    float-to-double v0, v0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v0

    .line 178
    const-wide/16 v2, 0x0

    cmpg-double v2, v0, v2

    if-gez v2, :cond_3e

    const-wide v2, 0x4076800000000000L    # 360.0

    add-double/2addr v0, v2

    .line 179
    :cond_3e
    const-wide v2, 0x4073b00000000000L    # 315.0

    cmpl-double v2, v0, v2

    if-gez v2, :cond_50

    const-wide v2, 0x4046800000000000L    # 45.0

    cmpg-double v2, v0, v2

    if-gez v2, :cond_52

    :cond_50
    const/4 v0, 0x2

    goto :goto_1e

    .line 180
    :cond_52
    const-wide v2, 0x4060e00000000000L    # 135.0

    cmpg-double v2, v0, v2

    if-gez v2, :cond_5d

    const/4 v0, 0x3

    goto :goto_1e

    .line 181
    :cond_5d
    const-wide v2, 0x406c200000000000L    # 225.0

    cmpg-double v0, v0, v2

    if-gez v0, :cond_68

    const/4 v0, 0x4

    goto :goto_1e

    .line 182
    :cond_68
    const/4 v0, 0x1

    goto :goto_1e
.end method

.method private storedSlot()I
    .registers 7

    .prologue
    const/4 v0, -0x1

    const/4 v2, 0x0

    .line 158
    .line 160
    :try_start_2
    new-instance v1, Ljava/io/FileInputStream;

    iget-object v3, p0, Lcom/keymouse/tool/RingPicker;->rotPath:Ljava/lang/String;

    invoke-direct {v1, v3}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    .line 161
    const/16 v3, 0x10

    new-array v3, v3, [B

    .line 162
    invoke-virtual {v1, v3}, Ljava/io/FileInputStream;->read([B)I

    move-result v4

    .line 163
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    .line 164
    if-lez v4, :cond_24

    new-instance v1, Ljava/lang/String;

    const/4 v5, 0x0

    invoke-direct {v1, v3, v5, v4}, Ljava/lang/String;-><init>([BII)V

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    :try_end_23
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_23} :catch_36

    move-result v0

    :cond_24
    :goto_24
    move v1, v2

    .line 168
    :goto_25
    sget-object v3, Lcom/keymouse/tool/RingPicker;->VALUES:[I

    array-length v3, v3

    if-ge v1, v3, :cond_34

    sget-object v3, Lcom/keymouse/tool/RingPicker;->VALUES:[I

    aget v3, v3, v1

    if-ne v3, v0, :cond_31

    .line 169
    :goto_30
    return v1

    .line 168
    :cond_31
    add-int/lit8 v1, v1, 0x1

    goto :goto_25

    :cond_34
    move v1, v2

    .line 169
    goto :goto_30

    .line 165
    :catch_36
    move-exception v1

    goto :goto_24
.end method


# virtual methods
.method protected onDetachedFromWindow()V
    .registers 3

    .prologue
    .line 339
    sget-object v0, Lcom/keymouse/tool/RingPicker;->H:Landroid/os/Handler;

    iget-object v1, p0, Lcom/keymouse/tool/RingPicker;->dwell:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 340
    sget-object v0, Lcom/keymouse/tool/RingPicker;->sRing:Lcom/keymouse/tool/RingPicker;

    if-ne v0, p0, :cond_e

    const/4 v0, 0x0

    sput-object v0, Lcom/keymouse/tool/RingPicker;->sRing:Lcom/keymouse/tool/RingPicker;

    .line 341
    :cond_e
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 342
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 6

    .prologue
    const/4 v3, 0x0

    const/4 v1, 0x1

    .line 190
    move v0, v1

    :goto_3
    const/4 v2, 0x4

    if-gt v0, v2, :cond_10

    iget v2, p0, Lcom/keymouse/tool/RingPicker;->hover:I

    if-eq v0, v2, :cond_d

    invoke-direct {p0, p1, v0, v3}, Lcom/keymouse/tool/RingPicker;->drawSegment(Landroid/graphics/Canvas;IZ)V

    :cond_d
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 191
    :cond_10
    iget v0, p0, Lcom/keymouse/tool/RingPicker;->hover:I

    if-eqz v0, :cond_17

    invoke-direct {p0, p1, v3}, Lcom/keymouse/tool/RingPicker;->drawCenter(Landroid/graphics/Canvas;Z)V

    .line 192
    :cond_17
    iget v0, p0, Lcom/keymouse/tool/RingPicker;->hover:I

    if-lt v0, v1, :cond_21

    iget v0, p0, Lcom/keymouse/tool/RingPicker;->hover:I

    invoke-direct {p0, p1, v0, v1}, Lcom/keymouse/tool/RingPicker;->drawSegment(Landroid/graphics/Canvas;IZ)V

    .line 194
    :cond_20
    :goto_20
    return-void

    .line 193
    :cond_21
    iget v0, p0, Lcom/keymouse/tool/RingPicker;->hover:I

    if-nez v0, :cond_20

    invoke-direct {p0, p1, v1}, Lcom/keymouse/tool/RingPicker;->drawCenter(Landroid/graphics/Canvas;Z)V

    goto :goto_20
.end method

.method public onHoverEvent(Landroid/view/MotionEvent;)Z
    .registers 7

    .prologue
    const/4 v4, 0x1

    .line 284
    iget-boolean v0, p0, Lcom/keymouse/tool/RingPicker;->done:Z

    if-eqz v0, :cond_6

    .line 307
    :cond_5
    :goto_5
    return v4

    .line 285
    :cond_6
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 286
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    .line 287
    const/16 v3, 0xa

    if-ne v0, v3, :cond_26

    .line 288
    sget-object v0, Lcom/keymouse/tool/RingPicker;->H:Landroid/os/Handler;

    iget-object v1, p0, Lcom/keymouse/tool/RingPicker;->dwell:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 289
    iget-boolean v0, p0, Lcom/keymouse/tool/RingPicker;->armed:Z

    if-eqz v0, :cond_5

    const/4 v0, -0x1

    invoke-direct {p0, v0}, Lcom/keymouse/tool/RingPicker;->setHover(I)V

    goto :goto_5

    .line 292
    :cond_26
    const/16 v3, 0x9

    if-ne v0, v3, :cond_35

    iget-boolean v0, p0, Lcom/keymouse/tool/RingPicker;->armed:Z

    if-nez v0, :cond_35

    .line 294
    iput v1, p0, Lcom/keymouse/tool/RingPicker;->ox:F

    .line 295
    iput v2, p0, Lcom/keymouse/tool/RingPicker;->oy:F

    .line 296
    iput-boolean v4, p0, Lcom/keymouse/tool/RingPicker;->haveOrigin:Z

    goto :goto_5

    .line 299
    :cond_35
    iget-boolean v0, p0, Lcom/keymouse/tool/RingPicker;->armed:Z

    if-nez v0, :cond_56

    .line 300
    iget-boolean v0, p0, Lcom/keymouse/tool/RingPicker;->haveOrigin:Z

    if-eqz v0, :cond_54

    iget v0, p0, Lcom/keymouse/tool/RingPicker;->ox:F

    sub-float v0, v1, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v3, p0, Lcom/keymouse/tool/RingPicker;->oy:F

    sub-float v3, v2, v3

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    add-float/2addr v0, v3

    const/high16 v3, 0x3f800000    # 1.0f

    cmpg-float v0, v0, v3

    if-ltz v0, :cond_5

    .line 301
    :cond_54
    iput-boolean v4, p0, Lcom/keymouse/tool/RingPicker;->armed:Z

    .line 303
    :cond_56
    invoke-direct {p0, v1, v2}, Lcom/keymouse/tool/RingPicker;->slotAt(FF)I

    move-result v0

    invoke-direct {p0, v0}, Lcom/keymouse/tool/RingPicker;->setHover(I)V

    .line 304
    invoke-direct {p0}, Lcom/keymouse/tool/RingPicker;->bump()V

    .line 305
    sget-object v0, Lcom/keymouse/tool/RingPicker;->H:Landroid/os/Handler;

    iget-object v1, p0, Lcom/keymouse/tool/RingPicker;->dwell:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 306
    iget v0, p0, Lcom/keymouse/tool/RingPicker;->hover:I

    if-ltz v0, :cond_5

    sget-object v0, Lcom/keymouse/tool/RingPicker;->H:Landroid/os/Handler;

    iget-object v1, p0, Lcom/keymouse/tool/RingPicker;->dwell:Ljava/lang/Runnable;

    const-wide/16 v2, 0x15e

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_5
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 6

    .prologue
    const/4 v3, -0x1

    const/4 v2, 0x1

    .line 313
    iget-boolean v0, p0, Lcom/keymouse/tool/RingPicker;->done:Z

    if-eqz v0, :cond_7

    .line 334
    :goto_6
    return v2

    .line 314
    :cond_7
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    packed-switch v0, :pswitch_data_46

    goto :goto_6

    .line 317
    :pswitch_f
    iput-boolean v2, p0, Lcom/keymouse/tool/RingPicker;->armed:Z

    .line 318
    sget-object v0, Lcom/keymouse/tool/RingPicker;->H:Landroid/os/Handler;

    iget-object v1, p0, Lcom/keymouse/tool/RingPicker;->dwell:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 319
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/keymouse/tool/RingPicker;->slotAt(FF)I

    move-result v0

    invoke-direct {p0, v0}, Lcom/keymouse/tool/RingPicker;->setHover(I)V

    .line 320
    invoke-direct {p0}, Lcom/keymouse/tool/RingPicker;->bump()V

    goto :goto_6

    .line 323
    :pswitch_2b
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/keymouse/tool/RingPicker;->slotAt(FF)I

    move-result v0

    .line 324
    if-ltz v0, :cond_3d

    invoke-direct {p0, v0}, Lcom/keymouse/tool/RingPicker;->choose(I)V

    goto :goto_6

    .line 325
    :cond_3d
    invoke-direct {p0, v3}, Lcom/keymouse/tool/RingPicker;->setHover(I)V

    goto :goto_6

    .line 329
    :pswitch_41
    invoke-direct {p0, v3}, Lcom/keymouse/tool/RingPicker;->setHover(I)V

    goto :goto_6

    .line 314
    nop

    :pswitch_data_46
    .packed-switch 0x0
        :pswitch_f
        :pswitch_2b
        :pswitch_f
        :pswitch_41
    .end packed-switch
.end method
