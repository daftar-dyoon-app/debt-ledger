.class Lcom/grocerydebts/MainActivity$Bridge$2$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/grocerydebts/MainActivity$Bridge$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/grocerydebts/MainActivity$Bridge$2;


# direct methods
.method constructor <init>(Lcom/grocerydebts/MainActivity$Bridge$2;)V
    .locals 0

    .line 322
    iput-object p1, p0, Lcom/grocerydebts/MainActivity$Bridge$2$1;->this$2:Lcom/grocerydebts/MainActivity$Bridge$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 11

    .line 323
    new-instance v0, Landroid/widget/EditText;

    iget-object v1, p0, Lcom/grocerydebts/MainActivity$Bridge$2$1;->this$2:Lcom/grocerydebts/MainActivity$Bridge$2;

    iget-object v1, v1, Lcom/grocerydebts/MainActivity$Bridge$2;->this$1:Lcom/grocerydebts/MainActivity$Bridge;

    iget-object v1, v1, Lcom/grocerydebts/MainActivity$Bridge;->this$0:Lcom/grocerydebts/MainActivity;

    invoke-direct {v0, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    new-instance v1, Landroid/widget/EditText;

    iget-object v2, p0, Lcom/grocerydebts/MainActivity$Bridge$2$1;->this$2:Lcom/grocerydebts/MainActivity$Bridge$2;

    iget-object v2, v2, Lcom/grocerydebts/MainActivity$Bridge$2;->this$1:Lcom/grocerydebts/MainActivity$Bridge;

    iget-object v2, v2, Lcom/grocerydebts/MainActivity$Bridge;->this$0:Lcom/grocerydebts/MainActivity;

    invoke-direct {v1, v2}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 324
    const/4 v2, 0x2

    new-array v3, v2, [Landroid/widget/EditText;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    const/4 v5, 0x1

    aput-object v1, v3, v5

    move v6, v4

    :goto_0
    if-ge v6, v2, :cond_0

    aget-object v7, v3, v6

    const/16 v8, 0x12

    invoke-virtual {v7, v8}, Landroid/widget/EditText;->setInputType(I)V

    new-array v8, v5, [Landroid/text/InputFilter;

    new-instance v9, Landroid/text/InputFilter$LengthFilter;

    const/16 v10, 0x8

    invoke-direct {v9, v10}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    aput-object v9, v8, v4

    invoke-virtual {v7, v8}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 325
    :cond_0
    const-string v2, "4-8 \u0623\u0631\u0642\u0627\u0645 / digits"

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    const-string v2, "\u0623\u0639\u062f \u0627\u0644\u0631\u0645\u0632 / repeat"

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 326
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/grocerydebts/MainActivity$Bridge$2$1;->this$2:Lcom/grocerydebts/MainActivity$Bridge$2;

    iget-object v3, v3, Lcom/grocerydebts/MainActivity$Bridge$2;->this$1:Lcom/grocerydebts/MainActivity$Bridge;

    iget-object v3, v3, Lcom/grocerydebts/MainActivity$Bridge;->this$0:Lcom/grocerydebts/MainActivity;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x10

    const/16 v5, 0x30

    invoke-virtual {v2, v5, v3, v5, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 327
    new-instance v3, Landroid/app/AlertDialog$Builder;

    iget-object v4, p0, Lcom/grocerydebts/MainActivity$Bridge$2$1;->this$2:Lcom/grocerydebts/MainActivity$Bridge$2;

    iget-object v4, v4, Lcom/grocerydebts/MainActivity$Bridge$2;->this$1:Lcom/grocerydebts/MainActivity$Bridge;

    iget-object v4, v4, Lcom/grocerydebts/MainActivity$Bridge;->this$0:Lcom/grocerydebts/MainActivity;

    invoke-direct {v3, v4}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v4, "\u0631\u0645\u0632 \u0627\u0644\u062a\u0637\u0628\u064a\u0642 / App PIN"

    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    new-instance v3, Lcom/grocerydebts/MainActivity$Bridge$2$1$1;

    invoke-direct {v3, p0, v0, v1}, Lcom/grocerydebts/MainActivity$Bridge$2$1$1;-><init>(Lcom/grocerydebts/MainActivity$Bridge$2$1;Landroid/widget/EditText;Landroid/widget/EditText;)V

    .line 328
    const-string v0, "\u062d\u0641\u0638 / Save"

    invoke-virtual {v2, v0, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 332
    const-string v1, "\u0625\u0644\u063a\u0627\u0621 / Cancel"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 333
    return-void
.end method
