.class Lapp/netmirror/nmv2/PipHelper$2;
.super Ljava/lang/Object;
.source "PipHelper.java"
.implements Ljava/lang/Runnable;


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    sget-object v0, Lapp/netmirror/nmv2/PipHelper;->sWebView:Landroid/webkit/WebView;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0}, Landroid/webkit/WebView;->isAttachedToWindow()Z

    move-result v1

    if-nez v1, :cond_1

    const/4 v1, 0x0

    invoke-static {v1}, Lapp/netmirror/nmv2/PipHelper;->setPlaying(Z)V

    return-void

    :cond_1
    const-string v1, "(function(){try{if(window.__sivaPip){return}window.__sivaPip=true;function rep(){var p=false;var h=false;var docs=[document];var fr=document.getElementsByTagName('iframe');for(var j=0;j<fr.length;j++){try{if(fr[j].contentDocument){docs.push(fr[j].contentDocument)}}catch(e){}}for(var k=0;k<docs.length;k++){var vs=docs[k].getElementsByTagName('video');for(var i=0;i<vs.length;i++){var v=vs[i];if(v&&!v.paused&&!v.ended&&v.readyState>2){h=true;p=true}}}pickLang();pickCC();try{SivaPip.setPlaying(p)}catch(e){}try{SivaPip.setHasVideo(h)}catch(e){}}function pickCC(){try{if(window.__sivaCC)return;var vs=document.getElementsByTagName('video');for(var i=0;i<vs.length;i++){var tt=vs[i].textTracks;if(!tt||!tt.length)continue;var en=null;for(var j=0;j<tt.length;j++){var t=tt[j];var l=((t.language||'')+' '+(t.label||'')).toLowerCase();if(/(^|[^a-z])en([^a-z]|$)|english/.test(l)){en=t;break}}if(en){for(var k=0;k<tt.length;k++){try{tt[k].mode=(tt[k]===en)?'showing':'disabled'}catch(e){}}window.__sivaCC=true;}}}catch(e){}}function pickLang(){try{if(window.__sivaLang)return;var bt=document.body?document.body.innerText:'';if(!bt||bt.indexOf('Play')<0)return;var all=document.querySelectorAll('span,div,a,button,li,p,label');var tm=null,en=null;for(var i=0;i<all.length;i++){var e=all[i];if(e.children.length)continue;var t=(e.textContent||'').trim().toLowerCase();if(t.length<2||t.length>12)continue;if(t==='tamil'&&!tm)tm=e;else if(t==='english'&&!en)en=e;}var pk=tm||en;if(pk){window.__sivaLang=true;try{pk.click()}catch(e){}}}catch(e){}}var ev=['play','playing','pause','ended','emptied','stalled'];for(var n=0;n<ev.length;n++){document.addEventListener(ev[n],rep,true)}try{if(document.cookie.indexOf('hd=on')<0){document.cookie='hd=on; path=/; max-age=31536000';fetch('/mobile/setting.php',{method:'POST',headers:{'Content-Type':'application/x-www-form-urlencoded; charset=UTF-8','X-Requested-With':'XMLHttpRequest'},body:'hd=hd',credentials:'include'}).catch(function(){})}}catch(e){}setInterval(rep,1000);rep()}catch(e){}})();"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    const-wide/16 v2, 0x5dc

    invoke-virtual {v0, p0, v2, v3}, Landroid/webkit/WebView;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
