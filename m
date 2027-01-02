Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798897925;
	b=OEFFhyWOFL6y3n70rFmjDlK3/UGmJ6l+5K0kTkXP0FizfPy4a7eciGYpIayum3ytIxJm
	 WxNTHWsc8e9SqeIXe9DJvddQhx+CZman464Dxk4FraoVH44CIbHVE0QcJM06ocJZqhk+7
	 3H8zEn/ccCkMgVW8qig1EhwbjtalnRAEdHA8hYrIqGZmUEvDJke101YcBsmt3AXNERkxm
	 j4XBNFkKjSaXc7Spa1Xthwb3mREckWrqtP03Uzcoqc5C20b2IQEyrg0RmbTx8xYCpwprh
	 Kr0IoKjbEllY3p7P/RETofuihzEUGa0n+mqkou9/hsqvFICzC10BrlFSHQN6fA8C89Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798897925;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:In-Reply-To:X-Scanned-By:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Disposition;
	bh=QABVDTEScofNkRBob7EJpA+gqdQhdDSvQSnoDHBks2A=;
	b=1aD8LCLdk6rzG2iVtN1oovvPD8Wz+Xfh9FgnzPM3X6IDhdMUn/nJlwp435rtH4nsOjvC
	 qVr//fzg6rnc1scoIiGdt9k4cBVN9YY9i98hFmgWH8EhlOAjtpVFMARp6L12zsBO30i+P
	 L3znltrjnmmpfns6Px/QMUGJtNqwIXCq8LU0kLk5r06HMUYEv6wunq0UkXTj6T/W5TZEN
	 dQ3W2+v8RCO9T0PpsuSsycOrq54XhkgnVBskaAepw42EAba5ef0JykdAOjJ40cPgKjYci
	 UKGOs41USz5jlGJJhZsQNyovUu/AqvihntfKdH2akEuG2uBXeU+Qfb8vzw6cQDdGwqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FVpzgD15;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D00D606A31F
	for <linux-sparse@vger.kernel.org>; Sat,  2 Jan 2027 13:52:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D00D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FVpzgD15
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798897924;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to; bh=QABVDTEScofNkRBob7EJpA+gqdQhdDSvQSnoDHBks2A=;
	b=FVpzgD15c40LNdNlQxHU5taJcmB+Fuk292n9XIa2aWPGdQ/yVOROmD92PFPQ9IwDPUYrjo
	bakXu7xcvQioh/sV1SILgzFIqtXDYfzJWYINbX3egaYlXp3BbPkJM1yulehsnl5wMCg9CC
	GJ3EvlQEPvyvbkmz9odbSSFv+3ajxA0=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-86-INz-YQwMOdO_OSuL7Zm4VA-1; Sat,
 2 Jan 2027 13:52:00 +0000
X-MC-Unique: INz-YQwMOdO_OSuL7Zm4VA-1
X-Mimecast-MFC-AGG-ID: INz-YQwMOdO_OSuL7Zm4VA_1798897919
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id C58DA18001CE;
	Sat,  2 Jan 2027 13:51:59 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id BF5001800546;
	Sat,  2 Jan 2027 13:51:58 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Sat,  2 Jan 2027 14:51:59 +0100 (CET)
Date: Sat, 2 Jan 2027 14:51:57 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Bart Van Assche <bvanassche@acm.org>
Cc: Alexey Gladkov <legion@kernel.org>, linux-sparse@vger.kernel.org
Subject: [PATCH 12/12] sparse/dissect: fix parsing of array designated
 initializers
Message-ID: <azkA_Q0VHEtpTtIO@redhat.com>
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
X-Mimecast-MFC-PROC-ID: lkH7DX95DCnb63U02UiKgunDtNTa_FHW6YUG0Z0c3qs_1798897919
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

dissect.c fails to parse nested designated initializers that contain array
indices. In this case do_initializer() is called recursively with type ==
EXPR_INDEX, this later calls do_expression(EXPR_IDENTIFIER).

Change the "while (m_expr->type == EXPR_IDENTIFIER)" loop to unwrap the
EXPR_INDEX expressions as well.

Minimal test-case:

	struct O {
		struct I { int mem; } ary[1];
	} v = {
		.ary[0].mem = 0,
	};

Before the patch:

    $ ./test-dissect TEST.c
    1:8                    def  s O
    2:16                   def  s I
    2:24                   def  m I.mem                              int
    2:31                   def  m O.ary                              struct I [1]
    3:3                    def  v v                                  struct O
    3:3                    -w-  v v                                  struct O
    4:10  v                -w-  m O.ary                              struct I [1]
    TEST.c:4:17: warning: bad expr->type: 25

the warning comes from do_expression(), 25 is EXPR_IDENTIFIER.
The usage of I.mem is not reported.

After the patch:

    $ ./test-dissect TEST.c
    1:8                    def  s O
    2:16                   def  s I
    2:24                   def  m I.mem                              int
    2:31                   def  m O.ary                              struct I [1]
    3:3                    def  v v                                  struct O
    3:3                    -w-  v v                                  struct O
    4:10  v                -w-  m O.ary                              struct I [1]
    4:17  v                -w-  m I.mem                              int

Signed-off-by: Oleg Nesterov <oleg@redhat.com>
---
 dissect.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/dissect.c b/dissect.c
index ea38809a..993d1c2d 100644
--- a/dissect.c
+++ b/dissect.c
@@ -938,6 +938,11 @@ static struct symbol *do_initializer(struct symbol *type, struct expression *exp
 							lookup_member(m_type, m_expr->expr_ident, m_atop));
 					m_expr = m_expr->ident_expression;
 					m_atop = NULL;
+
+					while (m_expr->type == EXPR_INDEX) {
+						m_type = base_type(m_type);
+						m_expr = m_expr->idx_expression;
+					}
 				}
 
 				if (m_atop) {
-- 
2.55.0

