Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798586101;
	b=QENZIp+Y9eQwcbOM9n0shjFvU87vLHJw1Gh8dq3wlKjwW2CQeQ8zuaOmrmIBLOA/lBsA
	 xNcxvVYe32EZOsVMLpyQUuti/J7Djsv2IpCI8nQeAK9j0QXkIbu1OkKFLM5WPRpoV6oUx
	 z2wdg7pL4wiMPZaivzRlQYibRWZCxvuYmhZDA2LQWpaKYSkzsMxrgjhcAop+7RJZu2nTw
	 xPF2IQ5srpjX7J8AYwYNOE0ligGnuV8jkqRXUMok9EdZBJ70SuIYKIJUt3nfKIQPpGE/7
	 H1iWOKhfBLnMM3sNlYCoFLO9yiXCB7T7DiQFKYbalVS3Cm4sIF1TgMnrWYqh0+hnxQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798586101;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:
	 Content-Language:Content-Type:Content-Transfer-Encoding;
	bh=GBAAKJPtWsBhvxkZRILN7X8pZFNY9gPWx/40Xa/n9vM=;
	b=wIlJZEkb830LEtG2Wrg2T/xFdKkp5iPu+JNQ5A10RUd6L+hzC0ufeDu6YjoB3LPK3e4E
	 EUtmKsswk7IN8UAotWRsm1SwkUkgxERevaj3xu+D+X2kQQB3DZEn48xacEuzMiVXHF7UP
	 kItFlhSrvT1SEtcLF+AGbrX0t5/o/aCg0c+H7tUJsLmWbFwUwMZRVT8RoF4dvNlyx8WnU
	 43dPkLjF6T6GDosKepjIcCKAycNblh5WkF6a0HNhFtAbSNdI8PGj+YsewgFJ62FfbQFlQ
	 ehh2P5ldiKr90Qfrx58vTYvhtxYX/kxtekH70/gDOdbMfr1Ehwg0HTKCbfJ9gjOO9rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=cypJw6cd;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ED29606A31F
	for <linux-sparse@vger.kernel.org>; Tue, 29 Dec 2026 23:15:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ED29606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=cypJw6cd
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jzTZ62PKCz1XM30w;
	Tue, 29 Dec 2026 23:14:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type
	:content-language:subject:subject:from:from:user-agent
	:mime-version:date:date:message-id:received:received; s=mr01; t=
	1798586085; x=1801178086; bh=GBAAKJPtWsBhvxkZRILN7X8pZFNY9gPWx/4
	0Xa/n9vM=; b=cypJw6cdK0wkPIRuFU6zLYI4ENBKVWTw+IfdtAMNr6zAf/5x1K3
	P5RF9nXtvYg+8D4IBn+LIIwRH+UIDCIrSU/832eyO+wud4EdtfQWmKQ5gM4srN/W
	tmHG5M3bxK+aKpeHZ0nvwQ/8CgxXDMgUgIs58peHgKlnQiDbKwenaLusgNYy0vZU
	9CV/dWy/Or5h4Z8KHP+iUgj55WmI6NiNOb/uA2XtbQeW8t0uWLbGgle98MW9DRjk
	wGOb+wa76vwLy9k/lhN1sT73MvU09cC7Y67aYSWagtBtStV8c/m1web0gT/PT6xu
	f4nRwEwZUwQ+O1PzPGUsUZwospXEAR425zQ==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id is_qGi5x-t2S; Tue, 29 Dec 2026 23:14:45 +0000 (UTC)
Received: from [192.168.51.14] (c-24-6-239-25.hsd1.ca.comcast.net [24.6.239.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jzTYx3x3Qz1XM30r;
	Tue, 29 Dec 2026 23:14:45 +0000 (UTC)
Message-ID: <aaac0e1f-8f1a-4df3-81c3-be01a399e732@acm.org>
Date: Tue, 29 Dec 2026 15:14:44 -0800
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
From: Bart Van Assche <bvanassche@acm.org>
Subject: Sparse master branch updates (56b9aef7e926..28d5bf99a88e)
To: Linus Torvalds <torvalds@linux-foundation.org>,
 Christoph Hellwig <hch@lst.de>, Geert Uytterhoeven <geert@linux-m68k.org>,
 Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
Cc: Sparse Mailing-list <linux-sparse@vger.kernel.org>
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi everyone,

The sparse master branch has been updated. Compared to the previous
update, accuracy for kernel code has been improved. A number of false
positives and false negatives (missing diagnostics) have been fixed.
The new -Wbitwise-variadic command-line option is disabled by default
because it causes warnings to be reported for code that I consider as
valid (passing blk_status_t values as printk() arguments).

An LLM-generated summary follows below.

This series contains 148 commits on top of 56b9aef7e926 (1,081 files
changed, +58,957/-2,905; 47 non-validation files changed, +21,283/-2,782;
1,007 new files under validation/, including 745 new .c tests).

Linux Kernel Impact
-------------------
Tested with ci/build-linux-kernel-with-sparse.sh (ASan + UBSan, x86_64
defconfig, kernel ec4bfec84a86):

- Base (56b9aef7e926): exit 0, 0 sanitizer/internal errors,
   1,300 warning/error lines (1,132 unique).
- Updated master (28d5bf99a88e; non-validation code identical to
   caf676117fe8 where this run was executed): exit 0,
   0 sanitizer/internal errors, 1,225 warning/error lines (1,071 unique).
- Net diff: +2 new real warnings and -77 removed false positives or
   dead-branch duplicates (0 sparse regressions found).

Added diagnostics (+2):
- kernel/power/suspend.c:42,48: restricted suspend_state_t degrades to
   integer (PM_SUSPEND_MAX used directly as an array bound).

Removed diagnostics (-77):
- arch/x86/lib/insn.c (-53): spurious casts to restricted __le16/__le32
   from unreachable constant switch arms in leXX_to_cpu().
- drivers/iommu/generic_pt/fmt/amdv1.h:220 (-11): unreachable shift
   too big (4294967295) warnings in dead else branch.
- arch/x86/include/asm/msr.h:83 (-3): -Wcast-truncate on explicit
   (u32)val and (u32)(val >> 32) splits in __wrmsrq().
- include/uapi/asm-generic/signal-defs.h:83 (-2): spurious "multiple
   address spaces given" errors merging __rcu and __user.
- drivers/iommu/amd/iommu.c:1059 and
   net/netfilter/nf_conntrack_proto.c:187 (-2): spurious [noderef] leak
   onto function pointer types across rcu_dereference().
- net/ipv4/tcp_minisocks.c:459 and net/ipv4/tcp_output.c:4240 (-2):
   "unsigned value that used to be signed checked against zero?" in dead
   branches when !CONFIG_CGROUP_BPF.
- kernel/power/suspend.c:611,621 (-2): duplicate suspend_state_t
   degradation warnings from dead pm_dyn_debug_messages_on() branch.
- kernel/signal.c:2423,2425 (-2): address-space warnings inside dead
   if (arch_ptrace_stop_needed()) (constant 0 on x86_64).

Note: narrow (sub-int) __bitwise variadic default-argument promotion
warnings are now gated behind a new default-off -Wbitwise-variadic
flag so existing kernel printf-style call sites (e.g., __le16, __be16,
__virtio16, blk_status_t) do not trigger warnings unless opted in.

Known caveat: full ASan + UBSan kernel build wall time increased from
2m37s on 56b9aef7e926 to ~9-12m on this series (earlier C=2 spot
checks showed ~2x overhead on large TUs such as net/core/skbuff.c).

Highlights
----------
- Add a dominator-scoped value-range propagation pass (vrp.c / vrp.h)
   wired into optimize.c and simplify.c.
- Suppress diagnostics emitted in dead constant if branches and dead
   constant switch arms, and defer "unsigned value that used to be
   signed checked against zero?" warnings until after DCE.
- Replay suppressed diagnostics cleanly after speculative/error paths
   and add conservative constant-expression probes (including mode-2
   inline probes) without mutating shared tag symbols.
- Add a default-off -Wbitwise-variadic option for narrow (sub-int)
   __bitwise values degraded by variadic default argument promotions;
   fouled bitwise variadic arguments continue to warn under -Wbitwise.
- Set target triple and data layout in sparse-llvm (with target hooks
   including s390), and cross-check C23 validation tests against CC in
   CI.

__bitwise / Restricted-Type Fixes
---------------------------------
- Warn on fouled and opt-in narrow bitwise variadic arguments
   (-Wbitwise-variadic), arithmetic add/sub atomic/sync builtins with
   bitwise types, bitwise array bounds, string literal initializers for
   bitwise char arrays, unary '+' on restricted types, fouled bitwise
   expressions in conditionals, single-sided SYM_FOULED comparisons, and
   switch range bounds checked against ordered bitwise rules.
- Extend -Wbitwise-pointer to deep, array, and function pointers.
- Reject non-integer, boolean, and enum zero values in
   restricted_value(), stop treating restricted zero as a null pointer
   constant, avoid unfouling SYM_FOULED on masked all-ones constants,
   handle SYM_FOULED in type_difference(), foul narrow bitwise ops with
   wider all-ones constants, and unrestrict fouled switch selectors
   without case labels.
- Lower MOD_BITWISE in declarator, C23, and bitfield positions;
   propagate or reject MOD_BITWISE on tag types; validate bitwise
   enumerators in C23 and enums; guard invalid SYM_RESTRICT base types
   in classify_type(); handle restricted types in C23 constexpr objects
   and restricted bools via is_bool_underlying_type(); unwrap
   SYM_RESTRICT in promote_kr_arg().

Preamble, Multi-TU, typeof(), and Inline Isolation
--------------------------------------------------
- Clone TU-dependent types, deferred typeof() nodes, and preamble enum
   state so TU0 checks do not freeze or mutate shared preamble types,
   tags, typedefs, or unreplaced static locals.
- Refresh preamble declarations across TUs, isolate deferred preamble
   typedef duplicate checks (cloning chains with remapped visible_same
   pointers), defer typeof() over undefined fixed-type enums, and examine
   SYM_RESTRICT deferred typeof() parameters.
- Isolate TU0 and reuse per-TU preamble static compound literals (while
   preserving local tags), promote extern inline definitions resolved via
   deferred typeof(), and emit preamble extern inline definitions only
   once via sym->preamble_extern_emitted.
- Re-evaluate cloned nested unevaluated builtin calls, retain raw
   compound-literal initializers when inlined, factor readonly probe
   state helpers, and isolate ERROR_CURR_PHASE / show_info across replay
   passes (and reset show_info whenever ERROR_CURR_PHASE is cleared).

Declarations, Alignment, Prototypes, and K&R
--------------------------------------------
- Propagate typedef alignment, explicit and zero-width bitfield
   alignment, memop/expression alignments, reduced alignment on
   address-of pointers, and alignment on cloned array typedefs; honor
   C23 [[]] aligned attributes on arrays and clear transient typedef
   alignment on nested arrays.
- Preserve typedef prototypes and composite function prototypes in
   conditionals, merge K&R definition parameter prototypes into kr_proto,
   and inherit K&R parameter types into later unprototyped declarations.
- Check all later block-externs in order, track eval_dup_checked
   separately, keep outer pointer attributes off returned function and
   array types, avoid copying declaration attributes on non-typeof base
   nodes, skip pointer address space in base_type(), and guard array
   initializer designator bounds and 32-bit bit_size overflow in
   implicit_array_size().

Preprocessor, Tokenizer, and Parsing
------------------------------------
- Share, expand, validate, and untaint #embed parameters; skip
   directories in #embed search paths; bound outside __has_include scans
   at directives; preserve whitespace when empty __VA_OPT__ precedes ##.
- Fix bare CR / backslash-CR at EOF and pre-C23 single-quote lookahead
   across buffer refill and EOF.
- Reject derived auto in type names and compound literals, inline
   specifiers in compound literals, empty 0b/0B prefixes, missing
   controlling expressions in _Generic, hex floats without binary
   exponents, and floating-point RHS in integer-only compound
   assignments; diagnose switch jumps into statement expressions.
- Saturate 64-bit unsigned ICEs in width and alignment checks; mark
   infer_alloc_token_op as unevaluated.

Integer Widths, _BitInt, _Bool, Enums, Shifts, and FP
-----------------------------------------------------
- Fix _Bool width/ABI across symbol, inline, linearize, simplify, VRP,
   and backends; extend bool-underlying casts and compares; preserve
   sub-container _BitInt compare signedness and handle sub-container
   _BitInt in OP_UTPTR/OP_PTRTU.
- Track 128-bit range and effective width in enums, share 128-bit case
   comparison helpers, saturate >64-bit constants in
   __get_expression_value(), construct >64-bit bitfield keep masks
   without overflow, bound bitmasks, guard integer width bounds, and use
   is_signed_type() for remaining MOD_UNSIGNED checks and 128-bit
   helpers/float casts.
- Preserve compound shift types and shift-count metadata across swaps
   and CSE; fix raw and wide shift-count checking.
- Match floating-point formats on union constant folds, preserve 128-bit
   FP format casts, distinguish FP formats in CSE, convert FP conditions
   to bool in context calls / OP_SEL / short ?:, fold >64-bit
   float-to-int casts cleanly, and support exact 2^128 magnitude in
   ibm_dd_to_int128().

IR, memops, CFG, and Backends
-----------------------------
- memops: forward scalar sub-loads through aggregate and zero stores,
   place OP_PHISOURCE in immediate predecessors, hoist created OP_PHI
   nodes, guard non-dominating and loop-varying values on partial entry
   paths, and avoid folding uninitialized float loads to integer zero.
- ssa/memops/simplify: guard _Bool, FP format, and _BitInt type punning;
   unwrap bitfield bases and zero-extend OP_ZEXT; use effective width for
   OP_TRUNC in simplify_cast(); fix missing break after OP_SEL in
   simplify_select().
- sparse: track active CFG path across return-cleanup tails; defer
   null-pointer comparison folding out of evaluate_compare(); check
   target type attributes after pointer dereference and mask/validate
   constant dereference values; suppress -Wcast-truncate on explicit
   inline argument casts.
- sparse-llvm: lift 128-bit cap on byte-multiple integers, sign-extend
   >64-bit constants in aggregates/compares, fold >64-bit/pointer casts
   and symbol offsets in global initializers, use opaque byte-array
   bodies on struct layout mismatch, emit zeroinitializer fallbacks for
   failed/tentative globals, intern unnamed string literal globals across
   TUs, validate preamble static compound-literal globals, avoid caching
   incomplete-enum types, clear stale aux caches, normalize FP/agg
   operands in compares/branches, and fix agg_node_reset() /
   agg_ensure_index() overflow.
- compile-i386: normalize sub-container _BitInt widening/compound ops,
   pointer casts, and forced _Bool casts from <8-bit bitfields; factor
   static initializer decoding helpers; validate preamble static
   compound-literal partner labels.
- Other: resolve CLI -D/-U and -m32/-m64 macros after target selection;
   preserve quoted args, exit status, and cleanup in sparsec/ci; mark
   inspected structs with kind 's' in dissect before empty early-outs.

Test Suite
----------
- Prior full test suite run (on caf676117fe8, same non-validation code):
   2,380 passed, 61 known XFAIL, 2 disabled, 0 unexpected failures.
- Differences between 4559fa28969c and 28d5bf99a88e are limited to
   commit ordering and 6 validation/backend/*.c patterns updated to
   accept both decimal and hex fp128/ppc_fp128 LLVM IR literals
   (llvm-context-fp-ppc64.c, llvm-context-fp.c, llvm-float-elvis.c,
   llvm-loop-init-align-be.c, llvm-loop-init-align-m32.c,
   llvm-loop-init-align.c).
- 0 in-series Fixes: references across all 148 commits.
