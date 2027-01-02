Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798918082;
	b=belIvYTlLAMXAbeBPtsZxFUBrf689/gBnx69B1z1baWwIXQcbGo49lddtBSM3KGrXhuC
	 20qurcYcqQDbO9Ul3mK0VmyLGx+HWBgE/3Uoy4DrqgJTrQgpvYlHFWe025dF1xz/Y+SiP
	 Xxzc+ble0ulQ2E+UkwoQF9Xq7u9fp+vqzjd17GFjPKsxO0Q4gnDFE/85vZzg+mF15U0BF
	 Sjy5nkBegZGgMq4Zv6Xv1Sb5nswiwgzuPzPDZItWxEw/VigF8Ne5r/Si7QAkvQsVYq54z
	 AWCFuLOKdGS0AflAdRQnpxImlx+f47Ht1B5m5G4xa7vodFLTU9XoloBi8moOE6roNYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798918082;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:In-Reply-To:X-Scanned-By:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Disposition;
	bh=ED6DZRsHTsfp6NK6buLM+N8UN/TN+LZxhAyATa6FzEg=;
	b=h6HTUJFQzLP/FdJD/vpZAP/MKmbgzPvTj20erawRMLPlMW1QuQJOcop1couGascyFQUm
	 KFDvswfKX03nA7Cfz2uxcSm0ndv6Q2TvE4S4tI/VLjMcG0QWARgyCm5NXOeknm6QMbLEc
	 zJxF1tGgbknzaam3+vJ4SY3rJJiHXxcxAr5aT1rIhGf1zzdsr/my3Nu1qsOvEqNOUbaFq
	 9SGcipEK0fhlqTR91k9PPLQTuBz6WMohtKvs+q3emAbpcrtMGd2+DqZrmsSFoW5pR4UWB
	 7M8sDdBfNR2SReOq/3OxD6p29iRTdU+J1RoufrYKbInZtbICflU8gCkXNsgApOWNwcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ehlIxeFg;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AE25606A31F
	for <linux-sparse@vger.kernel.org>; Sat,  2 Jan 2027 19:28:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AE25606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ehlIxeFg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798918080;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to; bh=ED6DZRsHTsfp6NK6buLM+N8UN/TN+LZxhAyATa6FzEg=;
	b=ehlIxeFgaOaYCFnJcwcSLJubbmPNKslRWcP9NNFS/qOY1IG17T0eCzk1ziiU3h37AOadyj
	KldTKZjIGfbDSkbsqyHIv86IGHx/joog+bYmOXg6zZAQ/wyISd/HZjsIQQzkUH5Kp2nzKi
	VtbOIDzq7dZyZvI+ZEdxw7qxkBwq4bU=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-187-MZ9w01tAMCiG4qSHciufXQ-1; Sat,
 2 Jan 2027 19:27:59 +0000
X-MC-Unique: MZ9w01tAMCiG4qSHciufXQ-1
X-Mimecast-MFC-AGG-ID: MZ9w01tAMCiG4qSHciufXQ_1798918078
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 3DBC7180054E;
	Sat,  2 Jan 2027 19:27:58 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id 0D681180034C;
	Sat,  2 Jan 2027 19:27:56 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Sat,  2 Jan 2027 20:27:57 +0100 (CET)
Date: Sat, 2 Jan 2027 20:27:56 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Bart Van Assche <bvanassche@acm.org>
Cc: Alexey Gladkov <legion@kernel.org>, linux-sparse@vger.kernel.org
Subject: [PATCH 5/5] sparse/dissect: fix missing usage reports for unnamed
 members of named types
Message-ID: <azlPvNnuyOTbl6pG@redhat.com>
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
X-Mimecast-MFC-PROC-ID: EUqunoAbyTDgm1j-6xlIblqEjc-JosXZGL2AKprKZKU_1798918078
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

With the recent change, dissect.c correctly reports the definitions of the
promoted members, but it still doesn't report the usages of the underlying
members.

This means, for example, that

	$ semind search -m r ns_tree.ns_id

finds nothing without this change.

Minimal (same) test-case:

	union U { int i; };

	struct S { union U; } v = { .i = 0 };

Before the patch:

	$ test-dissect TEST.c
	3:8                    def   s S
	1:7                    def   s U
	1:15                   def   m U.i                              int
	3:19                   def   m S.i                              int
	3:23                   def   v v                                struct S
	3:23                   -w-   v v                                struct S
	3:30  v                -w-   m S.i                              int

The usage of U.i is not reported.

After the patch:

	$ test-dissect TEST.c
	3:8                    def   s S
	1:7                    def   s U
	1:15                   def   m U.i                              int
	3:19                   def   m S.i                              int
	3:23                   def   v v                                struct S
	3:23                   -w-   v v                                struct S
	3:30  v                -w-   m U.i                              int
	3:30  v                -w-   m S.i                              int

Signed-off-by: Oleg Nesterov <oleg@redhat.com>
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 dissect.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/dissect.c b/dissect.c
index 052adc5b..e73a91ef 100644
--- a/dissect.c
+++ b/dissect.c
@@ -597,6 +597,7 @@ static struct symbol *base_type(struct symbol *sym)
 struct lookup_args {
 	struct ident *name;
 	int *p_addr;
+	struct symbol_list *path;
 };
 
 static struct symbol *lookup_member(struct symbol *type, struct lookup_args *la,
@@ -620,13 +621,18 @@ static struct symbol *lookup_member(struct symbol *type, struct lookup_args *la,
 				return node;
 		}
 		else if (node->ident == NULL) {
+			struct symbol *base = node->ctype.base_type;
+
 			if (!node->visited) {
 				node->kind = 'm';
 				examine_sym_node(node, type->ident ? type : NULL);
 			}
-			node = lookup_member(node->ctype.base_type, la, &frame);
-			if (node)
+			node = lookup_member(base, la, &frame);
+			if (node) {
+				if (type->ident != base->ident)
+					add_symbol(&la->path, base);
 				goto found;
+			}
 		}
 		else if (node->ident == la->name) {
 found:
@@ -667,6 +673,9 @@ static struct symbol *find_report_member(usage_t mode, struct position *pos,
 		examine_sym_node(mem, type->ident ? type : NULL);
 	}
 
+	DO_LIST(la.path, base, report_member(mode, pos, base, mem));
+	free_ptr_list(&la.path);
+
 	return report_member(mode, pos, type, mem);
 }
 
-- 
2.55.0

