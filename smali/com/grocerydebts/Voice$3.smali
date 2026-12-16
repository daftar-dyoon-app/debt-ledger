.class Lcom/grocerydebts/Voice$3;
.super Ljava/lang/Object;
.source "Voice.java"

# interfaces
.implements Landroid/speech/RecognitionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/grocerydebts/Voice;->listen(Ljava/lang/String;)V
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

    .line 72
    iput-object p1, p0, Lcom/grocerydebts/Voice$3;->this$0:Lcom/grocerydebts/Voice;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onBeginningOfSpeech()V
    .locals 0

    .line 74
    return-void
.end method

.method public onBufferReceived([B)V
    .locals 0

    .line 76
    return-void
.end method

.method public onEndOfSpeech()V
    .locals 0

    .line 77
    return-void
.end method

.method public onError(I)V
    .locals 2

    .line 80
    iget-object v0, p0, Lcom/grocerydebts/Voice$3;->this$0:Lcom/grocerydebts/Voice;

    const/16 v1, 0xc

    if-eq p1, v1, :cond_1

    const/16 v1, 0xd

    if-ne p1, v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "error"

    goto :goto_1

    :cond_1
    :goto_0
    const-string v1, "unavailable"

    :goto_1
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, v1, p1}, Lcom/grocerydebts/Voice;->access$100(Lcom/grocerydebts/Voice;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onEvent(ILandroid/os/Bundle;)V
    .locals 0

    .line 78
    return-void
.end method

.method public onPartialResults(Landroid/os/Bundle;)V
    .locals 0

    .line 79
    return-void
.end method

.method public onReadyForSpeech(Landroid/os/Bundle;)V
    .locals 2

    .line 73
    iget-object p1, p0, Lcom/grocerydebts/Voice$3;->this$0:Lcom/grocerydebts/Voice;

    const-string v0, "listening"

    const-string v1, ""

    invoke-static {p1, v0, v1}, Lcom/grocerydebts/Voice;->access$100(Lcom/grocerydebts/Voice;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onResults(Landroid/os/Bundle;)V
    .locals 2

    .line 82
    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const-string v0, "results_recognition"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p1

    .line 83
    :goto_0
    iget-object v0, p0, Lcom/grocerydebts/Voice$3;->this$0:Lcom/grocerydebts/Voice;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    goto :goto_1

    :cond_1
    const-string p1, ""

    :goto_1
    const-string v1, "text"

    invoke-static {v0, v1, p1}, Lcom/grocerydebts/Voice;->access$100(Lcom/grocerydebts/Voice;Ljava/lang/String;Ljava/lang/String;)V

    .line 84
    return-void
.end method

.method public onRmsChanged(F)V
    .locals 0

    .line 75
    return-void
.end method
