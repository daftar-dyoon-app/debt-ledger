.class Lcom/grocerydebts/Voice$4;
.super Ljava/lang/Object;
.source "Voice.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/grocerydebts/Voice;->download(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/grocerydebts/Voice;

.field final synthetic val$tag:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/grocerydebts/Voice;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 91
    iput-object p1, p0, Lcom/grocerydebts/Voice$4;->this$0:Lcom/grocerydebts/Voice;

    iput-object p2, p0, Lcom/grocerydebts/Voice$4;->val$tag:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 93
    :try_start_0
    iget-object v0, p0, Lcom/grocerydebts/Voice$4;->this$0:Lcom/grocerydebts/Voice;

    invoke-virtual {v0}, Lcom/grocerydebts/Voice;->onDevice()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v1, ""

    if-nez v0, :cond_0

    :try_start_1
    iget-object v0, p0, Lcom/grocerydebts/Voice$4;->this$0:Lcom/grocerydebts/Voice;

    const-string v2, "unavailable"

    invoke-static {v0, v2, v1}, Lcom/grocerydebts/Voice;->access$100(Lcom/grocerydebts/Voice;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 94
    :cond_0
    iget-object v0, p0, Lcom/grocerydebts/Voice$4;->this$0:Lcom/grocerydebts/Voice;

    invoke-static {v0}, Lcom/grocerydebts/Voice;->access$200(Lcom/grocerydebts/Voice;)Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0}, Landroid/speech/SpeechRecognizer;->createOnDeviceSpeechRecognizer(Landroid/content/Context;)Landroid/speech/SpeechRecognizer;

    move-result-object v0

    .line 95
    iget-object v2, p0, Lcom/grocerydebts/Voice$4;->this$0:Lcom/grocerydebts/Voice;

    iget-object v3, p0, Lcom/grocerydebts/Voice$4;->val$tag:Ljava/lang/String;

    if-eqz v3, :cond_2

    iget-object v3, p0, Lcom/grocerydebts/Voice$4;->val$tag:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_1

    goto :goto_0

    :cond_1
    iget-object v3, p0, Lcom/grocerydebts/Voice$4;->val$tag:Ljava/lang/String;

    goto :goto_1

    :cond_2
    :goto_0
    const-string v3, "ar"

    :goto_1
    invoke-static {v2, v3}, Lcom/grocerydebts/Voice;->access$300(Lcom/grocerydebts/Voice;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/speech/SpeechRecognizer;->triggerModelDownload(Landroid/content/Intent;)V

    .line 96
    iget-object v0, p0, Lcom/grocerydebts/Voice$4;->this$0:Lcom/grocerydebts/Voice;

    const-string v2, "downloading"

    invoke-static {v0, v2, v1}, Lcom/grocerydebts/Voice;->access$100(Lcom/grocerydebts/Voice;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 97
    goto :goto_2

    :catchall_0
    move-exception v0

    iget-object v0, p0, Lcom/grocerydebts/Voice$4;->this$0:Lcom/grocerydebts/Voice;

    const-string v1, "error"

    const-string v2, "download"

    invoke-static {v0, v1, v2}, Lcom/grocerydebts/Voice;->access$100(Lcom/grocerydebts/Voice;Ljava/lang/String;Ljava/lang/String;)V

    .line 98
    :goto_2
    return-void
.end method
