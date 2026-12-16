.class Lcom/grocerydebts/Voice$2;
.super Ljava/lang/Object;
.source "Voice.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/grocerydebts/Voice;->start()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/grocerydebts/Voice;


# direct methods
.method constructor <init>(Lcom/grocerydebts/Voice;)V
    .locals 0

    .line 52
    iput-object p1, p0, Lcom/grocerydebts/Voice$2;->this$0:Lcom/grocerydebts/Voice;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 53
    iget-object v0, p0, Lcom/grocerydebts/Voice$2;->this$0:Lcom/grocerydebts/Voice;

    invoke-virtual {v0}, Lcom/grocerydebts/Voice;->onDevice()Z

    move-result v0

    const-string v1, ""

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/grocerydebts/Voice$2;->this$0:Lcom/grocerydebts/Voice;

    const-string v2, "unavailable"

    invoke-static {v0, v2, v1}, Lcom/grocerydebts/Voice;->access$100(Lcom/grocerydebts/Voice;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 54
    :cond_0
    iget-object v0, p0, Lcom/grocerydebts/Voice$2;->this$0:Lcom/grocerydebts/Voice;

    invoke-virtual {v0}, Lcom/grocerydebts/Voice;->hasPerm()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/grocerydebts/Voice$2;->this$0:Lcom/grocerydebts/Voice;

    invoke-static {v0}, Lcom/grocerydebts/Voice;->access$200(Lcom/grocerydebts/Voice;)Landroid/app/Activity;

    move-result-object v0

    const-string v2, "android.permission.RECORD_AUDIO"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x16

    invoke-virtual {v0, v2, v3}, Landroid/app/Activity;->requestPermissions([Ljava/lang/String;I)V

    iget-object v0, p0, Lcom/grocerydebts/Voice$2;->this$0:Lcom/grocerydebts/Voice;

    const-string v2, "perm"

    invoke-static {v0, v2, v1}, Lcom/grocerydebts/Voice;->access$100(Lcom/grocerydebts/Voice;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 55
    :cond_1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    const-string v2, "ar"

    if-lt v0, v1, :cond_2

    .line 56
    iget-object v0, p0, Lcom/grocerydebts/Voice$2;->this$0:Lcom/grocerydebts/Voice;

    invoke-static {v0}, Lcom/grocerydebts/Voice;->access$200(Lcom/grocerydebts/Voice;)Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0}, Landroid/speech/SpeechRecognizer;->createOnDeviceSpeechRecognizer(Landroid/content/Context;)Landroid/speech/SpeechRecognizer;

    move-result-object v0

    .line 57
    iget-object v1, p0, Lcom/grocerydebts/Voice$2;->this$0:Lcom/grocerydebts/Voice;

    invoke-static {v1, v2}, Lcom/grocerydebts/Voice;->access$300(Lcom/grocerydebts/Voice;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    iget-object v2, p0, Lcom/grocerydebts/Voice$2;->this$0:Lcom/grocerydebts/Voice;

    invoke-static {v2}, Lcom/grocerydebts/Voice;->access$200(Lcom/grocerydebts/Voice;)Landroid/app/Activity;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/Activity;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v2

    new-instance v3, Lcom/grocerydebts/Voice$2$1;

    invoke-direct {v3, p0, v0}, Lcom/grocerydebts/Voice$2$1;-><init>(Lcom/grocerydebts/Voice$2;Landroid/speech/SpeechRecognizer;)V

    invoke-virtual {v0, v1, v2, v3}, Landroid/speech/SpeechRecognizer;->checkRecognitionSupport(Landroid/content/Intent;Ljava/util/concurrent/Executor;Landroid/speech/RecognitionSupportCallback;)V

    .line 66
    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/grocerydebts/Voice$2;->this$0:Lcom/grocerydebts/Voice;

    invoke-static {v0, v2}, Lcom/grocerydebts/Voice;->access$500(Lcom/grocerydebts/Voice;Ljava/lang/String;)V

    .line 67
    :goto_0
    return-void
.end method
