.class Lcom/grocerydebts/MainActivity$Bridge$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/grocerydebts/MainActivity$Bridge;->lockEnableDevice()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/grocerydebts/MainActivity$Bridge;


# direct methods
.method constructor <init>(Lcom/grocerydebts/MainActivity$Bridge;)V
    .locals 0

    .line 312
    iput-object p1, p0, Lcom/grocerydebts/MainActivity$Bridge$1;->this$1:Lcom/grocerydebts/MainActivity$Bridge;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 313
    iget-object v0, p0, Lcom/grocerydebts/MainActivity$Bridge$1;->this$1:Lcom/grocerydebts/MainActivity$Bridge;

    iget-object v0, v0, Lcom/grocerydebts/MainActivity$Bridge;->this$0:Lcom/grocerydebts/MainActivity;

    invoke-static {v0}, Lcom/grocerydebts/MainActivity;->access$700(Lcom/grocerydebts/MainActivity;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/grocerydebts/MainActivity$Bridge$1;->this$1:Lcom/grocerydebts/MainActivity$Bridge;

    iget-object v0, v0, Lcom/grocerydebts/MainActivity$Bridge;->this$0:Lcom/grocerydebts/MainActivity;

    invoke-static {v0}, Lcom/grocerydebts/MainActivity;->access$800(Lcom/grocerydebts/MainActivity;)V

    return-void

    .line 314
    :cond_0
    iget-object v0, p0, Lcom/grocerydebts/MainActivity$Bridge$1;->this$1:Lcom/grocerydebts/MainActivity$Bridge;

    iget-object v0, v0, Lcom/grocerydebts/MainActivity$Bridge;->this$0:Lcom/grocerydebts/MainActivity;

    new-instance v1, Lcom/grocerydebts/MainActivity$Bridge$1$1;

    invoke-direct {v1, p0}, Lcom/grocerydebts/MainActivity$Bridge$1$1;-><init>(Lcom/grocerydebts/MainActivity$Bridge$1;)V

    const/4 v2, 0x0

    const-string v3, "\u062a\u0641\u0639\u064a\u0644 \u0642\u0641\u0644 \u0627\u0644\u062a\u0637\u0628\u064a\u0642"

    invoke-static {v0, v3, v1, v2}, Lcom/grocerydebts/MainActivity;->access$300(Lcom/grocerydebts/MainActivity;Ljava/lang/String;Ljava/lang/Runnable;Landroid/widget/TextView;)V

    .line 315
    return-void
.end method
