.class Lcom/keymouse/tool/RingPicker$2;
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
    .line 74
    iput-object p1, p0, Lcom/keymouse/tool/RingPicker$2;->this$0:Lcom/keymouse/tool/RingPicker;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 76
    iget-object v0, p0, Lcom/keymouse/tool/RingPicker$2;->this$0:Lcom/keymouse/tool/RingPicker;

    # getter for: Lcom/keymouse/tool/RingPicker;->armed:Z
    invoke-static {v0}, Lcom/keymouse/tool/RingPicker;->access$000(Lcom/keymouse/tool/RingPicker;)Z

    move-result v0

    if-eqz v0, :cond_23

    iget-object v0, p0, Lcom/keymouse/tool/RingPicker$2;->this$0:Lcom/keymouse/tool/RingPicker;

    # getter for: Lcom/keymouse/tool/RingPicker;->done:Z
    invoke-static {v0}, Lcom/keymouse/tool/RingPicker;->access$100(Lcom/keymouse/tool/RingPicker;)Z

    move-result v0

    if-nez v0, :cond_23

    iget-object v0, p0, Lcom/keymouse/tool/RingPicker$2;->this$0:Lcom/keymouse/tool/RingPicker;

    # getter for: Lcom/keymouse/tool/RingPicker;->hover:I
    invoke-static {v0}, Lcom/keymouse/tool/RingPicker;->access$200(Lcom/keymouse/tool/RingPicker;)I

    move-result v0

    if-ltz v0, :cond_23

    iget-object v0, p0, Lcom/keymouse/tool/RingPicker$2;->this$0:Lcom/keymouse/tool/RingPicker;

    iget-object v1, p0, Lcom/keymouse/tool/RingPicker$2;->this$0:Lcom/keymouse/tool/RingPicker;

    # getter for: Lcom/keymouse/tool/RingPicker;->hover:I
    invoke-static {v1}, Lcom/keymouse/tool/RingPicker;->access$200(Lcom/keymouse/tool/RingPicker;)I

    move-result v1

    # invokes: Lcom/keymouse/tool/RingPicker;->choose(I)V
    invoke-static {v0, v1}, Lcom/keymouse/tool/RingPicker;->access$300(Lcom/keymouse/tool/RingPicker;I)V

    .line 77
    :cond_23
    return-void
.end method
