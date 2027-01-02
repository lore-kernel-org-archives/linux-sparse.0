Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798897907;
	b=DQ5O6MHZCvHWwcGe2T0QEXJmZfkzVFQnUrfaWAS1jYg8OOZTjmO4C8ZXrbMCc8Tkcnaz
	 3TYQWrW2C1GJZP3VWpzKNDMq45Fvkk+tAOxfN2ll0fiUR3Kk3CoyL6IRBsKnVm2vQ9TeK
	 bFAV4fBXWK2HEhSk6XQClWL+P0hNhHcxIZL92q938kr9DczX5xjr3ZRq2qdIbAw2uAZK9
	 7By60FjFmNviqWH84wfYUmOlUch88F5XpnTG24uZCBf7nLDVRfx1+9zj4gMOnz6Dd+CEX
	 IUe72+QuxcCyJfqIRkq0AMXYlyy/U8iuH3bwQtmGeWdNXPdi2avo0AA4S2bOzFwqorA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798897907;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:In-Reply-To:X-Scanned-By:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Disposition;
	bh=DtW25QgIzxdICHIsCiaPQK047zt/mfQL7NIuU9DWh2k=;
	b=dxBx8Hon2yxoYAwExNmozrZzkkaMuzw4muWe8HqtP37L9luiu3XEHXBYXXR056xKf5Il
	 HfLbyMwiqX3ALytuKSWFT+frmW0BQpU80ibspE4PvYdtRD/icGHtTQ36PuUUROw3OaOVg
	 cTraJmUpzHPMGDeXL5feJNBM9OedFgRKINCtZOmVRVqLlKNsQ0UBqOcXYxh1rYLfCSYBD
	 psaqkW0Yykx1+cCFKOUPlk8wY6v5S+RMBWImcx9qdV1tCle+VeqEaOUwD2AI/FE4gBa8D
	 McfMXAi3+TmonfLukc3yoofwFAejAFnEHf9BG7NXBlOO86c0ad+ZuhLhvq6OyPL55EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EiQY1eF2;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2E8A606A31F
	for <linux-sparse@vger.kernel.org>; Sat,  2 Jan 2027 13:51:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2E8A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EiQY1eF2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798897905;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to; bh=DtW25QgIzxdICHIsCiaPQK047zt/mfQL7NIuU9DWh2k=;
	b=EiQY1eF2N4GGUzygKcWZ0keY2jjE0T0B+kQBZFwOqxnBB88QVkTrJgUzrL8PDc4o2wCNMJ
	9PnOOLtsCyH8tCooNqpCTccFMLTGFl6W+MuPt8z3Ptn0x5pIT6qY2QtAZnpdng2gnAj0ly
	Dr3IL+vu0OqXVXHvxsEM0mCEZ9jmLuU=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-554-tj73op8yP7mnkHoJUGriOQ-1; Sat,
 2 Jan 2027 13:51:41 +0000
X-MC-Unique: tj73op8yP7mnkHoJUGriOQ-1
X-Mimecast-MFC-AGG-ID: tj73op8yP7mnkHoJUGriOQ_1798897900
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id A2FD71800578;
	Sat,  2 Jan 2027 13:51:40 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id 9922E1800546;
	Sat,  2 Jan 2027 13:51:39 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Sat,  2 Jan 2027 14:51:40 +0100 (CET)
Date: Sat, 2 Jan 2027 14:51:38 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Bart Van Assche <bvanassche@acm.org>
Cc: Alexey Gladkov <legion@kernel.org>, linux-sparse@vger.kernel.org
Subject: [PATCH 04/12] sparse/dissect: don't miss inline functions when
 !dissect_show_all_symbols
Message-ID: <azkA6mrAQ-62yLUD@redhat.com>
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
X-Mimecast-MFC-PROC-ID: XMaIHzvvDpH8au59lBmcBSBgzgN7gXGdiJekg4tvMHE_1798897900
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

parse_function_body() doesn't do add_symbol(decl) if MOD_INLINE, this
means that dissect/semind can't see the definitions of inline functions
in translation_unit_used_list.

This change is not really needed if dissect_show_all_symbols == 1, in
this case do_file() inspects file_scope/global_scope.

Test-case:

	$ cat -n INLINE.c
	     1	static inline void i_func1(void)
	     2	{
	     3		unkown();
	     4	}
	     5	static inline void *i_func2(void)
	     6	{
	     7		return i_func1;
	     8	}
	     9
	    10	void func(void)
	    11	{
	    12		i_func2();
	    13	}

Before this patch:

	$ ./test-dissect INLINE.c

	  10:6                    def   f func                             void ( ... )
	  12:9   func             --r   f i_func2                          void *( ... )

With this patch:

	$ ./test-dissect INLINE.c

	  10:6                    def   f func                             void ( ... )
	   5:21                   def   f i_func2                          void *( ... )
	   1:20                   def   f i_func1                          void ( ... )
	   3:9   i_func1          --r   f unkown                           bad type
	   7:16  i_func2          r--   f i_func1                          void ( ... )
	  12:9   func             --r   f i_func2                          void *( ... )

Signed-off-by: Oleg Nesterov <oleg@redhat.com>
---
 dissect.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/dissect.c b/dissect.c
index 64bab6ee..799bb9c5 100644
--- a/dissect.c
+++ b/dissect.c
@@ -60,6 +60,7 @@ static void do_sym_list(struct symbol_list *list);
 
 static struct symbol
 	*base_type(struct symbol *sym),
+	*do_symbol(struct symbol *sym),
 	*do_initializer(struct symbol *type, struct expression *expr),
 	*do_expression(usage_t mode, struct expression *expr),
 	*do_statement(usage_t mode, struct statement *stmt);
@@ -494,6 +495,13 @@ static void examine_sym_node(struct symbol *node, struct symbol *parent)
 		case SYM_FN:
 			if (node->kind != 'm')
 				node->kind = 'f';
+			if (node->ctype.modifiers & MOD_INLINE) {
+				struct symbol *dctx = dissect_ctx;
+				if (toplevel(node->scope))
+					dissect_ctx = NULL;
+				do_symbol(node);
+				dissect_ctx = dctx;
+			}
 			if (base->typeof_resolving) {
 				node->ctype.base_type = &bad_ctype;
 				break;
@@ -952,7 +960,7 @@ static inline bool is_typedef(struct symbol *sym)
 	return (sym->namespace == NS_TYPEDEF);
 }
 
-static inline struct symbol *do_symbol(struct symbol *sym)
+static struct symbol *do_symbol(struct symbol *sym)
 {
 	struct symbol *type;
 	struct symbol *dctx = dissect_ctx;
-- 
2.55.0

