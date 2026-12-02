.class Lcom/keymouse/tool/RingPicker$1;
.super Ljava/lang/Object;
.source "RingPicker.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/keymouse/tool/RingPicker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/keymouse/tool/RingPicker;


# direct methods
.method constructor <init>(Lcom/keymouse/tool/RingPicker;)V
    .registers 2

    .prologue
    .line 177
    iput-object p1, p0, Lcom/keymouse/tool/RingPicker$1;->this$0:Lcom/keymouse/tool/RingPicker;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 179
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker$1;->this$0:Lcom/keymouse/tool/RingPicker;

    # getter for: Lcom/keymouse/tool/RingPicker;->closed:Z
    invoke-static {v0}, Lcom/keymouse/tool/RingPicker;->access$000(Lcom/keymouse/tool/RingPicker;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 182
    :cond_8
    :goto_8
    return-void

    .line 180
    :cond_9
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker$1;->this$0:Lcom/keymouse/tool/RingPicker;

    # invokes: Lcom/keymouse/tool/RingPicker;->step()V
    invoke-static {v0}, Lcom/keymouse/tool/RingPicker;->access$100(Lcom/keymouse/tool/RingPicker;)V

    .line 181
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker$1;->this$0:Lcom/keymouse/tool/RingPicker;

    # getter for: Lcom/keymouse/tool/RingPicker;->closed:Z
    invoke-static {v0}, Lcom/keymouse/tool/RingPicker;->access$000(Lcom/keymouse/tool/RingPicker;)Z

    move-result v0

    if-nez v0, :cond_8

    # getter for: Lcom/keymouse/tool/RingPicker;->H:Landroid/os/Handler;
    invoke-static {}, Lcom/keymouse/tool/RingPicker;->access$300()Landroid/os/Handler;

    move-result-object v2

    iget-object v0, p0, Lcom/keymouse/tool/RingPicker$1;->this$0:Lcom/keymouse/tool/RingPicker;

    # getter for: Lcom/keymouse/tool/RingPicker;->rolling:Z
    invoke-static {v0}, Lcom/keymouse/tool/RingPicker;->access$200(Lcom/keymouse/tool/RingPicker;)Z

    move-result v0

    if-eqz v0, :cond_28

    const-wide/16 v0, 0x10

    :goto_24
    invoke-virtual {v2, p0, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_8

    :cond_28
    const-wide/16 v0, 0x1e

    goto :goto_24
.end method
