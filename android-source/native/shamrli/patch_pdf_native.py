#!/usr/bin/env python3
from pathlib import Path
import sys
p=Path(sys.argv[1]);s=p.read_text();cls='Lcom/quranoffline/preview/MushafiEditions;'
def meth(name,fn):
 global s
 i=s.index(name);j=s.index('.end method',i);s=s[:i]+fn(s[i:j])+s[j:]
def once(x,a,b):
 assert x.count(a)==1,(a,x.count(a));return x.replace(a,b)
def job(x):
 x=once(x,'    move-object v7, v2\n\n    :goto_3c','    move-object v7, v2\n    const/4 v9, 0x0\n\n    :goto_3c')
 # v9 is the first Throwable and must survive each attempt. Probe only the same chosen source, with no file writes.
 x=once(x,'    invoke-direct {p0, v7, v4, p1}, '+cls+'->save',f'    invoke-static {{v7}}, {cls}->probe(Ljava/lang/String;)V\n    invoke-direct {{p0, v7, v4, p1}}, {cls}->save')
 x=once(x,'    :cond_68\n    :try_start_68\n    throw v7','    :cond_68\n    :try_start_68\n    if-eqz v9, :pdf_final_failure\n    throw v9\n  :pdf_final_failure\n    throw v7')
 x=once(x,'    :catch_6f\n    move-exception v7\n\n    add-int/lit8 v6, v6, 0x1','    :catch_6f\n    move-exception v7\n    if-nez v9, :pdf_keep_first\n    move-object v9, v7\n  :pdf_keep_first\n    add-int/lit8 v6, v6, 0x1')
 x=once(x,'    :catch_7b\n    invoke-virtual','    :catch_7b\n    move-exception v10\n    invoke-virtual')
 x=once(x,'    const-string v0, "Could not save this exact edition"',f'    invoke-static {{v10}}, {cls}->pdfError(Ljava/lang/Throwable;)Ljava/lang/String;\n    move-result-object v0')
 return x
meth('.method synthetic lambda$0$com-quranoffline-preview-MushafiEditions',job)
def status(x):
 x=once(x,'    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->resolve',f'    invoke-direct {{p0, v0}}, {cls}->progress(Lcom/getcapacitor/JSObject;)V\n    invoke-virtual {{p1, v0}}, Lcom/getcapacitor/PluginCall;->resolve');return x
meth('.method public status(Lcom/getcapacitor/PluginCall;)V',status)
s+=f'''
.method private progress(Lcom/getcapacitor/JSObject;)V
    .registers 7
    invoke-virtual {{p0}}, {cls}->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual {{v0}}, Landroid/content/Context;->getFilesDir()Ljava/io/File;
    move-result-object v0
    new-instance v1, Ljava/io/File;
    const-string v2, "mushafi-shamrli-1431-v1.part"
    invoke-direct {{v1,v0,v2}}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-virtual {{v1}}, Ljava/io/File;->length()J
    move-result-wide v2
    const-string v4, "receivedBytes"
    invoke-virtual {{p1,v4,v2,v3}}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;J)Lcom/getcapacitor/JSObject;
    invoke-virtual {{v0}}, Ljava/io/File;->getUsableSpace()J
    move-result-wide v2
    const-string v4, "availableBytes"
    invoke-virtual {{p1,v4,v2,v3}}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;J)Lcom/getcapacitor/JSObject;
    iget-object v0,p0,{cls}->active:Ljava/util/concurrent/atomic/AtomicReference;
    invoke-virtual {{v0}},Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;
    move-result-object v0
    if-eqz v0,:inactive
    const/4 v0,0x1
    goto :running
  :inactive
    const/4 v0,0x0
  :running
    const-string v1,"downloading"
    invoke-virtual {{p1,v1,v0}},Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;
    return-void
.end method

.method private static probe(Ljava/lang/String;)V
    .registers 6
    new-instance v0,Ljava/net/URL;
    invoke-direct {{v0,p0}},Ljava/net/URL;-><init>(Ljava/lang/String;)V
    invoke-virtual {{v0}},Ljava/net/URL;->openConnection()Ljava/net/URLConnection;
    move-result-object v0
    check-cast v0,Ljavax/net/ssl/HttpsURLConnection;
  :probe_start
    const/4 v1,0x0
    invoke-virtual {{v0,v1}},Ljavax/net/ssl/HttpsURLConnection;->setInstanceFollowRedirects(Z)V
    const/16 v1,0x1f40
    invoke-virtual {{v0,v1}},Ljavax/net/ssl/HttpsURLConnection;->setConnectTimeout(I)V
    invoke-virtual {{v0,v1}},Ljavax/net/ssl/HttpsURLConnection;->setReadTimeout(I)V
    const-string v1,"Range"
    const-string v2,"bytes=0-0"
    invoke-virtual {{v0,v1,v2}},Ljavax/net/ssl/HttpsURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    const-string v1,"Accept-Encoding"
    const-string v2,"identity"
    invoke-virtual {{v0,v1,v2}},Ljavax/net/ssl/HttpsURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    const-string v1,"User-Agent"
    const-string v2,"Mushafi Android (optional Internet Archive PDF download)"
    invoke-virtual {{v0,v1,v2}},Ljavax/net/ssl/HttpsURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual {{v0}},Ljavax/net/ssl/HttpsURLConnection;->getResponseCode()I
    move-result v1
    const/16 v2,0xc8
    if-eq v1,v2,:probe_type
    const/16 v2,0xce
    if-eq v1,v2,:probe_type
    new-instance v2,Ljava/lang/StringBuilder;
    const-string v3,"PDF_HTTP_"
    invoke-direct {{v2,v3}},Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual {{v2,v1}},Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    invoke-virtual {{v2}},Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    new-instance v1,Ljava/io/IOException;
    invoke-direct {{v1,v2}},Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    throw v1
  :probe_type
    invoke-virtual {{v0}},Ljavax/net/ssl/HttpsURLConnection;->getContentType()Ljava/lang/String;
    move-result-object v1
    if-eqz v1,:probe_bad
    sget-object v2,Ljava/util/Locale;->ROOT:Ljava/util/Locale;
    invoke-virtual {{v1,v2}},Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object v1
    const-string v2,"application/pdf"
    invoke-virtual {{v1,v2}},Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v1
    if-nez v1,:probe_ok
  :probe_bad
    new-instance v1,Ljava/io/IOException;
    const-string v2,"Unexpected PDF source"
    invoke-direct {{v1,v2}},Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    throw v1
  :probe_ok
  :probe_end
    .catchall {{:probe_start .. :probe_end}} :probe_cleanup
    invoke-virtual {{v0}},Ljavax/net/ssl/HttpsURLConnection;->disconnect()V
    return-void
  :probe_cleanup
    move-exception v1
    invoke-virtual {{v0}},Ljavax/net/ssl/HttpsURLConnection;->disconnect()V
    throw v1
.end method

.method private static pdfError(Ljava/lang/Throwable;)Ljava/lang/String;
    .registers 4
    instance-of v0,p0,Ljava/net/UnknownHostException;
    if-eqz v0,:pdf_tls
    const-string v0,"PDF_DNS"
    return-object v0
  :pdf_tls
    instance-of v0,p0,Ljavax/net/ssl/SSLException;
    if-eqz v0,:pdf_timeout
    const-string v0,"PDF_TLS"
    return-object v0
  :pdf_timeout
    instance-of v0,p0,Ljava/net/SocketTimeoutException;
    if-eqz v0,:pdf_connection
    const-string v0,"PDF_TIMEOUT"
    return-object v0
  :pdf_connection
    instance-of v0,p0,Ljava/net/SocketException;
    if-eqz v0,:pdf_storage
    const-string v0,"PDF_CONNECTION"
    return-object v0
  :pdf_storage
    instance-of v0,p0,Ljava/lang/SecurityException;
    if-nez v0,:pdf_private
    instance-of v0,p0,Ljava/io/FileNotFoundException;
    if-nez v0,:pdf_private
    invoke-virtual {{p0}},Ljava/lang/Throwable;->getMessage()Ljava/lang/String;
    move-result-object v0
    if-eqz v0,:pdf_unknown
    const-string v1,"Insufficient space"
    invoke-virtual {{v1,v0}},Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1,:pdf_http_error
    const-string v0,"PDF_STORAGE"
    return-object v0
  :pdf_http_error
    const-string v1,"PDF_HTTP_"
    invoke-virtual {{v0,v1}},Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1,:pdf_verify
    return-object v0
  :pdf_verify
    const-string v1,"Unexpected PDF"
    invoke-virtual {{v0,v1}},Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1,:pdf_unknown
    const-string v0,"PDF_VERIFY"
    return-object v0
  :pdf_private
    const-string v0,"PDF_PRIVATE_STORAGE"
    return-object v0
  :pdf_unknown
    const-string v0,"PDF_INCOMPLETE"
    return-object v0
.end method
''';p.write_text(s)
