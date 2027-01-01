.class Lapp/netmirror/nmv2/PipHelper$3;
.super Ljava/lang/Object;
.source "PipHelper.java"
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Z


# direct methods
.method constructor <init>(Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lapp/netmirror/nmv2/PipHelper$3;->a:Z

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    sget-object v0, Lapp/netmirror/nmv2/PipHelper;->sButton:Landroid/view/View;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-boolean v1, p0, Lapp/netmirror/nmv2/PipHelper$3;->a:Z

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    goto :goto_0

    :cond_1
    const/16 v1, 0x8

    :goto_0
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method
