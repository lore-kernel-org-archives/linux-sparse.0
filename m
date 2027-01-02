Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798897898;
	b=2Th6v3CudnNTd3xuFC/rSw5rjqlh8H/+TK80NiM6BvZroTe1R85xL2K+7clNGmAWi22Q
	 x4JF9yOTdVkH+5o2ZkpZKf9HWiLitO+wrz4rTBmvDdh5DUPxK1z5OQYkBbjLBuu4hHLdo
	 nEMFTQKXXVEURdUrwmUyQR6tAxNdfiACsiaPzNU2j6k+pU1JZlvyw9fo4vw4Bcj+O241+
	 Odzo1+ZiIgZ9ss7Zq4X3HBFrrAX9Xvdf1svEV4oHYxPPd1Opae9O3LER8J+WtA35I92pO
	 adCmmqi6+3gfV24cJyIuZD0tQ2adjSCeghQbNtIaQxO6IwatILixLbLk8o9wb3qkEwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798897898;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:In-Reply-To:X-Scanned-By:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Disposition;
	bh=Mj2dLWOpNBh8aeT1tONiiDW0spkkBNC6P1jkAruMXoA=;
	b=1SO7MXQoLUHl7sZoShkEwCkAYN1mMqDPmTwdwz9qsYmh2pmAnQGs90W8eiNODXatpGAA
	 UhCCfN54KYPQZfU5I5vSXW+z7D0WXDKHiRN29PpEDPhHy9wMO1MjyFlnmdM2yj/JvvEEU
	 Tw5MCtKiRDi+RRB5JmeHzLyVofrED29yx5lxOMxE9yFtV9HOyF8LN/HTChQDC3souRBuo
	 TOB6Gsto9tppA5BUZjFd55qimfWG96bQJ7M8NqdnAIKJsBR/SEsaD+46AieJzZ7ov1RaT
	 LB7AyKuYTK5TfB6dOdUj5TqFy0Mbf700RAOhPa8BHNhZi9yYh3P9rvlJEtisDaPflFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="L/NdoQY+";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7394F606A31F
	for <linux-sparse@vger.kernel.org>; Sat,  2 Jan 2027 13:51:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7394F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=L/NdoQY+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798897896;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to; bh=Mj2dLWOpNBh8aeT1tONiiDW0spkkBNC6P1jkAruMXoA=;
	b=L/NdoQY+52wWi93K9ul1kuqORX5m5OGPMdAf/mKv0bQvr7f6xtfhqE/RwrGLaySFVFPtvw
	f0nxNqDpuRiLp9VTIKlUvk5/5/OHIAjwlUIqzR1MPa44TVgtl3W9GDufgXyg70XcDr1vu0
	6zKZNy1uXk0vOCoK+nz6Oz0LEJc5Q3o=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-220-LmTikekOOlGWqWCyB4799Q-1; Sat,
 2 Jan 2027 13:51:34 +0000
X-MC-Unique: LmTikekOOlGWqWCyB4799Q-1
X-Mimecast-MFC-AGG-ID: LmTikekOOlGWqWCyB4799Q_1798897893
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 32C1D1956088;
	Sat,  2 Jan 2027 13:51:33 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id 24FAA1800546;
	Sat,  2 Jan 2027 13:51:31 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Sat,  2 Jan 2027 14:51:32 +0100 (CET)
Date: Sat, 2 Jan 2027 14:51:30 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Bart Van Assche <bvanassche@acm.org>
Cc: Alexey Gladkov <legion@kernel.org>, linux-sparse@vger.kernel.org
Subject: [PATCH 01/12] sparse: add the new m_pos member into struct
 expression{EXPR_DEREF}
Message-ID: <azkA4po6xJWvUC8s@redhat.com>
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
X-Mimecast-MFC-PROC-ID: _B-YXQzCN6yHCt-fHnRAV_Bmx7ED6iRhp58FoHqHjJI_1798897893
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Test-case:

	$ cat -n MEMPOS.c
	     1	struct T {
	     2	 int mem;
	     3	} X;
	     4
	     5	void func(struct T *x)
	     6	{
	     7	 x -> mem = 1;
	     8	 X .  mem = 2;
	     9	}

	$ ./test-dissect MEMPOS.c | grep -F T.mem
	   2:6                    def   m T.mem                            int
	   7:4   func             -w-   m T.mem                            int
	   8:4   func             -w-   m T.mem                            int

Note that the reported position of .mem usage is wrong. This is because
do_expression(EXPR_DEREF) uses &expr->pos which is position of TOKEN_SPECIAL,
not the position of the next token (mem).

This also breaks "semind search -l" (search by location)

	$ ./semind add MEMPOS.c
	$ ./semind search -l MEMPOS.c:7:7

reports nothing.

With this patch:

	$ ./test-dissect MEMPOS.c | grep -F T.mem
	   2:6                    def   m T.mem                            int
	   7:7   func             -w-   m T.mem                            int
	   8:7   func             -w-   m T.mem                            int

	$ ./semind add MEMPOS.c
	$ ./semind search -l MEMPOS.c:7:7
	(def) MEMPOS.c	2	6		 int mem;
	(-w-) MEMPOS.c	7	7	func	 x -> mem = 1;
	(-w-) MEMPOS.c	8	7	func	 X .  mem = 2;

Update validation/dissect-member-anon-cycle.c accordingly, it expected
the old (wrong) positions of "->" rather than of the member name.

Signed-off-by: Oleg Nesterov <oleg@redhat.com>
---
 dissect.c                              |  2 +-
 expression.c                           |  1 +
 expression.h                           |  1 +
 validation/dissect-member-anon-cycle.c | 10 +++++-----
 4 files changed, 8 insertions(+), 6 deletions(-)

diff --git a/dissect.c b/dissect.c
index aa867fd1..ee06be3f 100644
--- a/dissect.c
+++ b/dissect.c
@@ -781,7 +781,7 @@ again:
 			p_mode = U_R_VAL;
 		p_type = do_expression(p_mode, expr->deref);
 
-		ret = report_member(mode, &expr->pos, p_type,
+		ret = report_member(mode, &expr->m_pos, p_type,
 			lookup_member(p_type, expr->member, NULL));
 	}
 
diff --git a/expression.c b/expression.c
index 8a2cda9c..016eac3b 100644
--- a/expression.c
+++ b/expression.c
@@ -1066,6 +1066,7 @@ static struct token *postfix_expression(struct token *token, struct expression *
 				break;
 			}
 			deref->member = token->ident;
+			deref->m_pos = token->pos;
 			token = token->next;
 			expr = deref;
 			continue;
diff --git a/expression.h b/expression.h
index ede63dce..bd9e7764 100644
--- a/expression.h
+++ b/expression.h
@@ -229,6 +229,7 @@ struct expression {
 		struct /* deref_arg */ {
 			struct expression *deref;
 			struct ident *member;
+			struct position m_pos;
 		};
 		// EXPR_SLICE
 		struct /* slice */ {
diff --git a/validation/dissect-member-anon-cycle.c b/validation/dissect-member-anon-cycle.c
index 541f7572..ae0c993a 100644
--- a/validation/dissect-member-anon-cycle.c
+++ b/validation/dissect-member-anon-cycle.c
@@ -45,12 +45,12 @@ int get_u(union u *p)
  * check-command: test-dissect -Wno-decl $file
  *
  * check-output-ignore
- * check-output-contains: 13:17  get_s  *-r-   m s\\.x  *int
- * check-output-contains: 13:24  get_s  *-r-   m s\\.y  *bad type
+ * check-output-contains: 13:19  get_s  *-r-   m s\\.x  *int
+ * check-output-contains: 13:26  get_s  *-r-   m s\\.y  *bad type
  * check-output-contains: 16:19  g_s  *-w-   m s\\.x  *int
- * check-output-contains: 30:17  get_a  *-r-   m a\\.a  *int
- * check-output-contains: 30:24  get_a  *-r-   m a\\.b  *int
- * check-output-contains: 40:17  get_u  *-r-   m u\\.x  *int
+ * check-output-contains: 30:19  get_a  *-r-   m a\\.a  *int
+ * check-output-contains: 30:26  get_a  *-r-   m a\\.b  *int
+ * check-output-contains: 40:19  get_u  *-r-   m u\\.x  *int
  *
  * check-error-start
 dissect-member-anon-cycle.c:7:17: error: unnamed field has incomplete type 'struct s'
-- 
2.55.0

