.class Lcom/grocerydebts/MainActivity$Bridge$3$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/grocerydebts/MainActivity$Bridge$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/grocerydebts/MainActivity$Bridge$3;


# direct methods
.method constructor <init>(Lcom/grocerydebts/MainActivity$Bridge$3;)V
    .locals 0

    .line 341
    iput-object p1, p0, Lcom/grocerydebts/MainActivity$Bridge$3$1;->this$2:Lcom/grocerydebts/MainActivity$Bridge$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 341
    iget-object v0, p0, Lcom/grocerydebts/MainActivity$Bridge$3$1;->this$2:Lcom/grocerydebts/MainActivity$Bridge$3;

    iget-object v0, v0, Lcom/grocerydebts/MainActivity$Bridge$3;->this$1:Lcom/grocerydebts/MainActivity$Bridge;

    iget-object v0, v0, Lcom/grocerydebts/MainActivity$Bridge;->this$0:Lcom/grocerydebts/MainActivity;

    invoke-static {v0}, Lcom/grocerydebts/AppLock;->clearPin(Landroid/content/Context;)Z

    iget-object v0, p0, Lcom/grocerydebts/MainActivity$Bridge$3$1;->this$2:Lcom/grocerydebts/MainActivity$Bridge$3;

    iget-object v0, v0, Lcom/grocerydebts/MainActivity$Bridge$3;->this$1:Lcom/grocerydebts/MainActivity$Bridge;

    iget-object v0, v0, Lcom/grocerydebts/MainActivity$Bridge;->this$0:Lcom/grocerydebts/MainActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/grocerydebts/AppLock;->setMode(Landroid/content/Context;I)Z

    iget-object v0, p0, Lcom/grocerydebts/MainActivity$Bridge$3$1;->this$2:Lcom/grocerydebts/MainActivity$Bridge$3;

    iget-object v0, v0, Lcom/grocerydebts/MainActivity$Bridge$3;->this$1:Lcom/grocerydebts/MainActivity$Bridge;

    iget-object v0, v0, Lcom/grocerydebts/MainActivity$Bridge;->this$0:Lcom/grocerydebts/MainActivity;

    invoke-static {v0}, Lcom/grocerydebts/MainActivity;->access$800(Lcom/grocerydebts/MainActivity;)V

    return-void
.end method
