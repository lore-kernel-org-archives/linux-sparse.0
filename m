Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798897919;
	b=Yu2pwk2QvWs+t/YDDyW6mk9bJsx7UiL4/JIlPvI/NNG4kDx0nHqLB4s4uM+NdjNE2O2M
	 jdIxIH72Hzc/d6Wj0II/GGf3t4TmeMkWmFaEjxkvXDQYQ/SlORqG8DBg2w9WzaanJGFNr
	 y9eCfg1EenWzYrOyUaibiY//6lA+/KRuuoXhquuqbvcmFCUVtprLFw6eJkKyB5LVWn6pe
	 FZgS71qfoKfqA1pJ1XIwcSOhDjEUN+NqFzhxIejdip/Ab3YOLnOLbxD9qwjh1TBtFf+1a
	 uu554nPOhtWnDMULtTdBVP68uMFRF/EKyEHG98atuhF06/aJVes3qOA9llcfEX06m/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798897919;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:In-Reply-To:X-Scanned-By:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Disposition;
	bh=1S9XdGAc7imwIVYsGzJb/PIIIfJ+b5b45K3r4hQiMG8=;
	b=wRbexDP9y2Ean7CwsJl5nAulkpmkLnQqvZhdq8yx4NMW0ARoYmVNyqI/kr+6FRDqSiK5
	 69XSlC6G6YiL6NiUDd8jGhdHCJJWUw+LXhavfpTOOXqHm7Jh/gqpDfUORWGfpP0AzRLAh
	 krHILsEU8z7mjbsqn4XsSSIzdPIN0L3zSpKyVGgrVqOltKAhnjXdoxE3k70B6X72yEew1
	 wNAnRrIxkdj67c9VxzZdZXvZ0sKQmXJ62N6YZRBwGVh9Eecp5vaPzVDDZLWpxAR/XZ1ew
	 WmYYYU6ymJeqE1ZJ8Wzbw/GXhGeUdmty+3rk1On65an2F9d1YTH/C18kA5eLae7X0Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="a5jMz/08";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5773606A31F
	for <linux-sparse@vger.kernel.org>; Sat,  2 Jan 2027 13:51:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5773606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=a5jMz/08
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798897917;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to; bh=1S9XdGAc7imwIVYsGzJb/PIIIfJ+b5b45K3r4hQiMG8=;
	b=a5jMz/08y2kZ+6FRFs4S8D19wNOn3zX4SZC1wbbUbCIYFH+euGRlICXalgC6bwD8+oOjuI
	nFRGC9SPrCSvCFA/WognCxps2H9x0mlZE5bBoPCbkDJsWWo32PH4tvW90a76kjRXqnlIER
	RGQgoCzSbDLQtZIhBNqn0a+McSPHW3I=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-333-BghvXsHwPGKltXMZV5kE_A-1; Sat,
 2 Jan 2027 13:51:53 +0000
X-MC-Unique: BghvXsHwPGKltXMZV5kE_A-1
X-Mimecast-MFC-AGG-ID: BghvXsHwPGKltXMZV5kE_A_1798897912
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 7E90619560AD;
	Sat,  2 Jan 2027 13:51:52 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id 760EE3001D9C;
	Sat,  2 Jan 2027 13:51:51 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Sat,  2 Jan 2027 14:51:52 +0100 (CET)
Date: Sat, 2 Jan 2027 14:51:50 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Bart Van Assche <bvanassche@acm.org>
Cc: Alexey Gladkov <legion@kernel.org>, linux-sparse@vger.kernel.org
Subject: [PATCH 09/12] sparse/dissect: change do_symbol(sym) to use
 sym->definition
Message-ID: <azkA9rmmc1Yopqry@redhat.com>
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
X-Mimecast-MFC-PROC-ID: hWGDwy0vgz9MMaJuvWoj2nsWdhjJbd5Efcgaw3HhtMw_1798897912
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Test-case:

	$ cat TEST.c
	static inline void i_func(void) { FUNC(); }
	static inline void i_func(void);
	void func(void) { i_func(); }

	$ ./test-dissect TEST.c

	   3:6                    def   f func                             void ( ... )
	   2:20                   def   f i_func                           void ( ... )
	   3:19  func             --r   f i_func                           void ( ... )

dissect reports the wrong position for the definition of i_func()
and doesn't inspect its body.

This is because the 2nd external_declaration() binds another SYM_NODE
to the same ident and lookup_symbol() called during parsing returns
the most recent one, which is then used by do_symbol().

With this patch:

	$ ./test-dissect TEST.c

	   3:6                    def   f func                             void ( ... )
	   1:20                   def   f i_func                           void ( ... )
	   1:35  i_func           --r   f FUNC                             bad type
	   3:19  func             --r   f i_func                           void ( ... )

examine_sym_node() must check the scope of the definition, not of the
inline node itself, to decide whether the definition should be inspected
with the context of the enclosing function:

	$ cat -n BLOCK_DECL.c
	     1	int var;
	     2	static inline int func(void) { return var; }
	     3	int caller(void)
	     4	{
	     5		inline int func(void);
	     6		return func();
	     7	}

	$ ./test-dissect BLOCK_DECL.c

	   1:5                    def   v var                              int
	   3:5                    def   f caller                           int ( ... )
	   2:19                   def   f func                             int ( ... )
	   2:39  func             -r-   v var                              int
	   6:16  caller           --r . f func                             int ( ... )

Without this, func() is reported with the "caller" context and dissect
complains "dissect_ctx change caller -> func".

Signed-off-by: Oleg Nesterov <oleg@redhat.com>
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 dissect.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/dissect.c b/dissect.c
index 60aa0435..ea38809a 100644
--- a/dissect.c
+++ b/dissect.c
@@ -495,7 +495,7 @@ static void examine_sym_node(struct symbol *node, struct symbol *parent)
 				node->kind = 'f';
 			if (node->ctype.modifiers & MOD_INLINE) {
 				struct symbol *dctx = dissect_ctx;
-				if (toplevel(node->scope))
+				if (toplevel((node->definition ?: node)->scope))
 					dissect_ctx = NULL;
 				do_symbol(node);
 				dissect_ctx = dctx;
@@ -966,8 +966,9 @@ static inline bool is_typedef(struct symbol *sym)
 	return (sym->namespace == NS_TYPEDEF);
 }
 
-static struct symbol *do_symbol(struct symbol *sym)
+static struct symbol *do_symbol(struct symbol *__sym)
 {
+	struct symbol *sym = __sym->definition ?: __sym;
 	struct symbol *type;
 	struct symbol *dctx = dissect_ctx;
 	struct statement *stmt;
-- 
2.55.0

