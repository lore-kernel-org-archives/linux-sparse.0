Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798897909;
	b=ao57SAL2Jp8LJEKoAdDhzSNFxLr/4gl/RlcLN2hE5ljbzZagiI6P2+ZIPrw7lHOtZLvP
	 FX1k5aOSavWZNPFgBCxWR9deGEZ8sPA1U+9pTJTRT4AoAHbsb9H2TWzc00aFMahKwmUw5
	 KbdjI2UPfQk0clW0rGtqztZEc/XsNSzPYNF5eH2POIW9C83+gxuihvmb/ZFOTm/jr0CS4
	 YPMO/q77bjZ7szPVU6hAKupdxV8TlKmuc2q53Q5p8lOK6sSrS8JSfyKB+Qj3+3YOeL5dx
	 zlasgvIsucsqp9yqgqbsmZT+1BNoy3kQ+g9+kafFSVLt38hluvJExLNQcMNrB2xr4Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798897909;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:In-Reply-To:X-Scanned-By:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Disposition;
	bh=2G6EaKhEjDjBE/Jfc9OiSeOo701WcB4Oho+Jwr3vdV8=;
	b=WAzKbFRnl7ZELqfxJZnB1C1BiHGI4BRIYsnnnM6mSG0Dr34I8lRuM95fDGEoua5TcjTh
	 e1T3PQU7oG6GlcAu/92R9DT2Usf4QxpZCsWsdgwUuNQvMzzaarzxgEtyre/SHeNMXs1+n
	 pKSPvJTGqW/I8IhSoDfqaFiMY9DEJUPMc/d4SQN/5iHn51zweHR+WhQwfMR76HZQPacDh
	 6jwumSTsQwNtTxNu8oIb2L28bgZaaiOxLjmVYI5ot7FkJhNgWbAGwZWd+VMq0//lphfAd
	 xByUIDrGsbMMpqBrvtbFIi2gdBBB+A+HRTLiSqUkjTsRAKlzEAfLE1xCrJwimyeDz0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="jNA1u/6v";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62BDB606A68A
	for <linux-sparse@vger.kernel.org>; Sat,  2 Jan 2027 13:51:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62BDB606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=jNA1u/6v
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798897908;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to; bh=2G6EaKhEjDjBE/Jfc9OiSeOo701WcB4Oho+Jwr3vdV8=;
	b=jNA1u/6voQdEn2KcMrcjKpklW/gQRSZ7z2OrO3+xliKBdEqPVaWjbluXAJnPOdr5CKWRzB
	WsXD3FZ9nxC0dPzXyBMNZ+fkunR10xBT5qJ16Q+z6YJr7R/iEIiqHwtqsd9KDGNfR5fw0w
	zYHPdDTAToxFhugOG//H+AZLrtyzC2o=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-636-cqrsYkGaNPuFiV30k62wWA-1; Sat,
 2 Jan 2027 13:51:46 +0000
X-MC-Unique: cqrsYkGaNPuFiV30k62wWA-1
X-Mimecast-MFC-AGG-ID: cqrsYkGaNPuFiV30k62wWA_1798897905
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 5A08B1800495;
	Sat,  2 Jan 2027 13:51:45 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id 557DB1800546;
	Sat,  2 Jan 2027 13:51:44 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Sat,  2 Jan 2027 14:51:45 +0100 (CET)
Date: Sat, 2 Jan 2027 14:51:43 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Bart Van Assche <bvanassche@acm.org>
Cc: Alexey Gladkov <legion@kernel.org>, linux-sparse@vger.kernel.org
Subject: [PATCH 06/12] sparse/dissect: report the usage of enumerators
Message-ID: <azkA7yAupfCRkVe_@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: FRXLMmTIAv1w0-Nu78eUoqaxmhWpWabtb1l3pANimko_1798897905
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Test-case:

	$ cat ENUM_2.c
	enum X { A, B };
	typeof(A) x = B;

	$ ./test-dissect ENUM_2.c

	   2:11                   def   v x                                int
	   2:11                   -w-   v x                                int

With this patch:

	$ ./test-dissect ENUM_2.c

	   1:6                    def   E X                                unsigned int
	   1:10                   def   e X.A                              unsigned int enum X
	   1:13                   def   e X.B                              unsigned int enum X
	   2:8                    ---   e X.A                              unsigned int enum X
	   2:11                   def   v x                                int
	   2:11                   -w-   v x                                int
	   2:15  x                -r-   e X.B                              unsigned int enum X

Signed-off-by: Oleg Nesterov <oleg@redhat.com>
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 dissect.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/dissect.c b/dissect.c
index 90133107..38115c2e 100644
--- a/dissect.c
+++ b/dissect.c
@@ -363,7 +363,8 @@ static void flush_pending_su(struct symbol *su)
 {
 	struct dissect_pending_su **pp, *p;
 
-	if (!su || (su->type != SYM_STRUCT && su->type != SYM_UNION))
+	if (!su || (su->type != SYM_STRUCT && su->type != SYM_UNION &&
+		    su->type != SYM_ENUM))
 		return;
 	for (pp = &dissect_pending; (p = *pp) != NULL; pp = &p->next) {
 		if (p->base == su) {
@@ -673,9 +674,16 @@ again:
 		warning(expr->pos, "bad expr->type: %d", expr->type);
 
 	case EXPR_TYPE:		// [struct T]; Why ???
-	case EXPR_VALUE:
 	case EXPR_FVALUE:
 
+	break; case EXPR_VALUE:
+		if (expr->enum_sym) {
+			struct symbol *type = base_type(expr->enum_sym);
+
+			flush_pending_su(type);
+			report_member(mode, &expr->pos, type, expr->enum_sym);
+		}
+
 	break; case EXPR_LABEL:
 		ret = &label_ctype;
 
-- 
2.55.0

