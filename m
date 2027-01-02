Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798897909;
	b=p8UHQ0GSIxr/XsJLeIyd92q8+EiGsfBKjNPoQOU48IId7YRqOWc3U4Ip4SxnQz/RuMzi
	 BSQ8h7exSrjsi2RYo1B336loB8qmXMKE9kC9jMccyBfth1i29ozvYsN6tTDiV3x2TscnR
	 y+GELIr4bVElcp7i9kqzO9nhzYl0gAEjdFgLt2kX3QllJL7Hs2myxIUDgZ+UpvlKM375g
	 BfW3rQdx5twcjQjBJH0auLBlmDhC+OBGscm+etWPJEnZWBMJVZNi96LEEYoNrN6I3sVqY
	 ylUmp9RO7BJXEvkBkcK0HCgJyYbPHuUbrDly85dh0W4Lts5Xo3TydtA/0Gpy3SoFh/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798897909;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:In-Reply-To:X-Scanned-By:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Disposition;
	bh=0LXvBckEaO/XI6MiRchazMimQMXFT/BOk8HXIrq+hGA=;
	b=zG9aSFaTpXBH2QP3LGwSfHt9XTqz60nW58BlgPVl55S8RQVmZyvRZXfaf8pdPhIAQU/P
	 Ve+fHSGgK+fpObyGqVLzTCryOpKeAtgtlF5gvlwSo1AWdgPpxkCsqnY/NqqDWawqfxiQz
	 lDfuEIfZxi6inEEBDLPPwI61ipEZk70rf1u2UaU//1Go5XhAo/UajFm/SHRXfOv7PNkVA
	 Bj2y6pYZcCeRkfIjaBwAl3GCv/C1n6XmyFjcTLq6JDMA4es2rphFZNRU5nnQaCSdXPYwh
	 pP2AxTkOVeU8VB4LcoiypJvqDY63ILUG1d2wc7SwD2xCXGbvnsVyqyMNeZnGoqbeAug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NtjrVwXv;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24BF8606A686
	for <linux-sparse@vger.kernel.org>; Sat,  2 Jan 2027 13:51:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24BF8606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NtjrVwXv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798897908;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to; bh=0LXvBckEaO/XI6MiRchazMimQMXFT/BOk8HXIrq+hGA=;
	b=NtjrVwXvsblkWpuNkg+g96Gxi0FBDk2a6mNVrquojWrWBpXAqqe/c8fT7dynFCQEmve9YM
	DHWPT4hvh7GYs+4DRNDEabaFm0bb9GX9OQNaf4VaS7C/wyNEAvEkmFaCLnSD1aKELx1nn3
	ScTRsxzHpFTZVAljW4aCLQr1jYekL84=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-597-OMtQ2fEUOsCBmg7y26r4-Q-1; Sat,
 2 Jan 2027 13:51:44 +0000
X-MC-Unique: OMtQ2fEUOsCBmg7y26r4-Q-1
X-Mimecast-MFC-AGG-ID: OMtQ2fEUOsCBmg7y26r4-Q_1798897903
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 11EC0195608F;
	Sat,  2 Jan 2027 13:51:43 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id 09F993005375;
	Sat,  2 Jan 2027 13:51:41 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Sat,  2 Jan 2027 14:51:42 +0100 (CET)
Date: Sat, 2 Jan 2027 14:51:40 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Bart Van Assche <bvanassche@acm.org>
Cc: Alexey Gladkov <legion@kernel.org>, linux-sparse@vger.kernel.org
Subject: [PATCH 05/12] sparse/dissect: examine SYM_ENUM nodes
Message-ID: <azkA7HZFR_EgOwne@redhat.com>
X-Mailing-List: linux-sparse@vger.kernel.org
List-Id: <linux-sparse.vger.kernel.org>
List-Post: <mailto:linux-sparse@vger.kernel.org>
List-Help: <mailto:linux-sparse+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sparse+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sparse+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sparse+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <azkAzG97N9x6JEue@redhat.com>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: TwUwitf4bJRSE5UvtxcLcOgRyJsUe2mPlxZyEeN_DOc_1798897903
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Test-case:

	$ cat ENUM_1.c
	enum X { A,B } x;

	$ ./test-dissect ENUM_1.c

	   1:16                   def   v x                                unsigned int enum X

With this patch:

	$ ./test-dissect ENUM_1.c

	   1:6                    def   E X                                unsigned int
	   1:10                   def   e X.A                              unsigned int enum X
	   1:12                   def   e X.B                              unsigned int enum X
	   1:16                   def   v x                                unsigned int enum X

With --param=dissect-show-all-symbols do_scope_symbol() no longer reports
the enumerators as plain symbols, they are reported as the members of
their enum type.

Signed-off-by: Oleg Nesterov <oleg@redhat.com>
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 dissect.c      | 15 +++++++++------
 test-dissect.c | 17 +++++++++++------
 2 files changed, 20 insertions(+), 12 deletions(-)

diff --git a/dissect.c b/dissect.c
index 799bb9c5..90133107 100644
--- a/dissect.c
+++ b/dissect.c
@@ -188,9 +188,6 @@ static struct symbol *report_symbol(usage_t mode, struct expression *expr)
 	struct symbol *sym = expr_symbol(expr);
 	struct symbol *ret = base_type(sym);
 
-	if (0 && ret->type == SYM_ENUM)
-		return report_member(mode, &expr->pos, ret, expr->symbol);
-
 	reporter->r_symbol(fix_mode(ret, mode), &expr->pos, sym);
 
 	return ret;
@@ -215,7 +212,7 @@ static bool deanon(struct symbol *base, struct ident *node, struct symbol *paren
 
 static void report_memdef(struct symbol *sym, struct symbol *mem)
 {
-	mem->kind = 'm';
+	mem->kind = sym && sym->type == SYM_ENUM ? 'e' : 'm';
 	if (sym && mem->ident)
 		reporter->r_memdef(sym, mem);
 }
@@ -511,8 +508,8 @@ static void examine_sym_node(struct symbol *node, struct symbol *parent)
 			node = base;
 			break;
 
-		case SYM_STRUCT: case SYM_UNION: //case SYM_ENUM:
-			base->kind = 's';
+		case SYM_STRUCT: case SYM_UNION: case SYM_ENUM:
+			base->kind = base->type == SYM_ENUM ? 'E' : 's';
 			if (!base->symbol_list)
 				goto out;
 			if (base->inspected)
@@ -1053,6 +1050,12 @@ static void do_scope_symbol(struct symbol *sym)
 	if (sym->type == SYM_ENUM)
 		return;
 
+	/* reported as a member by examine_sym_node(enum) */
+	if (sym->enum_member) {
+		base_type(sym);
+		return;
+	}
+
 	do_symbol(sym);
 }
 
diff --git a/test-dissect.c b/test-dissect.c
index b0bcc7a3..a85a43d7 100644
--- a/test-dissect.c
+++ b/test-dissect.c
@@ -58,13 +58,16 @@ static void r_symbol(unsigned mode, struct position *pos, struct symbol *sym)
 
 	switch (sym->kind) {
 	case 'd':
+	case 't':
 		break;
+	case 'E':
+		if (sym->type == SYM_ENUM)
+			break;
+		goto err;
 	case 's':
 		if (sym->type == SYM_STRUCT || sym->type == SYM_UNION)
 			break;
 		goto err;
-	case 't':
-		break;
 	case 'f':
 		if (sym->type != SYM_BAD && sym->ctype.base_type->type != SYM_FN)
 			goto err;
@@ -84,6 +87,7 @@ err:
 static void r_member(unsigned mode, struct position *pos, struct symbol *sym, struct symbol *mem)
 {
 	struct ident *ni, *si, *mi;
+	int mk;
 
 	print_usage(pos, sym, mode);
 
@@ -91,15 +95,16 @@ static void r_member(unsigned mode, struct position *pos, struct symbol *sym, st
 	si = sym->ident ?: ni;
 	/* mem == NULL means entire struct accessed */
 	mi = mem ? (mem->ident ?: ni) : built_in_ident("*");
+	mk = mem ? mem->kind : 'm';
 
-	printf("%c m %.*s.%-*.*s %s\n",
-		symscope(sym), si->len, si->name,
+	printf("%c %c %.*s.%-*.*s %s\n",
+		symscope(sym), mk, si->len, si->name,
 		32-1 - si->len, mi->len, mi->name,
 		show_typename(mem ? mem->ctype.base_type : sym));
 
-	if (sym->ident && sym->kind != 's')
+	if (sym->ident && sym->kind != 's' && sym->kind != 'E')
 		warning(*pos, "r_member bad sym type=%d kind=%d", sym->type, sym->kind);
-	if (mem && mem->kind != 'm')
+	if (mem && mem->kind != 'm' && mem->kind != 'e')
 		warning(*pos, "r_member bad mem->kind = %d", mem->kind);
 }
 
-- 
2.55.0

