Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798897901;
	b=Celo8wdsYfSaeXIR5fqpH//m6BEkrlDvuPn9QhYMmDkuTvSHVD8kwqWfEXssctr8QAMK
	 00mOuzC3XDCYTmdIhYdemkN8BZdbIPxdloLNyfTGzRlj2KM92oOQyIXDBdf7xZEcDEB2Z
	 7zbWUUhoxv9TU+PQYm0EEPiTPw8F8HGvaNY/AEnwsZq8XziaRpkDTa3BWhePz/gPq5RJb
	 NmaGhbai3DcNTuGVpfBr7jT+CCRCly+BBqC2n38bQL0R7jMRon6LuPhR2jP3ba+P7hC9a
	 vdnn9pGMGN4l+e+jf1mbjdD9Xh6kpW3cd+GPcpuOeTGmpLNQ/adGjo7C2B4Ga7R5tpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798897901;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:In-Reply-To:X-Scanned-By:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Disposition;
	bh=h2fS/RlkO4pAzR4jGiIPbH70fcWcpLUSXh0+QKYkPvU=;
	b=iyhlSystDIQeiESAS6UR7qs8NSLHDDtTszkCgeZZNNrN2Xw3ntneIWNyZl4nFG4U2jg1
	 vD2w1ZvR2bwvHTuorq9EBznvjX+pYVInENK7mZDoNAaZ+kXVQeNKFBbepgButhuVl681b
	 IxF/MDuhTtoRySoBtC4T4+yr1wjKGSsMXNJpcM8qdx1cgAeKty9mGuBLa67ovhvbk1Jan
	 P4KNpf9Q5KDCx2kKK9URH67XsRHyjkQA35jtcTSYAB1WGQaLQGGK59cZzHbQsLSHyK/pt
	 1ZPqzgBe6d3JkOEUlhPD88OttW4GXtZWOlt/VGMI9OIA3YkcuYndgKEAHgYgHwtSymQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ROuvl+IK;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65B8D606A687
	for <linux-sparse@vger.kernel.org>; Sat,  2 Jan 2027 13:51:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65B8D606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ROuvl+IK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798897899;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to; bh=h2fS/RlkO4pAzR4jGiIPbH70fcWcpLUSXh0+QKYkPvU=;
	b=ROuvl+IKbXavD5LVqWiscYryFbjrZe1u39vlxkuZIyyknttwQTvDovv+b6jtEMrc08dt27
	vNwBwTrhi6I5jotvjrnwWissnOlmO+11K9fFlqB5x1WiH+FePqRb/LKFZ4mFMmP/payH11
	R0i3qVgiOmjavhTxQX0uTqEvU2GyKhs=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-328-JN9jero5OTeOPIk1RAigmg-1; Sat,
 2 Jan 2027 13:51:36 +0000
X-MC-Unique: JN9jero5OTeOPIk1RAigmg-1
X-Mimecast-MFC-AGG-ID: JN9jero5OTeOPIk1RAigmg_1798897895
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id B5B3318005B7;
	Sat,  2 Jan 2027 13:51:35 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id 757571804707;
	Sat,  2 Jan 2027 13:51:34 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Sat,  2 Jan 2027 14:51:35 +0100 (CET)
Date: Sat, 2 Jan 2027 14:51:33 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Bart Van Assche <bvanassche@acm.org>
Cc: Alexey Gladkov <legion@kernel.org>, linux-sparse@vger.kernel.org
Subject: [PATCH 02/12] sparse/parse: update decl->pos when
 direct_declarator() sees TOKEN_IDENT
Message-ID: <azkA5am5c-_uB_6L@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: OeSqTnYkZLrbZA73gKMVVeXJMjsDHitL7yrsND500rc_1798897895
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Test-case:

	$ cat -n DECL_POS.c
	     1	void
	     2	 *       ptr,
	     3	 *   (*  fptr  ) (int),
	     4	 *       ary[2];
	     5
	     6	struct T {
	     7	 void
	     8	  *      mptr1[],
	     9	  *      mptr2[];
	    10	 int     dummy;
	    11	};
	    12
	    13	static void func(struct T *t)
	    14	{
	    15		__builtin_offsetof(typeof(*t), dummy);
	    16	}

Note that all variables/members are defined at column 10.

However, before this patch

	$ ./sparse DECL_POS.c
	DECL_POS.c:2:2: warning: symbol 'ptr' was not declared. Should it be static?
	DECL_POS.c:3:2: warning: symbol 'fptr' was not declared. Should it be static?
	DECL_POS.c:4:2: warning: symbol 'ary' was not declared. Should it be static?
	DECL_POS.c:8:3: error: flexible array member 'mptr1' is not last
	DECL_POS.c:9:3: error: flexible array member 'mptr2' is not last

every reported position is wrong.

This is because the users of declarator() do alloc_symbol(token->pos),
but the current token is not necessarily the ident found later in the
declarator() paths.

With this patch:

	$ ./sparse DECL_POS.c
	DECL_POS.c:2:10: warning: symbol 'ptr' was not declared. Should it be static?
	DECL_POS.c:3:10: warning: symbol 'fptr' was not declared. Should it be static?
	DECL_POS.c:4:10: warning: symbol 'ary' was not declared. Should it be static?
	DECL_POS.c:8:10: error: flexible array member 'mptr1' is not last
	DECL_POS.c:9:10: error: flexible array member 'mptr2' is not last

See also the fixes in validation/, some of the old positions in the
check-error-start/end blocks were wrong.

TODO: there are more users of users of declarator() which should
probably be updated the same way.

NOTE: unlike external_declaration(), declaration_list() doesn't check
ident != NULL, so ./sparse doesn't complain about "struct { int; };",
this should probably be fixed.

Signed-off-by: Oleg Nesterov <oleg@redhat.com>
---
 parse.c                                       |   4 +
 symbol.h                                      |   1 +
 validation/bitwise-fouled-type-difference.c   |   8 +-
 validation/bitwise-typedef-invalid-redecl.c   |   8 +-
 validation/bitwise-typedef-typeof-composite.c |   4 +-
 validation/c23-auto-error.c                   |   2 +-
 validation/c23-bool-error.c                   |   6 +-
 validation/c23-constexpr-error.c              |   2 +-
 validation/c23-constexpr-qualifiers-typedef.c |   2 +-
 .../c23-constexpr-vla-deferred-mutable.c      |   2 +-
 validation/c23-constexpr-vla-probe-err.c      |   4 +-
 validation/c23-keywords-error.c               |   8 +-
 validation/c23-nullptr-error.c                |   2 +-
 validation/dup-defs-local.c                   |   4 +-
 validation/extern-redecl-block-include.c      |  16 +-
 validation/extern-redecl-block-typeof-after.c |   4 +-
 validation/extern-redecl-block.c              |  64 ++++----
 validation/extern-redecl-include-inline-as.c  |   8 +-
 .../extern-redecl-multi-tu-unused-inline.c    |   4 +-
 validation/function-redecl.c                  |  16 +-
 validation/kr-typeof-proto.c                  |   4 +-
 validation/redecl-address-space-mismatch.c    |  12 +-
 validation/reserved.c                         | 144 +++++++++---------
 23 files changed, 167 insertions(+), 162 deletions(-)

diff --git a/parse.c b/parse.c
index 65589572..4478bae8 100644
--- a/parse.c
+++ b/parse.c
@@ -4999,6 +4999,8 @@ static struct token *direct_declarator(struct token *token, struct decl_state *c
 
 	if (ctx->ident && token_type(token) == TOKEN_IDENT) {
 		*ctx->ident = token->ident;
+		if (ctx->d_pos)
+			*ctx->d_pos = token->pos;
 		token = token->next;
 		if (match_c23_attribute(token)) {
 			struct decl_state attr = { };
@@ -5523,6 +5525,7 @@ static struct token *declaration_list(struct token *token, struct symbol_list **
 		ctx.mode = saved_mode;
 		ctx.type_accessed_syms = saved_type_accessed;
 		ctx.ident = &decl->ident;
+		ctx.d_pos = &decl->pos;
 
 		ctx_exprs = context_dependent_exprs;
 		token = declarator(token, &ctx);
@@ -7512,6 +7515,7 @@ static struct token *finish_declarator(struct token *token, struct symbol *decl,
 
 	if (leading_attrs)
 		token = handle_attributes(token, ctx);
+	ctx->d_pos = &decl->pos;
 	token = declarator(token, ctx);
 	token = handle_asm_name(token, ctx);
 	token = handle_attributes(token, ctx);
diff --git a/symbol.h b/symbol.h
index e733415c..14be0f94 100644
--- a/symbol.h
+++ b/symbol.h
@@ -113,6 +113,7 @@ struct ctype {
 struct decl_state {
 	struct ctype ctype;
 	struct ident **ident;
+	struct position *d_pos;
 	struct symbol_op *mode;
 	struct symbol *typeof_target;		// object named by typeof(typeof(x))
 	struct symbol *typeof_base;		// base type set by that typeof()
diff --git a/validation/bitwise-fouled-type-difference.c b/validation/bitwise-fouled-type-difference.c
index c32cfb8e..d64ace81 100644
--- a/validation/bitwise-fouled-type-difference.c
+++ b/validation/bitwise-fouled-type-difference.c
@@ -27,9 +27,9 @@ bitwise-fouled-type-difference.c:13:11:    got fouled restricted le16 [usertype]
 bitwise-fouled-type-difference.c:14:19: warning: incorrect type in initializer (different base types)
 bitwise-fouled-type-difference.c:14:19:    expected int bad
 bitwise-fouled-type-difference.c:14:19:    got restricted be32 [usertype] b
-bitwise-fouled-type-difference.c:8:12: error: symbol 'g' redeclared with different type (incompatible argument 1 (different base types)):
-bitwise-fouled-type-difference.c:8:12:    int ( *extern [addressable] [toplevel] g )( ... )
-bitwise-fouled-type-difference.c:7:12: note: previously declared as:
-bitwise-fouled-type-difference.c:7:12:    int ( *extern [addressable] [toplevel] g )( ... )
+bitwise-fouled-type-difference.c:8:14: error: symbol 'g' redeclared with different type (incompatible argument 1 (different base types)):
+bitwise-fouled-type-difference.c:8:14:    int ( *extern [addressable] [toplevel] g )( ... )
+bitwise-fouled-type-difference.c:7:14: note: previously declared as:
+bitwise-fouled-type-difference.c:7:14:    int ( *extern [addressable] [toplevel] g )( ... )
  * check-error-end
  */
diff --git a/validation/bitwise-typedef-invalid-redecl.c b/validation/bitwise-typedef-invalid-redecl.c
index e870b45a..944bde45 100644
--- a/validation/bitwise-typedef-invalid-redecl.c
+++ b/validation/bitwise-typedef-invalid-redecl.c
@@ -19,9 +19,9 @@ bitwise-typedef-invalid-redecl.c:10:13: error: symbol 'td_alias' redeclared with
 bitwise-typedef-invalid-redecl.c:10:13:    int [usertype] td_alias
 bitwise-typedef-invalid-redecl.c:7:23: note: previously declared as:
 bitwise-typedef-invalid-redecl.c:7:23:    restricted be32 [usertype] td_alias
-bitwise-typedef-invalid-redecl.c:11:14: error: symbol 'fn_ptr_td' redeclared with different type (incompatible argument 1 (different base types)):
-bitwise-typedef-invalid-redecl.c:11:14:    void ( *[usertype] fn_ptr_td )( ... )
-bitwise-typedef-invalid-redecl.c:8:14: note: previously declared as:
-bitwise-typedef-invalid-redecl.c:8:14:    void ( *[usertype] fn_ptr_td )( ... )
+bitwise-typedef-invalid-redecl.c:11:16: error: symbol 'fn_ptr_td' redeclared with different type (incompatible argument 1 (different base types)):
+bitwise-typedef-invalid-redecl.c:11:16:    void ( *[usertype] fn_ptr_td )( ... )
+bitwise-typedef-invalid-redecl.c:8:16: note: previously declared as:
+bitwise-typedef-invalid-redecl.c:8:16:    void ( *[usertype] fn_ptr_td )( ... )
  * check-error-end
  */
diff --git a/validation/bitwise-typedef-typeof-composite.c b/validation/bitwise-typedef-typeof-composite.c
index d17b2514..5bdf7497 100644
--- a/validation/bitwise-typedef-typeof-composite.c
+++ b/validation/bitwise-typedef-typeof-composite.c
@@ -55,8 +55,8 @@ bitwise-typedef-typeof-composite.c:28:19:    got void ( * )( ... )
 bitwise-typedef-typeof-composite.c:29:19: warning: incorrect type in initializer (incompatible argument 1 (different base types))
 bitwise-typedef-typeof-composite.c:29:19:    expected void ( *[usertype] x5 )( ... )
 bitwise-typedef-typeof-composite.c:29:19:    got void ( * )( ... )
-bitwise-typedef-typeof-composite.c:20:14: error: symbol 'T_conflict_b' redeclared with different type (incompatible argument 1 (different base types)):
-bitwise-typedef-typeof-composite.c:20:14:    void ( *[usertype] T_conflict_b )( ... )
+bitwise-typedef-typeof-composite.c:20:16: error: symbol 'T_conflict_b' redeclared with different type (incompatible argument 1 (different base types)):
+bitwise-typedef-typeof-composite.c:20:16:    void ( *[usertype] T_conflict_b )( ... )
 bitwise-typedef-typeof-composite.c:19:28: note: previously declared as:
 bitwise-typedef-typeof-composite.c:19:28:    void ( *[usertype] T_conflict_b )( ... )
  * check-error-end
diff --git a/validation/c23-auto-error.c b/validation/c23-auto-error.c
index 16d9c85b..5fbfe78e 100644
--- a/validation/c23-auto-error.c
+++ b/validation/c23-auto-error.c
@@ -54,7 +54,7 @@ c23-auto-error.c:17:10: error: file-scope declaration of 'bad_file_storage' spec
 c23-auto-error.c:19:6: error: underspecified declaration of 'already_in_scope', which is already declared in this scope
 c23-auto-error.c:27:29: error: 'auto' in type name
 c23-auto-error.c:28:25: error: 'auto' in type name
-c23-auto-error.c:29:16: error: Trying to use reserved word 'auto' as identifier
+c23-auto-error.c:29:17: error: Trying to use reserved word 'auto' as identifier
 c23-auto-error.c:29:23: error: Expected ; at end of declaration
 c23-auto-error.c:29:23: error: got bad_atomic
 c23-auto-error.c:30:14: error: auto requires a scalar initializer expression
diff --git a/validation/c23-bool-error.c b/validation/c23-bool-error.c
index 49bfafa5..c323823a 100644
--- a/validation/c23-bool-error.c
+++ b/validation/c23-bool-error.c
@@ -13,9 +13,9 @@ static void bad_lvalue(void)
  * check-command: sparse -std=c23 -Wno-decl $file
  *
  * check-error-start
-c23-bool-error.c:1:12: error: Trying to use reserved word 'bool' as identifier
-c23-bool-error.c:2:12: error: Trying to use reserved word 'true' as identifier
-c23-bool-error.c:3:12: error: Trying to use reserved word 'false' as identifier
+c23-bool-error.c:1:13: error: Trying to use reserved word 'bool' as identifier
+c23-bool-error.c:2:13: error: Trying to use reserved word 'true' as identifier
+c23-bool-error.c:3:13: error: Trying to use reserved word 'false' as identifier
 c23-bool-error.c:4:13: error: two or more data types in declaration specifiers
 c23-bool-error.c:4:13: error: Trying to use reserved word 'bool' as identifier
 c23-bool-error.c:8:14: error: not an lvalue
diff --git a/validation/c23-constexpr-error.c b/validation/c23-constexpr-error.c
index 370f2409..bfa6f20b 100644
--- a/validation/c23-constexpr-error.c
+++ b/validation/c23-constexpr-error.c
@@ -73,7 +73,7 @@ c23-constexpr-error.c:34:15: error: underspecified declaration of 'already_in_sc
 c23-constexpr-error.c:17:26: error: non-constant initializer for constexpr object
 c23-constexpr-error.c:22:24: error: constexpr variable 'cv' cannot have volatile, atomic, or restrict type
 c23-constexpr-error.c:23:23: error: constexpr variable 'ca' cannot have volatile, atomic, or restrict type
-c23-constexpr-error.c:24:15: error: constexpr variable 'cr' cannot have volatile, atomic, or restrict type
+c23-constexpr-error.c:24:25: error: constexpr variable 'cr' cannot have volatile, atomic, or restrict type
 c23-constexpr-error.c:25:27: error: constexpr pointer initializer is not null
 c23-constexpr-error.c:26:33: error: constexpr pointer initializer is not null
 c23-constexpr-error.c:27:29: error: constexpr integer initializer is not an integer constant expression
diff --git a/validation/c23-constexpr-qualifiers-typedef.c b/validation/c23-constexpr-qualifiers-typedef.c
index edae258b..8cc80805 100644
--- a/validation/c23-constexpr-qualifiers-typedef.c
+++ b/validation/c23-constexpr-qualifiers-typedef.c
@@ -32,6 +32,6 @@ c23-constexpr-qualifiers-typedef.c:10:16: error: constexpr variable 'bad_td' can
 c23-constexpr-qualifiers-typedef.c:14:27: warning: Variable length array is used.
 c23-constexpr-qualifiers-typedef.c:15:25: error: constexpr variable 'bad_vla' cannot have variably modified type
 c23-constexpr-qualifiers-typedef.c:17:40: error: constexpr variable 'bad_ce_svla' cannot have variably modified type
-c23-constexpr-qualifiers-typedef.c:18:23: error: constexpr variable 'bad_vp' cannot have variably modified type
+c23-constexpr-qualifiers-typedef.c:18:25: error: constexpr variable 'bad_vp' cannot have variably modified type
  * check-error-end
  */
diff --git a/validation/c23-constexpr-vla-deferred-mutable.c b/validation/c23-constexpr-vla-deferred-mutable.c
index f64c83bd..5d97b205 100644
--- a/validation/c23-constexpr-vla-deferred-mutable.c
+++ b/validation/c23-constexpr-vla-deferred-mutable.c
@@ -22,6 +22,6 @@ static void f(void)
  * check-command: sparse -std=gnu23 -Wno-decl $file
  *
  * check-error-start
-c23-constexpr-vla-deferred-mutable.c:14:23: error: constexpr variable 'p' cannot have variably modified type
+c23-constexpr-vla-deferred-mutable.c:14:25: error: constexpr variable 'p' cannot have variably modified type
  * check-error-end
  */
diff --git a/validation/c23-constexpr-vla-probe-err.c b/validation/c23-constexpr-vla-probe-err.c
index 8afd2d3b..bf690203 100644
--- a/validation/c23-constexpr-vla-probe-err.c
+++ b/validation/c23-constexpr-vla-probe-err.c
@@ -19,7 +19,7 @@ static void f(void)
  *
  * check-error-start
 c23-constexpr-vla-probe-err.c:10:29: error: cannot size expression
-c23-constexpr-vla-probe-err.c:10:23: error: constexpr variable 'p' cannot have variably modified type
-c23-constexpr-vla-probe-err.c:11:23: error: constexpr variable 'q' cannot have variably modified type
+c23-constexpr-vla-probe-err.c:10:25: error: constexpr variable 'p' cannot have variably modified type
+c23-constexpr-vla-probe-err.c:11:25: error: constexpr variable 'q' cannot have variably modified type
  * check-error-end
  */
diff --git a/validation/c23-keywords-error.c b/validation/c23-keywords-error.c
index 25d3adac..d4e4c9cf 100644
--- a/validation/c23-keywords-error.c
+++ b/validation/c23-keywords-error.c
@@ -40,9 +40,9 @@ c23-keywords-error.c:10:23: error: alignment specified for parameter 'p'
 c23-keywords-error.c:17:26: error: thread-local variable 'local_tl' at block scope must be 'static' or 'extern'
 c23-keywords-error.c:18:33: error: alignment specified for 'register' object 'reg_a'
 c23-keywords-error.c:19:25: error: alignment specified for type name
-c23-keywords-error.c:25:12: error: Trying to use reserved word 'alignas' as identifier
-c23-keywords-error.c:26:12: error: Trying to use reserved word 'alignof' as identifier
-c23-keywords-error.c:27:12: error: Trying to use reserved word 'static_assert' as identifier
-c23-keywords-error.c:28:12: error: Trying to use reserved word 'thread_local' as identifier
+c23-keywords-error.c:25:13: error: Trying to use reserved word 'alignas' as identifier
+c23-keywords-error.c:26:13: error: Trying to use reserved word 'alignof' as identifier
+c23-keywords-error.c:27:13: error: Trying to use reserved word 'static_assert' as identifier
+c23-keywords-error.c:28:13: error: Trying to use reserved word 'thread_local' as identifier
  * check-error-end
  */
diff --git a/validation/c23-nullptr-error.c b/validation/c23-nullptr-error.c
index 1e268785..5a91abef 100644
--- a/validation/c23-nullptr-error.c
+++ b/validation/c23-nullptr-error.c
@@ -65,7 +65,7 @@ static void test_errors(int *p, int c)
  * check-command: sparse -std=c23 -Wno-decl $file
  *
  * check-error-start
-c23-nullptr-error.c:3:12: error: Trying to use reserved word 'nullptr' as identifier
+c23-nullptr-error.c:3:13: error: Trying to use reserved word 'nullptr' as identifier
 c23-nullptr-error.c:6:17: error: enumerator value for 'E_BAD' is not an integer constant
 c23-nullptr-error.c:11:26: error: bad integer constant expression
 c23-nullptr-error.c:11:33: error: bitfield 'x' has invalid width (0)
diff --git a/validation/dup-defs-local.c b/validation/dup-defs-local.c
index 927783fd..ccebbc0d 100644
--- a/validation/dup-defs-local.c
+++ b/validation/dup-defs-local.c
@@ -20,8 +20,8 @@ static void foo(void)
  *
  * check-error-start
 dup-defs-local.c:4:5: error: symbol 'a' has multiple initializers (originally initialized at dup-defs-local.c:3)
-dup-defs-local.c:7:5: error: symbol 'ptr' has multiple initializers (originally initialized at dup-defs-local.c:6)
+dup-defs-local.c:7:6: error: symbol 'ptr' has multiple initializers (originally initialized at dup-defs-local.c:6)
 dup-defs-local.c:12:13: error: symbol 'a' has multiple initializers (originally initialized at dup-defs-local.c:11)
-dup-defs-local.c:15:13: error: symbol 'ptr' has multiple initializers (originally initialized at dup-defs-local.c:14)
+dup-defs-local.c:15:14: error: symbol 'ptr' has multiple initializers (originally initialized at dup-defs-local.c:14)
  * check-error-end
  */
diff --git a/validation/extern-redecl-block-include.c b/validation/extern-redecl-block-include.c
index 83444821..addecf3f 100644
--- a/validation/extern-redecl-block-include.c
+++ b/validation/extern-redecl-block-include.c
@@ -14,15 +14,15 @@ extern int (*fp2)(long);
  * check-command: sparse -include ./extern-redecl-block-include.inc ./extern-redecl-block-include-tu1.inc $file
  *
  * check-error-start
-extern-redecl-block-include.c:9:5: error: symbol 'fp' redeclared with different type (incompatible argument 1 (different type sizes)):
-extern-redecl-block-include.c:9:5:    int ( *[addressable] [toplevel] fp )( ... )
+extern-redecl-block-include.c:9:7: error: symbol 'fp' redeclared with different type (incompatible argument 1 (different type sizes)):
+extern-redecl-block-include.c:9:7:    int ( *[addressable] [toplevel] fp )( ... )
 extern-redecl-block-include.c: note: in included file:
-./extern-redecl-block-include-tu1.inc:2:12: note: previously declared as:
-./extern-redecl-block-include-tu1.inc:2:12:    int ( *extern [addressable] [toplevel] fp )( ... )
-extern-redecl-block-include.c:10:12: error: symbol 'fp2' redeclared with different type (incompatible argument 1 (different type sizes)):
-extern-redecl-block-include.c:10:12:    int ( *extern [addressable] [toplevel] fp2 )( ... )
+./extern-redecl-block-include-tu1.inc:2:14: note: previously declared as:
+./extern-redecl-block-include-tu1.inc:2:14:    int ( *extern [addressable] [toplevel] fp )( ... )
+extern-redecl-block-include.c:10:14: error: symbol 'fp2' redeclared with different type (incompatible argument 1 (different type sizes)):
+extern-redecl-block-include.c:10:14:    int ( *extern [addressable] [toplevel] fp2 )( ... )
 extern-redecl-block-include.c: note: in included file (through builtin):
-./extern-redecl-block-include.inc:14:12: note: previously declared as:
-./extern-redecl-block-include.inc:14:12:    int ( *extern [addressable] [toplevel] fp2 )( ... )
+./extern-redecl-block-include.inc:14:14: note: previously declared as:
+./extern-redecl-block-include.inc:14:14:    int ( *extern [addressable] [toplevel] fp2 )( ... )
  * check-error-end
  */
diff --git a/validation/extern-redecl-block-typeof-after.c b/validation/extern-redecl-block-typeof-after.c
index ecbc7506..44371c5c 100644
--- a/validation/extern-redecl-block-typeof-after.c
+++ b/validation/extern-redecl-block-typeof-after.c
@@ -13,8 +13,8 @@ static void f2(void)
  * check-command: sparse -std=gnu11 -Wno-decl $file
  *
  * check-error-start
-extern-redecl-block-typeof-after.c:8:21: error: symbol 'g' redeclared with different type (different base types):
-extern-redecl-block-typeof-after.c:8:21:    long ( *extern g( ... ) )[1]
+extern-redecl-block-typeof-after.c:8:23: error: symbol 'g' redeclared with different type (different base types):
+extern-redecl-block-typeof-after.c:8:23:    long ( *extern g( ... ) )[1]
 extern-redecl-block-typeof-after.c:3:35: note: previously declared as:
 extern-redecl-block-typeof-after.c:3:35:    int extern [signed] g( ... )
  * check-error-end
diff --git a/validation/extern-redecl-block.c b/validation/extern-redecl-block.c
index bcda09a8..5ee98519 100644
--- a/validation/extern-redecl-block.c
+++ b/validation/extern-redecl-block.c
@@ -190,15 +190,15 @@ extern-redecl-block.c:23:6:    long [addressable] [toplevel] defined_later
 extern-redecl-block.c:11:20: note: previously declared as:
 extern-redecl-block.c:11:20:    int extern defined_later
 extern-redecl-block.c:24:5: warning: symbol 'ok_defined_later' was not declared. Should it be static?
-extern-redecl-block.c:74:5: error: symbol 'fp_file' redeclared with different type (incompatible argument 1 (different type sizes)):
-extern-redecl-block.c:74:5:    int ( *[addressable] [toplevel] fp_file )( ... )
-extern-redecl-block.c:58:20: note: previously declared as:
-extern-redecl-block.c:58:20:    int ( *extern fp_file )( ... )
+extern-redecl-block.c:74:7: error: symbol 'fp_file' redeclared with different type (incompatible argument 1 (different type sizes)):
+extern-redecl-block.c:74:7:    int ( *[addressable] [toplevel] fp_file )( ... )
+extern-redecl-block.c:58:22: note: previously declared as:
+extern-redecl-block.c:58:22:    int ( *extern fp_file )( ... )
 extern-redecl-block.c:103:5: warning: symbol 'ctx_file' was not declared. Should it be static?
-extern-redecl-block.c:131:5: error: symbol 'fp_after_file_def' redeclared with different type (incompatible argument 1 (different type sizes)):
-extern-redecl-block.c:131:5:    int ( *[addressable] [toplevel] fp_after_file_def )( ... )
-extern-redecl-block.c:117:20: note: previously declared as:
-extern-redecl-block.c:117:20:    int ( *extern fp_after_file_def )( ... )
+extern-redecl-block.c:131:7: error: symbol 'fp_after_file_def' redeclared with different type (incompatible argument 1 (different type sizes)):
+extern-redecl-block.c:131:7:    int ( *[addressable] [toplevel] fp_after_file_def )( ... )
+extern-redecl-block.c:117:22: note: previously declared as:
+extern-redecl-block.c:117:22:    int ( *extern fp_after_file_def )( ... )
 extern-redecl-block.c:18:21: error: symbol 'obj' redeclared with different type (different type sizes):
 extern-redecl-block.c:18:21:    long extern obj
 extern-redecl-block.c:8:20: note: previously declared as:
@@ -207,33 +207,33 @@ extern-redecl-block.c:19:21: error: symbol 'fn' redeclared with different type (
 extern-redecl-block.c:19:21:    long extern [signed] fn( ... )
 extern-redecl-block.c:9:20: note: previously declared as:
 extern-redecl-block.c:9:20:    int extern [signed] fn( ... )
-extern-redecl-block.c:59:20: error: symbol 'fp_same' redeclared with different type (incompatible argument 1 (different type sizes)):
-extern-redecl-block.c:59:20:    int ( *extern fp_same )( ... )
-extern-redecl-block.c:47:20: note: previously declared as:
-extern-redecl-block.c:47:20:    int ( *extern fp_same )( ... )
-extern-redecl-block.c:69:20: error: symbol 'fp_blk' redeclared with different type (incompatible argument 1 (different type sizes)):
-extern-redecl-block.c:69:20:    int ( *extern fp_blk )( ... )
-extern-redecl-block.c:57:20: note: previously declared as:
-extern-redecl-block.c:57:20:    int ( *extern fp_blk )( ... )
+extern-redecl-block.c:59:22: error: symbol 'fp_same' redeclared with different type (incompatible argument 1 (different type sizes)):
+extern-redecl-block.c:59:22:    int ( *extern fp_same )( ... )
+extern-redecl-block.c:47:22: note: previously declared as:
+extern-redecl-block.c:47:22:    int ( *extern fp_same )( ... )
+extern-redecl-block.c:69:22: error: symbol 'fp_blk' redeclared with different type (incompatible argument 1 (different type sizes)):
+extern-redecl-block.c:69:22:    int ( *extern fp_blk )( ... )
+extern-redecl-block.c:57:22: note: previously declared as:
+extern-redecl-block.c:57:22:    int ( *extern fp_blk )( ... )
 extern-redecl-block.c:98:21: error: symbol 'ctx_chain' redeclared with different type (different type sizes):
 extern-redecl-block.c:98:21:    long extern ctx_chain
 extern-redecl-block.c:90:20: note: previously declared as:
 extern-redecl-block.c:90:20:    int extern ctx_chain
-extern-redecl-block.c:126:20: error: symbol 'fp_after_file' redeclared with different type (incompatible argument 1 (different type sizes)):
-extern-redecl-block.c:126:20:    int ( *extern fp_after_file )( ... )
-extern-redecl-block.c:116:20: note: previously declared as:
-extern-redecl-block.c:116:20:    int ( *extern fp_after_file )( ... )
-extern-redecl-block.c:147:28: error: symbol 'fp_nested_same' redeclared with different type (incompatible argument 1 (different type sizes)):
-extern-redecl-block.c:147:28:    int ( *extern fp_nested_same )( ... )
-extern-redecl-block.c:140:28: note: previously declared as:
-extern-redecl-block.c:140:28:    int ( *extern fp_nested_same )( ... )
-extern-redecl-block.c:157:20: error: symbol 'fp_nested' redeclared with different type (incompatible argument 1 (different type sizes)):
-extern-redecl-block.c:157:20:    int ( *extern fp_nested )( ... )
-extern-redecl-block.c:146:28: note: previously declared as:
-extern-redecl-block.c:146:28:    int ( *extern fp_nested )( ... )
-extern-redecl-block.c:179:20: error: symbol 'fp_outer' redeclared with different type (incompatible argument 1 (different type sizes)):
-extern-redecl-block.c:179:20:    int ( *extern fp_outer )( ... )
-extern-redecl-block.c:171:20: note: previously declared as:
-extern-redecl-block.c:171:20:    int ( *extern fp_outer )( ... )
+extern-redecl-block.c:126:22: error: symbol 'fp_after_file' redeclared with different type (incompatible argument 1 (different type sizes)):
+extern-redecl-block.c:126:22:    int ( *extern fp_after_file )( ... )
+extern-redecl-block.c:116:22: note: previously declared as:
+extern-redecl-block.c:116:22:    int ( *extern fp_after_file )( ... )
+extern-redecl-block.c:147:30: error: symbol 'fp_nested_same' redeclared with different type (incompatible argument 1 (different type sizes)):
+extern-redecl-block.c:147:30:    int ( *extern fp_nested_same )( ... )
+extern-redecl-block.c:140:30: note: previously declared as:
+extern-redecl-block.c:140:30:    int ( *extern fp_nested_same )( ... )
+extern-redecl-block.c:157:22: error: symbol 'fp_nested' redeclared with different type (incompatible argument 1 (different type sizes)):
+extern-redecl-block.c:157:22:    int ( *extern fp_nested )( ... )
+extern-redecl-block.c:146:30: note: previously declared as:
+extern-redecl-block.c:146:30:    int ( *extern fp_nested )( ... )
+extern-redecl-block.c:179:22: error: symbol 'fp_outer' redeclared with different type (incompatible argument 1 (different type sizes)):
+extern-redecl-block.c:179:22:    int ( *extern fp_outer )( ... )
+extern-redecl-block.c:171:22: note: previously declared as:
+extern-redecl-block.c:171:22:    int ( *extern fp_outer )( ... )
  * check-error-end
  */
diff --git a/validation/extern-redecl-include-inline-as.c b/validation/extern-redecl-include-inline-as.c
index e7fbc07e..649d2e11 100644
--- a/validation/extern-redecl-include-inline-as.c
+++ b/validation/extern-redecl-include-inline-as.c
@@ -31,10 +31,10 @@ void (*take_ool(void))(void)
  *
  * check-error-start
 command-line: note: in included file (through builtin):
-./extern-redecl-include-inline-as.inc:48:20: error: symbol 'conflict_fn' redeclared with different type (different base types):
-./extern-redecl-include-inline-as.inc:48:20:    void *static inline [toplevel] conflict_fn( ... )
-./extern-redecl-include-inline-as.inc:44:19: note: previously declared as:
-./extern-redecl-include-inline-as.inc:44:19:    int *static inline [toplevel] conflict_fn( ... )
+./extern-redecl-include-inline-as.inc:48:21: error: symbol 'conflict_fn' redeclared with different type (different base types):
+./extern-redecl-include-inline-as.inc:48:21:    void *static inline [toplevel] conflict_fn( ... )
+./extern-redecl-include-inline-as.inc:44:20: note: previously declared as:
+./extern-redecl-include-inline-as.inc:44:20:    int *static inline [toplevel] conflict_fn( ... )
 extern-redecl-include-inline-as.c: note: in included file (through builtin):
 ./extern-redecl-include-inline-as.inc:40:12: warning: incorrect type in assignment (different address spaces)
 ./extern-redecl-include-inline-as.inc:40:12:    expected void *extern [addressable] [toplevel] vp
diff --git a/validation/extern-redecl-multi-tu-unused-inline.c b/validation/extern-redecl-multi-tu-unused-inline.c
index c97c8543..1af73ddf 100644
--- a/validation/extern-redecl-multi-tu-unused-inline.c
+++ b/validation/extern-redecl-multi-tu-unused-inline.c
@@ -18,8 +18,8 @@ extern void *pre_conflict;
  * check-command: sparse -Wno-decl -include ./extern-redecl-multi-tu-unused-inline-pre.inc ./extern-redecl-multi-tu-unused-inline.inc $file
  *
  * check-error-start
-extern-redecl-multi-tu-unused-inline.c:14:13: error: symbol 'pre_conflict' redeclared with different type (different base types):
-extern-redecl-multi-tu-unused-inline.c:14:13:    void *extern [addressable] [toplevel] pre_conflict
+extern-redecl-multi-tu-unused-inline.c:14:14: error: symbol 'pre_conflict' redeclared with different type (different base types):
+extern-redecl-multi-tu-unused-inline.c:14:14:    void *extern [addressable] [toplevel] pre_conflict
 extern-redecl-multi-tu-unused-inline.c: note: in included file (through builtin):
 ./extern-redecl-multi-tu-unused-inline-pre.inc:1:12: note: previously declared as:
 ./extern-redecl-multi-tu-unused-inline-pre.inc:1:12:    int extern [addressable] [toplevel] pre_conflict
diff --git a/validation/function-redecl.c b/validation/function-redecl.c
index d0d844a5..272d4ac9 100644
--- a/validation/function-redecl.c
+++ b/validation/function-redecl.c
@@ -56,14 +56,14 @@ function-redecl.c:9:11: error: symbol 'ret_const' redeclared with different type
 function-redecl.c:9:11:    int extern const [addressable] [signed] [toplevel] ret_const( ... )
 function-redecl.c:8:5: note: previously declared as:
 function-redecl.c:8:5:    int extern [addressable] [signed] [toplevel] ret_const( ... )
-function-redecl.c:13:13: error: symbol 'ret_as' redeclared with different type (different address spaces):
-function-redecl.c:13:13:    void <asn:1> *extern [addressable] [toplevel] ret_as( ... )
-function-redecl.c:12:6: note: previously declared as:
-function-redecl.c:12:6:    void *extern [addressable] [toplevel] ret_as( ... )
-function-redecl.c:17:12: error: symbol 'ret_mod' redeclared with different type (different modifiers):
-function-redecl.c:17:12:    void const *extern [addressable] [toplevel] ret_mod( ... )
-function-redecl.c:16:6: note: previously declared as:
-function-redecl.c:16:6:    void *extern [addressable] [toplevel] ret_mod( ... )
+function-redecl.c:13:14: error: symbol 'ret_as' redeclared with different type (different address spaces):
+function-redecl.c:13:14:    void <asn:1> *extern [addressable] [toplevel] ret_as( ... )
+function-redecl.c:12:7: note: previously declared as:
+function-redecl.c:12:7:    void *extern [addressable] [toplevel] ret_as( ... )
+function-redecl.c:17:13: error: symbol 'ret_mod' redeclared with different type (different modifiers):
+function-redecl.c:17:13:    void const *extern [addressable] [toplevel] ret_mod( ... )
+function-redecl.c:16:7: note: previously declared as:
+function-redecl.c:16:7:    void *extern [addressable] [toplevel] ret_mod( ... )
 function-redecl.c:21:6: error: symbol 'arg_type' redeclared with different type (incompatible argument 1 (different base types)):
 function-redecl.c:21:6:    void extern [addressable] [toplevel] arg_type( ... )
 function-redecl.c:20:6: note: previously declared as:
diff --git a/validation/kr-typeof-proto.c b/validation/kr-typeof-proto.c
index e18b2ec7..43d24e4a 100644
--- a/validation/kr-typeof-proto.c
+++ b/validation/kr-typeof-proto.c
@@ -164,8 +164,8 @@ kr-typeof-proto.c:91:5: error: symbol 'g_emp_proto_bad' redeclared with differen
 kr-typeof-proto.c:91:5:    int extern [addressable] [signed] [toplevel] g_emp_proto_bad( ... )
 kr-typeof-proto.c:90:26: note: previously declared as:
 kr-typeof-proto.c:90:26:    int extern [addressable] [signed] [toplevel] g_emp_proto_bad( ... )
-kr-typeof-proto.c:106:5: error: symbol 'g_comp_ret_bad' redeclared with different type (different argument counts):
-kr-typeof-proto.c:106:5:    int ( *extern [addressable] [toplevel] g_comp_ret_bad( ... ) )( ... )
+kr-typeof-proto.c:106:7: error: symbol 'g_comp_ret_bad' redeclared with different type (different argument counts):
+kr-typeof-proto.c:106:7:    int ( *extern [addressable] [toplevel] g_comp_ret_bad( ... ) )( ... )
 kr-typeof-proto.c:105:25: note: previously declared as:
 kr-typeof-proto.c:105:25:    int ( *extern [addressable] [toplevel] g_comp_ret_bad( ... ) )( ... )
 kr-typeof-proto.c:114:47: warning: incorrect type in initializer (different argument counts)
diff --git a/validation/redecl-address-space-mismatch.c b/validation/redecl-address-space-mismatch.c
index daa940a5..12aace20 100644
--- a/validation/redecl-address-space-mismatch.c
+++ b/validation/redecl-address-space-mismatch.c
@@ -90,10 +90,10 @@ redecl-address-space-mismatch.c:39:5: error: symbol 'nd_mismatch' redeclared wit
 redecl-address-space-mismatch.c:39:5:    int [addressable] [toplevel] nd_mismatch
 redecl-address-space-mismatch.c:38:37: note: previously declared as:
 redecl-address-space-mismatch.c:38:37:    int extern [addressable] [noderef] [toplevel] nd_mismatch
-redecl-address-space-mismatch.c:42:5: error: symbol 'safe_mismatch' redeclared with different type (different modifiers):
-redecl-address-space-mismatch.c:42:5:    int *[addressable] [toplevel] safe_mismatch
-redecl-address-space-mismatch.c:41:12: note: previously declared as:
-redecl-address-space-mismatch.c:41:12:    int *extern [addressable] [safe] [toplevel] safe_mismatch
+redecl-address-space-mismatch.c:42:6: error: symbol 'safe_mismatch' redeclared with different type (different modifiers):
+redecl-address-space-mismatch.c:42:6:    int *[addressable] [toplevel] safe_mismatch
+redecl-address-space-mismatch.c:41:36: note: previously declared as:
+redecl-address-space-mismatch.c:41:36:    int *extern [addressable] [safe] [toplevel] safe_mismatch
 redecl-address-space-mismatch.c:45:47: error: symbol 'comma_unqual_x' redeclared with different type (different address spaces):
 redecl-address-space-mismatch.c:45:47:    int [addressable] [toplevel] comma_unqual_x
 redecl-address-space-mismatch.c:44:21: note: previously declared as:
@@ -116,8 +116,8 @@ redecl-address-space-mismatch.c:61:37: note: previously declared as:
 redecl-address-space-mismatch.c:61:37:    int extern [addressable] [noderef] [toplevel] td_nd_x
 redecl-address-space-mismatch.c:67:11: error: symbol 'td_safe_x' redeclared with different type (different modifiers):
 redecl-address-space-mismatch.c:67:11:    int *[addressable] [toplevel] [usertype] td_safe_x
-redecl-address-space-mismatch.c:65:12: note: previously declared as:
-redecl-address-space-mismatch.c:65:12:    int *extern [addressable] [safe] [toplevel] td_safe_x
+redecl-address-space-mismatch.c:65:36: note: previously declared as:
+redecl-address-space-mismatch.c:65:36:    int *extern [addressable] [safe] [toplevel] td_safe_x
 redecl-address-space-mismatch.c:24:12: error: symbol 'fn' redeclared with different type (different address spaces):
 redecl-address-space-mismatch.c:24:12:    void extern [addressable] [noderef] [toplevel] fn( ... )
 redecl-address-space-mismatch.c:23:15: note: previously declared as:
diff --git a/validation/reserved.c b/validation/reserved.c
index 6a2163e9..73995c6b 100644
--- a/validation/reserved.c
+++ b/validation/reserved.c
@@ -82,77 +82,77 @@ static int (__builtin_va_list);
 /*
  * check-name: const et.al. are reserved identifiers
  * check-error-start
-reserved.c:1:12: error: Trying to use reserved word 'auto' as identifier
-reserved.c:2:12: error: Trying to use reserved word 'break' as identifier
-reserved.c:3:12: error: Trying to use reserved word 'case' as identifier
-reserved.c:4:12: error: Trying to use reserved word 'char' as identifier
-reserved.c:5:12: error: Trying to use reserved word 'const' as identifier
-reserved.c:6:12: error: Trying to use reserved word '__const' as identifier
-reserved.c:7:12: error: Trying to use reserved word '__const__' as identifier
-reserved.c:8:12: error: Trying to use reserved word 'continue' as identifier
-reserved.c:9:12: error: Trying to use reserved word 'default' as identifier
-reserved.c:10:12: error: Trying to use reserved word 'do' as identifier
-reserved.c:11:12: error: Trying to use reserved word 'double' as identifier
-reserved.c:12:12: error: Trying to use reserved word 'else' as identifier
-reserved.c:13:12: error: Trying to use reserved word 'enum' as identifier
-reserved.c:14:12: error: Trying to use reserved word 'extern' as identifier
-reserved.c:15:12: error: Trying to use reserved word 'float' as identifier
-reserved.c:16:12: error: Trying to use reserved word 'for' as identifier
-reserved.c:17:12: error: Trying to use reserved word 'goto' as identifier
-reserved.c:18:12: error: Trying to use reserved word 'if' as identifier
-reserved.c:19:12: error: Trying to use reserved word 'inline' as identifier
-reserved.c:20:12: error: Trying to use reserved word '__inline' as identifier
-reserved.c:21:12: error: Trying to use reserved word '__inline__' as identifier
-reserved.c:22:12: error: Trying to use reserved word 'int' as identifier
-reserved.c:23:12: error: Trying to use reserved word 'long' as identifier
-reserved.c:24:12: error: Trying to use reserved word 'register' as identifier
-reserved.c:25:12: error: Trying to use reserved word 'restrict' as identifier
-reserved.c:26:12: error: Trying to use reserved word '__restrict' as identifier
-reserved.c:27:12: error: Trying to use reserved word '__restrict__' as identifier
-reserved.c:28:12: error: Trying to use reserved word 'return' as identifier
-reserved.c:29:12: error: Trying to use reserved word 'short' as identifier
-reserved.c:30:12: error: Trying to use reserved word 'signed' as identifier
-reserved.c:31:12: error: Trying to use reserved word 'sizeof' as identifier
-reserved.c:32:12: error: Trying to use reserved word 'static' as identifier
-reserved.c:33:12: error: Trying to use reserved word 'struct' as identifier
-reserved.c:34:12: error: Trying to use reserved word 'switch' as identifier
-reserved.c:35:12: error: Trying to use reserved word 'typedef' as identifier
-reserved.c:36:12: error: Trying to use reserved word 'union' as identifier
-reserved.c:37:12: error: Trying to use reserved word 'unsigned' as identifier
-reserved.c:38:12: error: Trying to use reserved word 'void' as identifier
-reserved.c:39:12: error: Trying to use reserved word 'volatile' as identifier
-reserved.c:40:12: error: Trying to use reserved word 'volatile' as identifier
-reserved.c:41:12: error: Trying to use reserved word '__volatile' as identifier
-reserved.c:42:12: error: Trying to use reserved word '__volatile__' as identifier
-reserved.c:43:12: error: Trying to use reserved word 'while' as identifier
-reserved.c:45:12: error: Trying to use reserved word '_Alignas' as identifier
-reserved.c:46:12: error: Trying to use reserved word '_Alignof' as identifier
-reserved.c:47:12: error: Trying to use reserved word '_Atomic' as identifier
-reserved.c:48:12: error: Trying to use reserved word '_Bool' as identifier
-reserved.c:49:12: error: Trying to use reserved word '_Complex' as identifier
-reserved.c:50:12: error: Trying to use reserved word '_Generic' as identifier
-reserved.c:51:12: error: Trying to use reserved word '_Imaginary' as identifier
-reserved.c:52:12: error: Trying to use reserved word '_Noreturn' as identifier
-reserved.c:53:12: error: Trying to use reserved word '_Static_assert' as identifier
-reserved.c:54:12: error: Trying to use reserved word '_Thread_local' as identifier
-reserved.c:57:12: error: Trying to use reserved word '__context__' as identifier
-reserved.c:58:12: error: Trying to use reserved word '__range__' as identifier
-reserved.c:59:12: error: Trying to use reserved word '__sizeof_ptr__' as identifier
-reserved.c:62:12: error: Trying to use reserved word '__alignof' as identifier
-reserved.c:63:12: error: Trying to use reserved word '__alignof__' as identifier
-reserved.c:65:12: error: Trying to use reserved word '__asm' as identifier
-reserved.c:66:12: error: Trying to use reserved word '__asm__' as identifier
-reserved.c:67:12: error: Trying to use reserved word '__label__' as identifier
-reserved.c:68:12: error: Trying to use reserved word '__thread' as identifier
-reserved.c:69:12: error: Trying to use reserved word 'typeof' as identifier
-reserved.c:70:12: error: Trying to use reserved word '__typeof' as identifier
-reserved.c:71:12: error: Trying to use reserved word '__typeof__' as identifier
-reserved.c:73:12: error: Trying to use reserved word '__int128' as identifier
-reserved.c:74:12: error: Trying to use reserved word '__int128_t' as identifier
-reserved.c:75:12: error: Trying to use reserved word '__uint128_t' as identifier
-reserved.c:77:12: error: Trying to use reserved word '__builtin_ms_va_list' as identifier
-reserved.c:78:12: error: Trying to use reserved word '__builtin_offsetof' as identifier
-reserved.c:79:12: error: Trying to use reserved word '__builtin_types_compatible_p' as identifier
-reserved.c:80:12: error: Trying to use reserved word '__builtin_va_list' as identifier
+reserved.c:1:13: error: Trying to use reserved word 'auto' as identifier
+reserved.c:2:13: error: Trying to use reserved word 'break' as identifier
+reserved.c:3:13: error: Trying to use reserved word 'case' as identifier
+reserved.c:4:13: error: Trying to use reserved word 'char' as identifier
+reserved.c:5:13: error: Trying to use reserved word 'const' as identifier
+reserved.c:6:13: error: Trying to use reserved word '__const' as identifier
+reserved.c:7:13: error: Trying to use reserved word '__const__' as identifier
+reserved.c:8:13: error: Trying to use reserved word 'continue' as identifier
+reserved.c:9:13: error: Trying to use reserved word 'default' as identifier
+reserved.c:10:13: error: Trying to use reserved word 'do' as identifier
+reserved.c:11:13: error: Trying to use reserved word 'double' as identifier
+reserved.c:12:13: error: Trying to use reserved word 'else' as identifier
+reserved.c:13:13: error: Trying to use reserved word 'enum' as identifier
+reserved.c:14:13: error: Trying to use reserved word 'extern' as identifier
+reserved.c:15:13: error: Trying to use reserved word 'float' as identifier
+reserved.c:16:13: error: Trying to use reserved word 'for' as identifier
+reserved.c:17:13: error: Trying to use reserved word 'goto' as identifier
+reserved.c:18:13: error: Trying to use reserved word 'if' as identifier
+reserved.c:19:13: error: Trying to use reserved word 'inline' as identifier
+reserved.c:20:13: error: Trying to use reserved word '__inline' as identifier
+reserved.c:21:13: error: Trying to use reserved word '__inline__' as identifier
+reserved.c:22:13: error: Trying to use reserved word 'int' as identifier
+reserved.c:23:13: error: Trying to use reserved word 'long' as identifier
+reserved.c:24:13: error: Trying to use reserved word 'register' as identifier
+reserved.c:25:13: error: Trying to use reserved word 'restrict' as identifier
+reserved.c:26:13: error: Trying to use reserved word '__restrict' as identifier
+reserved.c:27:13: error: Trying to use reserved word '__restrict__' as identifier
+reserved.c:28:13: error: Trying to use reserved word 'return' as identifier
+reserved.c:29:13: error: Trying to use reserved word 'short' as identifier
+reserved.c:30:13: error: Trying to use reserved word 'signed' as identifier
+reserved.c:31:13: error: Trying to use reserved word 'sizeof' as identifier
+reserved.c:32:13: error: Trying to use reserved word 'static' as identifier
+reserved.c:33:13: error: Trying to use reserved word 'struct' as identifier
+reserved.c:34:13: error: Trying to use reserved word 'switch' as identifier
+reserved.c:35:13: error: Trying to use reserved word 'typedef' as identifier
+reserved.c:36:13: error: Trying to use reserved word 'union' as identifier
+reserved.c:37:13: error: Trying to use reserved word 'unsigned' as identifier
+reserved.c:38:13: error: Trying to use reserved word 'void' as identifier
+reserved.c:39:13: error: Trying to use reserved word 'volatile' as identifier
+reserved.c:40:13: error: Trying to use reserved word 'volatile' as identifier
+reserved.c:41:13: error: Trying to use reserved word '__volatile' as identifier
+reserved.c:42:13: error: Trying to use reserved word '__volatile__' as identifier
+reserved.c:43:13: error: Trying to use reserved word 'while' as identifier
+reserved.c:45:13: error: Trying to use reserved word '_Alignas' as identifier
+reserved.c:46:13: error: Trying to use reserved word '_Alignof' as identifier
+reserved.c:47:13: error: Trying to use reserved word '_Atomic' as identifier
+reserved.c:48:13: error: Trying to use reserved word '_Bool' as identifier
+reserved.c:49:13: error: Trying to use reserved word '_Complex' as identifier
+reserved.c:50:13: error: Trying to use reserved word '_Generic' as identifier
+reserved.c:51:13: error: Trying to use reserved word '_Imaginary' as identifier
+reserved.c:52:13: error: Trying to use reserved word '_Noreturn' as identifier
+reserved.c:53:13: error: Trying to use reserved word '_Static_assert' as identifier
+reserved.c:54:13: error: Trying to use reserved word '_Thread_local' as identifier
+reserved.c:57:13: error: Trying to use reserved word '__context__' as identifier
+reserved.c:58:13: error: Trying to use reserved word '__range__' as identifier
+reserved.c:59:13: error: Trying to use reserved word '__sizeof_ptr__' as identifier
+reserved.c:62:13: error: Trying to use reserved word '__alignof' as identifier
+reserved.c:63:13: error: Trying to use reserved word '__alignof__' as identifier
+reserved.c:65:13: error: Trying to use reserved word '__asm' as identifier
+reserved.c:66:13: error: Trying to use reserved word '__asm__' as identifier
+reserved.c:67:13: error: Trying to use reserved word '__label__' as identifier
+reserved.c:68:13: error: Trying to use reserved word '__thread' as identifier
+reserved.c:69:13: error: Trying to use reserved word 'typeof' as identifier
+reserved.c:70:13: error: Trying to use reserved word '__typeof' as identifier
+reserved.c:71:13: error: Trying to use reserved word '__typeof__' as identifier
+reserved.c:73:13: error: Trying to use reserved word '__int128' as identifier
+reserved.c:74:13: error: Trying to use reserved word '__int128_t' as identifier
+reserved.c:75:13: error: Trying to use reserved word '__uint128_t' as identifier
+reserved.c:77:13: error: Trying to use reserved word '__builtin_ms_va_list' as identifier
+reserved.c:78:13: error: Trying to use reserved word '__builtin_offsetof' as identifier
+reserved.c:79:13: error: Trying to use reserved word '__builtin_types_compatible_p' as identifier
+reserved.c:80:13: error: Trying to use reserved word '__builtin_va_list' as identifier
  * check-error-end
  */
-- 
2.55.0

