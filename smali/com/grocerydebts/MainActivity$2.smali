.class Lcom/grocerydebts/MainActivity$2;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/window/OnBackInvokedCallback;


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


# direct methods
.method constructor <init>(Lcom/grocerydebts/MainActivity;)V
    .locals 0

    .line 55
    iput-object p1, p0, Lcom/grocerydebts/MainActivity$2;->this$0:Lcom/grocerydebts/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onBackInvoked()V
    .locals 1

    .line 56
    iget-object v0, p0, Lcom/grocerydebts/MainActivity$2;->this$0:Lcom/grocerydebts/MainActivity;

    invoke-static {v0}, Lcom/grocerydebts/MainActivity;->access$000(Lcom/grocerydebts/MainActivity;)Landroid/webkit/WebView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/webkit/WebView;->canGoBack()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/grocerydebts/MainActivity$2;->this$0:Lcom/grocerydebts/MainActivity;

    invoke-static {v0}, Lcom/grocerydebts/MainActivity;->access$000(Lcom/grocerydebts/MainActivity;)Landroid/webkit/WebView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/webkit/WebView;->goBack()V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/grocerydebts/MainActivity$2;->this$0:Lcom/grocerydebts/MainActivity;

    invoke-virtual {v0}, Lcom/grocerydebts/MainActivity;->finish()V

    :goto_0
    return-void
.end method
