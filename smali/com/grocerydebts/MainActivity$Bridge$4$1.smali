.class Lcom/grocerydebts/MainActivity$Bridge$4$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/grocerydebts/MainActivity$Bridge$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/grocerydebts/MainActivity$Bridge$4;

.field final synthetic val$r:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/grocerydebts/MainActivity$Bridge$4;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 360
    iput-object p1, p0, Lcom/grocerydebts/MainActivity$Bridge$4$1;->this$2:Lcom/grocerydebts/MainActivity$Bridge$4;

    iput-object p2, p0, Lcom/grocerydebts/MainActivity$Bridge$4$1;->val$r:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 361
    iget-object v0, p0, Lcom/grocerydebts/MainActivity$Bridge$4$1;->this$2:Lcom/grocerydebts/MainActivity$Bridge$4;

    iget-object v0, v0, Lcom/grocerydebts/MainActivity$Bridge$4;->this$1:Lcom/grocerydebts/MainActivity$Bridge;

    iget-object v0, v0, Lcom/grocerydebts/MainActivity$Bridge;->this$0:Lcom/grocerydebts/MainActivity;

    invoke-static {v0}, Lcom/grocerydebts/MainActivity;->access$500(Lcom/grocerydebts/MainActivity;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/grocerydebts/MainActivity$Bridge$4$1;->this$2:Lcom/grocerydebts/MainActivity$Bridge$4;

    iget-object v0, v0, Lcom/grocerydebts/MainActivity$Bridge$4;->this$1:Lcom/grocerydebts/MainActivity$Bridge;

    iget-object v0, v0, Lcom/grocerydebts/MainActivity$Bridge;->this$0:Lcom/grocerydebts/MainActivity;

    invoke-static {v0}, Lcom/grocerydebts/MainActivity;->access$000(Lcom/grocerydebts/MainActivity;)Landroid/webkit/WebView;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 362
    :cond_0
    iget-object v0, p0, Lcom/grocerydebts/MainActivity$Bridge$4$1;->val$r:Ljava/lang/String;

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 363
    iget-object v1, p0, Lcom/grocerydebts/MainActivity$Bridge$4$1;->this$2:Lcom/grocerydebts/MainActivity$Bridge$4;

    iget-object v1, v1, Lcom/grocerydebts/MainActivity$Bridge$4;->this$1:Lcom/grocerydebts/MainActivity$Bridge;

    iget-object v1, v1, Lcom/grocerydebts/MainActivity$Bridge;->this$0:Lcom/grocerydebts/MainActivity;

    invoke-static {v1}, Lcom/grocerydebts/MainActivity;->access$000(Lcom/grocerydebts/MainActivity;)Landroid/webkit/WebView;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "window.__net&&window.__net("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/grocerydebts/MainActivity$Bridge$4$1;->this$2:Lcom/grocerydebts/MainActivity$Bridge$4;

    iget-object v3, v3, Lcom/grocerydebts/MainActivity$Bridge$4;->val$reqId:Ljava/lang/String;

    invoke-static {v3}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ","

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v4, p0, Lcom/grocerydebts/MainActivity$Bridge$4$1;->val$r:Ljava/lang/String;

    const/4 v5, 0x0

    invoke-virtual {v4, v5, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/grocerydebts/MainActivity$Bridge$4$1;->val$r:Ljava/lang/String;

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v3, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ")"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    .line 364
    return-void

    .line 361
    :cond_1
    :goto_0
    return-void
.end method
