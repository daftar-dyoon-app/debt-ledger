.class Lcom/grocerydebts/MainActivity$7;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/grocerydebts/MainActivity;->showLock()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/grocerydebts/MainActivity;

.field final synthetic val$pin:Landroid/widget/EditText;

.field final synthetic val$st:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/grocerydebts/MainActivity;Landroid/widget/EditText;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 146
    iput-object p1, p0, Lcom/grocerydebts/MainActivity$7;->this$0:Lcom/grocerydebts/MainActivity;

    iput-object p2, p0, Lcom/grocerydebts/MainActivity$7;->val$pin:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/grocerydebts/MainActivity$7;->val$st:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 7

    .line 147
    iget-object p1, p0, Lcom/grocerydebts/MainActivity$7;->this$0:Lcom/grocerydebts/MainActivity;

    iget-object v0, p0, Lcom/grocerydebts/MainActivity$7;->val$pin:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/grocerydebts/AppLock;->check(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    iget-object v0, p0, Lcom/grocerydebts/MainActivity$7;->val$pin:Landroid/widget/EditText;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 148
    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/grocerydebts/MainActivity$7;->this$0:Lcom/grocerydebts/MainActivity;

    invoke-static {p1}, Lcom/grocerydebts/MainActivity;->access$200(Lcom/grocerydebts/MainActivity;)V

    goto :goto_1

    :cond_0
    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    iget-object p1, p0, Lcom/grocerydebts/MainActivity$7;->val$st:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0645\u062d\u0627\u0648\u0644\u0627\u062a \u0643\u062b\u064a\u0631\u0629\u060c \u0627\u0646\u062a\u0638\u0631 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/grocerydebts/MainActivity$7;->this$0:Lcom/grocerydebts/MainActivity;

    invoke-static {v1}, Lcom/grocerydebts/AppLock;->waitMs(Landroid/content/Context;)J

    move-result-wide v1

    const-wide/16 v3, 0x3e8

    div-long/2addr v1, v3

    const-wide/16 v5, 0x1

    add-long/2addr v1, v5

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u062b\u0627\u0646\u064a\u0629 / Too many tries, wait "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/grocerydebts/MainActivity$7;->this$0:Lcom/grocerydebts/MainActivity;

    invoke-static {v1}, Lcom/grocerydebts/AppLock;->waitMs(Landroid/content/Context;)J

    move-result-wide v1

    div-long/2addr v1, v3

    add-long/2addr v1, v5

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " s"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lcom/grocerydebts/MainActivity$7;->val$st:Landroid/widget/TextView;

    const-string v0, "\u0631\u0645\u0632 \u062e\u0627\u0637\u0626 / Wrong PIN"

    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 149
    :goto_1
    return-void
.end method
