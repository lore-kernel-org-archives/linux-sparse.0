Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798918083;
	b=to9Zu1SSZW5gwUk+HgCya7i5ZwLkXH2ZISJ5YsSJyS7PUp9HGcjI7cZxBolBU41CLk+Y
	 wTpf2bLD6KxkxMLlPG6dw8zcltBRxAboq6cUMSLZe/KwON1w6SBT6lpTZ1oGZvPPbCDbm
	 1cgXZICgnOzG2h17HO4Rr3wVr+VhKdLwrxosCVlgWmYyxEWeYO6Ya6t9ZkgKZ7YT8dl4p
	 +XrUiFixDBADjFA1968u0dKu2QyRv7TFZrnB/FSGgyEJDLLjtlMSDnV1+/a88V2CNRukX
	 LgKyN1pzfChs63R+ebx3Y+VRn/SXqRYQemDHL0282erV4jCHsrK6GvtYbzXtrn9MXnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798918083;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:In-Reply-To:X-Scanned-By:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Disposition;
	bh=IDzp+2Ww/UUc+FUApWKxjLxBSQR5KB/Z1pOycCgqZAM=;
	b=3vcIGVdEz9iUMwJa3UP9ophcLWqInx+gcf2SpKa7cvja9sOLzTbbn6anXegwY4BgiFl0
	 DjKOCHilR/i3q17eEiEaJ+0OyaAMDDtZf5aeOB3H6Xj8H1UFl/DD7BDEGhhp7YdK4kOuQ
	 naQVxd62+h0WuwewJUHDa+wO89q8NRm1qXd0Zlex9XdpNLQ84Lb2aLa4sX7nS6xxJ9QQq
	 69W3IMjcj6sjn8ujkOzSmXVtRy8f81DF/bvWXDFE7Tcv2eoY/fHsDe6mCsaZ3FI5q4fB7
	 au7tcHVruYqO3CcMKhfqYme+u/MNuomDHtlKtc70uPVY5NHPpkS5aTIxsEILEDl5utg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=M4I+5bdF;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0DF6606A684
	for <linux-sparse@vger.kernel.org>; Sat,  2 Jan 2027 19:28:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0DF6606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=M4I+5bdF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798918081;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to; bh=IDzp+2Ww/UUc+FUApWKxjLxBSQR5KB/Z1pOycCgqZAM=;
	b=M4I+5bdFOXD9pq+twisKVpy+mUwiruYtmzoQtVF/ZcVgpyxO16RBeLi4z7lYlkwzg59+Ae
	IYJh/Gufb7eQAYoYH+ByyDOhhm7Bo6uYfnONY5ILAA1XTc2T/pUe/NCxO7uXUN7D2x1uM0
	xohYE4Tvmtfq23niMhUDGCGQfBZZFoM=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-584-qm0D7UQLMdyKDL8HgEebTA-1; Sat,
 2 Jan 2027 19:27:56 +0000
X-MC-Unique: qm0D7UQLMdyKDL8HgEebTA-1
X-Mimecast-MFC-AGG-ID: qm0D7UQLMdyKDL8HgEebTA_1798918076
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id D76781800578;
	Sat,  2 Jan 2027 19:27:55 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id D143B18005BD;
	Sat,  2 Jan 2027 19:27:54 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Sat,  2 Jan 2027 20:27:55 +0100 (CET)
Date: Sat, 2 Jan 2027 20:27:53 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Bart Van Assche <bvanassche@acm.org>
Cc: Alexey Gladkov <legion@kernel.org>, linux-sparse@vger.kernel.org
Subject: [PATCH 4/5] sparse/dissect: introduce struct lookup_args for
 lookup_member()
Message-ID: <azlPuSlaMQiRcDS6@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: W3GFFouxlXS728QwtznELvs0VFoD-nbB4CG_PfCPWYw_1798918076
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

No functional changes, preparation for the next patch.

The new "struct lookup_args" bundles the current name/p_addr arguments
of lookup_member().

Signed-off-by: Oleg Nesterov <oleg@redhat.com>
---
 dissect.c | 27 +++++++++++++++++----------
 1 file changed, 17 insertions(+), 10 deletions(-)

diff --git a/dissect.c b/dissect.c
index 91a1a69f..052adc5b 100644
--- a/dissect.c
+++ b/dissect.c
@@ -594,8 +594,12 @@ static struct symbol *base_type(struct symbol *sym)
 		?: &bad_ctype;
 }
 
-static struct symbol *lookup_member(struct symbol *type,
-				    struct ident *name, int *p_addr,
+struct lookup_args {
+	struct ident *name;
+	int *p_addr;
+};
+
+static struct symbol *lookup_member(struct symbol *type, struct lookup_args *la,
 				    const struct sym_visit_frame *active)
 {
 	struct sym_visit_frame frame;
@@ -611,8 +615,8 @@ static struct symbol *lookup_member(struct symbol *type,
 	frame.prev = active;
 	flush_pending_su(type);
 	FOR_EACH_PTR(type->symbol_list, node)
-		if (!name) {
-			if (addr == *p_addr)
+		if (!la->name) {
+			if (*la->p_addr == addr)
 				return node;
 		}
 		else if (node->ident == NULL) {
@@ -620,15 +624,14 @@ static struct symbol *lookup_member(struct symbol *type,
 				node->kind = 'm';
 				examine_sym_node(node, type->ident ? type : NULL);
 			}
-			node = lookup_member(node->ctype.base_type, name,
-					     NULL, &frame);
+			node = lookup_member(node->ctype.base_type, la, &frame);
 			if (node)
 				goto found;
 		}
-		else if (node->ident == name) {
+		else if (node->ident == la->name) {
 found:
-			if (p_addr)
-				*p_addr = addr;
+			if (la->p_addr)
+				*la->p_addr = addr;
 			return node;
 		}
 		addr++;
@@ -641,7 +644,11 @@ static struct symbol *find_report_member(usage_t mode, struct position *pos,
 					 struct symbol *type, struct ident *name,
 					 int *p_addr)
 {
-	struct symbol *mem = lookup_member(type, name, p_addr, NULL);
+	struct lookup_args la = {
+		.name	= name,
+		.p_addr	= p_addr,
+	};
+	struct symbol *mem = lookup_member(type, &la, NULL);
 
 	if (!mem) {
 		static struct symbol bad_member = {
-- 
2.55.0

