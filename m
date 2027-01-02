Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798918077;
	b=p6zkBs3Rn4W/qYuJtVymCEbM+P6TXgMpQ+AgDNgOmNHudD3KbFUD8usJTdcsa3J0Nr6a
	 juDBTv5xbpUFD+s9YF3v06xY10yvbOsAjJOYxT3esTmECRNjanaG1lnzwGy2oT7at5lNh
	 /rh0xFpJISCuq49SKoTnEdhaLzUSi7TUdJVXh+civOvJ5PHkMlm8Dfe0V16Sb6WVi+/im
	 TaCpXQnqBI1+QcrByMBgm5Gl5tpLe3oJTv+Y1c+LJOBxjYnLRjF2AF9MQWBUapYF3pB47
	 YsKqzBXrUIFwqjDcyQ1k4dN+k4rs34ykJ3Ed3CidvG8Hi4+y5GMWqo7fud/RylIcAnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798918077;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:In-Reply-To:X-Scanned-By:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Disposition;
	bh=7IFtHwqKmlwSOupiZaH+ojPurX0p/RcOgM3cPNPthkM=;
	b=WuNCJN6l7UbiL1KDtOTqqgWvSGBYKvpE+pLaBfaiuvXXi4JhBD6s1o5JofJPALLHZvI9
	 nhT+tk1cWeAs/HA4CRbwiey7JsHxRd9bizojMHkmmL4leqsWAn7Yl2ZGP8YSKpxvAKB81
	 +zBpFLVmP+MucILNeWinxbkUGIX3Mj06oTZznPeN1hZx0cFWoGsMFzNokyfcMf82xmaJq
	 7zPAg26WycF3FysBH3j3ygl+KmFoK6uw4Nrh8xxTJcY65s+RsjNnJZYukFWVEj+rEviiY
	 LMXnQhkOVqvmUanIWao9FbFbh/vOdevfcF9nxzT7T5LbtO4LcDIrvowAC6DSkn3gkhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cje78kYA;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58A0C606A31F
	for <linux-sparse@vger.kernel.org>; Sat,  2 Jan 2027 19:27:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58A0C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cje78kYA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798918076;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to; bh=7IFtHwqKmlwSOupiZaH+ojPurX0p/RcOgM3cPNPthkM=;
	b=cje78kYA6mkMMiU59p5Ckbo3p9PuICSWg+iqGaBrSlEoP2E5w/aq7wPjgZZBgVhjhH6MWv
	kGZHT8IRh/tpb6uWjEyRGxBZ+CJrlJ67z8QPfC2/b+wTj7ZC0kxbyR6l8PYMmDNeejwdGZ
	fnRXHJfc8uAti6QQygLKBoI55CGepJc=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-241-aJBC8BWPNAmtCACHuK7T2A-1; Sat,
 2 Jan 2027 19:27:54 +0000
X-MC-Unique: aJBC8BWPNAmtCACHuK7T2A-1
X-Mimecast-MFC-AGG-ID: aJBC8BWPNAmtCACHuK7T2A_1798918073
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 7711919560AE;
	Sat,  2 Jan 2027 19:27:53 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id 4C958195609D;
	Sat,  2 Jan 2027 19:27:52 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Sat,  2 Jan 2027 20:27:53 +0100 (CET)
Date: Sat, 2 Jan 2027 20:27:51 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Bart Van Assche <bvanassche@acm.org>
Cc: Alexey Gladkov <legion@kernel.org>, linux-sparse@vger.kernel.org
Subject: [PATCH 3/5] sparse/dissect: fold lookup_member() into
 find_report_member()
Message-ID: <azlPtypEq-JmxQ16@redhat.com>
X-Mailing-List: linux-sparse@vger.kernel.org
List-Id: <linux-sparse.vger.kernel.org>
List-Post: <mailto:linux-sparse@vger.kernel.org>
List-Help: <mailto:linux-sparse+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sparse+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sparse+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sparse+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <azlPmZYXEPqhDmBp@redhat.com>
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: p0LggbmC5mZ1YB2KXQHZsxisXkQWH8G7Edvl2d0CrUo_1798918073
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

After the previous change lookup_member() has a single caller. Fold it
into find_report_member(), kill the trivial __lookup_member() wrapper
and rename __lookup_member_rec() to lookup_member().

Signed-off-by: Oleg Nesterov <oleg@redhat.com>
---
 dissect.c | 31 ++++++++++---------------------
 1 file changed, 10 insertions(+), 21 deletions(-)

diff --git a/dissect.c b/dissect.c
index f72ba170..91a1a69f 100644
--- a/dissect.c
+++ b/dissect.c
@@ -594,9 +594,9 @@ static struct symbol *base_type(struct symbol *sym)
 		?: &bad_ctype;
 }
 
-static struct symbol *__lookup_member_rec(struct symbol *type,
-					  struct ident *name, int *p_addr,
-					  const struct sym_visit_frame *active)
+static struct symbol *lookup_member(struct symbol *type,
+				    struct ident *name, int *p_addr,
+				    const struct sym_visit_frame *active)
 {
 	struct sym_visit_frame frame;
 	struct symbol *node;
@@ -620,8 +620,8 @@ static struct symbol *__lookup_member_rec(struct symbol *type,
 				node->kind = 'm';
 				examine_sym_node(node, type->ident ? type : NULL);
 			}
-			node = __lookup_member_rec(node->ctype.base_type, name,
-						   NULL, &frame);
+			node = lookup_member(node->ctype.base_type, name,
+					     NULL, &frame);
 			if (node)
 				goto found;
 		}
@@ -637,15 +637,11 @@ found:
 	return NULL;
 }
 
-static struct symbol *__lookup_member(struct symbol *type, struct ident *name,
-				      int *p_addr)
-{
-	return __lookup_member_rec(type, name, p_addr, NULL);
-}
-
-static struct symbol *lookup_member(struct symbol *type, struct ident *name, int *addr)
+static struct symbol *find_report_member(usage_t mode, struct position *pos,
+					 struct symbol *type, struct ident *name,
+					 int *p_addr)
 {
-	struct symbol *mem = __lookup_member(type, name, addr);
+	struct symbol *mem = lookup_member(type, name, p_addr, NULL);
 
 	if (!mem) {
 		static struct symbol bad_member = {
@@ -664,14 +660,7 @@ static struct symbol *lookup_member(struct symbol *type, struct ident *name, int
 		examine_sym_node(mem, type->ident ? type : NULL);
 	}
 
-	return mem;
-}
-
-static struct symbol *find_report_member(usage_t mode, struct position *pos,
-					 struct symbol *type, struct ident *name,
-					 int *p_addr)
-{
-	return report_member(mode, pos, type, lookup_member(type, name, p_addr));
+	return report_member(mode, pos, type, mem);
 }
 
 static struct expression *peek_preop(struct expression *expr, int op)
-- 
2.55.0

