.class public final Lapp/netmirror/nmv2/PipMenuClick;
.super Ljava/lang/Object;
.source "PipMenuClick.java"
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private final act:Landroid/app/Activity;

.field private final dialog:Landroid/app/Dialog;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Landroid/app/Dialog;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/netmirror/nmv2/PipMenuClick;->act:Landroid/app/Activity;

    iput-object p2, p0, Lapp/netmirror/nmv2/PipMenuClick;->dialog:Landroid/app/Dialog;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    const-string v0, "SivaPiP"

    const-string v1, "PiP menu button clicked"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lapp/netmirror/nmv2/PipMenuClick;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    iget-object v0, p0, Lapp/netmirror/nmv2/PipMenuClick;->act:Landroid/app/Activity;

    invoke-static {v0}, Lapp/netmirror/nmv2/PipHelper;->enterPip(Landroid/app/Activity;)V

    return-void
.end method
