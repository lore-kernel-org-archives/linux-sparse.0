Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798919633;
	b=PS8F/Ac3eyh0rvEvYdvntDgJzJmtNe5iiDF4lhBT9DMmk3+ShblDNkE9K6Ml9y0hfhcd
	 fisgLh7cY79VByZMYiyymt1WHhdU1yKfByn77/0N8Q36bA9WIztbjEpYB7A/GEUkPUNCl
	 w2t7Fjh7rrJzybTNqlVUy4ji6nWIaI81xw4oWFWJjo/Wy0i2E6+AuT2M0anX8oc0xKx4J
	 kgcViypxS9017a1sLtJLsteQfWx1oJydDBnoqxjTwKrRvNg7Cm1YcKOilPQfkt24RQMgy
	 JmfEIW+ihnkeGrRya5mW8fQFH4EkiJpXTTpI9yvGlrkk+QAZtH+eE98hhSAcM5O15FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798919633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=7FQjOUJCLrHTkpJrfbDM1jrA4iFrN0MR3ie4hsA8Rd4=;
	b=xu3q+C5K16kvhT4ZFe2d5xVMjKJ+ylldN4w5wN7Q9vD1QrjHgdr9mXSoAYnZOC/j71JV
	 Ew+L9GRt6rBsVeit3nGk4/2H9VFkgQWOWXCElMcbxsnRfdNxHPr9KIy7nj7b21MvnhAKC
	 phUCpupm/0aMPmLviOrht5UlS5zndxDVsHYbHTFKVniujUQrRU2vF1mHGWGCpYoOB/EL+
	 544ic5hSeH6y66KJwIOcxhtCSydqn6NRgQldBRp8MwpXdLknWeL/XI7BjNbWzisDBXnid
	 3av5DT0+WIfd/6F0hWES+JFajl0NDGsAobqQFAMupPExp5bOZGhYqnFtgVQ2aDz9UIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=WdB4TS2w;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F048606BB95
	for <linux-sparse@vger.kernel.org>; Sat,  2 Jan 2027 19:53:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F048606BB95
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=WdB4TS2w
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4k1rwC29zXz1XLyhh;
	Sat,  2 Jan 2027 19:53:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1798919623; x=1801511624; bh=7FQjOUJCLrHTkpJrfbDM1jrA
	4iFrN0MR3ie4hsA8Rd4=; b=WdB4TS2w8q+05GCOYZQ4QHOlvyTJd0sBMiZr4sVy
	sxSip6p0U/rmUPzlo6W/UDH4pJujUESaIIauOoIdDUPEXH/BDW9H8oz2fmbfLfPJ
	IjnT1xIN8lJcE5nCX1B0CzAqanzEAUm9w8cdCHk2ZgI2VSvYMw9KUvL7cnWcGvj0
	WFCBzo3b4WIyyDiDufDHCExUKhWEjQ/ZQiby0e4wxRHZdVD4fV/MJIlWtalLF+5a
	xmwO/8cHyYtxTiFbaG3SSYf4KiWbKmIyzDNTdsaiiwPso77xD/6rt+rSJaMHaQxq
	Pz/vaCKINgpZbW8AUwQB6myRpmI+hGblUap4mVCNN9OdRA==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id dH1-I1sQDlAJ; Sat,  2 Jan 2027 19:53:43 +0000 (UTC)
Received: from [192.168.51.14] (c-24-6-239-25.hsd1.ca.comcast.net [24.6.239.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4k1rw71bMjz1XM30n;
	Sat,  2 Jan 2027 19:53:43 +0000 (UTC)
Message-ID: <59610fd4-61df-45c0-af2d-f8e143c73d75@acm.org>
Date: Sat, 2 Jan 2027 11:53:42 -0800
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
Subject: Re: [PATCH 0/5] sparse/dissect: support unnamed struct/union members
 of named types
To: Oleg Nesterov <oleg@redhat.com>
Cc: Alexey Gladkov <legion@kernel.org>, linux-sparse@vger.kernel.org
References: <azlPmZYXEPqhDmBp@redhat.com>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <azlPmZYXEPqhDmBp@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On Sat, Jan 02, 2027 at 08:27:21PM +0100, Oleg Nesterov wrote:
 > On top of
 >
 > 	[PATCH 00/12] misc fixes/improvements
 > 	https://lore.kernel.org/all/azkAzG97N9x6JEue@redhat.com/
 >
 > Again, the patches are old, just rebased. Claude helped to rebase
 > 1/5 and 5/5, so I added the Co-Authored-By tag.

Hi Oleg,

Thanks for sending this series as well. Please take a look at the
feedback below, which has been generated by an LLM.

All 5 patches apply cleanly on top of the 00/12 series rebased onto
37b345d5346a. Each individual patch builds cleanly (test-dissect,
semind, and dissect.sc) with zero warnings, full "make" and "make
selfcheck" succeed with zero warnings, and "make check" passes (check-cc
and 2441 validation tests: 2380 passed, 61 known failures, 2 disabled).

Patches 2/5, 3/5, and 4/5 look good to me (with one minor note on 4/5
below). Patches 1/5 and 5/5 have a few issues that should be addressed
before merging.

Patch 1/5 (fix missing definitions for unnamed members of named types):

   - Missing SYM_STRUCT/SYM_UNION check on base (enum kind corruption):
     report_memdef() only checks "!sym" and "mem->ident", then
     immediately checks base->ident and iterates base->symbol_list. For a
     named (or typedef'd) enum declared inside a struct or union without
     a declarator:

       struct S {
           enum E { A, B };
           int x;
       };
       struct S s;
       int y = A;

     base is "enum E" with base->ident != sym->ident, so report_memdef()
     walks E->symbol_list, emits bogus "def m S.A" and "def m S.B"
     entries at the semicolon (2:20), and overwrites A->kind and B->kind
     from 'e' to 'm'. Subsequent uses of A (such as "int y = A;") change
     from "-r- e E.A" to "-r- m E.A" in test-dissect. In semind, because
     patch 10/12 only redirects mem->kind == 'e' to r_symbol(), "int y =
     A;" is then indexed as "E.A" (kind 'm') instead of "A" (kind 'e'),
     so "semind search -m r A" returns nothing while "semind search -m r
     E.A" and "semind search -m def S.A" match.

     The same happens for "typedef enum { A, B } E_t; struct S { E_t;
     int x; };", and will also affect anonymous "struct S { enum { A, B
     }; };" once patch 08/12 stops calling deanon() on unnamed SYM_ENUMs
     (leaving base->ident == NULL != S->ident).

     Guarding with (matching report_implicit_rec() and
     evaluate.c:find_identifier_rec(), with the defensive "!base" check):

       if (!base || (base->type != SYM_STRUCT && base->type != SYM_UNION))
           return;

     fixes this. (As a related pre-existing point, lookup_member() also
     omits this check when recursing on node->ident == NULL, so invalid
     "p->A" on the struct above resolves A and with 5/5 emits both E.A
     and S.A.)

   - Missing flush_pending_su(base) for deferred inner structs/unions:
     When an outer struct is flushed while dissect_resolving != 0 (for
     example from typeof() or an array dimension), examine_su_members()
     marks an unnamed inner struct inspected and defers it onto
     dissect_pending. report_memdef() then walks base->symbol_list before
     the inner struct's members have been examined (unlike
     report_implicit_rec() and lookup_member(), which both call
     flush_pending_su()). On valid GNU C with -fms-extensions (accepted
     cleanly by both "gcc -std=gnu11 -fms-extensions -fsyntax-only" and
     "sparse -Wno-decl"):

       int g;
       struct Deep { int d; };
       struct Deep deep;
       struct Inner {
           typeof(g) x;
           typeof(&g) *p;
           struct { int k; } sub;
           typeof(deep);
       };
       struct Outer {
           struct Inner;
           int y;
       };
       typeof(((struct Outer *)0)->y) z;

     test-dissect:
     - prints "def m Outer.x" as "unknown type 10" instead of "int";
     - silently drops the "6:13 --- v g" reference for "typeof(&g) *p"
       (reported before this series), because show_typename() resolves
       the pointer target via examine_pointer_target() before dissect
       visits Inner;
     - prints "def m Outer.sub" as "struct <noident>" instead of
       "struct Inner:sub", since sub has not been deanon()'d yet;
     - omits "def m Outer.d" completely (even though "def m Inner.d" is
       emitted once Inner is drained), because "typeof(deep)" is still
       unresolved.

     Calling flush_pending_su(base) in report_memdef() before iterating
     base->symbol_list fixes all four cases (including nested anonymous
     structs such as "struct Inner { struct { typeof(g) x; }; };").

     Note: for invalid mutually recursive containment ("struct A {
     struct B; typeof(g) t; typeof(&g) *p; struct { int k; } sub; };
     struct B { struct A; int b; };"), A is still mid-way through
     examine_su_members() rather than in dissect_pending, so B's
     report_memdef() still sees A's unvisited trailing members (the same
     "unknown type 10", "<noident>", and dropped "--- v g" symptoms)
     even with flush_pending_su(base).

   - Minor style note: the new "struct sym_visit_frame frame = ..." and
     "struct position __pos = __mem->pos" inside DO_LIST() are the only
     mixed declarations and code in dissect.c (flagged by
     -Wdeclaration-after-statement, though the default Makefile flags do
     not enable it).

Patch 5/5 (fix missing usage reports for unnamed members of named
types):

   - Stale "base" cached before examine_sym_node():
     In lookup_member():

       struct symbol *base = node->ctype.base_type;

       if (!node->visited) {
           node->kind = 'm';
           examine_sym_node(node, type->ident ? type : NULL);
       }
       node = lookup_member(base, la, &frame);

     examine_sym_node() updates node->ctype.base_type in place when
     resolving SYM_TYPEOF/SYM_TYPEOF_UNQUAL/SYM_NODE. Caching base before
     that call passes the stale unresolved node into lookup_member()
     (whose symbol_list is NULL), so the lookup fails. For example,
     mirroring the reverse-order typeof case in
     validation/dissect-typeof-member-and-mutual.c (accepted without
     diagnostics by test-dissect since it skips evaluation, though
     rejected by gcc and sparse because struct Rev is still incomplete):

       struct U { int i; };
       struct U u;
       struct Rev {
           typeof(((struct Rev *)0)->i) j;
           typeof(u);
       };
       struct Rev rev;

     Before 5/5, Rev.i and Rev.j are both reported as "int"; after 5/5,
     both turn into "bad type" and U.i is not reported. Moving
     "base = node->ctype.base_type;" after the "if (!node->visited)"
     block fixes it.

   - Spurious "?.<member>" usage when base->ident is NULL:
     On valid GNU C with -fms-extensions (clean under both gcc and
     sparse):

       typedef struct { int i; } *Up;
       struct S { typeof(*(Up)0); } s;
       int f(void) { return s.i; }
       struct S2 { typeof((struct { int j; }){0}); } s2;
       int f2(void) { return s2.j; }

     Because the anonymous structs are already inspected while evaluating
     typeof(), base->ident remains NULL (for S2 even with
     --param=dissect-show-all-symbols, and for S without it). The check
     "type->ident != base->ident" then appends base to la->path and emits
     an extra "-r- m ?.i" / "-r- m ?.j" with no matching "def" (and
     indexes "?.j" at line 5:26 in semind). Checking
     "if (base->ident && type->ident != base->ident)" avoids the spurious
     "?." entries while still reporting U.i when a named struct U is
     embedded inside an unnamed aggregate.

Patches 1/5 and 5/5 (minor: shadowed struct/union tags):

   - Both patches compare ident pointers (base->ident == sym->ident in
     1/5, type->ident != base->ident in 5/5) to tell a deanon()'d
     anonymous member apart from an embedded named type. Because
     identifiers are interned, a block-scope struct embedding a
     same-named outer struct via typedef is treated as deanon()'d:

       struct S { int x; };
       typedef struct S outer_S;
       void f(void) {
           struct S {
               outer_S;
               int y;
           } v = { .x = 1, .y = 2 };
           int k = v.x;
           (void)k;
       }

     Here 1/5 omits "def . m S.x" for the local struct S and 5/5 omits
     the file-scope "-w- m S.x" / "-r- m S.x" usages for the outer
     struct S. Checking "base == sym" for direct cycles and recording a
     1-bit flag in the existing visited/inspected/reported bitfield group
     in struct symbol (set in deanon() when "!node && parent", skipped
     in report_memdef() only when "!active" so anonymous sub-structs of
     the shadowed outer struct are still walked) would handle this
     cleanly.

Patches 2/5, 3/5, and 4/5:

   - 2/5 and 3/5 are clean mechanical refactors with no functional
     changes.
   - 4/5 looks good; the recursive lookup_member() call now passes la
     instead of NULL for p_addr, so an inner hit temporarily writes the
     inner index into *la->p_addr before the outermost matching frame
     overwrites it with the outer index on unwind, leaving the final
     result unchanged (and untouched on a miss).

General:

   - Could you also add a validation test (e.g. under validation/)
     covering promoted member definitions and usages (including nested
     named/anonymous aggregates, offsetof, and designated initializers)?

Thanks,

Bart.
