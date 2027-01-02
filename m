Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798912515;
	b=agrvGj+wo2tjHAtAUTMfKTsLCh3adSFff2QErln/7nkre/C6CihVt5ICnsyELm21TV05
	 cIFUJRGBPLpHuHNMIkaKTgm4VE22aaHt5M2C0O6JaPgoxZlgX5DA1etIomh39nNhlgqiB
	 go8Ku3EsWbn5PozfZvYFmlACBPHsUrk2I30qzbzXooRvxUmX+h+VF3O/YlKZvQvpS5Lue
	 XnwCOb4Pw1dlWOdtlNci4Dti/zErwBFkpaBPBoBHAETY7mNGilPzROKMx+urZ1oD/GJ4Z
	 UWsD6MAziDfZkAlFPnYiZ7otn/uyomxVaVX2Gt2cqB5Ns7FCuNtg7ocx9VTnU4MeoXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798912515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=10Cdidf3BjM4TY1Zc1ub2UN5PvXc/ihnFLInr5hXOpc=;
	b=Mit2m27ipbKm7MAo2nsHD9qoWXe/7EcKBceK4PLi+zX4KoOdn1OB7LP3/wBJ9h6OHrEM
	 vsQDpqXVDjVdmjPKMinaiwJI0gOui+tBOxoehc3gEqCfl8Q1H561k3n0om2WQemzelfCe
	 zskADrZPQeR/yzv269/XDi+4Gxl/fqv7oMYKoaxlfX97BklQY/Cufk0tRfeRLf9B4pc3/
	 opc/Dm9fhonzwiX9toE2yP5Wb+qnlYMtHc81+8b11GIXqQnRks60TI7qqXsULYThRlTWX
	 Dii9V6y4hVVYi8iG4NV2LFBzR7cfiA44l/vED5U7GOw5Bz6FsDN3p4jfD3CJyJ9EsjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=eoCMuwOY;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8F00606A31F
	for <linux-sparse@vger.kernel.org>; Sat,  2 Jan 2027 17:55:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8F00606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=eoCMuwOY
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4k1pHP6Mspzlgqrq;
	Sat,  2 Jan 2027 17:55:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1798912509; x=1801504510; bh=10Cdidf3BjM4TY1Zc1ub2UN5
	PvXc/ihnFLInr5hXOpc=; b=eoCMuwOYSgvXVowmF8hH5CUhyp/nbOiziUv9HFlM
	3Wa0yyv00zdtZdoxf9apC+tTZ0KvObqpKJWNZzp+v9FgnFb/xc9mYwdkhMi5qTeV
	cA4eWUa6yLBir1Kr/axvZzG1jBAijuM4TSUu2Nni6rnK6bbHuJWUQVF16s1MDJUz
	qa9ontsh+TCSK3YrxaE16EUdj8PbZ7D3WaImVnZJL6goliGEauPd9Gng41YTLf0M
	eeoL4/CSxf8AnE6n+kR0rYEhvDEQHU4a5XQJeu1ZrTGUAfP/xgDqQ9rI6j8te61e
	9G7qn+Owzo1lrnukEjDQ6Zop/IQRvWxIxbNaC/BZCX4pZw==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id Gq4fWvarYwgW; Sat,  2 Jan 2027 17:55:09 +0000 (UTC)
Received: from [192.168.51.14] (c-24-6-239-25.hsd1.ca.comcast.net [24.6.239.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4k1pHK2LyTzlfl5y;
	Sat,  2 Jan 2027 17:55:09 +0000 (UTC)
Message-ID: <c2a61b14-c626-47c0-ae58-4344009d0a84@acm.org>
Date: Sat, 2 Jan 2027 09:55:08 -0800
X-Mailing-List: linux-sparse@vger.kernel.org
List-Id: <linux-sparse.vger.kernel.org>
List-Post: <mailto:linux-sparse@vger.kernel.org>
List-Help: <mailto:linux-sparse+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sparse+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sparse+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sparse+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 00/12] misc fixes/improvements
To: Oleg Nesterov <oleg@redhat.com>
Cc: Alexey Gladkov <legion@kernel.org>, linux-sparse@vger.kernel.org
References: <azkAzG97N9x6JEue@redhat.com>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <azkAzG97N9x6JEue@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On Sat, Jan 02, 2027 at 02:51:08PM +0100, Oleg Nesterov wrote:
 > Now that sparse is maintained again, I have gathered and rebased them
 > on top of 28d5bf99a88e ("ci: Cross-check C23 validation tests against 
CC").
 >
 > Please consider them for inclusion. I alos plan to rebase and send more
 > changes next week.

Hi Oleg,

Thanks for reviving and rebasing these patches. Please take a look at
the feedback below, which has been generated by an LLM.

All 12 patches apply cleanly on top of 7af59c4d93bf. Building with
"make" (including semind and test-dissect) and "make selfcheck" succeeds
with zero warnings, and "make check" passes (2441 tests: 2380 passed,
61 known failures, 2 disabled).

Patches 01/12, 02/12, and 07/12 look good to me (with minor notes
below), and 03/12 only has a small ISO C nit. Patches 04/12, 05/12,
08/12, 09/12, 10/12, 11/12, and 12/12 have bugs or regressions that
should be addressed before merging.

Here are the per-patch comments, starting with the main issues:

Patch 04/12 (don't miss inline functions when !dissect_show_all_symbols):
   Calling do_symbol(node) directly inside case SYM_FN of
   examine_sym_node() (dissect.c) runs reporter->r_symdef(node) and
   walks the function body before examine_sym_node() finishes walking the
   return type (and while typeof_resolving is set and
   dissect_resolving >= 1). For example:

     int g_var;
     static inline typeof(&g_var) ret_typeof(void) { return &g_var; }
     static inline typeof(&g_var) *ret_typeof2(void) { return 0; }
     static inline struct S_ret2 { typeof(g_var) y; } *ret_struct2(void)
     {
         return 0;
     }
     void caller(void) { ret_typeof(); ret_typeof2(); ret_struct2(); }

   - ret_typeof is printed as "def   f ret_typeof ... unknown type 10
     ( ... )" (unresolved SYM_TYPEOF) instead of "int *( ... )", and
     "return &g_var;" is reported as "r--" instead of "m--" because
     STMT_RETURN calls u_lval() on the unresolved SYM_TYPEOF return type
     (a non-inline equivalent prints "int *( ... )" and "m--").
   - ret_typeof2 and ret_struct2 silently drop their "--- v g_var"
     references (both reported on 7af59c4d93bf), because r_symdef() ->
     show_typename() examines those pointer-target SYM_TYPEOF nodes in
     place before examine_sym_node() visits them.
   - Bodyless inline prototypes (e.g. "inline int f(void);" at block
     scope) are also reported as "def" even though they have no
     inline_stmt.

   Could you record the inline symbol (when its definition actually has a
   body) and call do_symbol() only after the loop completes and
   typeof_resolving and dissect_resolving have been cleared/decremented?

Patch 09/12 (change do_symbol(sym) to use sym->definition):
   - Context-dependent block-scope extern declarations are added to
     stmt->declaration in parse.c and reach do_symbol() via
     do_sym_list(), bypassing examine_sym_node(). On valid GNU C
     (accepted by "gcc -std=gnu11 -fsyntax-only" and clean on
     7af59c4d93bf):

       static inline int si_caller(void)
       {
           int n = 1;
           extern typeof(n) target(void);
           return 0;
       }
       int top(void) { return si_caller(); }
       int target(void) { return 42; }

     test-dissect (both default and --param=dissect-show-all-symbols)
     emits target's "def" with context si_caller and reports
     "error: dissect_ctx change si_caller -> target". The same happens
     when target is a static inline defined above si_caller, or in a
     non-inline caller with "extern int target(typeof(missing) x);".
     Clearing dissect_ctx (and local dctx) when switching to a
     toplevel(sym->scope) definition should happen inside do_symbol(),
     not only in examine_sym_node().
   - In the example above, switching immediately to
     sym = __sym->definition also drops the "--- . v n" reference inside
     "extern typeof(n) target(void);" (reported on 7af59c4d93bf under
     --param=dissect-show-all-symbols).
   - examine_sym_node() still checks "node->ctype.modifiers & MOD_INLINE"
     instead of "(node->definition ?: node)->ctype.modifiers &
     MOD_INLINE". C99 inline functions redeclared without "inline" --
     such as "inline int f(void) { ... } extern int f(void);" (or
     "int f(void);"), as well as BLOCK_DECL.c with
     "extern int func(void);" on line 5 and
     "inline int func(void) { return var; }" -- are still missed when
     !dissect_show_all_symbols.

Patches 05/12 and 10/12 (examine SYM_ENUM / semind r_member()):
   - Patch 05/12 sets base->kind = 'E' for SYM_ENUM and mem->kind = 'e'
     for enumerators. semind stores sym->kind verbatim ('E' = 69,
     'e' = 101) and compares "semind.kind == %d", but
     parse_cmdline_search() in semind.c lowercases the argument with
     "semind_search_kind = tolower(optarg[0]);". As a result,
     "semind search -k E '*'" returns 'e' enumerators instead of enum
     tags, leaving no way to filter for enum tags via -k.
   - Minor in 05/12: examine_su_members() still initializes
     mem->kind = 'm' for all members and relies on report_memdef() to
     overwrite it to 'e'; setting "base->type == SYM_ENUM ? 'e' : 'm'"
     directly avoids a transient wrong kind.
   - In 10/12, redirecting mem->kind == 'e' to r_symbol(mode, pos, mem)
     in r_member() changes the locality check from sym_is_local(sym)
     (enum tag) to sym_is_local(mem) (enumerator). For
     "void pf(enum { PA } x) { int y = PA; }",
     struct_union_enum_specifier() calls set_current_scope(sym)
     (pre-existing, leaving the anonymous enum in file_scope) while
     parse_enum_declaration() binds PA in prototype_scope. semind then
     indexes the bogus global ":x" ('E') while skipping PA, whereas
     test-dissect prints both ":x" and ":x.PA" as non-local.
   - Nit in 10/12: "return r_symbol(mode, pos, mem);" in a void function
     uses a GCC extension rather than ISO C.

Patch 08/12 (sanitize the de-anonymization of SYM_ENUMs):
   - For "struct S { enum { X2 }; };", the unnamed member node has
     node->enum_member == 0, so examine_sym_node() still calls
     deanon(base, NULL, S), setting base->ident = S->ident and returning
     false. When struct S is visited before X2 (e.g. under
     --param=dissect-show-all-symbols or with "struct S s;"), X2 is
     reported as "e S.X2 unsigned int enum S" even though X2 lives in the
     enclosing scope (and S is a struct). When X2 is visited first
     ("struct S { enum { X2 }; }; int z = X2;"), it is reported as
     "e X2 unsigned int enum <noident>". For SYM_ENUM, deanon() should
     not be called when name == NULL.
   - For "enum { C, D } x;", C is bound to file_scope before x, so under
     --param=dissect-show-all-symbols do_scope_symbol() inspects C first
     with node->enum_member == 1, skips deanon(), and prints "def e C",
     "def e D", and "def v x" ("unsigned int enum <noident>", no ":x"),
     whereas default test-dissect prints "def E :x", "def e :x.C", and
     "def e :x.D".

Patch 11/12 (don't update next->pos in collect_arg()):
   - Guarding the next->pos.{stream,line,pos} overwrite in collect_arg()
     with "if (preprocess_only)" causes "sparse -E" and "sparse" to
     diverge on __LINE__ (and __FILE__ when #line appears inside a macro
     argument list), as well as diagnostic column numbers, because
     expand_line() and expand_file() read token->pos. For example:

       #define ID(x) x
       int a = ID(
           __LINE__
       );

     "sparse -E" outputs "int a = 2;", while "sparse" evaluates it as 3
     (matching GCC).
   - Removing those three lines unconditionally only causes leading-tab
     diffs in six -E tests (c23-va-opt.c, directive-within-macro.c,
     preprocessor3.c, preprocessor12.c, preprocessor13.c, stringify.c),
     because expand() copies token->pos.newline and token->pos.whitespace
     onto (*list) without updating pos.pos, and sparse_tokenstream() in
     lib.c turns next->pos.pos into tab indentation on newline tokens.
     Removing the overwrite in collect_arg() unconditionally and copying
     pos.pos in expand() only under
     "if (preprocess_only && token->pos.newline)" keeps stream and line
     identical between -E and normal mode and fixes all six tab diffs,
     leaving only the three expected diagnostic column updates
     (c23-embed-taint.c, preprocessor13.c, preprocessor23.c).
   - In validation/bitwise-array-size-macro.c, the header comment states
     that the test checks distinct same-position array bounds inside a
     macro expansion (finish_sizeof_vla_bitwise()). With this patch,
     every diagnostic pair in M, M2, M_COMMA, and M_TERN gets distinct
     columns (17:18 vs 17:16, 17:26 vs 17:30, 18:24 vs 18:28, 18:54 vs
     18:57, 19:23 vs 19:27, 19:52 vs 19:55), so either a macro-body-only
     case should be added to keep exercising same-position deduplication
     or the comment should be updated.

Patch 12/12 (fix parsing of array designated initializers):
   Unwrapping EXPR_INDEX only inside the
   "while (m_expr->type == EXPR_IDENTIFIER)" loop leaves SYM_ARRAY
   initializers peeling a single EXPR_INDEX and recursing into
   do_initializer(), which has no case EXPR_IDENTIFIER. All of these
   still emit "warning: bad expr->type: 25" and drop the I.mem write:

     struct I { int mem; };
     struct I a1[1] = { [0].mem = 0 };
     struct O { struct I ary[1]; } v1 = { .ary = { [0].mem = 0 } };
     struct I a2[1][1] = { [0][0].mem = 0 };

   Handling EXPR_IDENTIFIER in do_initializer() (or unifying the
   EXPR_INDEX / EXPR_IDENTIFIER unwrapping loop across both branches)
   covers all of them.

Minor notes on the remaining patches:

Patch 01/12 (add m_pos into struct expression{EXPR_DEREF}):
   Looks good. sizeof(struct expression) remains 64 bytes (struct
   position is 8 bytes, fitting within the existing 32-byte union),
   postfix_expression() in expression.c is the sole EXPR_DEREF
   constructor, and inline.c preserves m_pos via dup_expression().

Patch 02/12 (update decl->pos when direct_declarator() sees TOKEN_IDENT):
   Looks good, and the spot-checked validation column updates match the
   identifiers. parameter_declaration() in parse.c is the only remaining
   declarator() caller that sets ctx.ident (so "void f(int * p)" still
   reports column 8 instead of 14; fine as a follow-up). Minor typo in
   the commit message: "users of users of declarator()".

Patch 03/12 (change do_file() to use __sparse()):
   Looks safe: __sparse() calls clear_token_alloc() right after
   sparse_keep_tokens() (matching sparse()), and dissect does not touch
   NS_MACRO token pointers (expansion/arglist). Nit:
   "return do_sym_list(res);" returns a void expression from a void
   function (a GCC extension not used elsewhere in dissect.c);
   "do_sym_list(res); return;" is cleaner. Also, the subject line and
   body split a single sentence.

Patch 06/12 (report the usage of enumerators):
   Depends on 05/12; looks good otherwise. Worth noting in the commit
   message (or addressing) that enumerator-to-enumerator references such
   as "enum E { A = 1, B = A };" are not reported because
   examine_su_members() does not visit mem->initializer (and compound
   initializers like "B = A + 1" are already folded by enum_expr_value()
   during parsing).

Patch 07/12 (shift symscope() callsites into print_usage()):
   Looks good; moving symscope() before printf() also avoids emitting
   "no context" mid-line.

Cover letter typos: "alos" -> "also", "the the" -> "the".

Thanks,

Bart.
