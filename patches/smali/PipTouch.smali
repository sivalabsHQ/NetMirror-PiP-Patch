.class public final Lapp/netmirror/nmv2/PipTouch;
.super Ljava/lang/Object;
.source "PipTouch.java"
.implements Landroid/view/View$OnTouchListener;
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field private final act:Landroid/app/Activity;

.field private dragging:Z

.field private dx:F

.field private dy:F


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/netmirror/nmv2/PipTouch;->act:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lapp/netmirror/nmv2/PipTouch;->dragging:Z

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/view/View;->performHapticFeedback(I)Z

    return v0
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 9

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-nez v0, :cond_1

    const/4 v1, 0x0

    iput-boolean v1, p0, Lapp/netmirror/nmv2/PipTouch;->dragging:Z

    const/4 v2, 0x2

    new-array v2, v2, [I

    invoke-virtual {p1, v2}, Landroid/view/View;->getLocationOnScreen([I)V

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v3

    aget v4, v2, v1

    int-to-float v4, v4

    sub-float/2addr v3, v4

    iput v3, p0, Lapp/netmirror/nmv2/PipTouch;->dx:F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v3

    const/4 v4, 0x1

    aget v5, v2, v4

    int-to-float v5, v5

    sub-float/2addr v3, v5

    iput v3, p0, Lapp/netmirror/nmv2/PipTouch;->dy:F

    return v1

    :cond_1
    const/4 v1, 0x2

    if-ne v0, v1, :cond_4

    iget-boolean v1, p0, Lapp/netmirror/nmv2/PipTouch;->dragging:Z

    if-nez v1, :cond_2

    const/4 v1, 0x0

    return v1

    :cond_2
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    iget v2, p0, Lapp/netmirror/nmv2/PipTouch;->dx:F

    sub-float/2addr v1, v2

    float-to-int v1, v1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v2

    iget v3, p0, Lapp/netmirror/nmv2/PipTouch;->dy:F

    sub-float/2addr v2, v3

    float-to-int v2, v2

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v4

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v5

    sub-int/2addr v4, v5

    invoke-virtual {v3}, Landroid/view/View;->getHeight()I

    move-result v5

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v6

    sub-int/2addr v5, v6

    if-gez v1, :cond_5

    const/4 v1, 0x0

    :cond_5
    if-gez v2, :cond_6

    const/4 v2, 0x0

    :cond_6
    if-le v1, v4, :cond_7

    move v1, v4

    :cond_7
    if-le v2, v5, :cond_8

    move v2, v5

    :cond_8
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v4, 0x33

    iput v4, v3, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    iput v1, v3, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    iput v2, v3, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    invoke-virtual {p1, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v1, 0x1

    return v1

    :cond_4
    const/4 v1, 0x1

    if-eq v0, v1, :cond_9

    const/4 v1, 0x3

    if-ne v0, v1, :cond_10

    :cond_9
    iget-boolean v1, p0, Lapp/netmirror/nmv2/PipTouch;->dragging:Z

    if-eqz v1, :cond_10

    const/4 v1, 0x0

    iput-boolean v1, p0, Lapp/netmirror/nmv2/PipTouch;->dragging:Z

    iget-object v1, p0, Lapp/netmirror/nmv2/PipTouch;->act:Landroid/app/Activity;

    invoke-static {v1, p1}, Lapp/netmirror/nmv2/PipHelper;->savePos(Landroid/app/Activity;Landroid/view/View;)V

    const/4 v1, 0x1

    return v1

    :cond_10
    const/4 v1, 0x0

    return v1
.end method
