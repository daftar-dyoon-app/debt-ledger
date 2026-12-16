.class public Lcom/grocerydebts/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/grocerydebts/MainActivity$Bridge;
    }
.end annotation


# static fields
.field private static final PICK:I = 0x7

.field private static final RELOCK_MS:J = 0x7530L


# instance fields
.field private chooser:Landroid/webkit/ValueCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/webkit/ValueCallback<",
            "[",
            "Landroid/net/Uri;",
            ">;"
        }
    .end annotation
.end field

.field private lockView:Landroid/view/View;

.field private volatile locked:Z

.field private pendingLoad:Ljava/lang/Runnable;

.field private rootView:Landroid/widget/FrameLayout;

.field private stoppedAt:J

.field private voice:Lcom/grocerydebts/Voice;

.field private web:Landroid/webkit/WebView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/grocerydebts/MainActivity;)Landroid/webkit/WebView;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/grocerydebts/MainActivity;->web:Landroid/webkit/WebView;

    return-object p0
.end method

.method static synthetic access$100(Lcom/grocerydebts/MainActivity;)Landroid/webkit/ValueCallback;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/grocerydebts/MainActivity;->chooser:Landroid/webkit/ValueCallback;

    return-object p0
.end method

.method static synthetic access$102(Lcom/grocerydebts/MainActivity;Landroid/webkit/ValueCallback;)Landroid/webkit/ValueCallback;
    .locals 0

    .line 22
    iput-object p1, p0, Lcom/grocerydebts/MainActivity;->chooser:Landroid/webkit/ValueCallback;

    return-object p1
.end method

.method static synthetic access$200(Lcom/grocerydebts/MainActivity;)V
    .locals 0

    .line 22
    invoke-direct {p0}, Lcom/grocerydebts/MainActivity;->unlock()V

    return-void
.end method

.method static synthetic access$300(Lcom/grocerydebts/MainActivity;Ljava/lang/String;Ljava/lang/Runnable;Landroid/widget/TextView;)V
    .locals 0

    .line 22
    invoke-direct {p0, p1, p2, p3}, Lcom/grocerydebts/MainActivity;->authDevice(Ljava/lang/String;Ljava/lang/Runnable;Landroid/widget/TextView;)V

    return-void
.end method

.method static synthetic access$400(Lcom/grocerydebts/MainActivity;)V
    .locals 0

    .line 22
    invoke-direct {p0}, Lcom/grocerydebts/MainActivity;->applySecure()V

    return-void
.end method

.method static synthetic access$500(Lcom/grocerydebts/MainActivity;)Z
    .locals 0

    .line 22
    iget-boolean p0, p0, Lcom/grocerydebts/MainActivity;->locked:Z

    return p0
.end method

.method static synthetic access$600(Lcom/grocerydebts/MainActivity;)Landroid/content/SharedPreferences;
    .locals 0

    .line 22
    invoke-direct {p0}, Lcom/grocerydebts/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$700(Lcom/grocerydebts/MainActivity;)Z
    .locals 0

    .line 22
    invoke-direct {p0}, Lcom/grocerydebts/MainActivity;->deviceSecure()Z

    move-result p0

    return p0
.end method

.method static synthetic access$800(Lcom/grocerydebts/MainActivity;)V
    .locals 0

    .line 22
    invoke-direct {p0}, Lcom/grocerydebts/MainActivity;->lockChanged()V

    return-void
.end method

.method static synthetic access$900(Lcom/grocerydebts/MainActivity;)Lcom/grocerydebts/Voice;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/grocerydebts/MainActivity;->voice:Lcom/grocerydebts/Voice;

    return-object p0
.end method

.method private applySecure()V
    .locals 2

    .line 107
    invoke-static {p0}, Lcom/grocerydebts/AppLock;->mode(Landroid/content/Context;)I

    move-result v0

    const/16 v1, 0x2000

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/grocerydebts/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/grocerydebts/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V

    .line 108
    :goto_0
    return-void
.end method

.method private authDevice(Ljava/lang/String;Ljava/lang/Runnable;Landroid/widget/TextView;)V
    .locals 3

    .line 124
    :try_start_0
    new-instance v0, Landroid/hardware/biometrics/BiometricPrompt$Builder;

    invoke-direct {v0, p0}, Landroid/hardware/biometrics/BiometricPrompt$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/hardware/biometrics/BiometricPrompt$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/hardware/biometrics/BiometricPrompt$Builder;

    move-result-object p1

    .line 125
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_0

    const v0, 0x80ff

    invoke-virtual {p1, v0}, Landroid/hardware/biometrics/BiometricPrompt$Builder;->setAllowedAuthenticators(I)Landroid/hardware/biometrics/BiometricPrompt$Builder;

    goto :goto_0

    .line 126
    :cond_0
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/hardware/biometrics/BiometricPrompt$Builder;->setDeviceCredentialAllowed(Z)Landroid/hardware/biometrics/BiometricPrompt$Builder;

    .line 127
    :goto_0
    invoke-virtual {p1}, Landroid/hardware/biometrics/BiometricPrompt$Builder;->build()Landroid/hardware/biometrics/BiometricPrompt;

    move-result-object p1

    new-instance v0, Landroid/os/CancellationSignal;

    invoke-direct {v0}, Landroid/os/CancellationSignal;-><init>()V

    invoke-virtual {p0}, Lcom/grocerydebts/MainActivity;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v1

    new-instance v2, Lcom/grocerydebts/MainActivity$6;

    invoke-direct {v2, p0, p2, p3}, Lcom/grocerydebts/MainActivity$6;-><init>(Lcom/grocerydebts/MainActivity;Ljava/lang/Runnable;Landroid/widget/TextView;)V

    invoke-virtual {p1, v0, v1, v2}, Landroid/hardware/biometrics/BiometricPrompt;->authenticate(Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Landroid/hardware/biometrics/BiometricPrompt$AuthenticationCallback;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 131
    :catchall_0
    move-exception p1

    if-eqz p3, :cond_1

    const-string p1, "Phone screen lock unavailable / \u0642\u0641\u0644 \u0627\u0644\u0647\u0627\u062a\u0641 \u063a\u064a\u0631 \u0645\u062a\u0627\u062d"

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2

    :cond_1
    :goto_1
    nop

    .line 132
    :goto_2
    return-void
.end method

.method private deviceSecure()Z
    .locals 1

    .line 119
    const-string v0, "keyguard"

    invoke-virtual {p0, v0}, Lcom/grocerydebts/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/KeyguardManager;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/KeyguardManager;->isDeviceSecure()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private lockChanged()V
    .locals 1

    .line 163
    new-instance v0, Lcom/grocerydebts/MainActivity$11;

    invoke-direct {v0, p0}, Lcom/grocerydebts/MainActivity$11;-><init>(Lcom/grocerydebts/MainActivity;)V

    invoke-virtual {p0, v0}, Lcom/grocerydebts/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private prefs()Landroid/content/SharedPreferences;
    .locals 2

    .line 170
    const-string v0, "debts"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/grocerydebts/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private relockIfNeeded()V
    .locals 4

    .line 110
    invoke-static {p0}, Lcom/grocerydebts/AppLock;->mode(Landroid/content/Context;)I

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/grocerydebts/MainActivity;->locked:Z

    if-nez v0, :cond_0

    iget-wide v0, p0, Lcom/grocerydebts/MainActivity;->stoppedAt:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/grocerydebts/MainActivity;->stoppedAt:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x7530

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/grocerydebts/MainActivity;->locked:Z

    iget-object v0, p0, Lcom/grocerydebts/MainActivity;->web:Landroid/webkit/WebView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setVisibility(I)V

    invoke-direct {p0}, Lcom/grocerydebts/MainActivity;->showLock()V

    .line 111
    :cond_0
    return-void
.end method

.method private runLoad()V
    .locals 2

    .line 104
    iget-object v0, p0, Lcom/grocerydebts/MainActivity;->pendingLoad:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/grocerydebts/MainActivity;->pendingLoad:Ljava/lang/Runnable;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/grocerydebts/MainActivity;->pendingLoad:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method

.method private showLock()V
    .locals 12

    .line 134
    iget-object v0, p0, Lcom/grocerydebts/MainActivity;->lockView:Landroid/view/View;

    if-eqz v0, :cond_0

    return-void

    .line 135
    :cond_0
    invoke-static {p0}, Lcom/grocerydebts/AppLock;->mode(Landroid/content/Context;)I

    move-result v0

    .line 136
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 137
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x11

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v4, 0x30

    invoke-virtual {v1, v4, v4, v4, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const v4, -0xe085b3

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 138
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 139
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v5, "\u062f\u0641\u062a\u0631 \u0627\u0644\u062f\u064a\u0648\u0646 \u0645\u0642\u0641\u0644\nLocked"

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v5, -0x1

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v6, 0x41c00000    # 24.0f

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setGravity(I)V

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 140
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/16 v6, -0x1658

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v6, 0x41800000    # 16.0f

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v6, 0x0

    const/16 v7, 0x10

    invoke-virtual {v4, v6, v7, v6, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 141
    new-instance v7, Landroid/widget/EditText;

    invoke-direct {v7, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 142
    const-string v8, "\u0641\u062a\u062d / Unlock"

    const/4 v9, 0x2

    if-ne v0, v9, :cond_1

    .line 143
    const/16 v10, 0x12

    invoke-virtual {v7, v10}, Landroid/widget/EditText;->setInputType(I)V

    const-string v10, "PIN / \u0627\u0644\u0631\u0645\u0632"

    invoke-virtual {v7, v10}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    invoke-virtual {v7, v3}, Landroid/widget/EditText;->setGravity(I)V

    invoke-virtual {v7, v5}, Landroid/widget/EditText;->setTextColor(I)V

    const v3, -0x55000001

    invoke-virtual {v7, v3}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 144
    new-array v3, v2, [Landroid/text/InputFilter;

    new-instance v10, Landroid/text/InputFilter$LengthFilter;

    const/16 v11, 0x8

    invoke-direct {v10, v11}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    aput-object v10, v3, v6

    invoke-virtual {v7, v3}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 145
    new-instance v3, Landroid/widget/Button;

    invoke-direct {v3, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v8}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 146
    new-instance v6, Lcom/grocerydebts/MainActivity$7;

    invoke-direct {v6, p0, v7, v4}, Lcom/grocerydebts/MainActivity$7;-><init>(Lcom/grocerydebts/MainActivity;Landroid/widget/EditText;Landroid/widget/TextView;)V

    invoke-virtual {v3, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 151
    :cond_1
    new-instance v3, Landroid/widget/Button;

    invoke-direct {v3, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    if-ne v0, v9, :cond_2

    const-string v8, "\u0641\u062a\u062d \u0628\u0628\u0635\u0645\u0629 \u0623\u0648 \u0642\u0641\u0644 \u0627\u0644\u0647\u0627\u062a\u0641 / Unlock with phone lock"

    :cond_2
    invoke-virtual {v3, v8}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 152
    new-instance v6, Lcom/grocerydebts/MainActivity$8;

    invoke-direct {v6, p0, v4}, Lcom/grocerydebts/MainActivity$8;-><init>(Lcom/grocerydebts/MainActivity;Landroid/widget/TextView;)V

    invoke-virtual {v3, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 153
    if-ne v0, v9, :cond_3

    .line 154
    new-instance v3, Landroid/widget/Button;

    invoke-direct {v3, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v6, "\u0646\u0633\u064a\u062a \u0627\u0644\u0631\u0645\u0632 / Forgot PIN"

    invoke-virtual {v3, v6}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 155
    new-instance v6, Lcom/grocerydebts/MainActivity$9;

    invoke-direct {v6, p0, v4}, Lcom/grocerydebts/MainActivity$9;-><init>(Lcom/grocerydebts/MainActivity;Landroid/widget/TextView;)V

    invoke-virtual {v3, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 159
    :cond_3
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 160
    iput-object v1, p0, Lcom/grocerydebts/MainActivity;->lockView:Landroid/view/View;

    iget-object v3, p0, Lcom/grocerydebts/MainActivity;->rootView:Landroid/widget/FrameLayout;

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v6, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v1, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 161
    if-ne v0, v2, :cond_4

    new-instance v0, Lcom/grocerydebts/MainActivity$10;

    invoke-direct {v0, p0}, Lcom/grocerydebts/MainActivity$10;-><init>(Lcom/grocerydebts/MainActivity;)V

    const-string v1, "\u062f\u0641\u062a\u0631 \u0627\u0644\u062f\u064a\u0648\u0646"

    invoke-direct {p0, v1, v0, v4}, Lcom/grocerydebts/MainActivity;->authDevice(Ljava/lang/String;Ljava/lang/Runnable;Landroid/widget/TextView;)V

    .line 162
    :cond_4
    return-void
.end method

.method private unlock()V
    .locals 3

    .line 115
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/grocerydebts/MainActivity;->locked:Z

    iget-object v1, p0, Lcom/grocerydebts/MainActivity;->lockView:Landroid/view/View;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/grocerydebts/MainActivity;->rootView:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/grocerydebts/MainActivity;->lockView:Landroid/view/View;

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/grocerydebts/MainActivity;->lockView:Landroid/view/View;

    .line 116
    :cond_0
    iget-object v1, p0, Lcom/grocerydebts/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v1, v0}, Landroid/webkit/WebView;->setVisibility(I)V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/grocerydebts/MainActivity;->stoppedAt:J

    invoke-direct {p0}, Lcom/grocerydebts/MainActivity;->runLoad()V

    .line 117
    return-void
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    .line 97
    const/4 v0, 0x7

    if-ne p1, v0, :cond_1

    iget-object p1, p0, Lcom/grocerydebts/MainActivity;->chooser:Landroid/webkit/ValueCallback;

    if-eqz p1, :cond_1

    .line 98
    const/4 p1, -0x1

    const/4 v0, 0x0

    if-ne p2, p1, :cond_0

    if-eqz p3, :cond_0

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    new-array p1, p1, [Landroid/net/Uri;

    const/4 p2, 0x0

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p3

    aput-object p3, p1, p2

    goto :goto_0

    :cond_0
    move-object p1, v0

    .line 99
    :goto_0
    iget-object p2, p0, Lcom/grocerydebts/MainActivity;->chooser:Landroid/webkit/ValueCallback;

    invoke-interface {p2, p1}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    .line 100
    iput-object v0, p0, Lcom/grocerydebts/MainActivity;->chooser:Landroid/webkit/ValueCallback;

    .line 102
    :cond_1
    return-void
.end method

.method public onBackPressed()V
    .locals 1

    .line 168
    iget-object v0, p0, Lcom/grocerydebts/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->canGoBack()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/grocerydebts/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->goBack()V

    goto :goto_0

    :cond_0
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    .line 35
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 36
    new-instance v0, Landroid/webkit/WebView;

    invoke-direct {v0, p0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/grocerydebts/MainActivity;->web:Landroid/webkit/WebView;

    .line 38
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 39
    iput-object v0, p0, Lcom/grocerydebts/MainActivity;->rootView:Landroid/widget/FrameLayout;

    .line 40
    const v1, -0xe085b3

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 41
    iget-object v1, p0, Lcom/grocerydebts/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 42
    new-instance v1, Lcom/grocerydebts/MainActivity$1;

    invoke-direct {v1, p0}, Lcom/grocerydebts/MainActivity$1;-><init>(Lcom/grocerydebts/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 53
    invoke-virtual {p0, v0}, Lcom/grocerydebts/MainActivity;->setContentView(Landroid/view/View;)V

    .line 54
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    const/4 v2, 0x0

    if-lt v0, v1, :cond_0

    .line 55
    invoke-virtual {p0}, Lcom/grocerydebts/MainActivity;->getOnBackInvokedDispatcher()Landroid/window/OnBackInvokedDispatcher;

    move-result-object v0

    new-instance v1, Lcom/grocerydebts/MainActivity$2;

    invoke-direct {v1, p0}, Lcom/grocerydebts/MainActivity$2;-><init>(Lcom/grocerydebts/MainActivity;)V

    invoke-interface {v0, v2, v1}, Landroid/window/OnBackInvokedDispatcher;->registerOnBackInvokedCallback(ILandroid/window/OnBackInvokedCallback;)V

    .line 59
    :cond_0
    iget-object v0, p0, Lcom/grocerydebts/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    .line 60
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 61
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 62
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setAllowFileAccess(Z)V

    .line 63
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setAllowFileAccessFromFileURLs(Z)V

    .line 64
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setAllowUniversalAccessFromFileURLs(Z)V

    .line 65
    new-instance v0, Lcom/grocerydebts/Voice;

    iget-object v3, p0, Lcom/grocerydebts/MainActivity;->web:Landroid/webkit/WebView;

    invoke-direct {v0, p0, v3}, Lcom/grocerydebts/Voice;-><init>(Landroid/app/Activity;Landroid/webkit/WebView;)V

    iput-object v0, p0, Lcom/grocerydebts/MainActivity;->voice:Lcom/grocerydebts/Voice;

    .line 66
    iget-object v0, p0, Lcom/grocerydebts/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v3, Lcom/grocerydebts/MainActivity$Bridge;

    invoke-direct {v3, p0}, Lcom/grocerydebts/MainActivity$Bridge;-><init>(Lcom/grocerydebts/MainActivity;)V

    const-string v4, "AndroidBridge"

    invoke-virtual {v0, v3, v4}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 67
    iget-object v0, p0, Lcom/grocerydebts/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v3, Lcom/grocerydebts/MainActivity$3;

    invoke-direct {v3, p0}, Lcom/grocerydebts/MainActivity$3;-><init>(Lcom/grocerydebts/MainActivity;)V

    invoke-virtual {v0, v3}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 75
    iget-object v0, p0, Lcom/grocerydebts/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v3, Lcom/grocerydebts/MainActivity$4;

    invoke-direct {v3, p0}, Lcom/grocerydebts/MainActivity$4;-><init>(Lcom/grocerydebts/MainActivity;)V

    invoke-virtual {v0, v3}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 86
    invoke-static {p0}, Lcom/grocerydebts/Backup;->schedule(Landroid/content/Context;)V

    invoke-static {p0}, Lcom/grocerydebts/Backup;->catchUp(Landroid/content/Context;)V

    .line 87
    nop

    .line 88
    new-instance v0, Lcom/grocerydebts/MainActivity$5;

    invoke-direct {v0, p0, p1}, Lcom/grocerydebts/MainActivity$5;-><init>(Lcom/grocerydebts/MainActivity;Landroid/os/Bundle;)V

    iput-object v0, p0, Lcom/grocerydebts/MainActivity;->pendingLoad:Ljava/lang/Runnable;

    .line 89
    invoke-static {p0}, Lcom/grocerydebts/AppLock;->mode(Landroid/content/Context;)I

    move-result p1

    if-eqz p1, :cond_1

    move v2, v1

    :cond_1
    iput-boolean v2, p0, Lcom/grocerydebts/MainActivity;->locked:Z

    .line 90
    invoke-direct {p0}, Lcom/grocerydebts/MainActivity;->applySecure()V

    .line 91
    iget-boolean p1, p0, Lcom/grocerydebts/MainActivity;->locked:Z

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/grocerydebts/MainActivity;->web:Landroid/webkit/WebView;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->setVisibility(I)V

    invoke-direct {p0}, Lcom/grocerydebts/MainActivity;->showLock()V

    goto :goto_0

    :cond_2
    invoke-direct {p0}, Lcom/grocerydebts/MainActivity;->runLoad()V

    .line 92
    :goto_0
    return-void
.end method

.method protected onPause()V
    .locals 1

    .line 165
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    iget-object v0, p0, Lcom/grocerydebts/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->onPause()V

    iget-object v0, p0, Lcom/grocerydebts/MainActivity;->voice:Lcom/grocerydebts/Voice;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/grocerydebts/MainActivity;->voice:Lcom/grocerydebts/Voice;

    invoke-virtual {v0}, Lcom/grocerydebts/Voice;->stop()V

    :cond_0
    return-void
.end method

.method protected onResume()V
    .locals 1

    .line 166
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    iget-object v0, p0, Lcom/grocerydebts/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->onResume()V

    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 1

    .line 94
    invoke-super {p0, p1}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V

    iget-object v0, p0, Lcom/grocerydebts/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0, p1}, Landroid/webkit/WebView;->saveState(Landroid/os/Bundle;)Landroid/webkit/WebBackForwardList;

    return-void
.end method

.method protected onStart()V
    .locals 0

    .line 113
    invoke-super {p0}, Landroid/app/Activity;->onStart()V

    invoke-direct {p0}, Lcom/grocerydebts/MainActivity;->relockIfNeeded()V

    return-void
.end method

.method protected onStop()V
    .locals 2

    .line 112
    invoke-super {p0}, Landroid/app/Activity;->onStop()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/grocerydebts/MainActivity;->stoppedAt:J

    return-void
.end method
