.class public final Lcom/keymouse/tool/RingPicker;
.super Landroid/view/View;
.source "RingPicker.java"


# static fields
.field private static final AXIS:[F

.field private static final BALL_FRAC:F = 0.075f

.field private static final COLORS:[I

.field static final DONE_AMP:I = 0xff

.field static final DONE_MS:I = 0x104

.field static final FLASH_MS:I = 0x1e0

.field static final FRAME_MS:I = 0x10

.field private static final H:Landroid/os/Handler;

.field private static final HOVER_SCALE:F = 1.06f

.field static final IDLE_MS:I = 0xbb8

.field private static final ORDER:[I

.field static final POLL_MS:I = 0x1e

.field private static final RING_FRAC:F = 0.64f

.field static final ROLL_MAX_MS:I = 0x258

.field static final ROLL_MIN_MS:I = 0x96

.field private static final START:[F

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

.field private done:Z

.field private doneAt:J

.field private downOutside:Z

.field private dragging:Z

.field private final fill:Landroid/graphics/Paint;

.field private finishPending:Z

.field private final gen:J

.field private hover:I

.field private final labels:[Ljava/lang/String;

.field private lastAct:J

.field private lastPoll:J

.field private lastTick:J

.field private final logPath:Ljava/lang/String;

.field private final loop:Ljava/lang/Runnable;

.field private final noHapticPath:Ljava/lang/String;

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

    .line 71
    new-array v0, v1, [I

    fill-array-data v0, :array_2a

    sput-object v0, Lcom/keymouse/tool/RingPicker;->COLORS:[I

    .line 73
    new-array v0, v1, [F

    fill-array-data v0, :array_38

    sput-object v0, Lcom/keymouse/tool/RingPicker;->START:[F

    .line 75
    new-array v0, v1, [F

    fill-array-data v0, :array_46

    sput-object v0, Lcom/keymouse/tool/RingPicker;->AXIS:[F

    .line 76
    const/4 v0, 0x4

    new-array v0, v0, [I

    fill-array-data v0, :array_54

    sput-object v0, Lcom/keymouse/tool/RingPicker;->ORDER:[I

    .line 78
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/keymouse/tool/RingPicker;->H:Landroid/os/Handler;

    return-void

    .line 71
    :array_2a
    .array-data 4
        -0x879451
        -0x50be7c
        -0x107ba4
        -0xb0564b
        -0xbc7585
    .end array-data

    .line 73
    :array_38
    .array-data 4
        0x0
        0x43610000    # 225.0f
        0x439d8000    # 315.0f
        0x42340000    # 45.0f
        0x43070000    # 135.0f
    .end array-data

    .line 75
    :array_46
    .array-data 4
        0x0
        0x43870000    # 270.0f
        0x0
        0x42b40000    # 90.0f
        0x43340000    # 180.0f
    .end array-data

    .line 76
    :array_54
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

    .line 257
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 152
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v8}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lcom/keymouse/tool/RingPicker;->fill:Landroid/graphics/Paint;

    .line 153
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v8}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lcom/keymouse/tool/RingPicker;->txt:Landroid/graphics/Paint;

    .line 154
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v8}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lcom/keymouse/tool/RingPicker;->ballP:Landroid/graphics/Paint;

    .line 155
    new-array v2, v6, [F

    iput-object v2, p0, Lcom/keymouse/tool/RingPicker;->tmp:[F

    .line 160
    const/4 v2, 0x0

    iput v2, p0, Lcom/keymouse/tool/RingPicker;->rollAngle:F

    .line 161
    iput-boolean v3, p0, Lcom/keymouse/tool/RingPicker;->rolling:Z

    .line 162
    const/4 v2, -0x1

    iput v2, p0, Lcom/keymouse/tool/RingPicker;->rFrom:I

    iput v3, p0, Lcom/keymouse/tool/RingPicker;->rTo:I

    .line 164
    iput-wide v4, p0, Lcom/keymouse/tool/RingPicker;->rT0:J

    .line 165
    iput v8, p0, Lcom/keymouse/tool/RingPicker;->rDur:I

    .line 166
    iput-boolean v3, p0, Lcom/keymouse/tool/RingPicker;->dragging:Z

    .line 167
    iput-boolean v3, p0, Lcom/keymouse/tool/RingPicker;->downOutside:Z

    .line 168
    iput-boolean v3, p0, Lcom/keymouse/tool/RingPicker;->done:Z

    .line 169
    iput-boolean v3, p0, Lcom/keymouse/tool/RingPicker;->finishPending:Z

    .line 170
    iput-wide v4, p0, Lcom/keymouse/tool/RingPicker;->doneAt:J

    .line 171
    iput-wide v4, p0, Lcom/keymouse/tool/RingPicker;->lastAct:J

    .line 172
    iput-wide v4, p0, Lcom/keymouse/tool/RingPicker;->lastTick:J

    .line 173
    iput-wide v4, p0, Lcom/keymouse/tool/RingPicker;->lastPoll:J

    .line 174
    iput-boolean v3, p0, Lcom/keymouse/tool/RingPicker;->closed:Z

    .line 175
    iput v3, p0, Lcom/keymouse/tool/RingPicker;->ticks:I

    .line 177
    new-instance v2, Lcom/keymouse/tool/RingPicker$1;

    invoke-direct {v2, p0}, Lcom/keymouse/tool/RingPicker$1;-><init>(Lcom/keymouse/tool/RingPicker;)V

    iput-object v2, p0, Lcom/keymouse/tool/RingPicker;->loop:Ljava/lang/Runnable;

    .line 258
    iput-object p1, p0, Lcom/keymouse/tool/RingPicker;->app:Landroid/content/Context;

    .line 259
    move-wide/from16 v0, p5

    iput-wide v0, p0, Lcom/keymouse/tool/RingPicker;->gen:J

    .line 260
    invoke-static {p4}, Lcom/keymouse/tool/RingPicker;->layout(I)[I

    move-result-object v2

    iput-object v2, p0, Lcom/keymouse/tool/RingPicker;->values:[I

    .line 261
    new-instance v2, Ljava/io/File;

    const-string v4, "keymouse_manual_rot.cfg"

    move-object/from16 v0, p7

    invoke-direct {v2, v0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/keymouse/tool/RingPicker;->rotPath:Ljava/lang/String;

    .line 262
    new-instance v2, Ljava/io/File;

    const-string v4, "keymouse_ring_cmd"

    move-object/from16 v0, p7

    invoke-direct {v2, v0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/keymouse/tool/RingPicker;->cmdPath:Ljava/lang/String;

    .line 263
    new-instance v2, Ljava/io/File;

    const-string v4, "keymouse_ring_state"

    move-object/from16 v0, p7

    invoke-direct {v2, v0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/keymouse/tool/RingPicker;->statePath:Ljava/lang/String;

    .line 264
    new-instance v2, Ljava/io/File;

    const-string v4, "keymouse.log"

    move-object/from16 v0, p7

    invoke-direct {v2, v0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/keymouse/tool/RingPicker;->logPath:Ljava/lang/String;

    .line 265
    new-instance v2, Ljava/io/File;

    const-string v4, "keymouse_ring_nohaptic"

    move-object/from16 v0, p7

    invoke-direct {v2, v0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/keymouse/tool/RingPicker;->noHapticPath:Ljava/lang/String;

    .line 268
    :try_start_a3
    const-string v2, "keymouse"

    const/4 v4, 0x0

    invoke-virtual {p1, v2, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v4, "lang"

    const/4 v5, 0x0

    invoke-interface {v2, v4, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    :try_end_b0
    .catch Ljava/lang/Throwable; {:try_start_a3 .. :try_end_b0} :catch_170

    move-result v2

    .line 272
    :goto_b1
    invoke-static {v2}, Lcom/keymouse/tool/RingPicker;->labelsFor(I)[Ljava/lang/String;

    move-result-object v2

    .line 273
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

    .line 274
    int-to-float v2, p2

    div-float/2addr v2, v9

    iput v2, p0, Lcom/keymouse/tool/RingPicker;->cx:F

    .line 275
    int-to-float v2, p3

    div-float/2addr v2, v9

    iput v2, p0, Lcom/keymouse/tool/RingPicker;->cy:F

    .line 276
    invoke-static {p2, p3}, Ljava/lang/Math;->min(II)I

    move-result v2

    int-to-float v2, v2

    const v4, 0x3f23d70a    # 0.64f

    mul-float/2addr v2, v4

    div-float/2addr v2, v9

    iput v2, p0, Lcom/keymouse/tool/RingPicker;->rOut:F

    .line 277
    iget v2, p0, Lcom/keymouse/tool/RingPicker;->rOut:F

    const v4, 0x3f39db23    # 0.726f

    mul-float/2addr v2, v4

    iput v2, p0, Lcom/keymouse/tool/RingPicker;->rIn:F

    .line 278
    iget v2, p0, Lcom/keymouse/tool/RingPicker;->rOut:F

    const v4, 0x3f1cac08    # 0.612f

    mul-float/2addr v2, v4

    iput v2, p0, Lcom/keymouse/tool/RingPicker;->rCenter:F

    .line 279
    iget v2, p0, Lcom/keymouse/tool/RingPicker;->rOut:F

    const v4, 0x3f28f5c3    # 0.66f

    mul-float/2addr v2, v4

    iput v2, p0, Lcom/keymouse/tool/RingPicker;->rHit:F

    .line 280
    iget v2, p0, Lcom/keymouse/tool/RingPicker;->rIn:F

    iget v4, p0, Lcom/keymouse/tool/RingPicker;->rHit:F

    add-float/2addr v2, v4

    div-float/2addr v2, v9

    iput v2, p0, Lcom/keymouse/tool/RingPicker;->ra:F

    .line 281
    iget v2, p0, Lcom/keymouse/tool/RingPicker;->rOut:F

    const v4, 0x3d99999a    # 0.075f

    mul-float/2addr v2, v4

    iput v2, p0, Lcom/keymouse/tool/RingPicker;->rBall:F

    .line 282
    iget-object v2, p0, Lcom/keymouse/tool/RingPicker;->txt:Landroid/graphics/Paint;

    const/4 v4, -0x1

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 283
    iget-object v2, p0, Lcom/keymouse/tool/RingPicker;->txt:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 284
    iget-object v2, p0, Lcom/keymouse/tool/RingPicker;->txt:Landroid/graphics/Paint;

    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    .line 285
    iget-object v2, p0, Lcom/keymouse/tool/RingPicker;->txt:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 286
    iget-object v2, p0, Lcom/keymouse/tool/RingPicker;->fill:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 287
    iget-object v2, p0, Lcom/keymouse/tool/RingPicker;->ballP:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 288
    const/4 v2, 0x0

    invoke-virtual {p0, v8, v2}, Lcom/keymouse/tool/RingPicker;->setLayerType(ILandroid/graphics/Paint;)V

    .line 289
    invoke-direct {p0}, Lcom/keymouse/tool/RingPicker;->hideSystemPointer()V

    .line 290
    invoke-direct {p0}, Lcom/keymouse/tool/RingPicker;->storedSlot()I

    move-result v2

    iput v2, p0, Lcom/keymouse/tool/RingPicker;->sel:I

    .line 291
    iget v2, p0, Lcom/keymouse/tool/RingPicker;->sel:I

    iput v2, p0, Lcom/keymouse/tool/RingPicker;->hover:I

    .line 292
    iget-object v2, p0, Lcom/keymouse/tool/RingPicker;->tmp:[F

    const/4 v4, 0x0

    aput v4, v2, v3

    .line 293
    iget v2, p0, Lcom/keymouse/tool/RingPicker;->sel:I

    iget-object v4, p0, Lcom/keymouse/tool/RingPicker;->tmp:[F

    invoke-direct {p0, v2, v4}, Lcom/keymouse/tool/RingPicker;->anchorPoint(I[F)V

    .line 294
    iget-object v2, p0, Lcom/keymouse/tool/RingPicker;->tmp:[F

    aget v2, v2, v3

    iput v2, p0, Lcom/keymouse/tool/RingPicker;->bx:F

    .line 295
    iget-object v2, p0, Lcom/keymouse/tool/RingPicker;->tmp:[F

    aget v2, v2, v8

    iput v2, p0, Lcom/keymouse/tool/RingPicker;->by:F

    .line 296
    return-void

    .line 269
    :catch_170
    move-exception v2

    move v2, v3

    goto/16 :goto_b1
.end method

.method static synthetic access$000(Lcom/keymouse/tool/RingPicker;)Z
    .registers 2

    .prologue
    .line 53
    iget-boolean v0, p0, Lcom/keymouse/tool/RingPicker;->closed:Z

    return v0
.end method

.method static synthetic access$100(Lcom/keymouse/tool/RingPicker;)V
    .registers 1

    .prologue
    .line 53
    invoke-direct {p0}, Lcom/keymouse/tool/RingPicker;->step()V

    return-void
.end method

.method static synthetic access$200(Lcom/keymouse/tool/RingPicker;)Z
    .registers 2

    .prologue
    .line 53
    iget-boolean v0, p0, Lcom/keymouse/tool/RingPicker;->rolling:Z

    return v0
.end method

.method static synthetic access$300()Landroid/os/Handler;
    .registers 1

    .prologue
    .line 53
    sget-object v0, Lcom/keymouse/tool/RingPicker;->H:Landroid/os/Handler;

    return-object v0
.end method

.method private anchorPoint(I[F)V
    .registers 10

    .prologue
    .line 348
    const/4 v2, 0x0

    iget v3, p0, Lcom/keymouse/tool/RingPicker;->cx:F

    iget v4, p0, Lcom/keymouse/tool/RingPicker;->cy:F

    iget v5, p0, Lcom/keymouse/tool/RingPicker;->ra:F

    move v0, p1

    move v1, p1

    move-object v6, p2

    invoke-static/range {v0 .. v6}, Lcom/keymouse/tool/RingPicker;->pathPoint(IIFFFF[F)V

    .line 349
    return-void
.end method

.method private buzz(IILjava/lang/String;)V
    .registers 10

    .prologue
    .line 590
    invoke-direct {p0}, Lcom/keymouse/tool/RingPicker;->hapticOff()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 603
    :cond_6
    :goto_6
    return-void

    .line 591
    :cond_7
    invoke-direct {p0}, Lcom/keymouse/tool/RingPicker;->initVib()V

    .line 592
    sget-object v0, Lcom/keymouse/tool/RingPicker;->sVib:Ljava/lang/Object;

    if-eqz v0, :cond_6

    .line 594
    :try_start_e
    sget-object v0, Lcom/keymouse/tool/RingPicker;->sOneShot:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_64

    sget-object v0, Lcom/keymouse/tool/RingPicker;->sVibEff:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_64

    .line 595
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

    .line 596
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

    .line 600
    :catch_42
    move-exception v0

    .line 601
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

    .line 598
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
    .line 243
    iget-boolean v0, p0, Lcom/keymouse/tool/RingPicker;->closed:Z

    if-eqz v0, :cond_5

    .line 254
    :goto_4
    return-void

    .line 244
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/keymouse/tool/RingPicker;->closed:Z

    .line 245
    sget-object v0, Lcom/keymouse/tool/RingPicker;->H:Landroid/os/Handler;

    iget-object v1, p0, Lcom/keymouse/tool/RingPicker;->loop:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 246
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

    .line 248
    :try_start_37
    sget-object v0, Lcom/keymouse/tool/RingPicker;->sWm:Landroid/view/WindowManager;

    if-eqz v0, :cond_40

    sget-object v0, Lcom/keymouse/tool/RingPicker;->sWm:Landroid/view/WindowManager;

    invoke-interface {v0, p0}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_40
    .catch Ljava/lang/Throwable; {:try_start_37 .. :try_end_40} :catch_54

    .line 252
    :cond_40
    :goto_40
    sget-object v0, Lcom/keymouse/tool/RingPicker;->sRing:Lcom/keymouse/tool/RingPicker;

    if-ne v0, p0, :cond_47

    const/4 v0, 0x0

    sput-object v0, Lcom/keymouse/tool/RingPicker;->sRing:Lcom/keymouse/tool/RingPicker;

    .line 253
    :cond_47
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->app:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    iget-wide v2, p0, Lcom/keymouse/tool/RingPicker;->gen:J

    const/4 v1, 0x0

    invoke-static {v0, v2, v3, v1}, Lcom/keymouse/tool/RingPicker;->writeState(Ljava/io/File;JI)V

    goto :goto_4

    .line 249
    :catch_54
    move-exception v0

    .line 250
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

.method public static dismiss()V
    .registers 2

    .prologue
    .line 237
    sget-object v0, Lcom/keymouse/tool/RingPicker;->sRing:Lcom/keymouse/tool/RingPicker;

    .line 238
    const/4 v1, 0x0

    sput-object v1, Lcom/keymouse/tool/RingPicker;->sRing:Lcom/keymouse/tool/RingPicker;

    .line 239
    if-eqz v0, :cond_c

    const-string v1, "\u88ab\u8981\u6c42\u6536\u8d77"

    invoke-direct {v0, v1}, Lcom/keymouse/tool/RingPicker;->close(Ljava/lang/String;)V

    .line 240
    :cond_c
    return-void
.end method

.method private drawBall(Landroid/graphics/Canvas;)V
    .registers 10

    .prologue
    const v6, 0x3f051eb8    # 0.52f

    .line 445
    iget v0, p0, Lcom/keymouse/tool/RingPicker;->rBall:F

    .line 446
    iget-object v1, p0, Lcom/keymouse/tool/RingPicker;->ballP:Landroid/graphics/Paint;

    const v2, -0x22e1e4d5

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 447
    iget-object v1, p0, Lcom/keymouse/tool/RingPicker;->ballP:Landroid/graphics/Paint;

    const v2, 0x3f0ccccd    # 0.55f

    mul-float/2addr v2, v0

    const/4 v3, 0x0

    const v4, 0x3e8f5c29    # 0.28f

    mul-float/2addr v4, v0

    const/high16 v5, -0x67000000

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 448
    iget v1, p0, Lcom/keymouse/tool/RingPicker;->bx:F

    iget v2, p0, Lcom/keymouse/tool/RingPicker;->by:F

    iget-object v3, p0, Lcom/keymouse/tool/RingPicker;->ballP:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v0, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 449
    iget-object v1, p0, Lcom/keymouse/tool/RingPicker;->ballP:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->clearShadowLayer()V

    .line 450
    iget-object v1, p0, Lcom/keymouse/tool/RingPicker;->ballP:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 451
    iget-object v1, p0, Lcom/keymouse/tool/RingPicker;->ballP:Landroid/graphics/Paint;

    const v2, 0x3e23d70a    # 0.16f

    mul-float/2addr v2, v0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 452
    iget-object v1, p0, Lcom/keymouse/tool/RingPicker;->ballP:Landroid/graphics/Paint;

    const v2, -0xd000001

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 453
    iget v1, p0, Lcom/keymouse/tool/RingPicker;->bx:F

    iget v2, p0, Lcom/keymouse/tool/RingPicker;->by:F

    const v3, 0x3f6b851f    # 0.92f

    mul-float/2addr v3, v0

    iget-object v4, p0, Lcom/keymouse/tool/RingPicker;->ballP:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 454
    iget-object v1, p0, Lcom/keymouse/tool/RingPicker;->ballP:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 455
    iget-object v1, p0, Lcom/keymouse/tool/RingPicker;->ballP:Landroid/graphics/Paint;

    const v2, 0x66ffffff

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 456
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

    .line 457
    iget-object v1, p0, Lcom/keymouse/tool/RingPicker;->ballP:Landroid/graphics/Paint;

    const v2, -0x33000001    # -1.3421772E8f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 458
    iget v1, p0, Lcom/keymouse/tool/RingPicker;->rollAngle:F

    float-to-double v2, v1

    invoke-static {v2, v3}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v2

    double-to-float v1, v2

    .line 459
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

    .line 460
    return-void
.end method

.method private drawCenter(Landroid/graphics/Canvas;ZZZ)V
    .registers 11

    .prologue
    const/high16 v5, 0x40000000    # 2.0f

    const v2, 0x3f87ae14    # 1.06f

    const/4 v4, 0x0

    .line 374
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 375
    if-eqz p2, :cond_12

    iget v0, p0, Lcom/keymouse/tool/RingPicker;->cx:F

    iget v1, p0, Lcom/keymouse/tool/RingPicker;->cy:F

    invoke-virtual {p1, v2, v2, v0, v1}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 376
    :cond_12
    if-eqz p3, :cond_2e

    .line 377
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->fill:Landroid/graphics/Paint;

    sget-object v1, Lcom/keymouse/tool/RingPicker;->COLORS:[I

    aget v1, v1, v4

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 378
    invoke-direct {p0, p2}, Lcom/keymouse/tool/RingPicker;->shadow(Z)V

    .line 379
    iget v0, p0, Lcom/keymouse/tool/RingPicker;->cx:F

    iget v1, p0, Lcom/keymouse/tool/RingPicker;->cy:F

    iget v2, p0, Lcom/keymouse/tool/RingPicker;->rCenter:F

    iget-object v3, p0, Lcom/keymouse/tool/RingPicker;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 380
    invoke-direct {p0, v4}, Lcom/keymouse/tool/RingPicker;->shadow(Z)V

    .line 382
    :cond_2e
    if-eqz p4, :cond_8e

    .line 383
    iget v0, p0, Lcom/keymouse/tool/RingPicker;->rOut:F

    const v1, 0x3e8a3d71    # 0.27f

    mul-float/2addr v1, v0

    .line 384
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->txt:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 385
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->txt:Landroid/graphics/Paint;

    const v2, 0x3d23d70a    # 0.04f

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 386
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->txt:Landroid/graphics/Paint;

    iget-object v2, p0, Lcom/keymouse/tool/RingPicker;->labels:[Ljava/lang/String;

    aget-object v2, v2, v4

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    .line 387
    :goto_4d
    iget v2, p0, Lcom/keymouse/tool/RingPicker;->rCenter:F

    const v3, 0x3fcccccd    # 1.6f

    mul-float/2addr v2, v3

    cmpl-float v2, v0, v2

    if-lez v2, :cond_70

    const/high16 v2, 0x41000000    # 8.0f

    cmpl-float v2, v1, v2

    if-lez v2, :cond_70

    .line 388
    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v1, v0

    .line 389
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->txt:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 390
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->txt:Landroid/graphics/Paint;

    iget-object v2, p0, Lcom/keymouse/tool/RingPicker;->labels:[Ljava/lang/String;

    aget-object v2, v2, v4

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    goto :goto_4d

    .line 392
    :cond_70
    iget-object v1, p0, Lcom/keymouse/tool/RingPicker;->txt:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v1

    .line 393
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

    .line 395
    :cond_8e
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 396
    return-void
.end method

.method private drawSegment(Landroid/graphics/Canvas;IZ)V
    .registers 14

    .prologue
    .line 399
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

    .line 400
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

    .line 401
    iget v2, p0, Lcom/keymouse/tool/RingPicker;->rOut:F

    iget v3, p0, Lcom/keymouse/tool/RingPicker;->rIn:F

    add-float/2addr v2, v3

    const/high16 v3, 0x40000000    # 2.0f

    div-float v6, v2, v3

    .line 402
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 403
    if-eqz p3, :cond_6b

    .line 405
    sget-object v2, Lcom/keymouse/tool/RingPicker;->START:[F

    aget v2, v2, p2

    const/high16 v3, 0x42340000    # 45.0f

    add-float/2addr v2, v3

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v2

    .line 406
    iget v4, p0, Lcom/keymouse/tool/RingPicker;->cx:F

    iget v5, p0, Lcom/keymouse/tool/RingPicker;->rIn:F

    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v8

    double-to-float v7, v8

    mul-float/2addr v5, v7

    add-float/2addr v4, v5

    .line 407
    iget v5, p0, Lcom/keymouse/tool/RingPicker;->cy:F

    iget v7, p0, Lcom/keymouse/tool/RingPicker;->rIn:F

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    mul-float/2addr v2, v7

    add-float/2addr v2, v5

    .line 408
    const v3, 0x3f87ae14    # 1.06f

    const v5, 0x3f87ae14    # 1.06f

    invoke-virtual {p1, v3, v5, v4, v2}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 410
    :cond_6b
    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    .line 411
    sget-object v3, Lcom/keymouse/tool/RingPicker;->START:[F

    aget v3, v3, p2

    const/high16 v4, 0x42b40000    # 90.0f

    const/4 v5, 0x1

    invoke-virtual {v2, v0, v3, v4, v5}, Landroid/graphics/Path;->arcTo(Landroid/graphics/RectF;FFZ)V

    .line 412
    sget-object v0, Lcom/keymouse/tool/RingPicker;->START:[F

    aget v0, v0, p2

    const/high16 v3, 0x42b40000    # 90.0f

    add-float/2addr v0, v3

    const/high16 v3, -0x3d4c0000    # -90.0f

    const/4 v4, 0x0

    invoke-virtual {v2, v1, v0, v3, v4}, Landroid/graphics/Path;->arcTo(Landroid/graphics/RectF;FFZ)V

    .line 413
    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 414
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->fill:Landroid/graphics/Paint;

    sget-object v1, Lcom/keymouse/tool/RingPicker;->COLORS:[I

    aget v1, v1, p2

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 415
    invoke-direct {p0, p3}, Lcom/keymouse/tool/RingPicker;->shadow(Z)V

    .line 416
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 417
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/keymouse/tool/RingPicker;->shadow(Z)V

    .line 420
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->labels:[Ljava/lang/String;

    aget-object v1, v0, p2

    .line 421
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_fa

    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v2, 0x2e80

    if-lt v0, v2, :cond_fa

    const/4 v0, 0x1

    .line 422
    :goto_b3
    iget v2, p0, Lcom/keymouse/tool/RingPicker;->rOut:F

    const v3, 0x3e428f5c    # 0.19f

    mul-float/2addr v3, v2

    .line 423
    if-eqz v0, :cond_fc

    const/high16 v0, 0x3f000000    # 0.5f

    .line 424
    :goto_bd
    iget-object v2, p0, Lcom/keymouse/tool/RingPicker;->txt:Landroid/graphics/Paint;

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 425
    iget-object v2, p0, Lcom/keymouse/tool/RingPicker;->txt:Landroid/graphics/Paint;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 426
    iget-object v2, p0, Lcom/keymouse/tool/RingPicker;->txt:Landroid/graphics/Paint;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v2

    mul-float v4, v0, v3

    sub-float/2addr v2, v4

    .line 427
    const v4, 0x3fc90fdb

    mul-float/2addr v4, v6

    const v5, 0x3f4ccccd    # 0.8f

    mul-float v7, v4, v5

    move v4, v2

    move v5, v3

    .line 428
    :goto_db
    cmpl-float v2, v4, v7

    if-lez v2, :cond_100

    const/high16 v2, 0x41000000    # 8.0f

    cmpl-float v2, v5, v2

    if-lez v2, :cond_100

    .line 429
    const/high16 v2, 0x3f800000    # 1.0f

    sub-float v3, v5, v2

    .line 430
    iget-object v2, p0, Lcom/keymouse/tool/RingPicker;->txt:Landroid/graphics/Paint;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 431
    iget-object v2, p0, Lcom/keymouse/tool/RingPicker;->txt:Landroid/graphics/Paint;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v2

    mul-float v4, v0, v3

    sub-float/2addr v2, v4

    move v4, v2

    move v5, v3

    goto :goto_db

    .line 421
    :cond_fa
    const/4 v0, 0x0

    goto :goto_b3

    .line 423
    :cond_fc
    const v0, 0x3d75c28f    # 0.06f

    goto :goto_bd

    .line 433
    :cond_100
    const/4 v0, 0x3

    if-ne p2, v0, :cond_13f

    const/4 v0, 0x1

    move v3, v0

    .line 434
    :goto_105
    if-eqz v3, :cond_142

    const v0, 0x3eb851ec    # 0.36f

    mul-float/2addr v0, v5

    add-float/2addr v0, v6

    .line 435
    :goto_10c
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

    .line 436
    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    .line 437
    if-eqz v3, :cond_149

    const/high16 v3, 0x43070000    # 135.0f

    const/high16 v6, -0x3d4c0000    # -90.0f

    invoke-virtual {v2, v5, v3, v6}, Landroid/graphics/Path;->addArc(Landroid/graphics/RectF;FF)V

    .line 439
    :goto_12b
    const v3, 0x3fc90fdb

    mul-float/2addr v0, v3

    .line 440
    sub-float/2addr v0, v4

    const/high16 v3, 0x40000000    # 2.0f

    div-float v3, v0, v3

    const/4 v4, 0x0

    iget-object v5, p0, Lcom/keymouse/tool/RingPicker;->txt:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawTextOnPath(Ljava/lang/String;Landroid/graphics/Path;FFLandroid/graphics/Paint;)V

    .line 441
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 442
    return-void

    .line 433
    :cond_13f
    const/4 v0, 0x0

    move v3, v0

    goto :goto_105

    .line 434
    :cond_142
    const v0, 0x3eb851ec    # 0.36f

    mul-float/2addr v0, v5

    sub-float v0, v6, v0

    goto :goto_10c

    .line 438
    :cond_149
    sget-object v3, Lcom/keymouse/tool/RingPicker;->START:[F

    aget v3, v3, p2

    const/high16 v6, 0x42b40000    # 90.0f

    invoke-virtual {v2, v5, v3, v6}, Landroid/graphics/Path;->addArc(Landroid/graphics/RectF;FF)V

    goto :goto_12b
.end method

.method private finalizeTo(ILjava/lang/String;)V
    .registers 10

    .prologue
    const/4 v6, 0x1

    const/4 v1, -0x1

    const/high16 v5, 0x3fc00000    # 1.5f

    const/4 v4, 0x0

    .line 621
    iget-boolean v0, p0, Lcom/keymouse/tool/RingPicker;->done:Z

    if-nez v0, :cond_d

    iget-boolean v0, p0, Lcom/keymouse/tool/RingPicker;->finishPending:Z

    if-eqz v0, :cond_e

    .line 638
    :cond_d
    :goto_d
    return-void

    .line 622
    :cond_e
    iput-boolean v6, p0, Lcom/keymouse/tool/RingPicker;->finishPending:Z

    .line 623
    iput-boolean v4, p0, Lcom/keymouse/tool/RingPicker;->dragging:Z

    .line 624
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/keymouse/tool/RingPicker;->lastAct:J

    .line 625
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u9009\u5b9a\u69fd\u4f4d"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " (\u6765\u6e90: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ")"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/keymouse/tool/RingPicker;->rlog(Ljava/lang/String;)V

    .line 626
    iget-boolean v0, p0, Lcom/keymouse/tool/RingPicker;->rolling:Z

    if-eqz v0, :cond_7c

    move v0, v1

    .line 627
    :goto_43
    iget-boolean v2, p0, Lcom/keymouse/tool/RingPicker;->rolling:Z

    if-nez v2, :cond_72

    .line 628
    iget-object v2, p0, Lcom/keymouse/tool/RingPicker;->tmp:[F

    const/4 v3, 0x0

    aput v3, v2, v4

    .line 629
    iget v2, p0, Lcom/keymouse/tool/RingPicker;->hover:I

    iget-object v3, p0, Lcom/keymouse/tool/RingPicker;->tmp:[F

    invoke-direct {p0, v2, v3}, Lcom/keymouse/tool/RingPicker;->anchorPoint(I[F)V

    .line 630
    iget-object v2, p0, Lcom/keymouse/tool/RingPicker;->tmp:[F

    aget v2, v2, v4

    iget v3, p0, Lcom/keymouse/tool/RingPicker;->bx:F

    sub-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpl-float v2, v2, v5

    if-gtz v2, :cond_71

    iget-object v2, p0, Lcom/keymouse/tool/RingPicker;->tmp:[F

    aget v2, v2, v6

    iget v3, p0, Lcom/keymouse/tool/RingPicker;->by:F

    sub-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpl-float v2, v2, v5

    if-lez v2, :cond_72

    :cond_71
    move v0, v1

    .line 632
    :cond_72
    iget-boolean v1, p0, Lcom/keymouse/tool/RingPicker;->rolling:Z

    if-nez v1, :cond_7f

    if-ne v0, p1, :cond_7f

    .line 633
    invoke-direct {p0}, Lcom/keymouse/tool/RingPicker;->onArrived()V

    goto :goto_d

    .line 626
    :cond_7c
    iget v0, p0, Lcom/keymouse/tool/RingPicker;->hover:I

    goto :goto_43

    .line 636
    :cond_7f
    invoke-direct {p0, v0, p1, p2}, Lcom/keymouse/tool/RingPicker;->startRoll(IILjava/lang/String;)V

    .line 637
    iput p1, p0, Lcom/keymouse/tool/RingPicker;->rTo:I

    goto :goto_d
.end method

.method private followFinger(FF)V
    .registers 11

    .prologue
    .line 708
    iget v0, p0, Lcom/keymouse/tool/RingPicker;->cx:F

    sub-float v1, p1, v0

    iget v0, p0, Lcom/keymouse/tool/RingPicker;->cy:F

    sub-float v0, p2, v0

    .line 709
    mul-float v2, v1, v1

    mul-float v3, v0, v0

    add-float/2addr v2, v3

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    double-to-float v2, v2

    .line 710
    iget v3, p0, Lcom/keymouse/tool/RingPicker;->rOut:F

    const v4, 0x3f7851ec    # 0.97f

    mul-float/2addr v3, v4

    .line 711
    cmpl-float v4, v2, v3

    if-lez v4, :cond_21

    .line 712
    mul-float/2addr v1, v3

    div-float/2addr v1, v2

    .line 713
    mul-float/2addr v0, v3

    div-float/2addr v0, v2

    .line 715
    :cond_21
    iget v2, p0, Lcom/keymouse/tool/RingPicker;->bx:F

    iget v3, p0, Lcom/keymouse/tool/RingPicker;->by:F

    .line 716
    iget v4, p0, Lcom/keymouse/tool/RingPicker;->cx:F

    add-float/2addr v1, v4

    iput v1, p0, Lcom/keymouse/tool/RingPicker;->bx:F

    .line 717
    iget v1, p0, Lcom/keymouse/tool/RingPicker;->cy:F

    add-float/2addr v0, v1

    iput v0, p0, Lcom/keymouse/tool/RingPicker;->by:F

    .line 718
    iget v0, p0, Lcom/keymouse/tool/RingPicker;->bx:F

    sub-float/2addr v0, v2

    iget v1, p0, Lcom/keymouse/tool/RingPicker;->by:F

    sub-float/2addr v1, v3

    .line 719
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

    .line 720
    invoke-direct {p0, p1, p2}, Lcom/keymouse/tool/RingPicker;->slotAt(FF)I

    move-result v0

    .line 721
    if-ltz v0, :cond_74

    iget v1, p0, Lcom/keymouse/tool/RingPicker;->hover:I

    if-eq v0, v1, :cond_74

    .line 722
    iput v0, p0, Lcom/keymouse/tool/RingPicker;->hover:I

    .line 723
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

    .line 725
    :cond_74
    invoke-virtual {p0}, Lcom/keymouse/tool/RingPicker;->invalidate()V

    .line 726
    return-void

    .line 719
    :cond_78
    const/high16 v0, -0x40800000    # -1.0f

    goto :goto_4e
.end method

.method private hapticOff()Z
    .registers 3

    .prologue
    .line 557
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
    .line 310
    :try_start_0
    const-string v0, "android.view.PointerIcon"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 311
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

    .line 312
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

    .line 313
    const-string v0, "\u7cfb\u7edf\u7bad\u5934: \u5df2\u5bf9\u5706\u73af\u7a97\u53e3\u8bbe\u4e3a\u4e0d\u663e\u793a"

    invoke-direct {p0, v0}, Lcom/keymouse/tool/RingPicker;->rlog(Ljava/lang/String;)V
    :try_end_4a
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_4a} :catch_4b

    .line 317
    :goto_4a
    return-void

    .line 314
    :catch_4b
    move-exception v0

    .line 315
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

.method private initVib()V
    .registers 9

    .prologue
    const/4 v7, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 561
    sget-object v0, Lcom/keymouse/tool/RingPicker;->sVib:Ljava/lang/Object;

    if-eqz v0, :cond_8

    .line 587
    :goto_7
    return-void

    .line 563
    :cond_8
    :try_start_8
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->app:Landroid/content/Context;

    const-string v3, "vibrator"

    invoke-virtual {v0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    sput-object v0, Lcom/keymouse/tool/RingPicker;->sVib:Ljava/lang/Object;

    .line 565
    new-instance v0, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v0}, Landroid/media/AudioAttributes$Builder;-><init>()V

    const/4 v3, 0x4

    invoke-virtual {v0, v3}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v0

    const/4 v3, 0x4

    .line 566
    invoke-virtual {v0, v3}, Landroid/media/AudioAttributes$Builder;->setContentType(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v0

    sput-object v0, Lcom/keymouse/tool/RingPicker;->sAttrs:Landroid/media/AudioAttributes;
    :try_end_27
    .catch Ljava/lang/Throwable; {:try_start_8 .. :try_end_27} :catch_9c

    .line 568
    :try_start_27
    const-string v0, "android.os.VibrationEffect"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 569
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

    .line 570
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

    .line 578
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

    .line 582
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

    .line 583
    :catch_9c
    move-exception v0

    .line 584
    sput-object v7, Lcom/keymouse/tool/RingPicker;->sVib:Ljava/lang/Object;

    .line 585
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

    .line 571
    :catch_b7
    move-exception v0

    .line 572
    const/4 v3, 0x0

    :try_start_b9
    sput-object v3, Lcom/keymouse/tool/RingPicker;->sOneShot:Ljava/lang/reflect/Method;

    .line 573
    const/4 v3, 0x0

    sput-object v3, Lcom/keymouse/tool/RingPicker;->sVibEff:Ljava/lang/reflect/Method;

    .line 574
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

    .line 578
    goto :goto_66

    .line 579
    :catch_d7
    move-exception v0

    move v3, v2

    goto :goto_67

    :cond_da
    move v0, v2

    .line 582
    goto :goto_77

    :cond_dc
    move v1, v2

    goto :goto_8f
.end method

.method private static join([I)Ljava/lang/String;
    .registers 3

    .prologue
    .line 767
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

    .line 299
    packed-switch p0, :pswitch_data_68

    .line 303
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

    .line 300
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

    .line 301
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

    .line 302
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

    .line 299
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

    .line 89
    and-int/lit8 v0, p0, 0x1

    if-nez v0, :cond_15

    move v0, v1

    :goto_7
    move v3, v1

    move v2, v1

    .line 91
    :goto_9
    if-ge v3, v6, :cond_17

    sget-object v4, Lcom/keymouse/tool/RingPicker;->ORDER:[I

    aget v4, v4, v3

    if-ne v4, v0, :cond_12

    move v2, v3

    :cond_12
    add-int/lit8 v3, v3, 0x1

    goto :goto_9

    .line 89
    :cond_15
    const/4 v0, 0x1

    goto :goto_7

    .line 92
    :cond_17
    const/4 v0, 0x5

    new-array v0, v0, [I

    .line 93
    const/4 v3, -0x1

    aput v3, v0, v1

    .line 94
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

    .line 95
    :cond_2e
    return-object v0
.end method

.method private onArrived()V
    .registers 5

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 641
    iput-boolean v0, p0, Lcom/keymouse/tool/RingPicker;->finishPending:Z

    .line 642
    iput-boolean v1, p0, Lcom/keymouse/tool/RingPicker;->done:Z

    .line 643
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/keymouse/tool/RingPicker;->doneAt:J

    .line 644
    iget v0, p0, Lcom/keymouse/tool/RingPicker;->rTo:I

    .line 645
    iput v0, p0, Lcom/keymouse/tool/RingPicker;->hover:I

    .line 646
    iput v0, p0, Lcom/keymouse/tool/RingPicker;->sel:I

    .line 647
    invoke-virtual {p0}, Lcom/keymouse/tool/RingPicker;->invalidate()V

    .line 648
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5230\u4f4d: \u957f\u9707 260ms\uff0c\u4fdd\u5b58\u65b9\u5411\u503c="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/keymouse/tool/RingPicker;->values:[I

    aget v2, v2, v0

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/keymouse/tool/RingPicker;->rlog(Ljava/lang/String;)V

    .line 649
    const/16 v1, 0x104

    const/16 v2, 0xff

    const-string v3, "\u9009\u5b9a"

    invoke-direct {p0, v1, v2, v3}, Lcom/keymouse/tool/RingPicker;->buzz(IILjava/lang/String;)V

    .line 651
    :try_start_38
    new-instance v1, Ljava/io/FileOutputStream;

    iget-object v2, p0, Lcom/keymouse/tool/RingPicker;->rotPath:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    .line 652
    iget-object v2, p0, Lcom/keymouse/tool/RingPicker;->values:[I

    aget v2, v2, v0

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/FileOutputStream;->write([B)V

    .line 653
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    .line 654
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/keymouse/tool/RingPicker;->rotPath:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Ljava/io/File;->setReadable(ZZ)Z

    .line 655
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
    :try_end_83
    .catch Ljava/lang/Throwable; {:try_start_38 .. :try_end_83} :catch_84

    .line 659
    :goto_83
    return-void

    .line 656
    :catch_84
    move-exception v0

    .line 657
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

    goto :goto_83
.end method

.method static parseCmd(Ljava/lang/String;)[J
    .registers 7

    .prologue
    const/4 v0, 0x0

    .line 134
    if-nez p0, :cond_4

    .line 140
    :cond_3
    :goto_3
    return-object v0

    .line 135
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    const-string v2, "\\s+"

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 136
    array-length v1, v2

    const/4 v3, 0x4

    if-lt v1, v3, :cond_3

    .line 138
    const/4 v1, 0x4

    :try_start_13
    new-array v1, v1, [J

    const/4 v3, 0x0

    const/4 v4, 0x0

    aget-object v4, v2, v4

    invoke-static {v4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v4

    aput-wide v4, v1, v3

    const/4 v3, 0x1

    const/4 v4, 0x1

    aget-object v4, v2, v4

    invoke-static {v4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v4

    aput-wide v4, v1, v3

    const/4 v3, 0x2

    const/4 v4, 0x2

    aget-object v4, v2, v4

    invoke-static {v4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v4

    aput-wide v4, v1, v3

    const/4 v3, 0x3

    const/4 v4, 0x3

    aget-object v2, v2, v4

    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v4

    aput-wide v4, v1, v3
    :try_end_3d
    .catch Ljava/lang/Throwable; {:try_start_13 .. :try_end_3d} :catch_3f

    move-object v0, v1

    goto :goto_3

    .line 139
    :catch_3f
    move-exception v1

    goto :goto_3
.end method

.method static pathPoint(IIFFFF[F)V
    .registers 16

    .prologue
    const/4 v8, 0x0

    const/high16 v7, 0x43b40000    # 360.0f

    const/4 v6, 0x1

    .line 114
    if-nez p0, :cond_38

    move v3, p3

    .line 115
    :goto_7
    if-nez p0, :cond_4a

    move v2, p4

    .line 116
    :goto_a
    if-nez p1, :cond_5c

    move v1, p3

    .line 117
    :goto_d
    if-nez p1, :cond_6e

    move v0, p4

    .line 118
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

    .line 119
    :cond_27
    sget-object v0, Lcom/keymouse/tool/RingPicker;->AXIS:[F

    aget v1, v0, p0

    sget-object v0, Lcom/keymouse/tool/RingPicker;->AXIS:[F

    aget v0, v0, p1

    .line 120
    sub-float/2addr v0, v1

    .line 121
    :goto_30
    const/high16 v2, 0x43340000    # 180.0f

    cmpl-float v2, v0, v2

    if-lez v2, :cond_7f

    sub-float/2addr v0, v7

    goto :goto_30

    .line 114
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

    .line 115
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

    .line 116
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

    .line 117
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

    .line 122
    :cond_7f
    :goto_7f
    const/high16 v2, -0x3ccc0000    # -180.0f

    cmpg-float v2, v0, v2

    if-gez v2, :cond_87

    add-float/2addr v0, v7

    goto :goto_7f

    .line 123
    :cond_87
    mul-float/2addr v0, p2

    add-float/2addr v0, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v0

    .line 124
    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    double-to-float v2, v2

    mul-float/2addr v2, p5

    add-float/2addr v2, p3

    aput v2, p6, v8

    .line 125
    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    double-to-float v0, v0

    mul-float/2addr v0, p5

    add-float/2addr v0, p4

    aput v0, p6, v6

    .line 130
    :goto_a0
    return-void

    .line 128
    :cond_a1
    sub-float/2addr v1, v3

    mul-float/2addr v1, p2

    add-float/2addr v1, v3

    aput v1, p6, v8

    .line 129
    sub-float/2addr v0, v2

    mul-float/2addr v0, p2

    add-float/2addr v0, v2

    aput v0, p6, v6

    goto :goto_a0
.end method

.method private pollCmd()V
    .registers 11

    .prologue
    const-wide/16 v8, 0x0

    const/4 v7, 0x2

    const/4 v6, 0x1

    .line 539
    iget-wide v0, p0, Lcom/keymouse/tool/RingPicker;->gen:J

    cmp-long v0, v0, v8

    if-eqz v0, :cond_e

    iget-boolean v0, p0, Lcom/keymouse/tool/RingPicker;->done:Z

    if-eqz v0, :cond_f

    .line 552
    :cond_e
    :goto_e
    return-void

    .line 540
    :cond_f
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/keymouse/tool/RingPicker;->cmdPath:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/keymouse/tool/RingPicker;->readFirstLine(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/keymouse/tool/RingPicker;->parseCmd(Ljava/lang/String;)[J

    move-result-object v0

    .line 541
    if-eqz v0, :cond_e

    const/4 v1, 0x0

    aget-wide v2, v0, v1

    iget-wide v4, p0, Lcom/keymouse/tool/RingPicker;->gen:J

    cmp-long v1, v2, v4

    if-nez v1, :cond_e

    .line 542
    aget-wide v2, v0, v7

    const-wide/16 v4, 0x2

    cmp-long v1, v2, v4

    if-nez v1, :cond_3c

    .line 543
    const-string v0, "\u5b88\u62a4\u8fdb\u7a0b\u901a\u77e5\u53d6\u6d88(\u6309\u4e86\u5176\u5b83\u952e/\u8fd4\u56de\u952e/\u9f20\u6807\u5173\u95ed/\u8d85\u65f6)"

    invoke-direct {p0, v0}, Lcom/keymouse/tool/RingPicker;->rlog(Ljava/lang/String;)V

    .line 544
    const-string v0, "\u5b88\u62a4\u8fdb\u7a0b\u53d6\u6d88"

    invoke-direct {p0, v0}, Lcom/keymouse/tool/RingPicker;->close(Ljava/lang/String;)V

    goto :goto_e

    .line 547
    :cond_3c
    aget-wide v2, v0, v7

    const-wide/16 v4, 0x1

    cmp-long v1, v2, v4

    if-nez v1, :cond_e

    aget-wide v2, v0, v6

    cmp-long v1, v2, v8

    if-ltz v1, :cond_e

    aget-wide v2, v0, v6

    const-wide/16 v4, 0x4

    cmp-long v1, v2, v4

    if-gtz v1, :cond_e

    .line 548
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/keymouse/tool/RingPicker;->lastAct:J

    .line 549
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u6536\u5230\u65b9\u5411\u952e\u9009\u62e9: \u69fd\u4f4d"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    aget-wide v2, v0, v6

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/keymouse/tool/RingPicker;->rlog(Ljava/lang/String;)V

    .line 550
    aget-wide v0, v0, v6

    long-to-int v0, v0

    const-string v1, "\u65b9\u5411\u952e"

    invoke-direct {p0, v0, v1}, Lcom/keymouse/tool/RingPicker;->finalizeTo(ILjava/lang/String;)V

    goto :goto_e
.end method

.method private static readFirstLine(Ljava/io/File;)Ljava/lang/String;
    .registers 6

    .prologue
    const/4 v1, 0x0

    .line 740
    :try_start_1
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 741
    const/16 v2, 0x40

    new-array v2, v2, [B

    .line 742
    invoke-virtual {v0, v2}, Ljava/io/FileInputStream;->read([B)I

    move-result v3

    .line 743
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    .line 744
    if-gtz v3, :cond_15

    move-object v0, v1

    .line 749
    :cond_14
    :goto_14
    return-object v0

    .line 745
    :cond_15
    new-instance v0, Ljava/lang/String;

    const/4 v4, 0x0

    invoke-direct {v0, v2, v4, v3}, Ljava/lang/String;-><init>([BII)V

    .line 746
    const/16 v2, 0xa

    invoke-virtual {v0, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    .line 747
    if-ltz v2, :cond_14

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    :try_end_27
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_27} :catch_29

    move-result-object v0

    goto :goto_14

    .line 748
    :catch_29
    move-exception v0

    move-object v0, v1

    .line 749
    goto :goto_14
.end method

.method private rlog(Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 771
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->app:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/keymouse/tool/RingPicker;->rlogTo(Ljava/io/File;Ljava/lang/String;)V

    .line 772
    return-void
.end method

.method private static rlogTo(Ljava/io/File;Ljava/lang/String;)V
    .registers 6

    .prologue
    .line 776
    :try_start_0
    new-instance v0, Ljava/io/FileOutputStream;

    new-instance v1, Ljava/io/File;

    const-string v2, "keymouse.log"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    .line 777
    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v2, "HH:mm:ss"

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v1, v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    invoke-virtual {v1, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    .line 778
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

    .line 779
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_4e
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_4e} :catch_4f

    .line 783
    :goto_4e
    return-void

    .line 780
    :catch_4f
    move-exception v0

    goto :goto_4e
.end method

.method private shadow(Z)V
    .registers 7

    .prologue
    .line 369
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

    .line 371
    :goto_16
    return-void

    .line 370
    :cond_17
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->fill:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->clearShadowLayer()V

    goto :goto_16
.end method

.method public static show(Landroid/content/Context;Z)Z
    .registers 26

    .prologue
    .line 189
    const-wide/16 v10, 0x0

    .line 190
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    if-eqz v4, :cond_ad

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v6

    .line 191
    :goto_c
    invoke-virtual {v6}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v12

    .line 193
    :try_start_10
    invoke-static {}, Lcom/keymouse/tool/RingPicker;->dismiss()V

    .line 194
    new-instance v4, Ljava/io/File;

    const-string v5, "keymouse_ring_cmd"

    invoke-direct {v4, v12, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v4}, Lcom/keymouse/tool/RingPicker;->readFirstLine(Ljava/io/File;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/keymouse/tool/RingPicker;->parseCmd(Ljava/lang/String;)[J

    move-result-object v7

    .line 195
    const-wide/16 v14, -0x1

    const-wide/16 v8, -0x1

    const-wide/16 v4, 0x0

    .line 196
    if-eqz v7, :cond_1b6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v16

    const/4 v13, 0x0

    aget-wide v18, v7, v13

    sub-long v16, v16, v18

    invoke-static/range {v16 .. v17}, Ljava/lang/Math;->abs(J)J

    move-result-wide v16

    const-wide/16 v18, 0x4e20

    cmp-long v13, v16, v18

    if-gez v13, :cond_1b6

    .line 197
    const/4 v4, 0x0

    aget-wide v10, v7, v4

    .line 198
    const/4 v4, 0x1

    aget-wide v8, v7, v4

    .line 199
    const/4 v4, 0x2

    aget-wide v4, v7, v4

    .line 200
    const/4 v13, 0x3

    aget-wide v14, v7, v13

    move-wide/from16 v20, v4

    move-wide/from16 v22, v8

    .line 202
    :goto_4d
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "show: \u5b88\u62a4\u8fdb\u7a0b\u53c2\u4e0e="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-wide/16 v8, 0x0

    cmp-long v4, v10, v8

    if-eqz v4, :cond_b1

    const/4 v4, 0x1

    :goto_5f
    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " gen="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " \u547d\u4ee4\u6587\u4ef6 pos="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    move-wide/from16 v0, v22

    invoke-virtual {v4, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " fin="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    move-wide/from16 v0, v20

    invoke-virtual {v4, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " rot="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v12, v4}, Lcom/keymouse/tool/RingPicker;->rlogTo(Ljava/io/File;Ljava/lang/String;)V

    .line 203
    const-wide/16 v4, 0x0

    cmp-long v4, v10, v4

    if-eqz v4, :cond_b3

    const-wide/16 v4, 0x2

    cmp-long v4, v20, v4

    if-nez v4, :cond_b3

    .line 204
    const-string v4, "show: \u5b88\u62a4\u8fdb\u7a0b\u5df2\u53d6\u6d88\u672c\u6b21\u5706\u73af\uff0c\u4e0d\u5f39\u51fa"

    invoke-static {v12, v4}, Lcom/keymouse/tool/RingPicker;->rlogTo(Ljava/io/File;Ljava/lang/String;)V

    .line 205
    const/4 v4, 0x0

    invoke-static {v12, v10, v11, v4}, Lcom/keymouse/tool/RingPicker;->writeState(Ljava/io/File;JI)V

    .line 206
    const/4 v4, 0x1

    .line 231
    :goto_ac
    return v4

    :cond_ad
    move-object/from16 v6, p0

    .line 190
    goto/16 :goto_c

    .line 202
    :cond_b1
    const/4 v4, 0x0

    goto :goto_5f

    .line 208
    :cond_b3
    const-string v4, "window"

    invoke-virtual {v6, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/WindowManager;

    .line 209
    invoke-interface {v4}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v5

    .line 210
    new-instance v16, Landroid/graphics/Point;

    invoke-direct/range {v16 .. v16}, Landroid/graphics/Point;-><init>()V

    .line 211
    move-object/from16 v0, v16

    invoke-virtual {v5, v0}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    .line 212
    move-object/from16 v0, v16

    iget v7, v0, Landroid/graphics/Point;->x:I

    if-lez v7, :cond_d5

    move-object/from16 v0, v16

    iget v7, v0, Landroid/graphics/Point;->y:I

    if-gtz v7, :cond_116

    :cond_d5
    new-instance v4, Ljava/lang/IllegalStateException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u5c4f\u5e55\u5c3a\u5bf8\u65e0\u6548 "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    move-object/from16 v0, v16

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v4
    :try_end_f0
    .catch Ljava/lang/Throwable; {:try_start_10 .. :try_end_f0} :catch_f0

    .line 227
    :catch_f0
    move-exception v4

    .line 228
    const/4 v5, 0x0

    sput-object v5, Lcom/keymouse/tool/RingPicker;->sRing:Lcom/keymouse/tool/RingPicker;

    .line 229
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "show \u5931\u8d25\uff0c\u9000\u56de\u65e7\u63d0\u793a: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v12, v4}, Lcom/keymouse/tool/RingPicker;->rlogTo(Ljava/io/File;Ljava/lang/String;)V

    .line 230
    const-wide/16 v4, 0x0

    cmp-long v4, v10, v4

    if-eqz v4, :cond_114

    const/4 v4, 0x0

    invoke-static {v12, v10, v11, v4}, Lcom/keymouse/tool/RingPicker;->writeState(Ljava/io/File;JI)V

    .line 231
    :cond_114
    const/4 v4, 0x0

    goto :goto_ac

    .line 213
    :cond_116
    :try_start_116
    invoke-virtual {v5}, Landroid/view/Display;->getRotation()I

    move-result v5

    .line 214
    const-wide/16 v8, 0x0

    cmp-long v7, v14, v8

    if-ltz v7, :cond_1b3

    const-wide/16 v8, 0x3

    cmp-long v7, v14, v8

    if-gtz v7, :cond_1b3

    long-to-int v9, v14

    .line 215
    :goto_127
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "show: \u5c4f\u5e55 "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    move-object/from16 v0, v16

    iget v8, v0, Landroid/graphics/Point;->x:I

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "x"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    move-object/from16 v0, v16

    iget v8, v0, Landroid/graphics/Point;->y:I

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " Display.getRotation="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, " \u91c7\u7528\u65b9\u5411="

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, " \u5e03\u5c40(\u4e0a\u53f3\u4e0b\u5de6)="

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {v9}, Lcom/keymouse/tool/RingPicker;->layout(I)[I

    move-result-object v7

    invoke-static {v7}, Lcom/keymouse/tool/RingPicker;->join([I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v12, v5}, Lcom/keymouse/tool/RingPicker;->rlogTo(Ljava/io/File;Ljava/lang/String;)V

    .line 216
    new-instance v5, Lcom/keymouse/tool/RingPicker;

    move-object/from16 v0, v16

    iget v7, v0, Landroid/graphics/Point;->x:I

    move-object/from16 v0, v16

    iget v8, v0, Landroid/graphics/Point;->y:I

    invoke-direct/range {v5 .. v12}, Lcom/keymouse/tool/RingPicker;-><init>(Landroid/content/Context;IIIJLjava/io/File;)V

    .line 218
    new-instance v13, Landroid/view/WindowManager$LayoutParams;

    move-object/from16 v0, v16

    iget v14, v0, Landroid/graphics/Point;->x:I

    move-object/from16 v0, v16

    iget v15, v0, Landroid/graphics/Point;->y:I

    const/16 v16, 0x7f6

    const/16 v17, 0x328

    const/16 v18, -0x3

    invoke-direct/range {v13 .. v18}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 219
    const/16 v6, 0x33

    iput v6, v13, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 220
    const-string v6, "keymouse-ring"

    invoke-virtual {v13, v6}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    .line 221
    invoke-interface {v4, v5, v13}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 222
    sput-object v4, Lcom/keymouse/tool/RingPicker;->sWm:Landroid/view/WindowManager;

    .line 223
    sput-object v5, Lcom/keymouse/tool/RingPicker;->sRing:Lcom/keymouse/tool/RingPicker;

    .line 224
    const/4 v4, 0x1

    invoke-static {v12, v10, v11, v4}, Lcom/keymouse/tool/RingPicker;->writeState(Ljava/io/File;JI)V

    .line 225
    move-wide/from16 v0, v22

    move-wide/from16 v2, v20

    invoke-direct {v5, v0, v1, v2, v3}, Lcom/keymouse/tool/RingPicker;->start(JJ)V
    :try_end_1b0
    .catch Ljava/lang/Throwable; {:try_start_116 .. :try_end_1b0} :catch_f0

    .line 226
    const/4 v4, 0x1

    goto/16 :goto_ac

    :cond_1b3
    move v9, v5

    .line 214
    goto/16 :goto_127

    :cond_1b6
    move-wide/from16 v20, v4

    move-wide/from16 v22, v8

    goto/16 :goto_4d
.end method

.method private slotAt(FF)I
    .registers 9

    .prologue
    .line 352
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
    .line 100
    sub-float v0, p0, p2

    sub-float v1, p1, p3

    .line 101
    mul-float v2, v0, v0

    mul-float v3, v1, v1

    add-float/2addr v2, v3

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    .line 102
    const v4, 0x3f8a3d71    # 1.08f

    mul-float/2addr v4, p4

    float-to-double v4, v4

    cmpl-double v4, v2, v4

    if-lez v4, :cond_19

    const/4 v0, -0x1

    .line 109
    :goto_18
    return v0

    .line 103
    :cond_19
    float-to-double v4, p5

    cmpg-double v2, v2, v4

    if-gtz v2, :cond_20

    const/4 v0, 0x0

    goto :goto_18

    .line 104
    :cond_20
    float-to-double v2, v1

    float-to-double v0, v0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v0

    .line 105
    const-wide/16 v2, 0x0

    cmpg-double v2, v0, v2

    if-gez v2, :cond_36

    const-wide v2, 0x4076800000000000L    # 360.0

    add-double/2addr v0, v2

    .line 106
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

    .line 107
    :cond_4a
    const-wide v2, 0x4060e00000000000L    # 135.0

    cmpg-double v2, v0, v2

    if-gez v2, :cond_55

    const/4 v0, 0x3

    goto :goto_18

    .line 108
    :cond_55
    const-wide v2, 0x406c200000000000L    # 225.0

    cmpg-double v0, v0, v2

    if-gez v0, :cond_60

    const/4 v0, 0x4

    goto :goto_18

    .line 109
    :cond_60
    const/4 v0, 0x1

    goto :goto_18
.end method

.method private start(JJ)V
    .registers 10

    .prologue
    .line 320
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/keymouse/tool/RingPicker;->lastAct:J

    .line 321
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5706\u73af\u5df2\u663e\u793a: \u7403\u5728\u69fd\u4f4d"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/keymouse/tool/RingPicker;->hover:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "(\u4fdd\u5b58\u7684\u65b9\u5411\u503c="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/keymouse/tool/RingPicker;->values:[I

    iget v2, p0, Lcom/keymouse/tool/RingPicker;->sel:I

    aget v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ") \u5706\u73af\u534a\u5f84="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/keymouse/tool/RingPicker;->rOut:F

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "px"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/keymouse/tool/RingPicker;->rlog(Ljava/lang/String;)V

    .line 322
    sget-object v0, Lcom/keymouse/tool/RingPicker;->H:Landroid/os/Handler;

    iget-object v1, p0, Lcom/keymouse/tool/RingPicker;->loop:Ljava/lang/Runnable;

    const-wide/16 v2, 0x1e

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 323
    const-wide/16 v0, 0x1

    cmp-long v0, p3, v0

    if-nez v0, :cond_7e

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-ltz v0, :cond_7e

    const-wide/16 v0, 0x4

    cmp-long v0, p1, v0

    if-gtz v0, :cond_7e

    .line 324
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u663e\u793a\u524d\u5b88\u62a4\u8fdb\u7a0b\u5df2\u6536\u5230\u65b9\u5411\u952e pos="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\uff0c\u7acb\u5373\u9009\u5b9a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/keymouse/tool/RingPicker;->rlog(Ljava/lang/String;)V

    .line 325
    long-to-int v0, p1

    const-string v1, "\u65b9\u5411\u952e(\u663e\u793a\u524d)"

    invoke-direct {p0, v0, v1}, Lcom/keymouse/tool/RingPicker;->finalizeTo(ILjava/lang/String;)V

    .line 327
    :cond_7e
    return-void
.end method

.method private startRoll(IILjava/lang/String;)V
    .registers 11

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 465
    iput p1, p0, Lcom/keymouse/tool/RingPicker;->rFrom:I

    .line 466
    iput p2, p0, Lcom/keymouse/tool/RingPicker;->rTo:I

    .line 467
    iget v0, p0, Lcom/keymouse/tool/RingPicker;->bx:F

    iput v0, p0, Lcom/keymouse/tool/RingPicker;->rsx:F

    .line 468
    iget v0, p0, Lcom/keymouse/tool/RingPicker;->by:F

    iput v0, p0, Lcom/keymouse/tool/RingPicker;->rsy:F

    .line 469
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    iput-wide v4, p0, Lcom/keymouse/tool/RingPicker;->rT0:J

    .line 470
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->tmp:[F

    const/4 v3, 0x0

    aput v3, v0, v2

    .line 471
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->tmp:[F

    invoke-direct {p0, p2, v0}, Lcom/keymouse/tool/RingPicker;->anchorPoint(I[F)V

    .line 473
    if-ltz p1, :cond_ca

    .line 475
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

    .line 476
    :goto_38
    if-eqz v0, :cond_b3

    const v0, 0x3fc90fdb

    iget v2, p0, Lcom/keymouse/tool/RingPicker;->ra:F

    mul-float/2addr v0, v2

    .line 480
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

    .line 481
    const/high16 v2, 0x3f800000    # 1.0f

    cmpg-float v0, v0, v2

    if-gez v0, :cond_60

    iput v1, p0, Lcom/keymouse/tool/RingPicker;->rDur:I

    .line 482
    :cond_60
    iput-boolean v1, p0, Lcom/keymouse/tool/RingPicker;->rolling:Z

    .line 483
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

    .line 484
    sget-object v0, Lcom/keymouse/tool/RingPicker;->H:Landroid/os/Handler;

    iget-object v1, p0, Lcom/keymouse/tool/RingPicker;->loop:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 485
    sget-object v0, Lcom/keymouse/tool/RingPicker;->H:Landroid/os/Handler;

    iget-object v1, p0, Lcom/keymouse/tool/RingPicker;->loop:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 486
    return-void

    :cond_b1
    move v0, v2

    .line 475
    goto :goto_38

    .line 476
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

    .line 478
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

    .line 483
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
    .line 489
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v8

    .line 490
    iget-boolean v0, p0, Lcom/keymouse/tool/RingPicker;->rolling:Z

    if-eqz v0, :cond_e2

    .line 491
    const/high16 v0, 0x3f800000    # 1.0f

    iget-wide v2, p0, Lcom/keymouse/tool/RingPicker;->rT0:J

    sub-long v2, v8, v2

    long-to-float v1, v2

    iget v2, p0, Lcom/keymouse/tool/RingPicker;->rDur:I

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v7

    .line 492
    mul-float v0, v7, v7

    const/high16 v1, 0x40400000    # 3.0f

    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v2, v7

    sub-float/2addr v1, v2

    mul-float v2, v0, v1

    .line 493
    iget v10, p0, Lcom/keymouse/tool/RingPicker;->bx:F

    iget v11, p0, Lcom/keymouse/tool/RingPicker;->by:F

    .line 494
    iget v0, p0, Lcom/keymouse/tool/RingPicker;->rFrom:I

    if-ltz v0, :cond_10d

    .line 495
    iget v0, p0, Lcom/keymouse/tool/RingPicker;->rFrom:I

    iget v1, p0, Lcom/keymouse/tool/RingPicker;->rTo:I

    iget v3, p0, Lcom/keymouse/tool/RingPicker;->cx:F

    iget v4, p0, Lcom/keymouse/tool/RingPicker;->cy:F

    iget v5, p0, Lcom/keymouse/tool/RingPicker;->ra:F

    iget-object v6, p0, Lcom/keymouse/tool/RingPicker;->tmp:[F

    invoke-static/range {v0 .. v6}, Lcom/keymouse/tool/RingPicker;->pathPoint(IIFFFF[F)V

    .line 503
    :goto_38
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->tmp:[F

    const/4 v1, 0x0

    aget v0, v0, v1

    iput v0, p0, Lcom/keymouse/tool/RingPicker;->bx:F

    .line 504
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->tmp:[F

    const/4 v1, 0x1

    aget v0, v0, v1

    iput v0, p0, Lcom/keymouse/tool/RingPicker;->by:F

    .line 505
    iget v0, p0, Lcom/keymouse/tool/RingPicker;->bx:F

    sub-float/2addr v0, v10

    iget v1, p0, Lcom/keymouse/tool/RingPicker;->by:F

    sub-float/2addr v1, v11

    .line 506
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

    if-ltz v0, :cond_13e

    const/high16 v0, 0x3f800000    # 1.0f

    :goto_65
    mul-float/2addr v0, v3

    add-float/2addr v0, v2

    iput v0, p0, Lcom/keymouse/tool/RingPicker;->rollAngle:F

    .line 507
    iget v0, p0, Lcom/keymouse/tool/RingPicker;->bx:F

    iget v1, p0, Lcom/keymouse/tool/RingPicker;->by:F

    invoke-direct {p0, v0, v1}, Lcom/keymouse/tool/RingPicker;->slotAt(FF)I

    move-result v0

    .line 508
    if-ltz v0, :cond_8f

    iget v1, p0, Lcom/keymouse/tool/RingPicker;->hover:I

    if-eq v0, v1, :cond_8f

    .line 509
    iput v0, p0, Lcom/keymouse/tool/RingPicker;->hover:I

    .line 510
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

    .line 512
    :cond_8f
    invoke-virtual {p0}, Lcom/keymouse/tool/RingPicker;->invalidate()V

    .line 513
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v0, v7, v0

    if-ltz v0, :cond_e2

    .line 514
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/keymouse/tool/RingPicker;->rolling:Z

    .line 515
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->tmp:[F

    const/4 v1, 0x0

    const/4 v2, 0x0

    aput v2, v0, v1

    .line 516
    iget v0, p0, Lcom/keymouse/tool/RingPicker;->rTo:I

    iget-object v1, p0, Lcom/keymouse/tool/RingPicker;->tmp:[F

    invoke-direct {p0, v0, v1}, Lcom/keymouse/tool/RingPicker;->anchorPoint(I[F)V

    .line 517
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->tmp:[F

    const/4 v1, 0x0

    aget v0, v0, v1

    iput v0, p0, Lcom/keymouse/tool/RingPicker;->bx:F

    .line 518
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->tmp:[F

    const/4 v1, 0x1

    aget v0, v0, v1

    iput v0, p0, Lcom/keymouse/tool/RingPicker;->by:F

    .line 519
    iget v0, p0, Lcom/keymouse/tool/RingPicker;->hover:I

    iget v1, p0, Lcom/keymouse/tool/RingPicker;->rTo:I

    if-eq v0, v1, :cond_c0

    iget v0, p0, Lcom/keymouse/tool/RingPicker;->rTo:I

    iput v0, p0, Lcom/keymouse/tool/RingPicker;->hover:I

    .line 520
    :cond_c0
    invoke-virtual {p0}, Lcom/keymouse/tool/RingPicker;->invalidate()V

    .line 521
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

    .line 522
    iget-boolean v0, p0, Lcom/keymouse/tool/RingPicker;->finishPending:Z

    if-eqz v0, :cond_e2

    invoke-direct {p0}, Lcom/keymouse/tool/RingPicker;->onArrived()V

    .line 525
    :cond_e2
    iget-wide v0, p0, Lcom/keymouse/tool/RingPicker;->lastPoll:J

    sub-long v0, v8, v0

    const-wide/16 v2, 0x1e

    cmp-long v0, v0, v2

    if-ltz v0, :cond_f1

    .line 526
    iput-wide v8, p0, Lcom/keymouse/tool/RingPicker;->lastPoll:J

    .line 527
    invoke-direct {p0}, Lcom/keymouse/tool/RingPicker;->pollCmd()V

    .line 529
    :cond_f1
    iget-boolean v0, p0, Lcom/keymouse/tool/RingPicker;->done:Z

    if-eqz v0, :cond_142

    iget-boolean v0, p0, Lcom/keymouse/tool/RingPicker;->rolling:Z

    if-nez v0, :cond_142

    iget-boolean v0, p0, Lcom/keymouse/tool/RingPicker;->finishPending:Z

    if-nez v0, :cond_142

    iget-wide v0, p0, Lcom/keymouse/tool/RingPicker;->doneAt:J

    sub-long v0, v8, v0

    const-wide/16 v2, 0x1e0

    cmp-long v0, v0, v2

    if-ltz v0, :cond_142

    .line 530
    const-string v0, "\u9009\u5b9a\u5b8c\u6210"

    invoke-direct {p0, v0}, Lcom/keymouse/tool/RingPicker;->close(Ljava/lang/String;)V

    .line 536
    :cond_10c
    :goto_10c
    return-void

    .line 497
    :cond_10d
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->tmp:[F

    const/4 v1, 0x0

    const/4 v3, 0x0

    aput v3, v0, v1

    .line 498
    iget v0, p0, Lcom/keymouse/tool/RingPicker;->rTo:I

    iget-object v1, p0, Lcom/keymouse/tool/RingPicker;->tmp:[F

    invoke-direct {p0, v0, v1}, Lcom/keymouse/tool/RingPicker;->anchorPoint(I[F)V

    .line 499
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->tmp:[F

    const/4 v1, 0x0

    aget v0, v0, v1

    iget-object v1, p0, Lcom/keymouse/tool/RingPicker;->tmp:[F

    const/4 v3, 0x1

    aget v1, v1, v3

    .line 500
    iget-object v3, p0, Lcom/keymouse/tool/RingPicker;->tmp:[F

    const/4 v4, 0x0

    iget v5, p0, Lcom/keymouse/tool/RingPicker;->rsx:F

    iget v6, p0, Lcom/keymouse/tool/RingPicker;->rsx:F

    sub-float/2addr v0, v6

    mul-float/2addr v0, v2

    add-float/2addr v0, v5

    aput v0, v3, v4

    .line 501
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker;->tmp:[F

    const/4 v3, 0x1

    iget v4, p0, Lcom/keymouse/tool/RingPicker;->rsy:F

    iget v5, p0, Lcom/keymouse/tool/RingPicker;->rsy:F

    sub-float/2addr v1, v5

    mul-float/2addr v1, v2

    add-float/2addr v1, v4

    aput v1, v0, v3

    goto/16 :goto_38

    .line 506
    :cond_13e
    const/high16 v0, -0x40800000    # -1.0f

    goto/16 :goto_65

    .line 533
    :cond_142
    iget-boolean v0, p0, Lcom/keymouse/tool/RingPicker;->done:Z

    if-nez v0, :cond_10c

    iget-boolean v0, p0, Lcom/keymouse/tool/RingPicker;->dragging:Z

    if-nez v0, :cond_10c

    iget-boolean v0, p0, Lcom/keymouse/tool/RingPicker;->rolling:Z

    if-nez v0, :cond_10c

    iget-wide v0, p0, Lcom/keymouse/tool/RingPicker;->lastAct:J

    sub-long v0, v8, v0

    const-wide/16 v2, 0xbb8

    cmp-long v0, v0, v2

    if-ltz v0, :cond_10c

    .line 534
    const-string v0, "\u65e0\u64cd\u4f5c 3000ms\uff0c\u8bbe\u7f6e\u4e0d\u53d8"

    invoke-direct {p0, v0}, Lcom/keymouse/tool/RingPicker;->close(Ljava/lang/String;)V

    goto :goto_10c
.end method

.method private storedSlot()I
    .registers 7

    .prologue
    const/4 v0, -0x1

    const/4 v1, 0x0

    .line 332
    .line 334
    :try_start_2
    new-instance v2, Ljava/io/FileInputStream;

    iget-object v3, p0, Lcom/keymouse/tool/RingPicker;->rotPath:Ljava/lang/String;

    invoke-direct {v2, v3}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    .line 335
    const/16 v3, 0x10

    new-array v3, v3, [B

    .line 336
    invoke-virtual {v2, v3}, Ljava/io/FileInputStream;->read([B)I

    move-result v4

    .line 337
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V

    .line 338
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

    .line 342
    :goto_25
    if-gez v2, :cond_2c

    move v0, v1

    .line 344
    :cond_28
    :goto_28
    return v0

    .line 339
    :catch_29
    move-exception v2

    move v2, v0

    .line 340
    goto :goto_25

    .line 343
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

    .line 344
    goto :goto_28
.end method

.method private tick(Ljava/lang/String;)V
    .registers 8

    .prologue
    .line 606
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 607
    iget v2, p0, Lcom/keymouse/tool/RingPicker;->ticks:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/keymouse/tool/RingPicker;->ticks:I

    .line 608
    iget-wide v2, p0, Lcom/keymouse/tool/RingPicker;->lastTick:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x28

    cmp-long v2, v2, v4

    if-gez v2, :cond_2b

    .line 609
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

    .line 615
    :goto_2a
    return-void

    .line 612
    :cond_2b
    iput-wide v0, p0, Lcom/keymouse/tool/RingPicker;->lastTick:J

    .line 613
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

    .line 614
    const/16 v0, 0x19

    const/16 v1, 0x8c

    invoke-direct {p0, v0, v1, p1}, Lcom/keymouse/tool/RingPicker;->buzz(IILjava/lang/String;)V

    goto :goto_2a
.end method

.method private static writeState(Ljava/io/File;JI)V
    .registers 9

    .prologue
    .line 754
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-nez v0, :cond_7

    .line 764
    :goto_6
    return-void

    .line 756
    :cond_7
    :try_start_7
    new-instance v0, Ljava/io/File;

    const-string v1, "keymouse_ring_state"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 757
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 758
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

    .line 759
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    .line 760
    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/io/File;->setReadable(ZZ)Z
    :try_end_3f
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_3f} :catch_40

    goto :goto_6

    .line 761
    :catch_40
    move-exception v0

    .line 762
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
    .line 730
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/keymouse/tool/RingPicker;->closed:Z

    .line 731
    sget-object v0, Lcom/keymouse/tool/RingPicker;->H:Landroid/os/Handler;

    iget-object v1, p0, Lcom/keymouse/tool/RingPicker;->loop:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 732
    sget-object v0, Lcom/keymouse/tool/RingPicker;->sRing:Lcom/keymouse/tool/RingPicker;

    if-ne v0, p0, :cond_11

    const/4 v0, 0x0

    sput-object v0, Lcom/keymouse/tool/RingPicker;->sRing:Lcom/keymouse/tool/RingPicker;

    .line 733
    :cond_11
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 734
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 6

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 359
    const/high16 v0, 0x2e000000

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    move v0, v1

    .line 360
    :goto_8
    const/4 v3, 0x4

    if-gt v0, v3, :cond_15

    iget v3, p0, Lcom/keymouse/tool/RingPicker;->hover:I

    if-eq v0, v3, :cond_12

    invoke-direct {p0, p1, v0, v2}, Lcom/keymouse/tool/RingPicker;->drawSegment(Landroid/graphics/Canvas;IZ)V

    :cond_12
    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    .line 361
    :cond_15
    iget v0, p0, Lcom/keymouse/tool/RingPicker;->hover:I

    if-eqz v0, :cond_1c

    invoke-direct {p0, p1, v2, v1, v2}, Lcom/keymouse/tool/RingPicker;->drawCenter(Landroid/graphics/Canvas;ZZZ)V

    .line 362
    :cond_1c
    iget v0, p0, Lcom/keymouse/tool/RingPicker;->hover:I

    if-lt v0, v1, :cond_31

    iget v0, p0, Lcom/keymouse/tool/RingPicker;->hover:I

    invoke-direct {p0, p1, v0, v1}, Lcom/keymouse/tool/RingPicker;->drawSegment(Landroid/graphics/Canvas;IZ)V

    .line 364
    :goto_25
    invoke-direct {p0, p1}, Lcom/keymouse/tool/RingPicker;->drawBall(Landroid/graphics/Canvas;)V

    .line 365
    iget v0, p0, Lcom/keymouse/tool/RingPicker;->hover:I

    if-nez v0, :cond_35

    move v0, v1

    :goto_2d
    invoke-direct {p0, p1, v0, v2, v1}, Lcom/keymouse/tool/RingPicker;->drawCenter(Landroid/graphics/Canvas;ZZZ)V

    .line 366
    return-void

    .line 363
    :cond_31
    invoke-direct {p0, p1, v1, v1, v2}, Lcom/keymouse/tool/RingPicker;->drawCenter(Landroid/graphics/Canvas;ZZZ)V

    goto :goto_25

    :cond_35
    move v0, v2

    .line 365
    goto :goto_2d
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 11

    .prologue
    const/4 v8, -0x1

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 665
    iget-boolean v0, p0, Lcom/keymouse/tool/RingPicker;->done:Z

    if-nez v0, :cond_b

    iget-boolean v0, p0, Lcom/keymouse/tool/RingPicker;->finishPending:Z

    if-eqz v0, :cond_c

    .line 704
    :cond_b
    :goto_b
    return v1

    .line 666
    :cond_c
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    .line 667
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    iput-wide v6, p0, Lcom/keymouse/tool/RingPicker;->lastAct:J

    .line 668
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    packed-switch v0, :pswitch_data_dc

    goto :goto_b

    .line 670
    :pswitch_22
    invoke-direct {p0, v3, v4}, Lcom/keymouse/tool/RingPicker;->slotAt(FF)I

    move-result v5

    .line 671
    if-gez v5, :cond_61

    move v0, v1

    :goto_29
    iput-boolean v0, p0, Lcom/keymouse/tool/RingPicker;->downOutside:Z

    .line 672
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

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/keymouse/tool/RingPicker;->rlog(Ljava/lang/String;)V

    .line 673
    if-ltz v5, :cond_b

    .line 674
    iput-boolean v1, p0, Lcom/keymouse/tool/RingPicker;->dragging:Z

    .line 675
    iput-boolean v2, p0, Lcom/keymouse/tool/RingPicker;->rolling:Z

    .line 676
    invoke-direct {p0, v3, v4}, Lcom/keymouse/tool/RingPicker;->followFinger(FF)V

    goto :goto_b

    :cond_61
    move v0, v2

    .line 671
    goto :goto_29

    .line 681
    :pswitch_63
    iget-boolean v0, p0, Lcom/keymouse/tool/RingPicker;->dragging:Z

    if-eqz v0, :cond_b

    invoke-direct {p0, v3, v4}, Lcom/keymouse/tool/RingPicker;->followFinger(FF)V

    goto :goto_b

    .line 684
    :pswitch_6b
    invoke-direct {p0, v3, v4}, Lcom/keymouse/tool/RingPicker;->slotAt(FF)I

    move-result v0

    .line 685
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

    .line 686
    iget-boolean v3, p0, Lcom/keymouse/tool/RingPicker;->dragging:Z

    if-eqz v3, :cond_bf

    .line 687
    iput-boolean v2, p0, Lcom/keymouse/tool/RingPicker;->dragging:Z

    .line 688
    if-ltz v0, :cond_b6

    const-string v2, "\u624b\u6307"

    invoke-direct {p0, v0, v2}, Lcom/keymouse/tool/RingPicker;->finalizeTo(ILjava/lang/String;)V

    goto/16 :goto_b

    .line 689
    :cond_b6
    iget v0, p0, Lcom/keymouse/tool/RingPicker;->sel:I

    const-string v2, "\u62ac\u5728\u5706\u73af\u5916\uff0c\u7403\u56de\u539f\u4f4d"

    invoke-direct {p0, v8, v0, v2}, Lcom/keymouse/tool/RingPicker;->startRoll(IILjava/lang/String;)V

    goto/16 :goto_b

    .line 690
    :cond_bf
    iget-boolean v2, p0, Lcom/keymouse/tool/RingPicker;->downOutside:Z

    if-eqz v2, :cond_b

    if-gez v0, :cond_b

    .line 691
    const-string v0, "\u70b9\u4e86\u5706\u73af\u5916\u9762: \u53d6\u6d88(\u8bbe\u7f6e\u4e0d\u53d8)"

    invoke-direct {p0, v0}, Lcom/keymouse/tool/RingPicker;->close(Ljava/lang/String;)V

    goto/16 :goto_b

    .line 696
    :pswitch_cc
    iget-boolean v0, p0, Lcom/keymouse/tool/RingPicker;->dragging:Z

    if-eqz v0, :cond_b

    .line 697
    iput-boolean v2, p0, Lcom/keymouse/tool/RingPicker;->dragging:Z

    .line 698
    iget v0, p0, Lcom/keymouse/tool/RingPicker;->sel:I

    const-string v2, "\u89e6\u6478\u88ab\u53d6\u6d88\uff0c\u7403\u56de\u539f\u4f4d"

    invoke-direct {p0, v8, v0, v2}, Lcom/keymouse/tool/RingPicker;->startRoll(IILjava/lang/String;)V

    goto/16 :goto_b

    .line 668
    nop

    :pswitch_data_dc
    .packed-switch 0x0
        :pswitch_22
        :pswitch_6b
        :pswitch_63
        :pswitch_cc
    .end packed-switch
.end method
