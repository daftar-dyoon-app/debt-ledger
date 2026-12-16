.class Lcom/grocerydebts/MainActivity$5;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/grocerydebts/MainActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/grocerydebts/MainActivity;

.field final synthetic val$bb:Landroid/os/Bundle;


# direct methods
.method constructor <init>(Lcom/grocerydebts/MainActivity;Landroid/os/Bundle;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 88
    iput-object p1, p0, Lcom/grocerydebts/MainActivity$5;->this$0:Lcom/grocerydebts/MainActivity;

    iput-object p2, p0, Lcom/grocerydebts/MainActivity$5;->val$bb:Landroid/os/Bundle;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 88
    iget-object v0, p0, Lcom/grocerydebts/MainActivity$5;->val$bb:Landroid/os/Bundle;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/grocerydebts/MainActivity$5;->this$0:Lcom/grocerydebts/MainActivity;

    invoke-static {v0}, Lcom/grocerydebts/MainActivity;->access$000(Lcom/grocerydebts/MainActivity;)Landroid/webkit/WebView;

    move-result-object v0

    const-string v1, "file:///android_asset/index.html"

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/grocerydebts/MainActivity$5;->this$0:Lcom/grocerydebts/MainActivity;

    invoke-static {v0}, Lcom/grocerydebts/MainActivity;->access$000(Lcom/grocerydebts/MainActivity;)Landroid/webkit/WebView;

    move-result-object v0

    iget-object v1, p0, Lcom/grocerydebts/MainActivity$5;->val$bb:Landroid/os/Bundle;

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->restoreState(Landroid/os/Bundle;)Landroid/webkit/WebBackForwardList;

    :goto_0
    return-void
.end method
