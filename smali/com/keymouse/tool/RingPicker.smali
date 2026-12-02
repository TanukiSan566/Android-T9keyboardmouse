.class public final Lcom/keymouse/tool/RingPicker;
.super Landroid/view/View;
.source "RingPicker.java"


# static fields
.field private static final AXIS:[F

.field private static final BALL_FRAC:F = 0.075f

.field private static final BUBBLE_ALPHA:I = 0x80

.field static final DONE_AMP:I = 0xff

.field static final DONE_MS:I = 0x1c2

.field static final FRAME_MS:I = 0x10

.field private static final H:Landroid/os/Handler;

.field static final HB_MS:I = 0x3e8

.field private static final HOVER_SCALE:F = 1.06f

.field private static final ORDER:[I

.field static final POLL_MS:I = 0x1e

.field private static final RAINBOW:[I

.field static final REGRET_MS:I = 0xbb8

.field private static final RING_FRAC:F = 0.64f

.field static final ROLL_MAX_MS:I = 0x258

.field static final ROLL_MIN_MS:I = 0x96

.field private static final START:[F

.field private static final TEXT_COLOR:I = -0x11dcdcc6

.field static final TICK_AMP:I = 0x8c

.field static final TICK_GAP_MS:I = 0x28

.field static final TICK_MS:I = 0x19

.field private static sAttrs:Landroid/media/AudioAttributes;

.field private static sOneShot:Ljava/lang/reflect/Method;

.field private static sRing:Lcom/keymouse/tool/RingPicker;

.field private static sVib:Ljava/lang/Object;

.field private static sVibEff:Ljava/lang/reflect/Method;

.field private static sWm:Landroid/view/WindowManager;


# instance fields
.field private final app:Landroid/content/Context;

.field private final ballP:Landroid/graphics/Paint;

.field private bx:F

.field private by:F

.field private closed:Z

.field private final cmdPath:Ljava/lang/String;

.field private final cx:F

.field private final cy:F

.field private downOutside:Z

.field private dragging:Z

.field private fadeAlpha:F

.field private fadeStart:J

.field private final fill:Landroid/graphics/Paint;

.field private final fillHot:Landroid/graphics/Paint;

.field private final gen:J

.field private final gloss:Landroid/graphics/Paint;

.field private hover:I

.field private keyHeld:Z

.field private final labels:[Ljava/lang/String;

.field private lastHb:J

.field private lastPoll:J

.field private lastSeq:J

.field private lastTick:J

.field private final logPath:Ljava/lang/String;

.field private final loop:Ljava/lang/Runnable;

.field private final noHapticPath:Ljava/lang/String;

.field private pending:I

.field private final rBall:F

.field private final rCenter:F

.field private rDur:I

.field private rFrom:I

.field private final rHit:F

.field private final rIn:F

.field private final rOut:F

.field private rT0:J

.field private rTo:I

.field private final ra:F

.field private final rim:Landroid/graphics/Paint;

.field private rollAngle:F

.field private rolling:Z

.field private final rotPath:Ljava/lang/String;

.field private rsx:F

.field private rsy:F

.field private sel:I

.field private final statePath:Ljava/lang/String;

.field private ticks:I

.field private final tmp:[F

.field private final txt:Landroid/graphics/Paint;

.field private final values:[I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .prologue
    const/4 v1, 0x5

    .line 80
    const/16 v0, 0x8

    new-array v0, v0, [I

    fill-array-data v0, :array_2c

    sput-object v0, Lcom/keymouse/tool/RingPicker;->RAINBOW:[I

    .line 84
    new-array v0, v1, [F

    fill-array-data v0, :array_40

    sput-object v0, Lcom/keymouse/tool/RingPicker;->START:[F

    .line 86
    new-array v0, v1, [F

    fill-array-data v0, :array_4e

    sput-object v0, Lcom/keymouse/tool/RingPicker;->AXIS:[F

    .line 87
    const/4 v0, 0x4

    new-array v0, v0, [I

    fill-array-data v0, :array_5c

    sput-object v0, Lcom/keymouse/tool/RingPicker;->ORDER:[I

    .line 89
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/keymouse/tool/RingPicker;->H:Landroid/os/Handler;

    return-void

    .line 80
    :array_2c
    .array-data 4
        -0xa5a6
        -0x4cb9
        -0xe8a
        -0x911860
        -0xa53706
        -0x648401
        -0x9028
        -0xa5a6
    .end array-data

    .line 84
    :array_40
    .array-data 4
        0x0
        0x43610000    # 225.0f
        0x439d8000    # 315.0f
        0x42340000    # 45.0f
        0x43070000    # 135.0f
    .end array-data

    .line 86
    :array_4e
    .array-data 4
        0x0
        0x43870000    # 270.0f
        0x0
        0x42b40000    # 90.0f
        0x43340000    # 180.0f
    .end array-data

    .line 87
    :array_5c
    .array-data 4
        0x0
        0x3
        0x2
        0x1
    .end array-data
.end method

.method private constructor <init>(Landroid/content/Context;IIIJLjava/io/File;)V
    .registers 19

    .prologue
    const/4 v6, 0x2

    const/high16 v9, 0x40000000    # 2.0f

    const-wide/16 v4, 0x0

    const/4 v8, 0x1

    const/4 v3, 0x0

    .line 277
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 167
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v8}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lcom/keymouse/tool/RingPicker;->fill:Landroid/graphics/Paint;

    .line 168
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v8}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lcom/keymouse/tool/RingPicker;->fillHot:Landroid/graphics/Paint;

    .line 169
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v8}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lcom/keymouse/tool/RingPicker;->rim:Landroid/graphics/Paint;

    .line 170
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v8}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lcom/keymouse/tool/RingPicker;->gloss:Landroid/graphics/Paint;

    .line 171
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v8}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lcom/keymouse/tool/RingPicker;->txt:Landroid/graphics/Paint;

    .line 172
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v8}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lcom/keymouse/tool/RingPicker;->ballP:Landroid/graphics/Paint;

    .line 173
    new-array v2, v6, [F

    iput-object v2, p0, Lcom/keymouse/tool/RingPicker;->tmp:[F

    .line 178
    const/4 v2, 0x0

    iput v2, p0, Lcom/keymouse/tool/RingPicker;->rollAngle:F

    .line 179
    iput-boolean v3, p0, Lcom/keymouse/tool/RingPicker;->rolling:Z

    .line 180
    const/4 v2, -0x1

    iput v2, p0, Lcom/keymouse/tool/RingPicker;->rFrom:I

    iput v3, p0, Lcom/keymouse/tool/RingPicker;->rTo:I

    .line 182
    iput-wide v4, p0, Lcom/keymouse/tool/RingPicker;->rT0:J

    .line 183
    iput v8, p0, Lcom/keymouse/tool/RingPicker;->rDur:I

    .line 184
    iput-boolean v3, p0, Lcom/keymouse/tool/RingPicker;->dragging:Z

    .line 185
    iput-boolean v3, p0, Lcom/keymouse/tool/RingPicker;->downOutside:Z

    .line 186
    iput-boolean v3, p0, Lcom/keymouse/tool/RingPicker;->keyHeld:Z

    .line 187
    const/4 v2, -0x1

    iput v2, p0, Lcom/keymouse/tool/RingPicker;->pending:I

    .line 188
    iput-wide v4, p0, Lcom/keymouse/tool/RingPicker;->fadeStart:J

    .line 189
    const/high16 v2, 0x3f800000    # 1.0f

    iput v2, p0, Lcom/keymouse/tool/RingPicker;->fadeAlpha:F

    .line 190
    iput-wide v4, p0, Lcom/keymouse/tool/RingPicker;->lastSeq:J

    .line 191
    iput-wide v4, p0, Lcom/keymouse/tool/RingPicker;->lastHb:J

    .line 192
    iput-wide v4, p0, Lcom/keymouse/tool/RingPicker;->lastTick:J

    .line 193
    iput-wide v4, p0, Lcom/keymouse/tool/RingPicker;->lastPoll:J

    .line 194
    iput-boolean v3, p0, Lcom/keymouse/tool/RingPicker;->closed:Z

    .line 195
    iput v3, p0, Lcom/keymouse/tool/RingPicker;->ticks:I

    .line 197
    new-instance v2, Lcom/keymouse/tool/RingPicker$1;

    invoke-direct {v2, p0}, Lcom/keymouse/tool/RingPicker$1;-><init>(Lcom/keymouse/tool/RingPicker;)V

    iput-object v2, p0, Lcom/keymouse/tool/RingPicker;->loop:Ljava/lang/Runnable;

    .line 278
    iput-object p1, p0, Lcom/keymouse/tool/RingPicker;->app:Landroid/content/Context;

    .line 279
    move-wide/from16 v0, p5

    iput-wide v0, p0, Lcom/keymouse/tool/RingPicker;->gen:J

    .line 280
    invoke-static {p4}, Lcom/keymouse/tool/RingPicker;->layout(I)[I

    move-result-object v2

    iput-object v2, p0, Lcom/keymouse/tool/RingPicker;->values:[I

    .line 281
    new-instance v2, Ljava/io/File;

    const-string v4, "keymouse_manual_rot.cfg"

    move-object/from16 v0, p7

    invoke-direct {v2, v0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/keymouse/tool/RingPicker;->rotPath:Ljava/lang/String;

    .line 282
    new-instance v2, Ljava/io/File;

    const-string v4, "keymouse_ring_cmd"

    move-object/from16 v0, p7

    invoke-direct {v2, v0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/keymouse/tool/RingPicker;->cmdPath:Ljava/lang/String;

    .line 283
    new-instance v2, Ljava/io/File;

    const-string v4, "keymouse_ring_state"

    move-object/from16 v0, p7

    invoke-direct {v2, v0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/keymouse/tool/RingPicker;->statePath:Ljava/lang/String;

    .line 284
    new-instance v2, Ljava/io/File;

    const-string v4, "keymouse.log"

    move-object/from16 v0, p7

    invoke-direct {v2, v0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/keymouse/tool/RingPicker;->logPath:Ljava/lang/String;

    .line 285
    new-instance v2, Ljava/io/File;

    const-string v4, "keymouse_ring_nohaptic"

    move-object/from16 v0, p7

    invoke-direct {v2, v0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/keymouse/tool/RingPicker;->noHapticPath:Ljava/lang/String;

    .line 288
    :try_start_bf
    const-string v2, "keymouse"

    const/4 v4, 0x0

    invoke-virtual {p1, v2, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v4, "lang"

    const/4 v5, 0x0

    invoke-interface {v2, v4, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    :try_end_cc
    .catch Ljava/lang/Throwable; {:try_start_bf .. :try_end_cc} :catch_18a

    move-result v2

    .line 292
    :goto_cd
    invoke-static {v2}, Lcom/keymouse/tool/RingPicker;->labelsFor(I)[Ljava/lang/String;

    move-result-object v2

    .line 293
    const/4 v4, 0x5

    new-array v4, v4, [Ljava/lang/String;

    const/4 v5, 0x4

    aget-object v5, v2, v5

    aput-object v5, v4, v3

    iget-object v5, p0, Lcom/keymouse/tool/RingPicker;->values:[I

    aget v5, v5, v8

    aget-object v5, v2, v5

    aput-object v5, v4, v8

    iget-object v5, p0, Lcom/keymouse/tool/RingPicker;->values:[I

    aget v5, v5, v6

    aget-object v5, v2, v5

    aput-object v5, v4, v6

    const/4 v5, 0x3

    iget-object v6, p0, Lcom/keymouse/tool/RingPicker;->values:[I

    const/4 v7, 0x3

    aget v6, v6, v7

    aget-object v6, v2, v6

    aput-object v6, v4, v5

    const/4 v5, 0x4

    iget-object v6, p0, Lcom/keymouse/tool/RingPicker;->values:[I

    const/4 v7, 0x4

    aget v6, v6, v7

    aget-object v2, v2, v6

    aput-object v2, v4, v5

    iput-object v4, p0, Lcom/keymouse/tool/RingPicker;->labels:[Ljava/lang/String;

    .line 294
    int-to-float v2, p2

    div-float/2addr v2, v9

    iput v2, p0, Lcom/keymouse/tool/RingPicker;->cx:F

    .line 295
    int-to-float v2, p3

    div-float/2addr v2, v9

    iput v2, p0, Lcom/keymouse/tool/RingPicker;->cy:F

    .line 296
    invoke-static {p2, p3}, Ljava/lang/Math;->min(II)I

    move-result v2

    int-to-float v2, v2

    const v4, 0x3f23d70a    # 0.64f

    mul-float/2addr v2, v4

    div-float/2addr v2, v9

    iput v2, p0, Lcom/keymouse/tool/RingPicker;->rOut:F

    .line 297
    iget v2, p0, Lcom/keymouse/tool/RingPicker;->rOut:F

    const v4, 0x3f39db23    # 0.726f

    mul-float/2addr v2, v4

    iput v2, p0, Lcom/keymouse/tool/RingPicker;->rIn:F

    .line 298
    iget v2, p0, Lcom/keymouse/tool/RingPicker;->rOut:F

    const v4, 0x3f1cac08    # 0.612f

    mul-float/2addr v2, v4

    iput v2, p0, Lcom/keymouse/tool/RingPicker;->rCenter:F

    .line 299
    iget v2, p0, Lcom/keymouse/tool/RingPicker;->rOut:F

    const v4, 0x3f28f5c3    # 0.66f

    mul-float/2addr v2, v4

    iput v2, p0, Lcom/keymouse/tool/RingPicker;->rHit:F

    .line 300
    iget v2, p0, Lcom/keymouse/tool/RingPicker;->rIn:F

    iget v4, p0, Lcom/keymouse/tool/RingPicker;->rHit:F

    add-float/2addr v2, v4

    div-float/2addr v2, v9

    iput v2, p0, Lcom/keymouse/tool/RingPicker;->ra:F

    .line 301
    iget v2, p0, Lcom/keymouse/tool/RingPicker;->rOut:F

    const v4, 0x3d99999a    # 0.075f

    mul-float/2addr v2, v4

    iput v2, p0, Lcom/keymouse/tool/RingPicker;->rBall:F

    .line 302
    iget-object v2, p0, Lcom/keymouse/tool/RingPicker;->txt:Landroid/graphics/Paint;

    const v4, -0x11dcdcc6

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 303
    iget-object v2, p0, Lcom/keymouse/tool/RingPicker;->txt:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 304
    iget-object v2, p0, Lcom/keymouse/tool/RingPicker;->txt:Landroid/graphics/Paint;

    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    .line 305
    iget-object v2, p0, Lcom/keymouse/tool/RingPicker;->txt:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 306
    iget-object v2, p0, Lcom/keymouse/tool/RingPicker;->ballP:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 307
    invoke-direct {p0}, Lcom/keymouse/tool/RingPicker;->initBubbleStyle()V

    .line 308
    const/4 v2, 0x0

    invoke-virtual {p0, v8, v2}, Lcom/keymouse/tool/RingPicker;->setLayerType(ILandroid/graphics/Paint;)V

    .line 309
    invoke-direct {p0}, Lcom/keymouse/tool/RingPicker;->hideSystemPointer()V

    .line 310
    invoke-direct {p0}, Lcom/keymouse/tool/RingPicker;->storedSlot()I

    move-result v2

    iput v2, p0, Lcom/keymouse/tool/RingPicker;->sel:I

    .line 311
    iget v2, p0, Lcom/keymouse/tool/RingPicker;->sel:I

    iput v2, p0, Lcom/keymouse/tool/RingPicker;->hover:I

    .line 312
    iget-object v2, p0, Lcom/keymouse/tool/RingPicker;->tmp:[F

    const/4 v4, 0x0

    aput v4, v2, v3

    .line 313
    iget v2, p0, Lcom/keymouse/tool/RingPicker;->sel:I

    iget-object v4, p0, Lcom/keymouse/tool/RingPicker;->tmp:[F

    invoke-direct {p0, v2, v4}, Lcom/keymouse/tool/RingPicker;->anchorPoint(I[F)V

    .line 314
    iget-object v2, p0, Lcom/keymouse/tool/RingPicker;->tmp:[F

    aget v2, v2, v3

    iput v2, p0, Lcom/keymouse/tool/RingPicker;->bx:F

    .line 315
    iget-object v2, p0, Lcom/keymouse/tool/RingPicker;->tmp:[F

    aget v2, v2, v8

    iput v2, p0, Lcom/keymouse/tool/RingPicker;->by:F

    .line 316
    return-void

    .line 289
    :catch_18a
    move-exception v2

    move v2, v3

    goto/16 :goto_cd
.end method

.method static synthetic access$000(Lcom/keymouse/tool/RingPicker;)Z
    .registers 2

    .prologue
    .line 62
    iget-boolean v0, p0, Lcom/keymouse/tool/RingPicker;->closed:Z

    return v0
.end method

.method static synthetic access$100(Lcom/keymouse/tool/RingPicker;)V
    .registers 1

    .prologue
    .line 62
    invoke-direct {p0}, Lcom/keymouse/tool/RingPicker;->step()V

    return-void
.end method

.method static synthetic access$200(Lcom/keymouse/tool/RingPicker;)Z
    .registers 2

    .prologue
    .line 62
    iget-boolean v0, p0, Lcom/keymouse/tool/RingPicker;->rolling:Z

    return v0
.end method

.method static synthetic access$300()Landroid/os/Handler;
    .registers 1

    .prologue
    .line 62
    sget-object v0, Lcom/keymouse/tool/RingPicker;->H:Landroid/os/Handler;

    return-object v0
.end method

.method private anchorPoint(I[F)V
    .registers 10

    .prologue
    .line 370
    const/4 v2, 0x0

    iget v3, p0, Lcom/keymouse/tool/RingPicker;->cx:F

    iget v4, p0, Lcom/keymouse/tool/RingPicker;->cy:F

    iget v5, p0, Lcom/keymouse/tool/RingPicker;->ra:F

    move v0, p1

    move v1, p1

    move-object v6, p2

    invoke-static/range {v0 .. v6}, Lcom/keymouse/tool/RingPicker;->pathPoint(IIFFFF[F)V

    .line 371
    return-void
.end method

.method private static argb(I)I
    .registers 3

    .prologue
    const/16 v0, 0xff

    .line 400
    if-gez p0, :cond_10

    const/4 v1, 0x0

    .line 401
    :goto_5
    if-le v1, v0, :cond_e

    .line 402
    :goto_7
    shl-int/lit8 v0, v0, 0x18

    const v1, 0xffffff

    or-int/2addr v0, v1

    return v0

    :cond_e
    move v0, v1

    goto :goto_7

    :cond_10
    move v1, p0

    goto :goto_5
.end method

.method private buzz(IILjava/lang/String;)V
    .registers 10

    .prologue
    .line 679
    invoke-direct {p0}, Lcom/keymouse/tool/RingPicker;->hapticOff()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 692
    :cond_6
    :goto_6
    return-void

    .line 680
    :cond_7
    invoke-direct {p0}, Lcom/keymouse/tool/RingPicker;->initVib()V

    .line 681
    sget-object v0, Lcom/keymouse/tool/RingPicker;->sVib:Ljava/lang/Object;

    if-eqz v0, :cond_6

    .line 683
    :try_start_e
    sget-object v0, Lcom/keymouse/tool/RingPicker;->sOneShot:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_64

    sget-object v0, Lcom/keymouse/tool/RingPicker;->sVibEff:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_64

    .line 684
    sget-object v0, Lcom/keymouse/tool/RingPicker;->sOneShot:Ljava/lang/reflect/Method;

    const/4 v1, 0x0

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    int-to-long v4, p1

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 685
    sget-object v1, Lcom/keymouse/tool/RingPicker;->sVibEff:Ljava/lang/reflect/Method;

    sget-object v2, Lcom/keymouse/tool/RingPicker;->sVib:Ljava/lang/Object;

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    const/4 v0, 0x1

    sget-object v4, Lcom/keymouse/tool/RingPicker;->sAttrs:Landroid/media/AudioAttributes;

    aput-object v4, v3, v0

    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_41
    .catch Ljava/lang/Throwable; {:try_start_e .. :try_end_41} :catch_42

    goto :goto_6

    .line 689
    :catch_42
    move-exception v0

    .line 690
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u9707\u52a8\u5931\u8d25("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "): "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/keymouse/tool/RingPicker;->rlog(Ljava/lang/String;)V

    goto :goto_6

    .line 687
    :cond_64
    :try_start_64
    sget-object v0, Lcom/keymouse/tool/RingPicker;->sVib:Ljava/lang/Object;

    check-cast v0, Landroid/os/Vibrator;

    int-to-long v2, p1

    sget-object v1, Lcom/keymouse/tool/RingPicker;->sAttrs:Landroid/media/AudioAttributes;

    invoke-virtual {v0, v2, v3, v1}, Landroid/os/Vibrator;->vibrate(JLandroid/media/AudioAttributes;)V
    :try_end_6e
    .catch Ljava/lang/Throwable; {:try_start_64 .. :try_end_6e} :catch_42

    goto :goto_6
.end method

.method private close(Ljava/lang/String;)V
    .registers 6

    .prologue
    .line 263
    iget-boolean v0, p0, Lcom/keymouse/tool/RingPicker;->closed:Z

    if-eqz v0, :cond_5

    .line 274
    :goto_4
    return-void

    .line 264
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/keymouse/tool/RingPicker;->closed:Z

    .line 265
    sget-object v0, Lcom/keymouse/tool/RingPicker;->H:Landroid/os/Handler;

    iget-object v1, p0, Lcom/keymouse/tool/RingPicker;->loop:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 266
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u6536\u8d77: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " (\u6ed1\u8fc7/\u6eda\u8fc7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/keymouse/tool/RingPicker;->ticks:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u6b21\u5206\u754c\u7ebf)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/keymouse/tool/RingPicker;->rlog(Ljava/lang/String;)V

    .line 268
    :try_start_37
    sget-object v0, Lcom/keymouse/tool/RingPicker;->sWm:Landroid/view/WindowManager;

    if-eqz v0, :cond_40

    sget-object v0, Lcom/keymouse/tool/RingPicker;->sWm:Landroid/view/WindowManager;

    invoke-interface {v0, p0}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_40
    .catch Ljava/lang/Throwable; {:try_start_37 .. :try_end_40} :catch_54

    .line 272
    :cond_40
    :goto_40
    sget-object v0, Lcom/keymouse/tool/RingPicker;->sRing:Lcom/keymouse/tool/RingPicker;

    if-ne v0, p0, :cond_47

    const/4 v0, 0x0

    sput-object v0, Lcom/keymouse/tool/RingPicker;->sRing:Lcom/keymouse/tool/RingPicker;

    .line 273
    :cond_47
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->app:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    iget-wide v2, p0, Lcom/keymouse/tool/RingPicker;->gen:J

    const/4 v1, 0x0

    invoke-static {v0, v2, v3, v1}, Lcom/keymouse/tool/RingPicker;->writeState(Ljava/io/File;JI)V

    goto :goto_4

    .line 269
    :catch_54
    move-exception v0

    .line 270
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "removeView \u5f02\u5e38: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/keymouse/tool/RingPicker;->rlog(Ljava/lang/String;)V

    goto :goto_40
.end method

.method private commit()V
    .registers 6

    .prologue
    const/16 v4, 0x1c2

    .line 725
    iget-boolean v0, p0, Lcom/keymouse/tool/RingPicker;->closed:Z

    if-eqz v0, :cond_7

    .line 745
    :goto_6
    return-void

    .line 726
    :cond_7
    iget v0, p0, Lcom/keymouse/tool/RingPicker;->pending:I

    if-gez v0, :cond_11

    .line 727
    const-string v0, "\u65e0\u64cd\u4f5c\uff0c\u8bbe\u7f6e\u4e0d\u53d8"

    invoke-direct {p0, v0}, Lcom/keymouse/tool/RingPicker;->close(Ljava/lang/String;)V

    goto :goto_6

    .line 730
    :cond_11
    iget v0, p0, Lcom/keymouse/tool/RingPicker;->pending:I

    .line 731
    iput v0, p0, Lcom/keymouse/tool/RingPicker;->sel:I

    .line 732
    iput v0, p0, Lcom/keymouse/tool/RingPicker;->hover:I

    .line 733
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u9009\u62e9\u7ed3\u675f: \u69fd\u4f4d"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u4fdd\u5b58\u65b9\u5411\u503c="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/keymouse/tool/RingPicker;->values:[I

    aget v2, v2, v0

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\uff0c\u5927\u9707\u52a8 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "ms"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/keymouse/tool/RingPicker;->rlog(Ljava/lang/String;)V

    .line 735
    :try_start_4b
    new-instance v1, Ljava/io/FileOutputStream;

    iget-object v2, p0, Lcom/keymouse/tool/RingPicker;->rotPath:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    .line 736
    iget-object v2, p0, Lcom/keymouse/tool/RingPicker;->values:[I

    aget v2, v2, v0

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/FileOutputStream;->write([B)V

    .line 737
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    .line 738
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/keymouse/tool/RingPicker;->rotPath:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Ljava/io/File;->setReadable(ZZ)Z

    .line 739
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5df2\u5199\u5165 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/keymouse/tool/RingPicker;->rotPath:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/keymouse/tool/RingPicker;->values:[I

    aget v0, v2, v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/keymouse/tool/RingPicker;->rlog(Ljava/lang/String;)V
    :try_end_96
    .catch Ljava/lang/Throwable; {:try_start_4b .. :try_end_96} :catch_a4

    .line 743
    :goto_96
    const/16 v0, 0xff

    const-string v1, "\u9009\u62e9\u7ed3\u675f"

    invoke-direct {p0, v4, v0, v1}, Lcom/keymouse/tool/RingPicker;->buzz(IILjava/lang/String;)V

    .line 744
    const-string v0, "\u9009\u5b9a\u5b8c\u6210"

    invoke-direct {p0, v0}, Lcom/keymouse/tool/RingPicker;->close(Ljava/lang/String;)V

    goto/16 :goto_6

    .line 740
    :catch_a4
    move-exception v0

    .line 741
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5199\u65b9\u5411\u8bbe\u7f6e\u5931\u8d25: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/keymouse/tool/RingPicker;->rlog(Ljava/lang/String;)V

    goto :goto_96
.end method

.method public static dismiss()V
    .registers 2

    .prologue
    .line 257
    sget-object v0, Lcom/keymouse/tool/RingPicker;->sRing:Lcom/keymouse/tool/RingPicker;

    .line 258
    const/4 v1, 0x0

    sput-object v1, Lcom/keymouse/tool/RingPicker;->sRing:Lcom/keymouse/tool/RingPicker;

    .line 259
    if-eqz v0, :cond_c

    const-string v1, "\u88ab\u8981\u6c42\u6536\u8d77"

    invoke-direct {v0, v1}, Lcom/keymouse/tool/RingPicker;->close(Ljava/lang/String;)V

    .line 260
    :cond_c
    return-void
.end method

.method private drawBall(Landroid/graphics/Canvas;)V
    .registers 10

    .prologue
    const v6, 0x3f051eb8    # 0.52f

    .line 507
    iget v0, p0, Lcom/keymouse/tool/RingPicker;->rBall:F

    .line 508
    iget-object v1, p0, Lcom/keymouse/tool/RingPicker;->ballP:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 509
    iget-object v1, p0, Lcom/keymouse/tool/RingPicker;->ballP:Landroid/graphics/Paint;

    const v2, -0x44d5d9c0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 510
    iget-object v1, p0, Lcom/keymouse/tool/RingPicker;->ballP:Landroid/graphics/Paint;

    const v2, 0x3f0ccccd    # 0.55f

    mul-float/2addr v2, v0

    const/4 v3, 0x0

    const v4, 0x3e8f5c29    # 0.28f

    mul-float/2addr v4, v0

    const/high16 v5, -0x80000000

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 511
    iget v1, p0, Lcom/keymouse/tool/RingPicker;->bx:F

    iget v2, p0, Lcom/keymouse/tool/RingPicker;->by:F

    iget-object v3, p0, Lcom/keymouse/tool/RingPicker;->ballP:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v0, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 512
    iget-object v1, p0, Lcom/keymouse/tool/RingPicker;->ballP:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->clearShadowLayer()V

    .line 513
    iget-object v1, p0, Lcom/keymouse/tool/RingPicker;->rim:Landroid/graphics/Paint;

    const v2, 0x3e6147ae    # 0.22f

    mul-float/2addr v2, v0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 514
    iget v1, p0, Lcom/keymouse/tool/RingPicker;->bx:F

    iget v2, p0, Lcom/keymouse/tool/RingPicker;->by:F

    const v3, 0x3f666666    # 0.9f

    mul-float/2addr v3, v0

    iget-object v4, p0, Lcom/keymouse/tool/RingPicker;->rim:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 515
    iget-object v1, p0, Lcom/keymouse/tool/RingPicker;->ballP:Landroid/graphics/Paint;

    const v2, -0x66000001

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 516
    iget v1, p0, Lcom/keymouse/tool/RingPicker;->bx:F

    const v2, 0x3ea3d70a    # 0.32f

    mul-float/2addr v2, v0

    sub-float/2addr v1, v2

    iget v2, p0, Lcom/keymouse/tool/RingPicker;->by:F

    const v3, 0x3eb851ec    # 0.36f

    mul-float/2addr v3, v0

    sub-float/2addr v2, v3

    const v3, 0x3e851eb8    # 0.26f

    mul-float/2addr v3, v0

    iget-object v4, p0, Lcom/keymouse/tool/RingPicker;->ballP:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 517
    iget-object v1, p0, Lcom/keymouse/tool/RingPicker;->ballP:Landroid/graphics/Paint;

    const v2, -0x33000001    # -1.3421772E8f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 518
    iget v1, p0, Lcom/keymouse/tool/RingPicker;->rollAngle:F

    float-to-double v2, v1

    invoke-static {v2, v3}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v2

    double-to-float v1, v2

    .line 519
    iget v2, p0, Lcom/keymouse/tool/RingPicker;->bx:F

    mul-float v3, v0, v6

    float-to-double v4, v1

    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    iget v3, p0, Lcom/keymouse/tool/RingPicker;->by:F

    mul-float v4, v0, v6

    float-to-double v6, v1

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v1, v6

    mul-float/2addr v1, v4

    add-float/2addr v1, v3

    const v3, 0x3df5c28f    # 0.12f

    mul-float/2addr v0, v3

    iget-object v3, p0, Lcom/keymouse/tool/RingPicker;->ballP:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v1, v0, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 520
    return-void
.end method

.method private drawCenter(Landroid/graphics/Canvas;ZZZ)V
    .registers 14

    .prologue
    const/high16 v8, 0x40000000    # 2.0f

    const v2, 0x3f87ae14    # 1.06f

    const v7, 0x3f4ccccd    # 0.8f

    const/4 v4, 0x0

    .line 426
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 427
    if-eqz p2, :cond_15

    iget v0, p0, Lcom/keymouse/tool/RingPicker;->cx:F

    iget v1, p0, Lcom/keymouse/tool/RingPicker;->cy:F

    invoke-virtual {p1, v2, v2, v0, v1}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 428
    :cond_15
    if-eqz p3, :cond_69

    .line 429
    if-eqz p2, :cond_ab

    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->fillHot:Landroid/graphics/Paint;

    .line 430
    :goto_1b
    invoke-direct {p0, v0, p2}, Lcom/keymouse/tool/RingPicker;->shadow(Landroid/graphics/Paint;Z)V

    .line 431
    iget v1, p0, Lcom/keymouse/tool/RingPicker;->cx:F

    iget v2, p0, Lcom/keymouse/tool/RingPicker;->cy:F

    iget v3, p0, Lcom/keymouse/tool/RingPicker;->rCenter:F

    invoke-virtual {p1, v1, v2, v3, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 432
    invoke-direct {p0, v0, v4}, Lcom/keymouse/tool/RingPicker;->shadow(Landroid/graphics/Paint;Z)V

    .line 433
    iget-object v1, p0, Lcom/keymouse/tool/RingPicker;->rim:Landroid/graphics/Paint;

    iget v2, p0, Lcom/keymouse/tool/RingPicker;->rOut:F

    if-eqz p2, :cond_af

    const v0, 0x3d1374bc    # 0.036f

    :goto_33
    mul-float/2addr v0, v2

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 434
    iget v0, p0, Lcom/keymouse/tool/RingPicker;->cx:F

    iget v1, p0, Lcom/keymouse/tool/RingPicker;->cy:F

    iget v2, p0, Lcom/keymouse/tool/RingPicker;->rCenter:F

    iget-object v3, p0, Lcom/keymouse/tool/RingPicker;->rim:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 435
    new-instance v1, Landroid/graphics/RectF;

    iget v0, p0, Lcom/keymouse/tool/RingPicker;->cx:F

    iget v2, p0, Lcom/keymouse/tool/RingPicker;->rCenter:F

    mul-float/2addr v2, v7

    sub-float/2addr v0, v2

    iget v2, p0, Lcom/keymouse/tool/RingPicker;->cy:F

    iget v3, p0, Lcom/keymouse/tool/RingPicker;->rCenter:F

    mul-float/2addr v3, v7

    sub-float/2addr v2, v3

    iget v3, p0, Lcom/keymouse/tool/RingPicker;->cx:F

    iget v5, p0, Lcom/keymouse/tool/RingPicker;->rCenter:F

    mul-float/2addr v5, v7

    add-float/2addr v3, v5

    iget v5, p0, Lcom/keymouse/tool/RingPicker;->cy:F

    iget v6, p0, Lcom/keymouse/tool/RingPicker;->rCenter:F

    mul-float/2addr v6, v7

    add-float/2addr v5, v6

    invoke-direct {v1, v0, v2, v3, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 436
    const/high16 v2, 0x43480000    # 200.0f

    const/high16 v3, 0x425c0000    # 55.0f

    iget-object v5, p0, Lcom/keymouse/tool/RingPicker;->gloss:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 438
    :cond_69
    if-eqz p4, :cond_d1

    .line 439
    iget v0, p0, Lcom/keymouse/tool/RingPicker;->rOut:F

    const v1, 0x3e8a3d71    # 0.27f

    mul-float/2addr v1, v0

    .line 440
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->txt:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 441
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->txt:Landroid/graphics/Paint;

    const v2, 0x3d23d70a    # 0.04f

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 442
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->txt:Landroid/graphics/Paint;

    iget-object v2, p0, Lcom/keymouse/tool/RingPicker;->labels:[Ljava/lang/String;

    aget-object v2, v2, v4

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    .line 443
    :goto_88
    iget v2, p0, Lcom/keymouse/tool/RingPicker;->rCenter:F

    const v3, 0x3fcccccd    # 1.6f

    mul-float/2addr v2, v3

    cmpl-float v2, v0, v2

    if-lez v2, :cond_b3

    const/high16 v2, 0x41000000    # 8.0f

    cmpl-float v2, v1, v2

    if-lez v2, :cond_b3

    .line 444
    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v1, v0

    .line 445
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->txt:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 446
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->txt:Landroid/graphics/Paint;

    iget-object v2, p0, Lcom/keymouse/tool/RingPicker;->labels:[Ljava/lang/String;

    aget-object v2, v2, v4

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    goto :goto_88

    .line 429
    :cond_ab
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->fill:Landroid/graphics/Paint;

    goto/16 :goto_1b

    .line 433
    :cond_af
    const v0, 0x3ce56042    # 0.028f

    goto :goto_33

    .line 448
    :cond_b3
    iget-object v1, p0, Lcom/keymouse/tool/RingPicker;->txt:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v1

    .line 449
    iget-object v2, p0, Lcom/keymouse/tool/RingPicker;->labels:[Ljava/lang/String;

    aget-object v2, v2, v4

    iget v3, p0, Lcom/keymouse/tool/RingPicker;->cx:F

    div-float/2addr v0, v8

    sub-float v0, v3, v0

    iget v3, p0, Lcom/keymouse/tool/RingPicker;->cy:F

    iget v4, v1, Landroid/graphics/Paint$FontMetrics;->ascent:F

    iget v1, v1, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr v1, v4

    div-float/2addr v1, v8

    sub-float v1, v3, v1

    iget-object v3, p0, Lcom/keymouse/tool/RingPicker;->txt:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v0, v1, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 451
    :cond_d1
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 452
    return-void
.end method

.method private drawSegment(Landroid/graphics/Canvas;IZ)V
    .registers 14

    .prologue
    .line 455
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

    .line 456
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

    .line 457
    iget v2, p0, Lcom/keymouse/tool/RingPicker;->rOut:F

    iget v3, p0, Lcom/keymouse/tool/RingPicker;->rIn:F

    add-float/2addr v2, v3

    const/high16 v3, 0x40000000    # 2.0f

    div-float v6, v2, v3

    .line 458
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 459
    if-eqz p3, :cond_6b

    .line 461
    sget-object v2, Lcom/keymouse/tool/RingPicker;->START:[F

    aget v2, v2, p2

    const/high16 v3, 0x42340000    # 45.0f

    add-float/2addr v2, v3

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v2

    .line 462
    iget v4, p0, Lcom/keymouse/tool/RingPicker;->cx:F

    iget v5, p0, Lcom/keymouse/tool/RingPicker;->rIn:F

    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v8

    double-to-float v7, v8

    mul-float/2addr v5, v7

    add-float/2addr v4, v5

    .line 463
    iget v5, p0, Lcom/keymouse/tool/RingPicker;->cy:F

    iget v7, p0, Lcom/keymouse/tool/RingPicker;->rIn:F

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    mul-float/2addr v2, v7

    add-float/2addr v2, v5

    .line 464
    const v3, 0x3f87ae14    # 1.06f

    const v5, 0x3f87ae14    # 1.06f

    invoke-virtual {p1, v3, v5, v4, v2}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 466
    :cond_6b
    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    .line 467
    sget-object v3, Lcom/keymouse/tool/RingPicker;->START:[F

    aget v3, v3, p2

    const/high16 v4, 0x42b40000    # 90.0f

    const/4 v5, 0x1

    invoke-virtual {v2, v0, v3, v4, v5}, Landroid/graphics/Path;->arcTo(Landroid/graphics/RectF;FFZ)V

    .line 468
    sget-object v0, Lcom/keymouse/tool/RingPicker;->START:[F

    aget v0, v0, p2

    const/high16 v3, 0x42b40000    # 90.0f

    add-float/2addr v0, v3

    const/high16 v3, -0x3d4c0000    # -90.0f

    const/4 v4, 0x0

    invoke-virtual {v2, v1, v0, v3, v4}, Landroid/graphics/Path;->arcTo(Landroid/graphics/RectF;FFZ)V

    .line 469
    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 470
    if-eqz p3, :cond_12f

    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->fillHot:Landroid/graphics/Paint;

    .line 471
    :goto_8e
    invoke-direct {p0, v0, p3}, Lcom/keymouse/tool/RingPicker;->shadow(Landroid/graphics/Paint;Z)V

    .line 472
    invoke-virtual {p1, v2, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 473
    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/keymouse/tool/RingPicker;->shadow(Landroid/graphics/Paint;Z)V

    .line 474
    iget-object v1, p0, Lcom/keymouse/tool/RingPicker;->rim:Landroid/graphics/Paint;

    iget v3, p0, Lcom/keymouse/tool/RingPicker;->rOut:F

    if-eqz p3, :cond_133

    const v0, 0x3d1374bc    # 0.036f

    :goto_a1
    mul-float/2addr v0, v3

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 475
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->rim:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 476
    iget v0, p0, Lcom/keymouse/tool/RingPicker;->rOut:F

    iget v1, p0, Lcom/keymouse/tool/RingPicker;->rOut:F

    const v2, 0x3d4ccccd    # 0.05f

    mul-float/2addr v1, v2

    sub-float/2addr v0, v1

    .line 477
    new-instance v1, Landroid/graphics/RectF;

    iget v2, p0, Lcom/keymouse/tool/RingPicker;->cx:F

    sub-float/2addr v2, v0

    iget v3, p0, Lcom/keymouse/tool/RingPicker;->cy:F

    sub-float/2addr v3, v0

    iget v4, p0, Lcom/keymouse/tool/RingPicker;->cx:F

    add-float/2addr v4, v0

    iget v5, p0, Lcom/keymouse/tool/RingPicker;->cy:F

    add-float/2addr v0, v5

    invoke-direct {v1, v2, v3, v4, v0}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 478
    sget-object v0, Lcom/keymouse/tool/RingPicker;->START:[F

    aget v0, v0, p2

    const/high16 v2, 0x41600000    # 14.0f

    add-float/2addr v2, v0

    const/high16 v3, 0x42100000    # 36.0f

    const/4 v4, 0x0

    iget-object v5, p0, Lcom/keymouse/tool/RingPicker;->gloss:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 481
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->labels:[Ljava/lang/String;

    aget-object v1, v0, p2

    .line 482
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_138

    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v2, 0x2e80

    if-lt v0, v2, :cond_138

    const/4 v0, 0x1

    .line 483
    :goto_e8
    iget v2, p0, Lcom/keymouse/tool/RingPicker;->rOut:F

    const v3, 0x3e428f5c    # 0.19f

    mul-float/2addr v3, v2

    .line 484
    if-eqz v0, :cond_13a

    const/high16 v0, 0x3f000000    # 0.5f

    .line 485
    :goto_f2
    iget-object v2, p0, Lcom/keymouse/tool/RingPicker;->txt:Landroid/graphics/Paint;

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 486
    iget-object v2, p0, Lcom/keymouse/tool/RingPicker;->txt:Landroid/graphics/Paint;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 487
    iget-object v2, p0, Lcom/keymouse/tool/RingPicker;->txt:Landroid/graphics/Paint;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v2

    mul-float v4, v0, v3

    sub-float/2addr v2, v4

    .line 488
    const v4, 0x3fc90fdb

    mul-float/2addr v4, v6

    const v5, 0x3f4ccccd    # 0.8f

    mul-float v7, v4, v5

    move v4, v2

    move v5, v3

    .line 489
    :goto_110
    cmpl-float v2, v4, v7

    if-lez v2, :cond_13e

    const/high16 v2, 0x41000000    # 8.0f

    cmpl-float v2, v5, v2

    if-lez v2, :cond_13e

    .line 490
    const/high16 v2, 0x3f800000    # 1.0f

    sub-float v3, v5, v2

    .line 491
    iget-object v2, p0, Lcom/keymouse/tool/RingPicker;->txt:Landroid/graphics/Paint;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 492
    iget-object v2, p0, Lcom/keymouse/tool/RingPicker;->txt:Landroid/graphics/Paint;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v2

    mul-float v4, v0, v3

    sub-float/2addr v2, v4

    move v4, v2

    move v5, v3

    goto :goto_110

    .line 470
    :cond_12f
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->fill:Landroid/graphics/Paint;

    goto/16 :goto_8e

    .line 474
    :cond_133
    const v0, 0x3ce56042    # 0.028f

    goto/16 :goto_a1

    .line 482
    :cond_138
    const/4 v0, 0x0

    goto :goto_e8

    .line 484
    :cond_13a
    const v0, 0x3d75c28f    # 0.06f

    goto :goto_f2

    .line 494
    :cond_13e
    const/4 v0, 0x3

    if-ne p2, v0, :cond_17d

    const/4 v0, 0x1

    move v3, v0

    .line 495
    :goto_143
    if-eqz v3, :cond_180

    const v0, 0x3eb851ec    # 0.36f

    mul-float/2addr v0, v5

    add-float/2addr v0, v6

    .line 496
    :goto_14a
    new-instance v5, Landroid/graphics/RectF;

    iget v2, p0, Lcom/keymouse/tool/RingPicker;->cx:F

    sub-float/2addr v2, v0

    iget v6, p0, Lcom/keymouse/tool/RingPicker;->cy:F

    sub-float/2addr v6, v0

    iget v7, p0, Lcom/keymouse/tool/RingPicker;->cx:F

    add-float/2addr v7, v0

    iget v8, p0, Lcom/keymouse/tool/RingPicker;->cy:F

    add-float/2addr v8, v0

    invoke-direct {v5, v2, v6, v7, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 497
    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    .line 498
    if-eqz v3, :cond_187

    const/high16 v3, 0x43070000    # 135.0f

    const/high16 v6, -0x3d4c0000    # -90.0f

    invoke-virtual {v2, v5, v3, v6}, Landroid/graphics/Path;->addArc(Landroid/graphics/RectF;FF)V

    .line 500
    :goto_169
    const v3, 0x3fc90fdb

    mul-float/2addr v0, v3

    .line 501
    sub-float/2addr v0, v4

    const/high16 v3, 0x40000000    # 2.0f

    div-float v3, v0, v3

    const/4 v4, 0x0

    iget-object v5, p0, Lcom/keymouse/tool/RingPicker;->txt:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawTextOnPath(Ljava/lang/String;Landroid/graphics/Path;FFLandroid/graphics/Paint;)V

    .line 502
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 503
    return-void

    .line 494
    :cond_17d
    const/4 v0, 0x0

    move v3, v0

    goto :goto_143

    .line 495
    :cond_180
    const v0, 0x3eb851ec    # 0.36f

    mul-float/2addr v0, v5

    sub-float v0, v6, v0

    goto :goto_14a

    .line 499
    :cond_187
    sget-object v3, Lcom/keymouse/tool/RingPicker;->START:[F

    aget v3, v3, p2

    const/high16 v6, 0x42b40000    # 90.0f

    invoke-virtual {v2, v5, v3, v6}, Landroid/graphics/Path;->addArc(Landroid/graphics/RectF;FF)V

    goto :goto_169
.end method

.method private followFinger(FF)V
    .registers 11

    .prologue
    .line 794
    iget v0, p0, Lcom/keymouse/tool/RingPicker;->cx:F

    sub-float v1, p1, v0

    iget v0, p0, Lcom/keymouse/tool/RingPicker;->cy:F

    sub-float v0, p2, v0

    .line 795
    mul-float v2, v1, v1

    mul-float v3, v0, v0

    add-float/2addr v2, v3

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    double-to-float v2, v2

    .line 796
    iget v3, p0, Lcom/keymouse/tool/RingPicker;->rOut:F

    const v4, 0x3f7851ec    # 0.97f

    mul-float/2addr v3, v4

    .line 797
    cmpl-float v4, v2, v3

    if-lez v4, :cond_21

    .line 798
    mul-float/2addr v1, v3

    div-float/2addr v1, v2

    .line 799
    mul-float/2addr v0, v3

    div-float/2addr v0, v2

    .line 801
    :cond_21
    iget v2, p0, Lcom/keymouse/tool/RingPicker;->bx:F

    iget v3, p0, Lcom/keymouse/tool/RingPicker;->by:F

    .line 802
    iget v4, p0, Lcom/keymouse/tool/RingPicker;->cx:F

    add-float/2addr v1, v4

    iput v1, p0, Lcom/keymouse/tool/RingPicker;->bx:F

    .line 803
    iget v1, p0, Lcom/keymouse/tool/RingPicker;->cy:F

    add-float/2addr v0, v1

    iput v0, p0, Lcom/keymouse/tool/RingPicker;->by:F

    .line 804
    iget v0, p0, Lcom/keymouse/tool/RingPicker;->bx:F

    sub-float/2addr v0, v2

    iget v1, p0, Lcom/keymouse/tool/RingPicker;->by:F

    sub-float/2addr v1, v3

    .line 805
    iget v2, p0, Lcom/keymouse/tool/RingPicker;->rollAngle:F

    float-to-double v4, v0

    float-to-double v6, v1

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v4

    iget v3, p0, Lcom/keymouse/tool/RingPicker;->rBall:F

    float-to-double v6, v3

    div-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v4

    double-to-float v3, v4

    add-float/2addr v0, v1

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_78

    const/high16 v0, 0x3f800000    # 1.0f

    :goto_4e
    mul-float/2addr v0, v3

    add-float/2addr v0, v2

    iput v0, p0, Lcom/keymouse/tool/RingPicker;->rollAngle:F

    .line 806
    invoke-direct {p0, p1, p2}, Lcom/keymouse/tool/RingPicker;->slotAt(FF)I

    move-result v0

    .line 807
    if-ltz v0, :cond_74

    iget v1, p0, Lcom/keymouse/tool/RingPicker;->hover:I

    if-eq v0, v1, :cond_74

    .line 808
    iput v0, p0, Lcom/keymouse/tool/RingPicker;->hover:I

    .line 809
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u624b\u6307\u6ed1\u5165\u69fd\u4f4d"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/keymouse/tool/RingPicker;->tick(Ljava/lang/String;)V

    .line 811
    :cond_74
    invoke-virtual {p0}, Lcom/keymouse/tool/RingPicker;->invalidate()V

    .line 812
    return-void

    .line 805
    :cond_78
    const/high16 v0, -0x40800000    # -1.0f

    goto :goto_4e
.end method

.method private hapticOff()Z
    .registers 3

    .prologue
    .line 646
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/keymouse/tool/RingPicker;->noHapticPath:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    return v0
.end method

.method private hideSystemPointer()V
    .registers 7

    .prologue
    .line 330
    :try_start_0
    const-string v0, "android.view.PointerIcon"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 331
    const-string v1, "getSystemIcon"

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Class;

    const/4 v3, 0x0

    const-class v4, Landroid/content/Context;

    aput-object v4, v2, v3

    const/4 v3, 0x1

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v2, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    iget-object v5, p0, Lcom/keymouse/tool/RingPicker;->app:Landroid/content/Context;

    aput-object v5, v3, v4

    const/4 v4, 0x1

    const/4 v5, 0x0

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 332
    const-class v2, Landroid/view/View;

    const-string v3, "setPointerIcon"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Class;

    const/4 v5, 0x0

    aput-object v0, v4, v5

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 333
    const-string v0, "\u7cfb\u7edf\u7bad\u5934: \u5df2\u5bf9\u5706\u73af\u7a97\u53e3\u8bbe\u4e3a\u4e0d\u663e\u793a"

    invoke-direct {p0, v0}, Lcom/keymouse/tool/RingPicker;->rlog(Ljava/lang/String;)V
    :try_end_4a
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_4a} :catch_4b

    .line 337
    :goto_4a
    return-void

    .line 334
    :catch_4b
    move-exception v0

    .line 335
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u7cfb\u7edf\u7bad\u5934: \u8bbe\u4e0d\u663e\u793a\u5931\u8d25(\u4e0d\u5f71\u54cd\u5706\u73af): "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/keymouse/tool/RingPicker;->rlog(Ljava/lang/String;)V

    goto :goto_4a
.end method

.method private initBubbleStyle()V
    .registers 15

    .prologue
    const v13, 0x3f5c28f6    # 0.86f

    const/4 v12, 0x3

    const/4 v11, 0x2

    const/4 v10, 0x1

    const/4 v9, 0x0

    .line 381
    iget v0, p0, Lcom/keymouse/tool/RingPicker;->rIn:F

    iget v1, p0, Lcom/keymouse/tool/RingPicker;->rOut:F

    div-float v7, v0, v1

    .line 382
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->fill:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 383
    iget-object v8, p0, Lcom/keymouse/tool/RingPicker;->fill:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/RadialGradient;

    iget v1, p0, Lcom/keymouse/tool/RingPicker;->cx:F

    iget v2, p0, Lcom/keymouse/tool/RingPicker;->cy:F

    iget v3, p0, Lcom/keymouse/tool/RingPicker;->rOut:F

    new-array v4, v12, [I

    const/16 v5, 0x64

    .line 384
    invoke-static {v5}, Lcom/keymouse/tool/RingPicker;->argb(I)I

    move-result v5

    aput v5, v4, v9

    const/16 v5, 0x80

    invoke-static {v5}, Lcom/keymouse/tool/RingPicker;->argb(I)I

    move-result v5

    aput v5, v4, v10

    const/16 v5, 0x9a

    invoke-static {v5}, Lcom/keymouse/tool/RingPicker;->argb(I)I

    move-result v5

    aput v5, v4, v11

    new-array v5, v12, [F

    aput v7, v5, v9

    aput v13, v5, v10

    const/high16 v6, 0x3f800000    # 1.0f

    aput v6, v5, v11

    sget-object v6, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v0 .. v6}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 383
    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 386
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->fillHot:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 387
    iget-object v8, p0, Lcom/keymouse/tool/RingPicker;->fillHot:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/RadialGradient;

    iget v1, p0, Lcom/keymouse/tool/RingPicker;->cx:F

    iget v2, p0, Lcom/keymouse/tool/RingPicker;->cy:F

    iget v3, p0, Lcom/keymouse/tool/RingPicker;->rOut:F

    new-array v4, v12, [I

    const/16 v5, 0x90

    .line 388
    invoke-static {v5}, Lcom/keymouse/tool/RingPicker;->argb(I)I

    move-result v5

    aput v5, v4, v9

    const/16 v5, 0xb0

    invoke-static {v5}, Lcom/keymouse/tool/RingPicker;->argb(I)I

    move-result v5

    aput v5, v4, v10

    const/16 v5, 0xc8

    invoke-static {v5}, Lcom/keymouse/tool/RingPicker;->argb(I)I

    move-result v5

    aput v5, v4, v11

    new-array v5, v12, [F

    aput v7, v5, v9

    aput v13, v5, v10

    const/high16 v6, 0x3f800000    # 1.0f

    aput v6, v5, v11

    sget-object v6, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v0 .. v6}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 387
    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 390
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->rim:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 391
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->rim:Landroid/graphics/Paint;

    iget v1, p0, Lcom/keymouse/tool/RingPicker;->rOut:F

    const v2, 0x3ce56042    # 0.028f

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 392
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->rim:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/SweepGradient;

    iget v2, p0, Lcom/keymouse/tool/RingPicker;->cx:F

    iget v3, p0, Lcom/keymouse/tool/RingPicker;->cy:F

    sget-object v4, Lcom/keymouse/tool/RingPicker;->RAINBOW:[I

    const/4 v5, 0x0

    invoke-direct {v1, v2, v3, v4, v5}, Landroid/graphics/SweepGradient;-><init>(FF[I[F)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 393
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->gloss:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 394
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->gloss:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 395
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->gloss:Landroid/graphics/Paint;

    iget v1, p0, Lcom/keymouse/tool/RingPicker;->rOut:F

    const v2, 0x3c656042    # 0.014f

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 396
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->gloss:Landroid/graphics/Paint;

    const v1, -0x4f000001

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 397
    return-void
.end method

.method private initVib()V
    .registers 9

    .prologue
    const/4 v7, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 650
    sget-object v0, Lcom/keymouse/tool/RingPicker;->sVib:Ljava/lang/Object;

    if-eqz v0, :cond_8

    .line 676
    :goto_7
    return-void

    .line 652
    :cond_8
    :try_start_8
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->app:Landroid/content/Context;

    const-string v3, "vibrator"

    invoke-virtual {v0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    sput-object v0, Lcom/keymouse/tool/RingPicker;->sVib:Ljava/lang/Object;

    .line 654
    new-instance v0, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v0}, Landroid/media/AudioAttributes$Builder;-><init>()V

    const/4 v3, 0x4

    invoke-virtual {v0, v3}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v0

    const/4 v3, 0x4

    .line 655
    invoke-virtual {v0, v3}, Landroid/media/AudioAttributes$Builder;->setContentType(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v0

    sput-object v0, Lcom/keymouse/tool/RingPicker;->sAttrs:Landroid/media/AudioAttributes;
    :try_end_27
    .catch Ljava/lang/Throwable; {:try_start_8 .. :try_end_27} :catch_9c

    .line 657
    :try_start_27
    const-string v0, "android.os.VibrationEffect"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 658
    const-string v3, "createOneShot"

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Class;

    const/4 v5, 0x0

    sget-object v6, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v6, v4, v5

    const/4 v5, 0x1

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v4, v5

    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    sput-object v3, Lcom/keymouse/tool/RingPicker;->sOneShot:Ljava/lang/reflect/Method;

    .line 659
    const-class v3, Landroid/os/Vibrator;

    const-string v4, "vibrate"

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Class;

    const/4 v6, 0x0

    aput-object v0, v5, v6

    const/4 v0, 0x1

    const-class v6, Landroid/media/AudioAttributes;

    aput-object v6, v5, v0

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lcom/keymouse/tool/RingPicker;->sVibEff:Ljava/lang/reflect/Method;
    :try_end_57
    .catch Ljava/lang/Throwable; {:try_start_27 .. :try_end_57} :catch_b7

    .line 667
    :goto_57
    :try_start_57
    sget-object v0, Lcom/keymouse/tool/RingPicker;->sVib:Ljava/lang/Object;

    if-eqz v0, :cond_d5

    sget-object v0, Lcom/keymouse/tool/RingPicker;->sVib:Ljava/lang/Object;

    check-cast v0, Landroid/os/Vibrator;

    invoke-virtual {v0}, Landroid/os/Vibrator;->hasVibrator()Z
    :try_end_62
    .catch Ljava/lang/Throwable; {:try_start_57 .. :try_end_62} :catch_d7

    move-result v0

    if-eqz v0, :cond_d5

    move v0, v1

    :goto_66
    move v3, v0

    .line 671
    :goto_67
    :try_start_67
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u9707\u52a8\u5668: "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-object v0, Lcom/keymouse/tool/RingPicker;->sVib:Ljava/lang/Object;

    if-eqz v0, :cond_da

    move v0, v1

    :goto_77
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " hasVibrator="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " \u5f3a\u5ea6\u63a7\u5236="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v3, Lcom/keymouse/tool/RingPicker;->sOneShot:Ljava/lang/reflect/Method;

    if-eqz v3, :cond_dc

    :goto_8f
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/keymouse/tool/RingPicker;->rlog(Ljava/lang/String;)V
    :try_end_9a
    .catch Ljava/lang/Throwable; {:try_start_67 .. :try_end_9a} :catch_9c

    goto/16 :goto_7

    .line 672
    :catch_9c
    move-exception v0

    .line 673
    sput-object v7, Lcom/keymouse/tool/RingPicker;->sVib:Ljava/lang/Object;

    .line 674
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u521d\u59cb\u5316\u9707\u52a8\u5668\u5931\u8d25: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/keymouse/tool/RingPicker;->rlog(Ljava/lang/String;)V

    goto/16 :goto_7

    .line 660
    :catch_b7
    move-exception v0

    .line 661
    const/4 v3, 0x0

    :try_start_b9
    sput-object v3, Lcom/keymouse/tool/RingPicker;->sOneShot:Ljava/lang/reflect/Method;

    .line 662
    const/4 v3, 0x0

    sput-object v3, Lcom/keymouse/tool/RingPicker;->sVibEff:Ljava/lang/reflect/Method;

    .line 663
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "VibrationEffect \u4e0d\u53ef\u7528\uff0c\u7528\u65e7\u63a5\u53e3(\u65e0\u5f3a\u5ea6\u63a7\u5236): "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/keymouse/tool/RingPicker;->rlog(Ljava/lang/String;)V
    :try_end_d4
    .catch Ljava/lang/Throwable; {:try_start_b9 .. :try_end_d4} :catch_9c

    goto :goto_57

    :cond_d5
    move v0, v2

    .line 667
    goto :goto_66

    .line 668
    :catch_d7
    move-exception v0

    move v3, v2

    goto :goto_67

    :cond_da
    move v0, v2

    .line 671
    goto :goto_77

    :cond_dc
    move v1, v2

    goto :goto_8f
.end method

.method private static join([I)Ljava/lang/String;
    .registers 3

    .prologue
    .line 853
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x1

    aget v1, p0, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x2

    aget v1, p0, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x3

    aget v1, p0, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x4

    aget v1, p0, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static labelsFor(I)[Ljava/lang/String;
    .registers 8

    .prologue
    const/4 v6, 0x4

    const/4 v5, 0x3

    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 319
    packed-switch p0, :pswitch_data_68

    .line 323
    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "Port"

    aput-object v1, v0, v2

    const-string v1, "Land"

    aput-object v1, v0, v3

    const-string v1, "Port180"

    aput-object v1, v0, v4

    const-string v1, "Land180"

    aput-object v1, v0, v5

    const-string v1, "Auto"

    aput-object v1, v0, v6

    :goto_1f
    return-object v0

    .line 320
    :pswitch_20
    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "\u7ad6\u5c4f\u6b63"

    aput-object v1, v0, v2

    const-string v1, "\u6a2a\u5c4f\u6b63"

    aput-object v1, v0, v3

    const-string v1, "\u7ad6\u5c4f\u5012"

    aput-object v1, v0, v4

    const-string v1, "\u6a2a\u5c4f\u5012"

    aput-object v1, v0, v5

    const-string v1, "\u81ea\u52a8"

    aput-object v1, v0, v6

    goto :goto_1f

    .line 321
    :pswitch_38
    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "\u7e26\u30fb\u6b63\u4f4d\u7f6e"

    aput-object v1, v0, v2

    const-string v1, "\u6a2a\u30fb\u6b63\u4f4d\u7f6e"

    aput-object v1, v0, v3

    const-string v1, "\u7e26\u30fb\u9006\u3055"

    aput-object v1, v0, v4

    const-string v1, "\u6a2a\u30fb\u9006\u3055"

    aput-object v1, v0, v5

    const-string v1, "\u81ea\u52d5"

    aput-object v1, v0, v6

    goto :goto_1f

    .line 322
    :pswitch_50
    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "\u0412\u0435\u0440\u0442."

    aput-object v1, v0, v2

    const-string v1, "\u0413\u043e\u0440\u0438\u0437."

    aput-object v1, v0, v3

    const-string v1, "\u0412\u0435\u0440\u0442.180"

    aput-object v1, v0, v4

    const-string v1, "\u0413\u043e\u0440\u0438\u0437.180"

    aput-object v1, v0, v5

    const-string v1, "\u0410\u0432\u0442\u043e"

    aput-object v1, v0, v6

    goto :goto_1f

    .line 319
    :pswitch_data_68
    .packed-switch 0x1
        :pswitch_50
        :pswitch_38
        :pswitch_20
    .end packed-switch
.end method

.method static layout(I)[I
    .registers 8

    .prologue
    const/4 v6, 0x4

    const/4 v1, 0x0

    .line 100
    and-int/lit8 v0, p0, 0x1

    if-nez v0, :cond_15

    move v0, v1

    :goto_7
    move v3, v1

    move v2, v1

    .line 102
    :goto_9
    if-ge v3, v6, :cond_17

    sget-object v4, Lcom/keymouse/tool/RingPicker;->ORDER:[I

    aget v4, v4, v3

    if-ne v4, v0, :cond_12

    move v2, v3

    :cond_12
    add-int/lit8 v3, v3, 0x1

    goto :goto_9

    .line 100
    :cond_15
    const/4 v0, 0x1

    goto :goto_7

    .line 103
    :cond_17
    const/4 v0, 0x5

    new-array v0, v0, [I

    .line 104
    const/4 v3, -0x1

    aput v3, v0, v1

    .line 105
    :goto_1d
    if-ge v1, v6, :cond_2e

    add-int/lit8 v3, v1, 0x1

    sget-object v4, Lcom/keymouse/tool/RingPicker;->ORDER:[I

    add-int v5, v2, v1

    rem-int/lit8 v5, v5, 0x4

    aget v4, v4, v5

    aput v4, v0, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_1d

    .line 106
    :cond_2e
    return-object v0
.end method

.method static parseCmd(Ljava/lang/String;)[J
    .registers 13

    .prologue
    const-wide/16 v2, 0x0

    const/4 v11, 0x6

    const/4 v0, 0x0

    const/4 v10, 0x5

    const/4 v7, 0x4

    .line 145
    if-nez p0, :cond_9

    .line 155
    :cond_8
    :goto_8
    return-object v0

    .line 146
    :cond_9
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    const-string v4, "\\s+"

    invoke-virtual {v1, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    .line 147
    array-length v1, v6

    if-lt v1, v7, :cond_8

    .line 149
    const/4 v1, 0x6

    :try_start_17
    new-array v1, v1, [J

    .line 150
    const/4 v4, 0x0

    :goto_1a
    if-ge v4, v7, :cond_27

    aget-object v5, v6, v4

    invoke-static {v5}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v8

    aput-wide v8, v1, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_1a

    .line 151
    :cond_27
    const/4 v7, 0x4

    array-length v4, v6

    if-lt v4, v10, :cond_43

    const/4 v4, 0x4

    aget-object v4, v6, v4

    invoke-static {v4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v4

    :goto_32
    aput-wide v4, v1, v7

    .line 152
    const/4 v4, 0x5

    array-length v5, v6

    if-lt v5, v11, :cond_3f

    const/4 v2, 0x5

    aget-object v2, v6, v2

    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2

    :cond_3f
    aput-wide v2, v1, v4
    :try_end_41
    .catch Ljava/lang/Throwable; {:try_start_17 .. :try_end_41} :catch_45

    move-object v0, v1

    .line 153
    goto :goto_8

    :cond_43
    move-wide v4, v2

    .line 151
    goto :goto_32

    .line 154
    :catch_45
    move-exception v1

    goto :goto_8
.end method

.method static pathPoint(IIFFFF[F)V
    .registers 16

    .prologue
    const/4 v8, 0x0

    const/high16 v7, 0x43b40000    # 360.0f

    const/4 v6, 0x1

    .line 125
    if-nez p0, :cond_38

    move v3, p3

    .line 126
    :goto_7
    if-nez p0, :cond_4a

    move v2, p4

    .line 127
    :goto_a
    if-nez p1, :cond_5c

    move v1, p3

    .line 128
    :goto_d
    if-nez p1, :cond_6e

    move v0, p4

    .line 129
    :goto_10
    if-eqz p0, :cond_a1

    if-eqz p1, :cond_a1

    if-eq p0, p1, :cond_a1

    sub-int v4, p0, p1

    add-int/lit8 v4, v4, 0x4

    rem-int/lit8 v4, v4, 0x4

    if-eq v4, v6, :cond_27

    sub-int v4, p0, p1

    add-int/lit8 v4, v4, 0x4

    rem-int/lit8 v4, v4, 0x4

    const/4 v5, 0x3

    if-ne v4, v5, :cond_a1

    .line 130
    :cond_27
    sget-object v0, Lcom/keymouse/tool/RingPicker;->AXIS:[F

    aget v1, v0, p0

    sget-object v0, Lcom/keymouse/tool/RingPicker;->AXIS:[F

    aget v0, v0, p1

    .line 131
    sub-float/2addr v0, v1

    .line 132
    :goto_30
    const/high16 v2, 0x43340000    # 180.0f

    cmpl-float v2, v0, v2

    if-lez v2, :cond_7f

    sub-float/2addr v0, v7

    goto :goto_30

    .line 125
    :cond_38
    sget-object v0, Lcom/keymouse/tool/RingPicker;->AXIS:[F

    aget v0, v0, p0

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v0

    double-to-float v0, v0

    mul-float/2addr v0, p5

    add-float/2addr v0, p3

    move v3, v0

    goto :goto_7

    .line 126
    :cond_4a
    sget-object v0, Lcom/keymouse/tool/RingPicker;->AXIS:[F

    aget v0, v0, p0

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    double-to-float v0, v0

    mul-float/2addr v0, p5

    add-float/2addr v0, p4

    move v2, v0

    goto :goto_a

    .line 127
    :cond_5c
    sget-object v0, Lcom/keymouse/tool/RingPicker;->AXIS:[F

    aget v0, v0, p1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v0

    double-to-float v0, v0

    mul-float/2addr v0, p5

    add-float/2addr v0, p3

    move v1, v0

    goto :goto_d

    .line 128
    :cond_6e
    sget-object v0, Lcom/keymouse/tool/RingPicker;->AXIS:[F

    aget v0, v0, p1

    float-to-double v4, v0

    invoke-static {v4, v5}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v0, v4

    mul-float/2addr v0, p5

    add-float/2addr v0, p4

    goto :goto_10

    .line 133
    :cond_7f
    :goto_7f
    const/high16 v2, -0x3ccc0000    # -180.0f

    cmpg-float v2, v0, v2

    if-gez v2, :cond_87

    add-float/2addr v0, v7

    goto :goto_7f

    .line 134
    :cond_87
    mul-float/2addr v0, p2

    add-float/2addr v0, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v0

    .line 135
    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    double-to-float v2, v2

    mul-float/2addr v2, p5

    add-float/2addr v2, p3

    aput v2, p6, v8

    .line 136
    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    double-to-float v0, v0

    mul-float/2addr v0, p5

    add-float/2addr v0, p4

    aput v0, p6, v6

    .line 141
    :goto_a0
    return-void

    .line 139
    :cond_a1
    sub-float/2addr v1, v3

    mul-float/2addr v1, p2

    add-float/2addr v1, v3

    aput v1, p6, v8

    .line 140
    sub-float/2addr v0, v2

    mul-float/2addr v0, p2

    add-float/2addr v0, v2

    aput v0, p6, v6

    goto :goto_a0
.end method

.method private pollCmd()V
    .registers 13

    .prologue
    const-wide/16 v10, 0x0

    const/4 v0, 0x0

    const/4 v8, 0x4

    const/4 v1, 0x1

    .line 621
    iget-wide v2, p0, Lcom/keymouse/tool/RingPicker;->gen:J

    cmp-long v2, v2, v10

    if-nez v2, :cond_c

    .line 641
    :cond_b
    :goto_b
    return-void

    .line 622
    :cond_c
    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lcom/keymouse/tool/RingPicker;->cmdPath:Ljava/lang/String;

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 623
    invoke-static {v2}, Lcom/keymouse/tool/RingPicker;->readFirstLine(Ljava/io/File;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/keymouse/tool/RingPicker;->parseCmd(Ljava/lang/String;)[J

    move-result-object v3

    .line 624
    if-eqz v3, :cond_b

    aget-wide v4, v3, v0

    iget-wide v6, p0, Lcom/keymouse/tool/RingPicker;->gen:J

    cmp-long v4, v4, v6

    if-nez v4, :cond_b

    .line 625
    const/4 v4, 0x2

    aget-wide v4, v3, v4

    const-wide/16 v6, 0x2

    cmp-long v4, v4, v6

    if-nez v4, :cond_39

    .line 626
    const-string v0, "\u5b88\u62a4\u8fdb\u7a0b\u901a\u77e5\u53d6\u6d88(\u6309\u4e86\u5176\u5b83\u952e/\u8fd4\u56de\u952e/\u9f20\u6807\u5173\u95ed/\u8d85\u65f6)\uff0c\u672c\u6b21\u9009\u62e9\u4f5c\u5e9f"

    invoke-direct {p0, v0}, Lcom/keymouse/tool/RingPicker;->rlog(Ljava/lang/String;)V

    .line 627
    const-string v0, "\u5b88\u62a4\u8fdb\u7a0b\u53d6\u6d88"

    invoke-direct {p0, v0}, Lcom/keymouse/tool/RingPicker;->close(Ljava/lang/String;)V

    goto :goto_b

    .line 631
    :cond_39
    const/4 v4, 0x5

    aget-wide v4, v3, v4

    const-wide/16 v6, 0x1

    cmp-long v4, v4, v6

    if-nez v4, :cond_53

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v2}, Ljava/io/File;->lastModified()J

    move-result-wide v6

    sub-long/2addr v4, v6

    const-wide/32 v6, 0xea60

    cmp-long v2, v4, v6

    if-gez v2, :cond_53

    move v0, v1

    .line 632
    :cond_53
    iget-boolean v2, p0, Lcom/keymouse/tool/RingPicker;->keyHeld:Z

    if-eq v0, v2, :cond_60

    .line 633
    iput-boolean v0, p0, Lcom/keymouse/tool/RingPicker;->keyHeld:Z

    .line 634
    if-eqz v0, :cond_a8

    const-string v0, "\u65b9\u5411\u952e\u6309\u4e0b\u4e2d(\u4e0d\u5012\u8ba1\u65f6)"

    :goto_5d
    invoke-direct {p0, v0}, Lcom/keymouse/tool/RingPicker;->rlog(Ljava/lang/String;)V

    .line 636
    :cond_60
    aget-wide v4, v3, v8

    iget-wide v6, p0, Lcom/keymouse/tool/RingPicker;->lastSeq:J

    cmp-long v0, v4, v6

    if-eqz v0, :cond_b

    aget-wide v4, v3, v1

    cmp-long v0, v4, v10

    if-ltz v0, :cond_b

    aget-wide v4, v3, v1

    const-wide/16 v6, 0x4

    cmp-long v0, v4, v6

    if-gtz v0, :cond_b

    .line 637
    aget-wide v4, v3, v8

    iput-wide v4, p0, Lcom/keymouse/tool/RingPicker;->lastSeq:J

    .line 638
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u6536\u5230\u65b9\u5411\u952e\u9009\u62e9#"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget-wide v4, v3, v8

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ": \u69fd\u4f4d"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget-wide v4, v3, v1

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/keymouse/tool/RingPicker;->rlog(Ljava/lang/String;)V

    .line 639
    aget-wide v0, v3, v1

    long-to-int v0, v0

    const-string v1, "\u65b9\u5411\u952e"

    invoke-direct {p0, v0, v1}, Lcom/keymouse/tool/RingPicker;->selectTo(ILjava/lang/String;)V

    goto/16 :goto_b

    .line 634
    :cond_a8
    const-string v0, "\u65b9\u5411\u952e\u5df2\u677e\u5f00"

    goto :goto_5d
.end method

.method private static readFirstLine(Ljava/io/File;)Ljava/lang/String;
    .registers 6

    .prologue
    const/4 v1, 0x0

    .line 826
    :try_start_1
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 827
    const/16 v2, 0x40

    new-array v2, v2, [B

    .line 828
    invoke-virtual {v0, v2}, Ljava/io/FileInputStream;->read([B)I

    move-result v3

    .line 829
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    .line 830
    if-gtz v3, :cond_15

    move-object v0, v1

    .line 835
    :cond_14
    :goto_14
    return-object v0

    .line 831
    :cond_15
    new-instance v0, Ljava/lang/String;

    const/4 v4, 0x0

    invoke-direct {v0, v2, v4, v3}, Ljava/lang/String;-><init>([BII)V

    .line 832
    const/16 v2, 0xa

    invoke-virtual {v0, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    .line 833
    if-ltz v2, :cond_14

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    :try_end_27
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_27} :catch_29

    move-result-object v0

    goto :goto_14

    .line 834
    :catch_29
    move-exception v0

    move-object v0, v1

    .line 835
    goto :goto_14
.end method

.method private rlog(Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 857
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->app:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/keymouse/tool/RingPicker;->rlogTo(Ljava/io/File;Ljava/lang/String;)V

    .line 858
    return-void
.end method

.method private static rlogTo(Ljava/io/File;Ljava/lang/String;)V
    .registers 6

    .prologue
    .line 862
    :try_start_0
    new-instance v0, Ljava/io/FileOutputStream;

    new-instance v1, Ljava/io/File;

    const-string v2, "keymouse.log"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    .line 863
    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v2, "HH:mm:ss"

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v1, v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    invoke-virtual {v1, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    .line 864
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "] [ring] "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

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

    .line 865
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_4e
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_4e} :catch_4f

    .line 869
    :goto_4e
    return-void

    .line 866
    :catch_4f
    move-exception v0

    goto :goto_4e
.end method

.method private selectTo(ILjava/lang/String;)V
    .registers 9

    .prologue
    const/4 v5, 0x0

    const/4 v1, -0x1

    const/high16 v4, 0x3fc00000    # 1.5f

    .line 710
    iput p1, p0, Lcom/keymouse/tool/RingPicker;->pending:I

    .line 711
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u9009\u62e9\u69fd\u4f4d"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " (\u6765\u6e90: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ")\uff0c\u8fd8\u6ca1\u4fdd\u5b58\uff0c\u677e\u624b\u6ee1 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v2, 0xbb8

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "ms \u624d\u7b97\u5b9a"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/keymouse/tool/RingPicker;->rlog(Ljava/lang/String;)V

    .line 712
    iget-boolean v0, p0, Lcom/keymouse/tool/RingPicker;->rolling:Z

    if-eqz v0, :cond_74

    move v0, v1

    .line 713
    :goto_3d
    iget-boolean v2, p0, Lcom/keymouse/tool/RingPicker;->rolling:Z

    if-nez v2, :cond_6d

    .line 714
    iget-object v2, p0, Lcom/keymouse/tool/RingPicker;->tmp:[F

    const/4 v3, 0x0

    aput v3, v2, v5

    .line 715
    iget v2, p0, Lcom/keymouse/tool/RingPicker;->hover:I

    iget-object v3, p0, Lcom/keymouse/tool/RingPicker;->tmp:[F

    invoke-direct {p0, v2, v3}, Lcom/keymouse/tool/RingPicker;->anchorPoint(I[F)V

    .line 716
    iget-object v2, p0, Lcom/keymouse/tool/RingPicker;->tmp:[F

    aget v2, v2, v5

    iget v3, p0, Lcom/keymouse/tool/RingPicker;->bx:F

    sub-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpl-float v2, v2, v4

    if-gtz v2, :cond_6c

    iget-object v2, p0, Lcom/keymouse/tool/RingPicker;->tmp:[F

    const/4 v3, 0x1

    aget v2, v2, v3

    iget v3, p0, Lcom/keymouse/tool/RingPicker;->by:F

    sub-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpl-float v2, v2, v4

    if-lez v2, :cond_6d

    :cond_6c
    move v0, v1

    .line 718
    :cond_6d
    iget-boolean v1, p0, Lcom/keymouse/tool/RingPicker;->rolling:Z

    if-nez v1, :cond_77

    if-ne v0, p1, :cond_77

    .line 721
    :goto_73
    return-void

    .line 712
    :cond_74
    iget v0, p0, Lcom/keymouse/tool/RingPicker;->hover:I

    goto :goto_3d

    .line 719
    :cond_77
    invoke-direct {p0, v0, p1, p2}, Lcom/keymouse/tool/RingPicker;->startRoll(IILjava/lang/String;)V

    .line 720
    iput p1, p0, Lcom/keymouse/tool/RingPicker;->rTo:I

    goto :goto_73
.end method

.method private shadow(Landroid/graphics/Paint;Z)V
    .registers 7

    .prologue
    .line 421
    if-eqz p2, :cond_15

    iget v0, p0, Lcom/keymouse/tool/RingPicker;->rOut:F

    const v1, 0x3d99999a    # 0.075f

    mul-float/2addr v0, v1

    const/4 v1, 0x0

    iget v2, p0, Lcom/keymouse/tool/RingPicker;->rOut:F

    const v3, 0x3c449ba6    # 0.012f

    mul-float/2addr v2, v3

    const/high16 v3, 0x55000000

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 423
    :goto_14
    return-void

    .line 422
    :cond_15
    invoke-virtual {p1}, Landroid/graphics/Paint;->clearShadowLayer()V

    goto :goto_14
.end method

.method public static show(Landroid/content/Context;Z)Z
    .registers 20

    .prologue
    .line 209
    const-wide/16 v6, 0x0

    .line 210
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_a6

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    .line 211
    :goto_c
    invoke-virtual {v2}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v8

    .line 213
    :try_start_10
    invoke-static {}, Lcom/keymouse/tool/RingPicker;->dismiss()V

    .line 214
    new-instance v0, Ljava/io/File;

    const-string v1, "keymouse_ring_cmd"

    invoke-direct {v0, v8, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/keymouse/tool/RingPicker;->readFirstLine(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/keymouse/tool/RingPicker;->parseCmd(Ljava/lang/String;)[J

    move-result-object v15

    .line 215
    const-wide/16 v12, -0x1

    const-wide/16 v10, -0x1

    const-wide/16 v0, 0x0

    .line 216
    if-eqz v15, :cond_195

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    const/4 v3, 0x0

    aget-wide v16, v15, v3

    sub-long v4, v4, v16

    invoke-static {v4, v5}, Ljava/lang/Math;->abs(J)J

    move-result-wide v4

    const-wide/16 v16, 0x4e20

    cmp-long v3, v4, v16

    if-gez v3, :cond_195

    .line 217
    const/4 v0, 0x0

    aget-wide v6, v15, v0

    .line 218
    const/4 v0, 0x1

    aget-wide v10, v15, v0

    .line 219
    const/4 v0, 0x2

    aget-wide v0, v15, v0

    .line 220
    const/4 v3, 0x3

    aget-wide v12, v15, v3

    move-wide v4, v0

    .line 222
    :goto_4a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "show: \u5b88\u62a4\u8fdb\u7a0b\u53c2\u4e0e="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-wide/16 v16, 0x0

    cmp-long v0, v6, v16

    if-eqz v0, :cond_aa

    const/4 v0, 0x1

    :goto_5c
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " gen="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u547d\u4ee4\u6587\u4ef6 pos="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " fin="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " rot="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Lcom/keymouse/tool/RingPicker;->rlogTo(Ljava/io/File;Ljava/lang/String;)V

    .line 223
    const-wide/16 v0, 0x0

    cmp-long v0, v6, v0

    if-eqz v0, :cond_ac

    const-wide/16 v0, 0x2

    cmp-long v0, v4, v0

    if-nez v0, :cond_ac

    .line 224
    const-string v0, "show: \u5b88\u62a4\u8fdb\u7a0b\u5df2\u53d6\u6d88\u672c\u6b21\u5706\u73af\uff0c\u4e0d\u5f39\u51fa"

    invoke-static {v8, v0}, Lcom/keymouse/tool/RingPicker;->rlogTo(Ljava/io/File;Ljava/lang/String;)V

    .line 225
    const/4 v0, 0x0

    invoke-static {v8, v6, v7, v0}, Lcom/keymouse/tool/RingPicker;->writeState(Ljava/io/File;JI)V

    .line 226
    const/4 v0, 0x1

    .line 251
    :goto_a5
    return v0

    :cond_a6
    move-object/from16 v2, p0

    .line 210
    goto/16 :goto_c

    .line 222
    :cond_aa
    const/4 v0, 0x0

    goto :goto_5c

    .line 228
    :cond_ac
    const-string v0, "window"

    invoke-virtual {v2, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    .line 229
    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    .line 230
    new-instance v11, Landroid/graphics/Point;

    invoke-direct {v11}, Landroid/graphics/Point;-><init>()V

    .line 231
    invoke-virtual {v1, v11}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    .line 232
    iget v3, v11, Landroid/graphics/Point;->x:I

    if-lez v3, :cond_c8

    iget v3, v11, Landroid/graphics/Point;->y:I

    if-gtz v3, :cond_107

    :cond_c8
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5c4f\u5e55\u5c3a\u5bf8\u65e0\u6548 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_e1
    .catch Ljava/lang/Throwable; {:try_start_10 .. :try_end_e1} :catch_e1

    .line 247
    :catch_e1
    move-exception v0

    .line 248
    const/4 v1, 0x0

    sput-object v1, Lcom/keymouse/tool/RingPicker;->sRing:Lcom/keymouse/tool/RingPicker;

    .line 249
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "show \u5931\u8d25\uff0c\u9000\u56de\u65e7\u63d0\u793a: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Lcom/keymouse/tool/RingPicker;->rlogTo(Ljava/io/File;Ljava/lang/String;)V

    .line 250
    const-wide/16 v0, 0x0

    cmp-long v0, v6, v0

    if-eqz v0, :cond_105

    const/4 v0, 0x0

    invoke-static {v8, v6, v7, v0}, Lcom/keymouse/tool/RingPicker;->writeState(Ljava/io/File;JI)V

    .line 251
    :cond_105
    const/4 v0, 0x0

    goto :goto_a5

    .line 233
    :cond_107
    :try_start_107
    invoke-virtual {v1}, Landroid/view/Display;->getRotation()I

    move-result v1

    .line 234
    const-wide/16 v4, 0x0

    cmp-long v3, v12, v4

    if-ltz v3, :cond_193

    const-wide/16 v4, 0x3

    cmp-long v3, v12, v4

    if-gtz v3, :cond_193

    long-to-int v5, v12

    .line 235
    :goto_118
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "show: \u5c4f\u5e55 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, v11, Landroid/graphics/Point;->x:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "x"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, v11, Landroid/graphics/Point;->y:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " Display.getRotation="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " \u91c7\u7528\u65b9\u5411="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " \u5e03\u5c40(\u4e0a\u53f3\u4e0b\u5de6)="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v5}, Lcom/keymouse/tool/RingPicker;->layout(I)[I

    move-result-object v3

    invoke-static {v3}, Lcom/keymouse/tool/RingPicker;->join([I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v8, v1}, Lcom/keymouse/tool/RingPicker;->rlogTo(Ljava/io/File;Ljava/lang/String;)V

    .line 236
    new-instance v1, Lcom/keymouse/tool/RingPicker;

    iget v3, v11, Landroid/graphics/Point;->x:I

    iget v4, v11, Landroid/graphics/Point;->y:I

    invoke-direct/range {v1 .. v8}, Lcom/keymouse/tool/RingPicker;-><init>(Landroid/content/Context;IIIJLjava/io/File;)V

    .line 238
    new-instance v9, Landroid/view/WindowManager$LayoutParams;

    iget v10, v11, Landroid/graphics/Point;->x:I

    iget v11, v11, Landroid/graphics/Point;->y:I

    const/16 v12, 0x7f6

    const/16 v13, 0x328

    const/4 v14, -0x3

    invoke-direct/range {v9 .. v14}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 239
    const/16 v2, 0x33

    iput v2, v9, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 240
    const-string v2, "keymouse-ring"

    invoke-virtual {v9, v2}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    .line 241
    invoke-interface {v0, v1, v9}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 242
    sput-object v0, Lcom/keymouse/tool/RingPicker;->sWm:Landroid/view/WindowManager;

    .line 243
    sput-object v1, Lcom/keymouse/tool/RingPicker;->sRing:Lcom/keymouse/tool/RingPicker;

    .line 244
    const/4 v0, 0x1

    invoke-static {v8, v6, v7, v0}, Lcom/keymouse/tool/RingPicker;->writeState(Ljava/io/File;JI)V

    .line 245
    invoke-direct {v1, v15}, Lcom/keymouse/tool/RingPicker;->start([J)V
    :try_end_190
    .catch Ljava/lang/Throwable; {:try_start_107 .. :try_end_190} :catch_e1

    .line 246
    const/4 v0, 0x1

    goto/16 :goto_a5

    :cond_193
    move v5, v1

    .line 234
    goto :goto_118

    :cond_195
    move-wide v4, v0

    goto/16 :goto_4a
.end method

.method private slotAt(FF)I
    .registers 9

    .prologue
    .line 374
    iget v2, p0, Lcom/keymouse/tool/RingPicker;->cx:F

    iget v3, p0, Lcom/keymouse/tool/RingPicker;->cy:F

    iget v4, p0, Lcom/keymouse/tool/RingPicker;->rOut:F

    iget v5, p0, Lcom/keymouse/tool/RingPicker;->rHit:F

    move v0, p1

    move v1, p2

    invoke-static/range {v0 .. v5}, Lcom/keymouse/tool/RingPicker;->slotAtPoint(FFFFFF)I

    move-result v0

    return v0
.end method

.method static slotAtPoint(FFFFFF)I
    .registers 12

    .prologue
    .line 111
    sub-float v0, p0, p2

    sub-float v1, p1, p3

    .line 112
    mul-float v2, v0, v0

    mul-float v3, v1, v1

    add-float/2addr v2, v3

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    .line 113
    const v4, 0x3f8a3d71    # 1.08f

    mul-float/2addr v4, p4

    float-to-double v4, v4

    cmpl-double v4, v2, v4

    if-lez v4, :cond_19

    const/4 v0, -0x1

    .line 120
    :goto_18
    return v0

    .line 114
    :cond_19
    float-to-double v4, p5

    cmpg-double v2, v2, v4

    if-gtz v2, :cond_20

    const/4 v0, 0x0

    goto :goto_18

    .line 115
    :cond_20
    float-to-double v2, v1

    float-to-double v0, v0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v0

    .line 116
    const-wide/16 v2, 0x0

    cmpg-double v2, v0, v2

    if-gez v2, :cond_36

    const-wide v2, 0x4076800000000000L    # 360.0

    add-double/2addr v0, v2

    .line 117
    :cond_36
    const-wide v2, 0x4073b00000000000L    # 315.0

    cmpl-double v2, v0, v2

    if-gez v2, :cond_48

    const-wide v2, 0x4046800000000000L    # 45.0

    cmpg-double v2, v0, v2

    if-gez v2, :cond_4a

    :cond_48
    const/4 v0, 0x2

    goto :goto_18

    .line 118
    :cond_4a
    const-wide v2, 0x4060e00000000000L    # 135.0

    cmpg-double v2, v0, v2

    if-gez v2, :cond_55

    const/4 v0, 0x3

    goto :goto_18

    .line 119
    :cond_55
    const-wide v2, 0x406c200000000000L    # 225.0

    cmpg-double v0, v0, v2

    if-gez v0, :cond_60

    const/4 v0, 0x4

    goto :goto_18

    .line 120
    :cond_60
    const/4 v0, 0x1

    goto :goto_18
.end method

.method private start([J)V
    .registers 12

    .prologue
    const-wide/16 v8, 0x0

    const/4 v6, 0x4

    const/4 v1, 0x1

    .line 340
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/keymouse/tool/RingPicker;->lastHb:J

    .line 341
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5706\u73af\u5df2\u663e\u793a: \u7403\u5728\u69fd\u4f4d"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/keymouse/tool/RingPicker;->hover:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "(\u4fdd\u5b58\u7684\u65b9\u5411\u503c="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/keymouse/tool/RingPicker;->values:[I

    iget v3, p0, Lcom/keymouse/tool/RingPicker;->sel:I

    aget v2, v2, v3

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ") \u5706\u73af\u534a\u5f84="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/keymouse/tool/RingPicker;->rOut:F

    float-to-int v2, v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "px\uff0c\u677e\u624b\u540e "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v2, 0xbb8

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "ms \u6de1\u51fa(\u53cd\u6094\u65f6\u95f4)"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/keymouse/tool/RingPicker;->rlog(Ljava/lang/String;)V

    .line 342
    sget-object v0, Lcom/keymouse/tool/RingPicker;->H:Landroid/os/Handler;

    iget-object v2, p0, Lcom/keymouse/tool/RingPicker;->loop:Ljava/lang/Runnable;

    const-wide/16 v4, 0x1e

    invoke-virtual {v0, v2, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 343
    if-eqz p1, :cond_a6

    aget-wide v2, p1, v6

    cmp-long v0, v2, v8

    if-lez v0, :cond_a6

    aget-wide v2, p1, v1

    cmp-long v0, v2, v8

    if-ltz v0, :cond_a6

    aget-wide v2, p1, v1

    const-wide/16 v4, 0x4

    cmp-long v0, v2, v4

    if-gtz v0, :cond_a6

    .line 344
    aget-wide v2, p1, v6

    iput-wide v2, p0, Lcom/keymouse/tool/RingPicker;->lastSeq:J

    .line 345
    const/4 v0, 0x5

    aget-wide v2, p1, v0

    const-wide/16 v4, 0x1

    cmp-long v0, v2, v4

    if-nez v0, :cond_a7

    move v0, v1

    :goto_7e
    iput-boolean v0, p0, Lcom/keymouse/tool/RingPicker;->keyHeld:Z

    .line 346
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u663e\u793a\u524d\u5b88\u62a4\u8fdb\u7a0b\u5df2\u6536\u5230\u65b9\u5411\u952e pos="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget-wide v2, p1, v1

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\uff0c\u7acb\u5373\u9009\u62e9"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/keymouse/tool/RingPicker;->rlog(Ljava/lang/String;)V

    .line 347
    aget-wide v0, p1, v1

    long-to-int v0, v0

    const-string v1, "\u65b9\u5411\u952e(\u663e\u793a\u524d)"

    invoke-direct {p0, v0, v1}, Lcom/keymouse/tool/RingPicker;->selectTo(ILjava/lang/String;)V

    .line 349
    :cond_a6
    return-void

    .line 345
    :cond_a7
    const/4 v0, 0x0

    goto :goto_7e
.end method

.method private startRoll(IILjava/lang/String;)V
    .registers 11

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 525
    iput p1, p0, Lcom/keymouse/tool/RingPicker;->rFrom:I

    .line 526
    iput p2, p0, Lcom/keymouse/tool/RingPicker;->rTo:I

    .line 527
    iget v0, p0, Lcom/keymouse/tool/RingPicker;->bx:F

    iput v0, p0, Lcom/keymouse/tool/RingPicker;->rsx:F

    .line 528
    iget v0, p0, Lcom/keymouse/tool/RingPicker;->by:F

    iput v0, p0, Lcom/keymouse/tool/RingPicker;->rsy:F

    .line 529
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    iput-wide v4, p0, Lcom/keymouse/tool/RingPicker;->rT0:J

    .line 530
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->tmp:[F

    const/4 v3, 0x0

    aput v3, v0, v2

    .line 531
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->tmp:[F

    invoke-direct {p0, p2, v0}, Lcom/keymouse/tool/RingPicker;->anchorPoint(I[F)V

    .line 533
    if-ltz p1, :cond_ca

    .line 535
    if-eqz p1, :cond_b1

    if-eqz p2, :cond_b1

    if-eq p1, p2, :cond_b1

    sub-int v0, p1, p2

    add-int/lit8 v0, v0, 0x4

    rem-int/lit8 v0, v0, 0x4

    if-eq v0, v1, :cond_37

    sub-int v0, p1, p2

    add-int/lit8 v0, v0, 0x4

    rem-int/lit8 v0, v0, 0x4

    const/4 v3, 0x3

    if-ne v0, v3, :cond_b1

    :cond_37
    move v0, v1

    .line 536
    :goto_38
    if-eqz v0, :cond_b3

    const v0, 0x3fc90fdb

    iget v2, p0, Lcom/keymouse/tool/RingPicker;->ra:F

    mul-float/2addr v0, v2

    .line 540
    :goto_40
    const/16 v2, 0x96

    const/16 v3, 0x258

    const/high16 v4, 0x43160000    # 150.0f

    const/high16 v5, 0x43a50000    # 330.0f

    mul-float/2addr v5, v0

    iget v6, p0, Lcom/keymouse/tool/RingPicker;->rOut:F

    div-float/2addr v5, v6

    add-float/2addr v4, v5

    float-to-int v4, v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    iput v2, p0, Lcom/keymouse/tool/RingPicker;->rDur:I

    .line 541
    const/high16 v2, 0x3f800000    # 1.0f

    cmpg-float v0, v0, v2

    if-gez v0, :cond_60

    iput v1, p0, Lcom/keymouse/tool/RingPicker;->rDur:I

    .line 542
    :cond_60
    iput-boolean v1, p0, Lcom/keymouse/tool/RingPicker;->rolling:Z

    .line 543
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u7403\u5f00\u59cb\u6eda\u52a8: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-gez p1, :cond_e1

    const-string v0, "\u5f53\u524d\u4f4d\u7f6e"

    :goto_71
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " -> \u69fd\u4f4d"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ") \u7ea6"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/keymouse/tool/RingPicker;->rDur:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "ms"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/keymouse/tool/RingPicker;->rlog(Ljava/lang/String;)V

    .line 544
    sget-object v0, Lcom/keymouse/tool/RingPicker;->H:Landroid/os/Handler;

    iget-object v1, p0, Lcom/keymouse/tool/RingPicker;->loop:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 545
    sget-object v0, Lcom/keymouse/tool/RingPicker;->H:Landroid/os/Handler;

    iget-object v1, p0, Lcom/keymouse/tool/RingPicker;->loop:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 546
    return-void

    :cond_b1
    move v0, v2

    .line 535
    goto :goto_38

    .line 536
    :cond_b3
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->tmp:[F

    aget v0, v0, v2

    iget v2, p0, Lcom/keymouse/tool/RingPicker;->rsx:F

    sub-float/2addr v0, v2

    float-to-double v2, v0

    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->tmp:[F

    aget v0, v0, v1

    iget v4, p0, Lcom/keymouse/tool/RingPicker;->rsy:F

    sub-float/2addr v0, v4

    float-to-double v4, v0

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v2

    double-to-float v0, v2

    goto/16 :goto_40

    .line 538
    :cond_ca
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->tmp:[F

    aget v0, v0, v2

    iget v2, p0, Lcom/keymouse/tool/RingPicker;->rsx:F

    sub-float/2addr v0, v2

    float-to-double v2, v0

    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->tmp:[F

    aget v0, v0, v1

    iget v4, p0, Lcom/keymouse/tool/RingPicker;->rsy:F

    sub-float/2addr v0, v4

    float-to-double v4, v0

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v2

    double-to-float v0, v2

    goto/16 :goto_40

    .line 543
    :cond_e1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u69fd\u4f4d"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_71
.end method

.method private step()V
    .registers 13

    .prologue
    .line 549
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v8

    .line 550
    iget-boolean v0, p0, Lcom/keymouse/tool/RingPicker;->rolling:Z

    if-eqz v0, :cond_db

    .line 551
    const/high16 v0, 0x3f800000    # 1.0f

    iget-wide v2, p0, Lcom/keymouse/tool/RingPicker;->rT0:J

    sub-long v2, v8, v2

    long-to-float v1, v2

    iget v2, p0, Lcom/keymouse/tool/RingPicker;->rDur:I

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v7

    .line 552
    mul-float v0, v7, v7

    const/high16 v1, 0x40400000    # 3.0f

    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v2, v7

    sub-float/2addr v1, v2

    mul-float v2, v0, v1

    .line 553
    iget v10, p0, Lcom/keymouse/tool/RingPicker;->bx:F

    iget v11, p0, Lcom/keymouse/tool/RingPicker;->by:F

    .line 554
    iget v0, p0, Lcom/keymouse/tool/RingPicker;->rFrom:I

    if-ltz v0, :cond_ef

    .line 555
    iget v0, p0, Lcom/keymouse/tool/RingPicker;->rFrom:I

    iget v1, p0, Lcom/keymouse/tool/RingPicker;->rTo:I

    iget v3, p0, Lcom/keymouse/tool/RingPicker;->cx:F

    iget v4, p0, Lcom/keymouse/tool/RingPicker;->cy:F

    iget v5, p0, Lcom/keymouse/tool/RingPicker;->ra:F

    iget-object v6, p0, Lcom/keymouse/tool/RingPicker;->tmp:[F

    invoke-static/range {v0 .. v6}, Lcom/keymouse/tool/RingPicker;->pathPoint(IIFFFF[F)V

    .line 563
    :goto_38
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->tmp:[F

    const/4 v1, 0x0

    aget v0, v0, v1

    iput v0, p0, Lcom/keymouse/tool/RingPicker;->bx:F

    .line 564
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->tmp:[F

    const/4 v1, 0x1

    aget v0, v0, v1

    iput v0, p0, Lcom/keymouse/tool/RingPicker;->by:F

    .line 565
    iget v0, p0, Lcom/keymouse/tool/RingPicker;->bx:F

    sub-float/2addr v0, v10

    iget v1, p0, Lcom/keymouse/tool/RingPicker;->by:F

    sub-float/2addr v1, v11

    .line 566
    iget v2, p0, Lcom/keymouse/tool/RingPicker;->rollAngle:F

    float-to-double v4, v0

    float-to-double v10, v1

    invoke-static {v4, v5, v10, v11}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v4

    iget v3, p0, Lcom/keymouse/tool/RingPicker;->rBall:F

    float-to-double v10, v3

    div-double/2addr v4, v10

    invoke-static {v4, v5}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v4

    double-to-float v3, v4

    add-float/2addr v0, v1

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_120

    const/high16 v0, 0x3f800000    # 1.0f

    :goto_65
    mul-float/2addr v0, v3

    add-float/2addr v0, v2

    iput v0, p0, Lcom/keymouse/tool/RingPicker;->rollAngle:F

    .line 567
    iget v0, p0, Lcom/keymouse/tool/RingPicker;->bx:F

    iget v1, p0, Lcom/keymouse/tool/RingPicker;->by:F

    invoke-direct {p0, v0, v1}, Lcom/keymouse/tool/RingPicker;->slotAt(FF)I

    move-result v0

    .line 568
    if-ltz v0, :cond_8f

    iget v1, p0, Lcom/keymouse/tool/RingPicker;->hover:I

    if-eq v0, v1, :cond_8f

    .line 569
    iput v0, p0, Lcom/keymouse/tool/RingPicker;->hover:I

    .line 570
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u7403\u6eda\u5165\u69fd\u4f4d"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/keymouse/tool/RingPicker;->tick(Ljava/lang/String;)V

    .line 572
    :cond_8f
    invoke-virtual {p0}, Lcom/keymouse/tool/RingPicker;->invalidate()V

    .line 573
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v0, v7, v0

    if-ltz v0, :cond_db

    .line 574
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/keymouse/tool/RingPicker;->rolling:Z

    .line 575
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->tmp:[F

    const/4 v1, 0x0

    const/4 v2, 0x0

    aput v2, v0, v1

    .line 576
    iget v0, p0, Lcom/keymouse/tool/RingPicker;->rTo:I

    iget-object v1, p0, Lcom/keymouse/tool/RingPicker;->tmp:[F

    invoke-direct {p0, v0, v1}, Lcom/keymouse/tool/RingPicker;->anchorPoint(I[F)V

    .line 577
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->tmp:[F

    const/4 v1, 0x0

    aget v0, v0, v1

    iput v0, p0, Lcom/keymouse/tool/RingPicker;->bx:F

    .line 578
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->tmp:[F

    const/4 v1, 0x1

    aget v0, v0, v1

    iput v0, p0, Lcom/keymouse/tool/RingPicker;->by:F

    .line 579
    iget v0, p0, Lcom/keymouse/tool/RingPicker;->hover:I

    iget v1, p0, Lcom/keymouse/tool/RingPicker;->rTo:I

    if-eq v0, v1, :cond_c0

    iget v0, p0, Lcom/keymouse/tool/RingPicker;->rTo:I

    iput v0, p0, Lcom/keymouse/tool/RingPicker;->hover:I

    .line 580
    :cond_c0
    invoke-virtual {p0}, Lcom/keymouse/tool/RingPicker;->invalidate()V

    .line 581
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u7403\u6eda\u5230\u4f4d: \u69fd\u4f4d"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/keymouse/tool/RingPicker;->rTo:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/keymouse/tool/RingPicker;->rlog(Ljava/lang/String;)V

    .line 584
    :cond_db
    iget-wide v0, p0, Lcom/keymouse/tool/RingPicker;->lastPoll:J

    sub-long v0, v8, v0

    const-wide/16 v2, 0x1e

    cmp-long v0, v0, v2

    if-ltz v0, :cond_124

    .line 585
    iput-wide v8, p0, Lcom/keymouse/tool/RingPicker;->lastPoll:J

    .line 586
    invoke-direct {p0}, Lcom/keymouse/tool/RingPicker;->pollCmd()V

    .line 587
    iget-boolean v0, p0, Lcom/keymouse/tool/RingPicker;->closed:Z

    if-eqz v0, :cond_124

    .line 618
    :cond_ee
    :goto_ee
    return-void

    .line 557
    :cond_ef
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->tmp:[F

    const/4 v1, 0x0

    const/4 v3, 0x0

    aput v3, v0, v1

    .line 558
    iget v0, p0, Lcom/keymouse/tool/RingPicker;->rTo:I

    iget-object v1, p0, Lcom/keymouse/tool/RingPicker;->tmp:[F

    invoke-direct {p0, v0, v1}, Lcom/keymouse/tool/RingPicker;->anchorPoint(I[F)V

    .line 559
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->tmp:[F

    const/4 v1, 0x0

    aget v0, v0, v1

    iget-object v1, p0, Lcom/keymouse/tool/RingPicker;->tmp:[F

    const/4 v3, 0x1

    aget v1, v1, v3

    .line 560
    iget-object v3, p0, Lcom/keymouse/tool/RingPicker;->tmp:[F

    const/4 v4, 0x0

    iget v5, p0, Lcom/keymouse/tool/RingPicker;->rsx:F

    iget v6, p0, Lcom/keymouse/tool/RingPicker;->rsx:F

    sub-float/2addr v0, v6

    mul-float/2addr v0, v2

    add-float/2addr v0, v5

    aput v0, v3, v4

    .line 561
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->tmp:[F

    const/4 v3, 0x1

    iget v4, p0, Lcom/keymouse/tool/RingPicker;->rsy:F

    iget v5, p0, Lcom/keymouse/tool/RingPicker;->rsy:F

    sub-float/2addr v1, v5

    mul-float/2addr v1, v2

    add-float/2addr v1, v4

    aput v1, v0, v3

    goto/16 :goto_38

    .line 566
    :cond_120
    const/high16 v0, -0x40800000    # -1.0f

    goto/16 :goto_65

    .line 589
    :cond_124
    iget-wide v0, p0, Lcom/keymouse/tool/RingPicker;->lastHb:J

    sub-long v0, v8, v0

    const-wide/16 v2, 0x3e8

    cmp-long v0, v0, v2

    if-ltz v0, :cond_13c

    .line 590
    iput-wide v8, p0, Lcom/keymouse/tool/RingPicker;->lastHb:J

    .line 591
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->app:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    iget-wide v2, p0, Lcom/keymouse/tool/RingPicker;->gen:J

    const/4 v1, 0x1

    invoke-static {v0, v2, v3, v1}, Lcom/keymouse/tool/RingPicker;->writeState(Ljava/io/File;JI)V

    .line 595
    :cond_13c
    iget-boolean v0, p0, Lcom/keymouse/tool/RingPicker;->dragging:Z

    if-nez v0, :cond_144

    iget-boolean v0, p0, Lcom/keymouse/tool/RingPicker;->keyHeld:Z

    if-eqz v0, :cond_160

    :cond_144
    const/4 v0, 0x1

    .line 596
    :goto_145
    if-eqz v0, :cond_162

    .line 597
    iget-wide v0, p0, Lcom/keymouse/tool/RingPicker;->fadeStart:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_ee

    .line 598
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/keymouse/tool/RingPicker;->fadeStart:J

    .line 599
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/keymouse/tool/RingPicker;->fadeAlpha:F

    .line 600
    const-string v0, "\u91cd\u65b0\u64cd\u4f5c: \u53d6\u6d88\u6de1\u51fa\uff0c\u5012\u8ba1\u65f6\u6e05\u96f6(\u4e0d\u5728\u9009\u62e9\u4e2d\u4e0d\u5012\u8ba1\u65f6)"

    invoke-direct {p0, v0}, Lcom/keymouse/tool/RingPicker;->rlog(Ljava/lang/String;)V

    .line 601
    invoke-virtual {p0}, Lcom/keymouse/tool/RingPicker;->invalidate()V

    goto :goto_ee

    .line 595
    :cond_160
    const/4 v0, 0x0

    goto :goto_145

    .line 604
    :cond_162
    iget-wide v0, p0, Lcom/keymouse/tool/RingPicker;->fadeStart:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_18e

    .line 605
    iput-wide v8, p0, Lcom/keymouse/tool/RingPicker;->fadeStart:J

    .line 606
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u677e\u624b: \u5f00\u59cb\u6de1\u51fa 3000ms\uff0c\u671f\u95f4\u53ef\u4ee5\u53cd\u6094\u91cd\u9009 (\u5f53\u524d\u5df2\u9009="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v0, p0, Lcom/keymouse/tool/RingPicker;->pending:I

    if-gez v0, :cond_1c3

    const-string v0, "\u65e0"

    :goto_17d
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/keymouse/tool/RingPicker;->rlog(Ljava/lang/String;)V

    .line 608
    :cond_18e
    const/high16 v0, 0x3f800000    # 1.0f

    iget-wide v2, p0, Lcom/keymouse/tool/RingPicker;->fadeStart:J

    sub-long v2, v8, v2

    long-to-float v1, v2

    const v2, 0x453b8000    # 3000.0f

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 609
    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v1, v0

    .line 610
    iget v2, p0, Lcom/keymouse/tool/RingPicker;->fadeAlpha:F

    sub-float v2, v1, v2

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const v3, 0x3b83126f    # 0.004f

    cmpl-float v2, v2, v3

    if-lez v2, :cond_1b4

    .line 611
    iput v1, p0, Lcom/keymouse/tool/RingPicker;->fadeAlpha:F

    .line 612
    invoke-virtual {p0}, Lcom/keymouse/tool/RingPicker;->invalidate()V

    .line 614
    :cond_1b4
    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_ee

    iget-boolean v0, p0, Lcom/keymouse/tool/RingPicker;->rolling:Z

    if-nez v0, :cond_ee

    .line 615
    invoke-direct {p0}, Lcom/keymouse/tool/RingPicker;->commit()V

    goto/16 :goto_ee

    .line 606
    :cond_1c3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u69fd\u4f4d"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/keymouse/tool/RingPicker;->pending:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_17d
.end method

.method private storedSlot()I
    .registers 7

    .prologue
    const/4 v0, -0x1

    const/4 v1, 0x0

    .line 354
    .line 356
    :try_start_2
    new-instance v2, Ljava/io/FileInputStream;

    iget-object v3, p0, Lcom/keymouse/tool/RingPicker;->rotPath:Ljava/lang/String;

    invoke-direct {v2, v3}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    .line 357
    const/16 v3, 0x10

    new-array v3, v3, [B

    .line 358
    invoke-virtual {v2, v3}, Ljava/io/FileInputStream;->read([B)I

    move-result v4

    .line 359
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V

    .line 360
    if-lez v4, :cond_24

    new-instance v2, Ljava/lang/String;

    const/4 v5, 0x0

    invoke-direct {v2, v3, v5, v4}, Ljava/lang/String;-><init>([BII)V

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    :try_end_23
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_23} :catch_29

    move-result v0

    :cond_24
    move v2, v0

    .line 364
    :goto_25
    if-gez v2, :cond_2c

    move v0, v1

    .line 366
    :cond_28
    :goto_28
    return v0

    .line 361
    :catch_29
    move-exception v2

    move v2, v0

    .line 362
    goto :goto_25

    .line 365
    :cond_2c
    const/4 v0, 0x1

    :goto_2d
    const/4 v3, 0x4

    if-gt v0, v3, :cond_39

    iget-object v3, p0, Lcom/keymouse/tool/RingPicker;->values:[I

    aget v3, v3, v0

    if-eq v3, v2, :cond_28

    add-int/lit8 v0, v0, 0x1

    goto :goto_2d

    :cond_39
    move v0, v1

    .line 366
    goto :goto_28
.end method

.method private tick(Ljava/lang/String;)V
    .registers 8

    .prologue
    .line 695
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 696
    iget v2, p0, Lcom/keymouse/tool/RingPicker;->ticks:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/keymouse/tool/RingPicker;->ticks:I

    .line 697
    iget-wide v2, p0, Lcom/keymouse/tool/RingPicker;->lastTick:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x28

    cmp-long v2, v2, v4

    if-gez v2, :cond_2b

    .line 698
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5206\u754c\u7ebf(\u8f7b\u9707\u88ab\u9650\u9891\u8df3\u8fc7): "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/keymouse/tool/RingPicker;->rlog(Ljava/lang/String;)V

    .line 704
    :goto_2a
    return-void

    .line 701
    :cond_2b
    iput-wide v0, p0, Lcom/keymouse/tool/RingPicker;->lastTick:J

    .line 702
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5206\u754c\u7ebf \u8f7b\u9707 25ms/\u5f3a\u5ea6140: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/keymouse/tool/RingPicker;->rlog(Ljava/lang/String;)V

    .line 703
    const/16 v0, 0x19

    const/16 v1, 0x8c

    invoke-direct {p0, v0, v1, p1}, Lcom/keymouse/tool/RingPicker;->buzz(IILjava/lang/String;)V

    goto :goto_2a
.end method

.method private static writeState(Ljava/io/File;JI)V
    .registers 9

    .prologue
    .line 840
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-nez v0, :cond_7

    .line 850
    :goto_6
    return-void

    .line 842
    :cond_7
    :try_start_7
    new-instance v0, Ljava/io/File;

    const-string v1, "keymouse_ring_state"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 843
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 844
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/FileOutputStream;->write([B)V

    .line 845
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    .line 846
    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/io/File;->setReadable(ZZ)Z
    :try_end_3f
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_3f} :catch_40

    goto :goto_6

    .line 847
    :catch_40
    move-exception v0

    .line 848
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5199\u56de\u6267\u5931\u8d25: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/keymouse/tool/RingPicker;->rlogTo(Ljava/io/File;Ljava/lang/String;)V

    goto :goto_6
.end method


# virtual methods
.method protected onDetachedFromWindow()V
    .registers 3

    .prologue
    .line 816
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/keymouse/tool/RingPicker;->closed:Z

    .line 817
    sget-object v0, Lcom/keymouse/tool/RingPicker;->H:Landroid/os/Handler;

    iget-object v1, p0, Lcom/keymouse/tool/RingPicker;->loop:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 818
    sget-object v0, Lcom/keymouse/tool/RingPicker;->sRing:Lcom/keymouse/tool/RingPicker;

    if-ne v0, p0, :cond_11

    const/4 v0, 0x0

    sput-object v0, Lcom/keymouse/tool/RingPicker;->sRing:Lcom/keymouse/tool/RingPicker;

    .line 819
    :cond_11
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 820
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 10

    .prologue
    const/4 v1, 0x0

    const/4 v7, 0x0

    const/4 v6, 0x1

    .line 407
    iget v0, p0, Lcom/keymouse/tool/RingPicker;->fadeAlpha:F

    const/high16 v2, 0x437f0000    # 255.0f

    mul-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v5

    .line 408
    if-gtz v5, :cond_f

    .line 418
    :goto_e
    return-void

    .line 409
    :cond_f
    invoke-virtual {p0}, Lcom/keymouse/tool/RingPicker;->getWidth()I

    move-result v0

    int-to-float v3, v0

    invoke-virtual {p0}, Lcom/keymouse/tool/RingPicker;->getHeight()I

    move-result v0

    int-to-float v4, v0

    move-object v0, p1

    move v2, v1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->saveLayerAlpha(FFFFI)I

    move-result v1

    .line 410
    const/high16 v0, 0x2e000000

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    move v0, v6

    .line 411
    :goto_25
    const/4 v2, 0x4

    if-gt v0, v2, :cond_32

    iget v2, p0, Lcom/keymouse/tool/RingPicker;->hover:I

    if-eq v0, v2, :cond_2f

    invoke-direct {p0, p1, v0, v7}, Lcom/keymouse/tool/RingPicker;->drawSegment(Landroid/graphics/Canvas;IZ)V

    :cond_2f
    add-int/lit8 v0, v0, 0x1

    goto :goto_25

    .line 412
    :cond_32
    iget v0, p0, Lcom/keymouse/tool/RingPicker;->hover:I

    if-eqz v0, :cond_39

    invoke-direct {p0, p1, v7, v6, v7}, Lcom/keymouse/tool/RingPicker;->drawCenter(Landroid/graphics/Canvas;ZZZ)V

    .line 413
    :cond_39
    iget v0, p0, Lcom/keymouse/tool/RingPicker;->hover:I

    if-lt v0, v6, :cond_51

    iget v0, p0, Lcom/keymouse/tool/RingPicker;->hover:I

    invoke-direct {p0, p1, v0, v6}, Lcom/keymouse/tool/RingPicker;->drawSegment(Landroid/graphics/Canvas;IZ)V

    .line 415
    :goto_42
    invoke-direct {p0, p1}, Lcom/keymouse/tool/RingPicker;->drawBall(Landroid/graphics/Canvas;)V

    .line 416
    iget v0, p0, Lcom/keymouse/tool/RingPicker;->hover:I

    if-nez v0, :cond_55

    move v0, v6

    :goto_4a
    invoke-direct {p0, p1, v0, v7, v6}, Lcom/keymouse/tool/RingPicker;->drawCenter(Landroid/graphics/Canvas;ZZZ)V

    .line 417
    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    goto :goto_e

    .line 414
    :cond_51
    invoke-direct {p0, p1, v6, v6, v7}, Lcom/keymouse/tool/RingPicker;->drawCenter(Landroid/graphics/Canvas;ZZZ)V

    goto :goto_42

    :cond_55
    move v0, v7

    .line 416
    goto :goto_4a
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 14

    .prologue
    const-wide/16 v10, 0x0

    const/4 v7, -0x1

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 751
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    .line 752
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    packed-switch v0, :pswitch_data_f2

    .line 790
    :cond_14
    :goto_14
    return v1

    .line 754
    :pswitch_15
    invoke-direct {p0, v3, v4}, Lcom/keymouse/tool/RingPicker;->slotAt(FF)I

    move-result v5

    .line 755
    if-gez v5, :cond_66

    move v0, v1

    :goto_1c
    iput-boolean v0, p0, Lcom/keymouse/tool/RingPicker;->downOutside:Z

    .line 756
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u89e6\u6478\u6309\u4e0b ("

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    float-to-int v6, v3

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, ","

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    float-to-int v6, v4

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, ") \u69fd\u4f4d="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-wide v8, p0, Lcom/keymouse/tool/RingPicker;->fadeStart:J

    cmp-long v0, v8, v10

    if-eqz v0, :cond_68

    const-string v0, " (\u6de1\u51fa\u671f\u95f4\u91cd\u65b0\u9009\u62e9)"

    :goto_4b
    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/keymouse/tool/RingPicker;->rlog(Ljava/lang/String;)V

    .line 757
    if-ltz v5, :cond_14

    .line 758
    iput-boolean v1, p0, Lcom/keymouse/tool/RingPicker;->dragging:Z

    .line 759
    iput-boolean v2, p0, Lcom/keymouse/tool/RingPicker;->rolling:Z

    .line 760
    iput-wide v10, p0, Lcom/keymouse/tool/RingPicker;->fadeStart:J

    .line 761
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/keymouse/tool/RingPicker;->fadeAlpha:F

    .line 762
    invoke-direct {p0, v3, v4}, Lcom/keymouse/tool/RingPicker;->followFinger(FF)V

    goto :goto_14

    :cond_66
    move v0, v2

    .line 755
    goto :goto_1c

    .line 756
    :cond_68
    const-string v0, ""

    goto :goto_4b

    .line 767
    :pswitch_6b
    iget-boolean v0, p0, Lcom/keymouse/tool/RingPicker;->dragging:Z

    if-eqz v0, :cond_14

    invoke-direct {p0, v3, v4}, Lcom/keymouse/tool/RingPicker;->followFinger(FF)V

    goto :goto_14

    .line 770
    :pswitch_73
    invoke-direct {p0, v3, v4}, Lcom/keymouse/tool/RingPicker;->slotAt(FF)I

    move-result v0

    .line 771
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u89e6\u6478\u62ac\u8d77 ("

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    float-to-int v3, v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, ","

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    float-to-int v4, v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ") \u69fd\u4f4d="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u6309\u4e0b\u5728\u5706\u73af\u5916="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-boolean v4, p0, Lcom/keymouse/tool/RingPicker;->downOutside:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/keymouse/tool/RingPicker;->rlog(Ljava/lang/String;)V

    .line 772
    iget-boolean v3, p0, Lcom/keymouse/tool/RingPicker;->dragging:Z

    if-eqz v3, :cond_ce

    .line 773
    iput-boolean v2, p0, Lcom/keymouse/tool/RingPicker;->dragging:Z

    .line 774
    if-ltz v0, :cond_be

    const-string v2, "\u624b\u6307"

    invoke-direct {p0, v0, v2}, Lcom/keymouse/tool/RingPicker;->selectTo(ILjava/lang/String;)V

    goto/16 :goto_14

    .line 775
    :cond_be
    iget v0, p0, Lcom/keymouse/tool/RingPicker;->pending:I

    if-ltz v0, :cond_cb

    iget v0, p0, Lcom/keymouse/tool/RingPicker;->pending:I

    :goto_c4
    const-string v2, "\u62ac\u5728\u5706\u73af\u5916\uff0c\u7403\u56de\u5230\u4e0a\u6b21\u9009\u7684\u4f4d\u7f6e"

    invoke-direct {p0, v7, v0, v2}, Lcom/keymouse/tool/RingPicker;->startRoll(IILjava/lang/String;)V

    goto/16 :goto_14

    :cond_cb
    iget v0, p0, Lcom/keymouse/tool/RingPicker;->sel:I

    goto :goto_c4

    .line 776
    :cond_ce
    iget-boolean v2, p0, Lcom/keymouse/tool/RingPicker;->downOutside:Z

    if-eqz v2, :cond_14

    if-gez v0, :cond_14

    .line 777
    const-string v0, "\u70b9\u4e86\u5706\u73af\u5916\u9762: \u53d6\u6d88(\u8bbe\u7f6e\u4e0d\u53d8)"

    invoke-direct {p0, v0}, Lcom/keymouse/tool/RingPicker;->close(Ljava/lang/String;)V

    goto/16 :goto_14

    .line 782
    :pswitch_db
    iget-boolean v0, p0, Lcom/keymouse/tool/RingPicker;->dragging:Z

    if-eqz v0, :cond_14

    .line 783
    iput-boolean v2, p0, Lcom/keymouse/tool/RingPicker;->dragging:Z

    .line 784
    iget v0, p0, Lcom/keymouse/tool/RingPicker;->pending:I

    if-ltz v0, :cond_ee

    iget v0, p0, Lcom/keymouse/tool/RingPicker;->pending:I

    :goto_e7
    const-string v2, "\u89e6\u6478\u88ab\u53d6\u6d88\uff0c\u7403\u56de\u5230\u4e0a\u6b21\u9009\u7684\u4f4d\u7f6e"

    invoke-direct {p0, v7, v0, v2}, Lcom/keymouse/tool/RingPicker;->startRoll(IILjava/lang/String;)V

    goto/16 :goto_14

    :cond_ee
    iget v0, p0, Lcom/keymouse/tool/RingPicker;->sel:I

    goto :goto_e7

    .line 752
    nop

    :pswitch_data_f2
    .packed-switch 0x0
        :pswitch_15
        :pswitch_73
        :pswitch_6b
        :pswitch_db
    .end packed-switch
.end method
