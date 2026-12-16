.class Lcom/grocerydebts/Voice$5;
.super Ljava/lang/Object;
.source "Voice.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/grocerydebts/Voice;->stop()V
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

    .line 100
    iput-object p1, p0, Lcom/grocerydebts/Voice$5;->this$0:Lcom/grocerydebts/Voice;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 100
    iget-object v0, p0, Lcom/grocerydebts/Voice$5;->this$0:Lcom/grocerydebts/Voice;

    invoke-static {v0}, Lcom/grocerydebts/Voice;->access$600(Lcom/grocerydebts/Voice;)Landroid/speech/SpeechRecognizer;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/grocerydebts/Voice$5;->this$0:Lcom/grocerydebts/Voice;

    invoke-static {v0}, Lcom/grocerydebts/Voice;->access$600(Lcom/grocerydebts/Voice;)Landroid/speech/SpeechRecognizer;

    move-result-object v0

    invoke-virtual {v0}, Landroid/speech/SpeechRecognizer;->destroy()V

    iget-object v0, p0, Lcom/grocerydebts/Voice$5;->this$0:Lcom/grocerydebts/Voice;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/grocerydebts/Voice;->access$602(Lcom/grocerydebts/Voice;Landroid/speech/SpeechRecognizer;)Landroid/speech/SpeechRecognizer;

    :cond_0
    return-void
.end method
