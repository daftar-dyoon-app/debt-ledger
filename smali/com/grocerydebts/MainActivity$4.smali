.class Lcom/grocerydebts/MainActivity$4;
.super Landroid/webkit/WebChromeClient;
.source "MainActivity.java"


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

    .line 75
    iput-object p1, p0, Lcom/grocerydebts/MainActivity$4;->this$0:Lcom/grocerydebts/MainActivity;

    invoke-direct {p0}, Landroid/webkit/WebChromeClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onPermissionRequest(Landroid/webkit/PermissionRequest;)V
    .locals 5

    invoke-virtual {p1}, Landroid/webkit/PermissionRequest;->getResources()[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    const/4 v2, 0x0

    aget-object v1, v0, v2

    const-string v3, "android.webkit.resource.AUDIO_CAPTURE"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p1}, Landroid/webkit/PermissionRequest;->getOrigin()Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v1

    const-string v3, "file"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/grocerydebts/MainActivity$4;->this$0:Lcom/grocerydebts/MainActivity;

    const-string v3, "android.permission.RECORD_AUDIO"

    invoke-virtual {v1, v3}, Landroid/app/Activity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v4

    if-nez v4, :cond_0

    invoke-virtual {p1, v0}, Landroid/webkit/PermissionRequest;->grant([Ljava/lang/String;)V

    return-void

    :cond_0
    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x16

    invoke-virtual {v1, v3, v4}, Landroid/app/Activity;->requestPermissions([Ljava/lang/String;I)V

    :cond_1
    invoke-virtual {p1}, Landroid/webkit/PermissionRequest;->deny()V

    return-void
.end method

.method public onShowFileChooser(Landroid/webkit/WebView;Landroid/webkit/ValueCallback;Landroid/webkit/WebChromeClient$FileChooserParams;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/webkit/WebView;",
            "Landroid/webkit/ValueCallback<",
            "[",
            "Landroid/net/Uri;",
            ">;",
            "Landroid/webkit/WebChromeClient$FileChooserParams;",
            ")Z"
        }
    .end annotation

    .line 77
    iget-object p1, p0, Lcom/grocerydebts/MainActivity$4;->this$0:Lcom/grocerydebts/MainActivity;

    invoke-static {p1}, Lcom/grocerydebts/MainActivity;->access$100(Lcom/grocerydebts/MainActivity;)Landroid/webkit/ValueCallback;

    move-result-object p1

    const/4 p3, 0x0

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/grocerydebts/MainActivity$4;->this$0:Lcom/grocerydebts/MainActivity;

    invoke-static {p1}, Lcom/grocerydebts/MainActivity;->access$100(Lcom/grocerydebts/MainActivity;)Landroid/webkit/ValueCallback;

    move-result-object p1

    invoke-interface {p1, p3}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    .line 78
    :cond_0
    iget-object p1, p0, Lcom/grocerydebts/MainActivity$4;->this$0:Lcom/grocerydebts/MainActivity;

    invoke-static {p1, p2}, Lcom/grocerydebts/MainActivity;->access$102(Lcom/grocerydebts/MainActivity;Landroid/webkit/ValueCallback;)Landroid/webkit/ValueCallback;

    .line 79
    new-instance p1, Landroid/content/Intent;

    const-string p2, "android.intent.action.GET_CONTENT"

    invoke-direct {p1, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 80
    const-string p2, "android.intent.category.OPENABLE"

    invoke-virtual {p1, p2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 81
    const-string p2, "*/*"

    invoke-virtual {p1, p2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 82
    :try_start_0
    iget-object p2, p0, Lcom/grocerydebts/MainActivity$4;->this$0:Lcom/grocerydebts/MainActivity;

    const/4 v0, 0x7

    invoke-virtual {p2, p1, v0}, Lcom/grocerydebts/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 83
    const/4 p1, 0x1

    return p1

    .line 82
    :catch_0
    move-exception p1

    iget-object p1, p0, Lcom/grocerydebts/MainActivity$4;->this$0:Lcom/grocerydebts/MainActivity;

    invoke-static {p1, p3}, Lcom/grocerydebts/MainActivity;->access$102(Lcom/grocerydebts/MainActivity;Landroid/webkit/ValueCallback;)Landroid/webkit/ValueCallback;

    const/4 p1, 0x0

    return p1
.end method
