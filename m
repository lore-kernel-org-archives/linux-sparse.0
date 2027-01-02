Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798918075;
	b=MyyjnqAXe4BW/00PtJpknq7NndDfVfuoT9enRMNSSSE7q12KSuIO2TxSGmL1bPWbRDib
	 EG2Nh0PCnE6PHGcEXNXfruB/Q8zzfPDiqP59vk2bIY10tIacupUa7iL7kM5lc4gUCdFce
	 YxIoltgb1df5+G54RWdg/IkVY5AvRBO7Gk3BJi3X0lZlQkoylmTuyVP+b0mGX8e5XaLXf
	 Rh9hHd7InnaHHkP5dcbKPZPmB38+ivss35V3QNR5xbCemBOTAle24l4V6la9B5ADQYtnL
	 PVWvo2T0DnDiRfc8fJ4VMUI0FYkQ2Do6UWbnBqumjqojGLBrk/Ich1Q+qSEpgEnIX8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798918075;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:In-Reply-To:X-Scanned-By:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Disposition;
	bh=9fpCx3pB75KOKu1Q5Hu+7kTi7ECe7OBk6qsLM3WvrLo=;
	b=KksP4vO7zydObPbk1hVelIbWd8rKvrD4jvgM6TWwgl52mBz1J/NA3PUVTEvZlhkbTAkf
	 YynklluZljN3gXzPVri4SgCsbrUVPIwZk9d1t3B++B4ql/jfRiPYdqjmIee0PbwJn3tom
	 PTZDyDhUQodiolYhAF/WTLunAF4v3DeGcZx4qFFNLG6vCtvyx26sklPLiAuFl4kj08vri
	 YSzcAqlNpkc+DmPkI562MJlSmNPkR324NaihG5Lp+PpkKaxINM8da8udVnLnalMx8inra
	 yhA/fEAGcuW2IAxLpjRHnyPGUfgi6tCea0j78mpzL1fN0Ai65VpRRT0MKreih28M3JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Uk66hPvu;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19DD6606A31F
	for <linux-sparse@vger.kernel.org>; Sat,  2 Jan 2027 19:27:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19DD6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Uk66hPvu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798918074;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to; bh=9fpCx3pB75KOKu1Q5Hu+7kTi7ECe7OBk6qsLM3WvrLo=;
	b=Uk66hPvuvUWrxvrx78Y652cEQS08uI/cAg8ag7KNOYlytjIpvU7nh/Jgo4Esx0iQVq8pO6
	51biVweE8LuXe2R4TXXHv0pU/i82Lx3bChNXHfTxgOLx/fXP5fF8DUj96khZogCIz//xEK
	7bbgbTZum/H0BHx4c7vLUGywfK2wO2I=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-650-G_ekfJnLNXevDSW__Fnjag-1; Sat,
 2 Jan 2027 19:27:52 +0000
X-MC-Unique: G_ekfJnLNXevDSW__Fnjag-1
X-Mimecast-MFC-AGG-ID: G_ekfJnLNXevDSW__Fnjag_1798918071
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 0C3CC1800578;
	Sat,  2 Jan 2027 19:27:51 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id 0AC6C18005BD;
	Sat,  2 Jan 2027 19:27:49 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Sat,  2 Jan 2027 20:27:50 +0100 (CET)
Date: Sat, 2 Jan 2027 20:27:48 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Bart Van Assche <bvanassche@acm.org>
Cc: Alexey Gladkov <legion@kernel.org>, linux-sparse@vger.kernel.org
Subject: [PATCH 2/5] sparse/dissect: introduce find_report_member()
Message-ID: <azlPtIlUzROlzHz2@redhat.com>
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
X-Mimecast-MFC-PROC-ID: n-r4ArDAgeE8dmZekwiRQSly-80MVNkde0wOY9-3ODc_1798918071
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

No functional changes, preparation for the next patches.

Add the new helper, find_report_member(), which simply does
lookup_member() + report_member(), and update the current users of
the same pattern to use it.

Signed-off-by: Oleg Nesterov <oleg@redhat.com>
---
 dissect.c | 23 +++++++++++++++--------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/dissect.c b/dissect.c
index 63d8de61..f72ba170 100644
--- a/dissect.c
+++ b/dissect.c
@@ -667,6 +667,13 @@ static struct symbol *lookup_member(struct symbol *type, struct ident *name, int
 	return mem;
 }
 
+static struct symbol *find_report_member(usage_t mode, struct position *pos,
+					 struct symbol *type, struct ident *name,
+					 int *p_addr)
+{
+	return report_member(mode, pos, type, lookup_member(type, name, p_addr));
+}
+
 static struct expression *peek_preop(struct expression *expr, int op)
 {
 	do {
@@ -813,8 +820,8 @@ again:
 			p_mode = U_R_VAL;
 		p_type = do_expression(p_mode, expr->deref);
 
-		ret = report_member(mode, &expr->m_pos, p_type,
-			lookup_member(p_type, expr->member, NULL));
+		ret = find_report_member(mode, &expr->m_pos,
+					 p_type, expr->member, NULL);
 	}
 
 	break; case EXPR_OFFSETOF: {
@@ -822,8 +829,8 @@ again:
 
 		do {
 			if (expr->op == '.') {
-				in = report_member(U_VOID, &expr->pos, in,
-					lookup_member(in, expr->ident, NULL));
+				in = find_report_member(U_VOID, &expr->pos,
+							in, expr->ident, NULL);
 			} else {
 				do_expression(U_R_VAL, expr->index);
 				in = base_type(in);
@@ -952,8 +959,8 @@ static struct symbol *do_initializer(struct symbol *type, struct expression *exp
 
 				m_type = type;
 				while (m_expr->type == EXPR_IDENTIFIER) {
-					m_type = report_member(U_W_VAL, &m_expr->pos, m_type,
-							lookup_member(m_type, m_expr->expr_ident, m_atop));
+					m_type = find_report_member(U_W_VAL, &m_expr->pos,
+								    m_type, m_expr->expr_ident, m_atop);
 					m_expr = m_expr->ident_expression;
 					m_atop = NULL;
 
@@ -964,8 +971,8 @@ static struct symbol *do_initializer(struct symbol *type, struct expression *exp
 				}
 
 				if (m_atop) {
-					m_type = report_member(U_W_VAL, &m_expr->pos, m_type,
-							lookup_member(m_type, NULL, m_atop));
+					m_type = find_report_member(U_W_VAL, &m_expr->pos,
+								    m_type, NULL, m_atop);
 				}
 
 				if (m_expr->type != EXPR_INITIALIZER)
-- 
2.55.0

