Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798918077;
	b=yr2Xf0o7QFEH2DcDIEwexH5glOMVi1YWo+N5No3HhH3lzPP/0Ey0jbd2V8/BrLrfAwZ5
	 7IplwUwtbzsNPgTY/Hmn1lQ7smgLQpl9eKT8X/fKfyOlk3VzKYQ86aeRwV0Gd2NVDs1EE
	 xY1s4B7mdLMBWNzXJqgAQTsJtJ6R6p9z4j/Ci1sGGeK2MeMAx/fHc1PQZdQyIaiYRenjg
	 Jj72PGNGEOQmFOG6r4x1ilY05NWF20+gtVyF/kxz6fQyZQzN/ihduzHtha+4xgQZgZC+v
	 s5RJrH+DY71Cuw0GiNrOYIZckzvog+MSngK3SWtkPbPq9Gh+9uBodHF9wSVx44Y3Uww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798918077;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:In-Reply-To:X-Scanned-By:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Disposition;
	bh=PMxlicv0jnCNSxxeT/z3D0WiY6qaMVwSSDYOc0GtD5U=;
	b=ZAFSvi5DJqkNqmyaiCOVnTcOAvFH2lGqkbepQelg0tlnkNIbWOPmcb27brS4ebTsy6AQ
	 frFAVa5ehXNvNeZhE/3iTNq3lKj9gENrNXg+swjK/s0zLsOd1GM5iorkgG51YqdXbeJoV
	 hajhGb9P1xAxBHBHKjUgu2Ir3NmJ/kYRctK1AmfsHIicaTR30z5cHrw8kzbtExQYNUFvU
	 GIABW0LoukZjkV8+YJ+AvYk+L6Zyh316oHcsoE3Oe40++bzHPv9JFKKzr+FKUdbwFC6nz
	 WLPIlC9f0lGfvbnAGNtmDQf/qlrnAklnwLA3MAD+ciCjILshttW4rcRszL4emZ0mB0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=i5RdotFT;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B5CE606A31F
	for <linux-sparse@vger.kernel.org>; Sat,  2 Jan 2027 19:27:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B5CE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=i5RdotFT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798918075;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to; bh=PMxlicv0jnCNSxxeT/z3D0WiY6qaMVwSSDYOc0GtD5U=;
	b=i5RdotFTO5b4aj1hCKvWqLzkfEKnmD+ilhcSLN8j4nxSQp3Xru1DTSgx0qDFkIHwoUKWAt
	uTnNVudZpV1ibARSSTcza3V161q1sUPqZfUdRZgGnC1nK4WYlOkQYBBG/VJ5skdDnSpCYp
	pVXNwPyFZWoFHK31YpOvZbd20nb0aw0=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-34-X2sqecxOOBKsDzReUFRUSg-1; Sat,
 2 Jan 2027 19:27:49 +0000
X-MC-Unique: X2sqecxOOBKsDzReUFRUSg-1
X-Mimecast-MFC-AGG-ID: X2sqecxOOBKsDzReUFRUSg_1798918068
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id A70D11800578;
	Sat,  2 Jan 2027 19:27:48 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id A43AA300537A;
	Sat,  2 Jan 2027 19:27:47 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Sat,  2 Jan 2027 20:27:48 +0100 (CET)
Date: Sat, 2 Jan 2027 20:27:46 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Bart Van Assche <bvanassche@acm.org>
Cc: Alexey Gladkov <legion@kernel.org>, linux-sparse@vger.kernel.org
Subject: [PATCH 1/5] sparse/dissect: fix missing definitions for unnamed
 members of named types
Message-ID: <azlPsqtQeRWIyJ2W@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 631M0U0MhweDUgmkiOVFywp_ByJoL3wnDFjyMu7WQ5k_1798918068
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Now that the Linux kernel is built with -fms-extensions, people use
this feature more and more often. However, dissect.c doesn't report
the definitions of members promoted from unnamed fields of named types.

This means, for example, that

	$ semind search -m def ns_common.ns_id

fails without this change.

Minimal test-case:

	union U { int i; };

	struct S { union U; } v = { .i = 0 };

Before the patch:

   3:8                    def   s S
   1:7                    def   s U
   1:15                   def   m U.i                              int
   3:23                   def   v v                                struct S
   3:23                   -w-   v v                                struct S
   3:30  v                -w-   m S.i                              int

After the patch:

   3:8                    def   s S
   1:7                    def   s U
   1:15                   def   m U.i                              int
   3:19                   def   m S.i                              int
   3:23                   def   v v                                struct S
   3:23                   -w-   v v                                struct S
   3:30  v                -w-   m S.i                              int

Temporarily set ->pos of each promoted member to the position of the
unnamed field and restore it after the report, the members of the named
type can be reported later if examine_su_members() was deferred.

Signed-off-by: Oleg Nesterov <oleg@redhat.com>
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 dissect.c | 26 ++++++++++++++++++++++----
 1 file changed, 22 insertions(+), 4 deletions(-)

diff --git a/dissect.c b/dissect.c
index 993d1c2d..63d8de61 100644
--- a/dissect.c
+++ b/dissect.c
@@ -210,11 +210,29 @@ static bool deanon(struct symbol *base, struct ident *node, struct symbol *paren
 	return true;
 }
 
-static void report_memdef(struct symbol *sym, struct symbol *mem)
+static void report_memdef(struct symbol *sym, struct symbol *mem,
+			  const struct sym_visit_frame *active)
 {
-	mem->kind = sym && sym->type == SYM_ENUM ? 'e' : 'm';
-	if (sym && mem->ident)
+	struct symbol *base = mem->ctype.base_type;
+
+	if (!sym)
+		return;
+	if (mem->ident) {
+		mem->kind = sym->type == SYM_ENUM ? 'e' : 'm';
 		reporter->r_memdef(sym, mem);
+		return;
+	}
+	// deanon()'ed, or a cycle of unnamed members
+	if (base->ident == sym->ident || sym_visit_active(active, base))
+		return;
+
+	// report promoted members at the position of mem
+	struct sym_visit_frame frame = { .sym = base, .prev = active };
+	DO_LIST(base->symbol_list, __mem,
+		struct position __pos = __mem->pos;
+		__mem->pos = mem->pos;
+		report_memdef(sym, __mem, &frame);
+		__mem->pos = __pos);
 }
 
 static bool dissect_reaches_cycle_rec(struct symbol *sym,
@@ -321,7 +339,7 @@ static void examine_su_members(struct symbol *base, struct symbol *parent,
 	base->examined = saved_examined;
 	base->needs_reexam = saved_needs_reexam;
 	DO_LIST(base->symbol_list, mem,
-		report_memdef(parent, mem));
+		report_memdef(parent, mem, NULL));
 	dissect_ctx = dctx;
 }
 
-- 
2.55.0

