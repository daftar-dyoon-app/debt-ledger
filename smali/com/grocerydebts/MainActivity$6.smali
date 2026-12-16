.class Lcom/grocerydebts/MainActivity$6;
.super Landroid/hardware/biometrics/BiometricPrompt$AuthenticationCallback;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/grocerydebts/MainActivity;->authDevice(Ljava/lang/String;Ljava/lang/Runnable;Landroid/widget/TextView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/grocerydebts/MainActivity;

.field final synthetic val$onOk:Ljava/lang/Runnable;

.field final synthetic val$status:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/grocerydebts/MainActivity;Ljava/lang/Runnable;Landroid/widget/TextView;)V
    .locals 0

    .line 127
    iput-object p1, p0, Lcom/grocerydebts/MainActivity$6;->this$0:Lcom/grocerydebts/MainActivity;

    iput-object p2, p0, Lcom/grocerydebts/MainActivity$6;->val$onOk:Ljava/lang/Runnable;

    iput-object p3, p0, Lcom/grocerydebts/MainActivity$6;->val$status:Landroid/widget/TextView;

    invoke-direct {p0}, Landroid/hardware/biometrics/BiometricPrompt$AuthenticationCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onAuthenticationError(ILjava/lang/CharSequence;)V
    .locals 0

    .line 129
    iget-object p1, p0, Lcom/grocerydebts/MainActivity$6;->val$status:Landroid/widget/TextView;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/grocerydebts/MainActivity$6;->val$status:Landroid/widget/TextView;

    if-nez p2, :cond_0

    const-string p2, ""

    :cond_0
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    return-void
.end method

.method public onAuthenticationSucceeded(Landroid/hardware/biometrics/BiometricPrompt$AuthenticationResult;)V
    .locals 0

    .line 128
    iget-object p1, p0, Lcom/grocerydebts/MainActivity$6;->val$onOk:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method
