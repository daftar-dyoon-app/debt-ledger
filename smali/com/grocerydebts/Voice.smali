.class final Lcom/grocerydebts/Voice;
.super Ljava/lang/Object;
.source "Voice.java"


# instance fields
.field private final act:Landroid/app/Activity;

.field private rec:Landroid/speech/SpeechRecognizer;

.field private final web:Landroid/webkit/WebView;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/webkit/WebView;)V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/grocerydebts/Voice;->act:Landroid/app/Activity;

    iput-object p2, p0, Lcom/grocerydebts/Voice;->web:Landroid/webkit/WebView;

    return-void
.end method

.method static synthetic access$000(Lcom/grocerydebts/Voice;)Landroid/webkit/WebView;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/grocerydebts/Voice;->web:Landroid/webkit/WebView;

    return-object p0
.end method

.method static synthetic access$100(Lcom/grocerydebts/Voice;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 23
    invoke-direct {p0, p1, p2}, Lcom/grocerydebts/Voice;->emit(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$200(Lcom/grocerydebts/Voice;)Landroid/app/Activity;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/grocerydebts/Voice;->act:Landroid/app/Activity;

    return-object p0
.end method

.method static synthetic access$300(Lcom/grocerydebts/Voice;Ljava/lang/String;)Landroid/content/Intent;
    .locals 0

    .line 23
    invoke-direct {p0, p1}, Lcom/grocerydebts/Voice;->intent(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$400(Ljava/util/List;)Ljava/lang/String;
    .locals 0

    .line 23
    invoke-static {p0}, Lcom/grocerydebts/Voice;->arTag(Ljava/util/List;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$500(Lcom/grocerydebts/Voice;Ljava/lang/String;)V
    .locals 0

    .line 23
    invoke-direct {p0, p1}, Lcom/grocerydebts/Voice;->listen(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$600(Lcom/grocerydebts/Voice;)Landroid/speech/SpeechRecognizer;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/grocerydebts/Voice;->rec:Landroid/speech/SpeechRecognizer;

    return-object p0
.end method

.method static synthetic access$602(Lcom/grocerydebts/Voice;Landroid/speech/SpeechRecognizer;)Landroid/speech/SpeechRecognizer;
    .locals 0

    .line 23
    iput-object p1, p0, Lcom/grocerydebts/Voice;->rec:Landroid/speech/SpeechRecognizer;

    return-object p1
.end method

.method private static arTag(Ljava/util/List;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 48
    if-eqz p0, :cond_1

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ar"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private emit(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 28
    iget-object v0, p0, Lcom/grocerydebts/Voice;->act:Landroid/app/Activity;

    new-instance v1, Lcom/grocerydebts/Voice$1;

    invoke-direct {v1, p0, p1, p2}, Lcom/grocerydebts/Voice$1;-><init>(Lcom/grocerydebts/Voice;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 32
    return-void
.end method

.method private intent(Ljava/lang/String;)Landroid/content/Intent;
    .locals 3

    .line 41
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.speech.action.RECOGNIZE_SPEECH"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 42
    const-string v1, "android.speech.extra.LANGUAGE_MODEL"

    const-string v2, "free_form"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 43
    const-string v1, "android.speech.extra.LANGUAGE"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 44
    const-string p1, "android.speech.extra.PREFER_OFFLINE"

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 45
    const-string p1, "android.speech.extra.MAX_RESULTS"

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 46
    return-object v0
.end method

.method private listen(Ljava/lang/String;)V
    .locals 2

    .line 70
    iget-object v0, p0, Lcom/grocerydebts/Voice;->rec:Landroid/speech/SpeechRecognizer;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/grocerydebts/Voice;->rec:Landroid/speech/SpeechRecognizer;

    invoke-virtual {v0}, Landroid/speech/SpeechRecognizer;->destroy()V

    .line 71
    :cond_0
    iget-object v0, p0, Lcom/grocerydebts/Voice;->act:Landroid/app/Activity;

    invoke-static {v0}, Landroid/speech/SpeechRecognizer;->createOnDeviceSpeechRecognizer(Landroid/content/Context;)Landroid/speech/SpeechRecognizer;

    move-result-object v0

    iput-object v0, p0, Lcom/grocerydebts/Voice;->rec:Landroid/speech/SpeechRecognizer;

    .line 72
    iget-object v0, p0, Lcom/grocerydebts/Voice;->rec:Landroid/speech/SpeechRecognizer;

    new-instance v1, Lcom/grocerydebts/Voice$3;

    invoke-direct {v1, p0}, Lcom/grocerydebts/Voice$3;-><init>(Lcom/grocerydebts/Voice;)V

    invoke-virtual {v0, v1}, Landroid/speech/SpeechRecognizer;->setRecognitionListener(Landroid/speech/RecognitionListener;)V

    .line 86
    iget-object v0, p0, Lcom/grocerydebts/Voice;->rec:Landroid/speech/SpeechRecognizer;

    invoke-direct {p0, p1}, Lcom/grocerydebts/Voice;->intent(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/speech/SpeechRecognizer;->startListening(Landroid/content/Intent;)V

    .line 87
    return-void
.end method


# virtual methods
.method download(Ljava/lang/String;)V
    .locals 2

    .line 90
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-ge v0, v1, :cond_0

    const-string p1, "unavailable"

    const-string v0, ""

    invoke-direct {p0, p1, v0}, Lcom/grocerydebts/Voice;->emit(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 91
    :cond_0
    iget-object v0, p0, Lcom/grocerydebts/Voice;->act:Landroid/app/Activity;

    new-instance v1, Lcom/grocerydebts/Voice$4;

    invoke-direct {v1, p0, p1}, Lcom/grocerydebts/Voice$4;-><init>(Lcom/grocerydebts/Voice;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 99
    return-void
.end method

.method hasPerm()Z
    .locals 2

    .line 33
    iget-object v0, p0, Lcom/grocerydebts/Voice;->act:Landroid/app/Activity;

    const-string v1, "android.permission.RECORD_AUDIO"

    invoke-virtual {v0, v1}, Landroid/app/Activity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method onDevice()Z
    .locals 2

    .line 34
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_0

    iget-object v0, p0, Lcom/grocerydebts/Voice;->act:Landroid/app/Activity;

    invoke-static {v0}, Landroid/speech/SpeechRecognizer;->isOnDeviceRecognitionAvailable(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method start()V
    .locals 2

    .line 52
    iget-object v0, p0, Lcom/grocerydebts/Voice;->act:Landroid/app/Activity;

    new-instance v1, Lcom/grocerydebts/Voice$2;

    invoke-direct {v1, p0}, Lcom/grocerydebts/Voice$2;-><init>(Lcom/grocerydebts/Voice;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 68
    return-void
.end method

.method status()Ljava/lang/String;
    .locals 3

    .line 37
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ondevice"

    invoke-virtual {p0}, Lcom/grocerydebts/Voice;->onDevice()Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v1, "perm"

    invoke-virtual {p0}, Lcom/grocerydebts/Voice;->hasPerm()Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v1, "sdk"

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 38
    :catch_0
    move-exception v0

    const-string v0, "{}"

    return-object v0
.end method

.method stop()V
    .locals 2

    .line 100
    iget-object v0, p0, Lcom/grocerydebts/Voice;->act:Landroid/app/Activity;

    new-instance v1, Lcom/grocerydebts/Voice$5;

    invoke-direct {v1, p0}, Lcom/grocerydebts/Voice$5;-><init>(Lcom/grocerydebts/Voice;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
