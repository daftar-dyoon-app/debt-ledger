.class Lcom/grocerydebts/MainActivity$Bridge$2$1$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/grocerydebts/MainActivity$Bridge$2$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$3:Lcom/grocerydebts/MainActivity$Bridge$2$1;

.field final synthetic val$a:Landroid/widget/EditText;

.field final synthetic val$c:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/grocerydebts/MainActivity$Bridge$2$1;Landroid/widget/EditText;Landroid/widget/EditText;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 328
    iput-object p1, p0, Lcom/grocerydebts/MainActivity$Bridge$2$1$1;->this$3:Lcom/grocerydebts/MainActivity$Bridge$2$1;

    iput-object p2, p0, Lcom/grocerydebts/MainActivity$Bridge$2$1$1;->val$a:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/grocerydebts/MainActivity$Bridge$2$1$1;->val$c:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 329
    iget-object p1, p0, Lcom/grocerydebts/MainActivity$Bridge$2$1$1;->val$a:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 330
    iget-object p2, p0, Lcom/grocerydebts/MainActivity$Bridge$2$1$1;->val$c:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    iget-object p2, p0, Lcom/grocerydebts/MainActivity$Bridge$2$1$1;->this$3:Lcom/grocerydebts/MainActivity$Bridge$2$1;

    iget-object p2, p2, Lcom/grocerydebts/MainActivity$Bridge$2$1;->this$2:Lcom/grocerydebts/MainActivity$Bridge$2;

    iget-object p2, p2, Lcom/grocerydebts/MainActivity$Bridge$2;->this$1:Lcom/grocerydebts/MainActivity$Bridge;

    iget-object p2, p2, Lcom/grocerydebts/MainActivity$Bridge;->this$0:Lcom/grocerydebts/MainActivity;

    invoke-static {p2, p1}, Lcom/grocerydebts/AppLock;->setPin(Landroid/content/Context;Ljava/lang/String;)Z

    .line 331
    :cond_0
    iget-object p1, p0, Lcom/grocerydebts/MainActivity$Bridge$2$1$1;->this$3:Lcom/grocerydebts/MainActivity$Bridge$2$1;

    iget-object p1, p1, Lcom/grocerydebts/MainActivity$Bridge$2$1;->this$2:Lcom/grocerydebts/MainActivity$Bridge$2;

    iget-object p1, p1, Lcom/grocerydebts/MainActivity$Bridge$2;->this$1:Lcom/grocerydebts/MainActivity$Bridge;

    iget-object p1, p1, Lcom/grocerydebts/MainActivity$Bridge;->this$0:Lcom/grocerydebts/MainActivity;

    invoke-static {p1}, Lcom/grocerydebts/MainActivity;->access$800(Lcom/grocerydebts/MainActivity;)V

    .line 332
    return-void
.end method
