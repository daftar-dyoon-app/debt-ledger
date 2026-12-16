.class Lcom/grocerydebts/MainActivity$Bridge$4;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/grocerydebts/MainActivity$Bridge;->netCall(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/grocerydebts/MainActivity$Bridge;

.field final synthetic val$body:Ljava/lang/String;

.field final synthetic val$id:Ljava/lang/String;

.field final synthetic val$method:Ljava/lang/String;

.field final synthetic val$reqId:Ljava/lang/String;

.field final synthetic val$token:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/grocerydebts/MainActivity$Bridge;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 358
    iput-object p1, p0, Lcom/grocerydebts/MainActivity$Bridge$4;->this$1:Lcom/grocerydebts/MainActivity$Bridge;

    iput-object p2, p0, Lcom/grocerydebts/MainActivity$Bridge$4;->val$method:Ljava/lang/String;

    iput-object p3, p0, Lcom/grocerydebts/MainActivity$Bridge$4;->val$id:Ljava/lang/String;

    iput-object p4, p0, Lcom/grocerydebts/MainActivity$Bridge$4;->val$token:Ljava/lang/String;

    iput-object p5, p0, Lcom/grocerydebts/MainActivity$Bridge$4;->val$body:Ljava/lang/String;

    iput-object p6, p0, Lcom/grocerydebts/MainActivity$Bridge$4;->val$reqId:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 359
    iget-object v0, p0, Lcom/grocerydebts/MainActivity$Bridge$4;->this$1:Lcom/grocerydebts/MainActivity$Bridge;

    iget-object v0, v0, Lcom/grocerydebts/MainActivity$Bridge;->this$0:Lcom/grocerydebts/MainActivity;

    iget-object v1, p0, Lcom/grocerydebts/MainActivity$Bridge$4;->val$method:Ljava/lang/String;

    iget-object v2, p0, Lcom/grocerydebts/MainActivity$Bridge$4;->val$id:Ljava/lang/String;

    iget-object v3, p0, Lcom/grocerydebts/MainActivity$Bridge$4;->val$token:Ljava/lang/String;

    iget-object v4, p0, Lcom/grocerydebts/MainActivity$Bridge$4;->val$body:Ljava/lang/String;

    invoke-static {v0, v1, v2, v3, v4}, Lcom/grocerydebts/ShareNet;->call(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 360
    iget-object v1, p0, Lcom/grocerydebts/MainActivity$Bridge$4;->this$1:Lcom/grocerydebts/MainActivity$Bridge;

    iget-object v1, v1, Lcom/grocerydebts/MainActivity$Bridge;->this$0:Lcom/grocerydebts/MainActivity;

    new-instance v2, Lcom/grocerydebts/MainActivity$Bridge$4$1;

    invoke-direct {v2, p0, v0}, Lcom/grocerydebts/MainActivity$Bridge$4$1;-><init>(Lcom/grocerydebts/MainActivity$Bridge$4;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lcom/grocerydebts/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 365
    return-void
.end method
