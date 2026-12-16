.class Lcom/grocerydebts/Voice$2$1;
.super Ljava/lang/Object;
.source "Voice.java"

# interfaces
.implements Landroid/speech/RecognitionSupportCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/grocerydebts/Voice$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/grocerydebts/Voice$2;

.field final synthetic val$probe:Landroid/speech/SpeechRecognizer;


# direct methods
.method constructor <init>(Lcom/grocerydebts/Voice$2;Landroid/speech/SpeechRecognizer;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 57
    iput-object p1, p0, Lcom/grocerydebts/Voice$2$1;->this$1:Lcom/grocerydebts/Voice$2;

    iput-object p2, p0, Lcom/grocerydebts/Voice$2$1;->val$probe:Landroid/speech/SpeechRecognizer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(I)V
    .locals 2

    .line 64
    iget-object p1, p0, Lcom/grocerydebts/Voice$2$1;->val$probe:Landroid/speech/SpeechRecognizer;

    invoke-virtual {p1}, Landroid/speech/SpeechRecognizer;->destroy()V

    iget-object p1, p0, Lcom/grocerydebts/Voice$2$1;->this$1:Lcom/grocerydebts/Voice$2;

    iget-object p1, p1, Lcom/grocerydebts/Voice$2;->this$0:Lcom/grocerydebts/Voice;

    const-string v0, "unavailable"

    const-string v1, ""

    invoke-static {p1, v0, v1}, Lcom/grocerydebts/Voice;->access$100(Lcom/grocerydebts/Voice;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onSupportResult(Landroid/speech/RecognitionSupport;)V
    .locals 2

    .line 59
    invoke-virtual {p1}, Landroid/speech/RecognitionSupport;->getInstalledOnDeviceLanguages()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/grocerydebts/Voice;->access$400(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/grocerydebts/Voice$2$1;->val$probe:Landroid/speech/SpeechRecognizer;

    invoke-virtual {v1}, Landroid/speech/SpeechRecognizer;->destroy()V

    .line 60
    if-eqz v0, :cond_0

    iget-object p1, p0, Lcom/grocerydebts/Voice$2$1;->this$1:Lcom/grocerydebts/Voice$2;

    iget-object p1, p1, Lcom/grocerydebts/Voice$2;->this$0:Lcom/grocerydebts/Voice;

    invoke-static {p1, v0}, Lcom/grocerydebts/Voice;->access$500(Lcom/grocerydebts/Voice;Ljava/lang/String;)V

    goto :goto_0

    .line 61
    :cond_0
    invoke-virtual {p1}, Landroid/speech/RecognitionSupport;->getSupportedOnDeviceLanguages()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/grocerydebts/Voice;->access$400(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/grocerydebts/Voice$2$1;->this$1:Lcom/grocerydebts/Voice$2;

    iget-object v0, v0, Lcom/grocerydebts/Voice$2;->this$0:Lcom/grocerydebts/Voice;

    invoke-virtual {p1}, Landroid/speech/RecognitionSupport;->getSupportedOnDeviceLanguages()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lcom/grocerydebts/Voice;->access$400(Ljava/util/List;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "pack"

    invoke-static {v0, v1, p1}, Lcom/grocerydebts/Voice;->access$100(Lcom/grocerydebts/Voice;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 62
    :cond_1
    iget-object p1, p0, Lcom/grocerydebts/Voice$2$1;->this$1:Lcom/grocerydebts/Voice$2;

    iget-object p1, p1, Lcom/grocerydebts/Voice$2;->this$0:Lcom/grocerydebts/Voice;

    const-string v0, "unavailable"

    const-string v1, ""

    invoke-static {p1, v0, v1}, Lcom/grocerydebts/Voice;->access$100(Lcom/grocerydebts/Voice;Ljava/lang/String;Ljava/lang/String;)V

    .line 63
    :goto_0
    return-void
.end method
