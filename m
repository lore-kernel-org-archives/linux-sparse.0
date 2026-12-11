Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797029772;
	b=nnEJra2GvG01tFI961Yraikhm2EgeDRlK5ivlXWcE544mq3WAQVrMfjHLlXayqYFkdvx
	 x1l6Uv6n9YTo3gRAZ0JJdzfl+RNS1eqxAowzzuMF+8XZ3zgudQqMOhETUbyZFrm7fG5xo
	 QDWcAhr/ErMYDfWcBw1sfMlooJm1bR8yaFIraP/8AS0qv2Uoer7BmNOCF4qv09tOV/xZt
	 /+8xFgzFOfz8UVrNOX1G/hJBDMPKC5yM8zY39R0FLjmQTjv2HFFBIBhpERVxop+5wkdw9
	 TLAoiMmLGjbLPh+pwFbB1kfCqhQ3kfk1Cyy7GB4CQeYW15axRtXLBiwWNf/m40dmyMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029772;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Content-Language:To:
	 Cc:From:Subject:Content-Type:Content-Transfer-Encoding;
	bh=L4mBDu1+XAfQUx15LjOY2UtuGQKKNCXtlU7/XINSJaQ=;
	b=su84A0NgdtnllcpL2d2KhgORMXdtQo5Vowtu3ItS6Q46UX7LX/zFIS7bBy4KgF4oJ/U0
	 dsZ9v9c5Q5x8OLKo5StsxCFDIYilQ/w9TxTKQk3dMMrxQ4B9vb5W6VYoQvhjDMFhE5OmG
	 n5+J0Hw7p73HssF9mcxsp+xtJaGTn3+UTrw2a1sNnhyb0SiNBTHGfOke2OHiRWk4jab7A
	 l0itmhfGJw0FwNspGjc4TOG3fzbg3vcjRp62sLIoP2DqZ9OAW+VRa5La4RycHhAUlsmtE
	 6zYGX24AYAZLUHwAkPksD1pK6LHJ8x0iyAIsKQ2xxGhD0xUK5eQb+1DsYTLX9TVcqHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=3xhca1bL;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7344A606A31D
	for <linux-sparse@vger.kernel.org>; Fri, 11 Dec 2026 22:56:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7344A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=3xhca1bL
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jmQ0p5sk7zlfvq2;
	Fri, 11 Dec 2026 22:56:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:subject
	:subject:from:from:content-language:user-agent:mime-version:date
	:date:message-id:received:received; s=mr01; t=1797029762; x=
	1799621763; bh=L4mBDu1+XAfQUx15LjOY2UtuGQKKNCXtlU7/XINSJaQ=; b=3
	xhca1bLdE0Uq0h+cGJleg5IOH2jfIPVZm9A/3qDecEbiWw/HmtRaTCvcxm9N0beZ
	wdY9qrNecGoRrj2GaApg6j8DDG+va6EHVayVEc1wbTlZoxPrnfrUAoDnHmPLM1Sn
	utVqT0TYFoDSHlraxpCOw9h0tzddwnJ8RSvFEtVTopJrDHEK6zT3tbbaupIwZnqU
	WUcsGPZCD3KRZRQ8k6Vo3NnnlAKiKdZaSTraQrtZhFmqEBq0TczzDjK847Zvgmz1
	QmKStruw+uTuPIlZRLZnMoMa8ojAXc0mN3kUACQx2eUqKMAZHYX9f+vwU123nzT5
	GnSRJUXzCgkyyww/kRhMA==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id 2z8vLiM7vUsj; Fri, 11 Dec 2026 22:56:02 +0000 (UTC)
Received: from [IPV6:2a00:79e0:2ed2:d:84ef:7533:5981:7d5] (unknown [104.135.182.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jmQ0f0v1gzlfvpK;
	Fri, 11 Dec 2026 22:56:02 +0000 (UTC)
Message-ID: <d99a67fe-efdf-4d2e-a711-7f8d02c955aa@acm.org>
Date: Fri, 11 Dec 2026 14:56:01 -0800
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
Content-Language: en-US
To: Linus Torvalds <torvalds@linux-foundation.org>,
 Christoph Hellwig <hch@lst.de>, Geert Uytterhoeven <geert@linux-m68k.org>,
 Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
Cc: Sparse Mailing-list <linux-sparse@vger.kernel.org>
From: Bart Van Assche <bvanassche@acm.org>
Subject: Sparse master updates (266 commits) and Linux kernel allmodconfig
 report vs. v0.6.5-rc1
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi everyone,

The sparse master branch has been updated to 56b9aef7e926, adding 266
commits over origin/master (0d159c10fe7d) and 360 commits over
v0.6.5-rc1 (37156835e3d7). Below is first the Linux kernel allmodconfig
diagnostic comparison between v0.6.5-rc1 and master, followed by a
summary of the origin/master..master changes.

On 56b9aef7e926, the test suite passes cleanly:
- make check: 1,696 tests, 1,635 passed, 61 failed (61 known failures),
   2 disabled
- make selfcheck: passed (exit status 0)

These commits have been generated by asking an LLM to fix the issues
reported on Linux kernel mailing lists and subsequently, in a loop, to
review and improve the code generated by the LLM.

As usual, feedback is welcome.

Thanks,

Bart.

========================================================================
1. Linux Kernel allmodconfig Comparison: v0.6.5-rc1 vs. master
========================================================================

Comparing sparse v0.6.5-rc1 (37156835e3d7) against master across all
26,873 unique .c files (26,989 CHECK invocations, 100% file parity) of
an LLVM=1 allmodconfig Linux 7.4.0-rc6 build finds no regressions or new
bugs in master. Every diagnostic difference comes from bug fixes,
C23/GNU extension support, or intentional semantic rules landed since
v0.6.5-rc1. Two intentional edge cases in master (non-const static
int non-folding in drivers/scsi/qlogicfas408.c:67 and cross-type
all-ones restricted_value() acceptance in drivers/scsi/libiscsi.c:1054)
change behavior intentionally without breaking sparse.

Note: Between the kernel comparison run and 56b9aef7e926, only two
validation test files changed (validation/c23-constexpr-int128-bounds.c
and validation/evaluate-probe-local-label.c), with zero changes to
sparse's compiler source files.

Build Totals & Parity
---------------------
- Total diagnostic blocks: 20,410 (v0.6.5-rc1) vs. 16,819 (master)
- Unique exact blocks (file, line, col, sev, msg, cont):
   15,443 vs. 13,446
- Unique (file, line, col, sev, msg) heads: 15,365 vs. 13,372
   - Common heads: 12,878 (12,244 identical continuations, 634 diff
     continuations)
   - Only in v0.6.5-rc1: 2,487
   - Only in master: 494
- Non-zero sparse exits (exit 1): 3 (api_shim.c, dc.c, dc_core2.c
   via #pragma once enum dc2_selection redefinition) -> 0

Diagnostics Only in v0.6.5-rc1 (2,487 unique heads)
---------------------------------------------------
Almost every removed diagnostic reflects a bug or missing standard/GNU
feature in v0.6.5-rc1, with two intentional conservatism/policy choices:

- C23 __VA_OPT__ support (1,690+ heads across 76 TUs plus parse
   cascades, e.g. drivers/gpu/drm/xe/xe_guc_ads.c:358,
   drivers/gpu/drm/i915/display/tests/intel_dp_link_test.c:274 --
   149ed8771353): missing C23 feature in v0.6.5-rc1.
- One-sided void ternary (459 heads, e.g. amdgpu_smu.c:997,
   fdls_disc.c:112 -- b40ef435deeb): missing GNU extension in
   v0.6.5-rc1.
- Bitwise ~0, > 0, and __le16/__le32 signedness (72 heads, e.g.
   cnic.c:5044, f2fs.h:1173, fs/quota/quota_tree.c:83,
   drivers/net/wireless/ath/wil6210/txrx.h:660 -- 1d4a69962c88,
   294243361d6a, 177a7a9effb3, 102d209e1311, 0854f7a6bf21): 1d4a69962c88
   preserved MOD_UNSIGNED on SYM_RESTRICT in parse.c, fixing false signed
   __le warnings and wrong is_signed_type() results. Caveat:
   restricted_value() intentionally accepts 0 and all-ones (~0) cast to
   equal/wider restricted types, silencing hdr.ttt = RESERVED_ITT;
   ((__force itt_t)0xffffffff to __be32) in drivers/scsi/libiscsi.c:1054.
- Dynamic token/string buffers and 64 KiB limits (51 + 2 heads, e.g.
   constants.c:318, trace.c:4503 -- bffae91e89e1): v0.6.5-rc1 limit
   fixed.
- --max-warnings=100 off-by-one underflow (34 heads, e.g. efi_test.c:50,
   test_kallsyms_a.c:212 -- c01e8fbf77a7): v0.6.5-rc1 underflow fixed.
- _Generic inlining (11 heads, e.g. i915_irq.c:424, tracepoint.c:106 --
   f1065a6382a8): v0.6.5-rc1 bug fixed.
- EXPORT_SYMBOL typeof() __percpu inheritance (8 heads, e.g.
   rqspinlock.c:101, context_tracking.c:105 -- 59796890b767): v0.6.5-rc1
   bug fixed.
- Packed enums (4 heads, hid-nvidia-shield.c:104 -- 6f29ac59c037):
   __packed enum support added.
- Late function attributes (4 heads, clz_ctz.c:18,25,32,39 --
   18b4223787e7): v0.6.5-rc1 bug fixed.
- #pragma once device/inode deduplication (3 heads plus all 3 exit 1
   failures, drivers/gpu/drm/amd/display/dc/inc/dc_core_interface.h:14 --
   68b857549a3e): v0.6.5-rc1 path-only deduplication bug fixed.
- volatile constant folding (2 heads, lib/test_ubsan.c:62,72 --
   ef12f28cdd89): stopped illegal v0.6.5-rc1 constant folding of
   MOD_VOLATILE locals.
- Mutable file-scope static non-folding (2 heads,
   drivers/scsi/qlogicfas408.c:248,575 -- ef12f28cdd89): intentional
   conservatism skipping non-const statics even when qlcfg5 happens never
   to be modified.
- Real-mode -m16 vs. -D__x86_64__ (2 heads, bitsperlong.h:23,27 --
   6312a7424ef6) and for-init label cloning (2 heads,
   kernel/irq/proc.c:515 -- aacc2cdfba7e): v0.6.5-rc1 bugs fixed.

Diagnostics Only in master (494 unique heads)
-----------------------------------------------
No master-only diagnostic indicates a bug in master: 403 were
previously masked in v0.6.5-rc1 by __VA_OPT__ or error cascades, and all
91 in clean TUs expose genuine kernel issues, valid VLAs, or v0.6.5-rc1
suppression/lexer bugs:

- Previously blocked TUs (403 blocked / 0 clean, e.g. btrfs, fnic, xe,
   i915 -- 149ed8771353, b40ef435deeb, c01e8fbf77a7, 68b857549a3e):
   valid kernel diagnostics unmasked.
- -Wdecl bare inline / unmasked valid_ranges (0 blocked / 26 clean, e.g.
   traps.c:112, tsc.c:77, decompress_unlzo.c:41,
   fs/btrfs/tests/extent-map-tests.c:534 -- 7f4827dd11e9, 149ed8771353):
   promoted external inline/__always_inline (inline __gnu_inline)
   definitions lacking prototypes.
- dereference of noderef expression (0 blocked / 25 clean, e.g.
   fs/afs/cell.c:679, kernel/sched/core.c:6205, net/ipv4/nexthop.c:4118,
   net/netfilter/nft_set_rbtree.c:617 -- 4af43ec8e4d4, 0234bbcf2601):
   sticky ERROR_CURR_PHASE suppression bug fixed in v0.6.5-rc1.
- Btrfs VERIFY_NEGATIVE_ERROR() VLAs (0 blocked / 16 clean, e.g.
   fs/btrfs/ioctl.c:463..4017, root-tree.c, verity.c -- 149ed8771353):
   genuine sizeof(char[(error) < 0]) VLAs in fs/btrfs/transaction.h:246
   unmasked once __VA_OPT__ fixed fs/btrfs/extent_io.h:151.
- Missing newline at EOF (0 blocked / 10 clean, e.g.
   drivers/gpu/drm/amd/amdgpu/umc_v6_1.c:463, vpg.h:53,
   smu_v14_0_0_ppt.h:28 -- c9e2d891f969): v0.6.5-rc1 used
   (stream->pos & Wnewline_eof) instead of &&, silently skipping
   even-column EOFs.
- Bitwise / address-space warnings inside promoted inlines (0 blocked /
   4 clean: block/blk-core.c:130-131 (3) and io_uring/io_uring.c:1730 (1)
   -- 7f4827dd11e9) and in static inline / fnic (0 blocked / 10 clean:
   kernel/sched/fair.c:8700, kernel/sched/core.c:6254,
   kernel/trace/trace.c:455, drivers/scsi/fnic/cq_enet_desc.h:130 --
   4af43ec8e4d4, 0234bbcf2601, b40ef435deeb): valid warnings unmasked.

Continuation & Modifier Diffs (634 common heads)
------------------------------------------------
- Restored expected/got continuation lines (149, e.g. drbd_main.c,
   drbd_receiver.c, dispnv50/disp.c, fs/file.c, kernel/events/core.c,
   kernel/exit.c, kernel/notifier.c, kernel/sched/deadline.c,
   kernel/trace/ftrace.c, smackfs.c -- 3ad64575572c): fixed show_info
   remaining 0 after an earlier suppressed warning.
- Cleaner member-dereference modifiers (485, e.g.
   drivers/scsi/3w-sas.c:324 -- f34fd1031237): masked non-inheritable
   struct modifiers (static, extern, [addressable], [assigned],
   [toplevel], [usertype]) in evaluate_member_dereference() while showing
   [aligned] where applicable.


========================================================================
2. Summary of Changes in origin/master..master (266 commits)
========================================================================

Diffstat summary across 0d159c10fe7d..56b9aef7e926:
- Overall: 1,059 files changed, 73,310 insertions(+), 3,520 deletions(-)
- Core/tools/docs (non-validation): 57 files changed, 29,663
   insertions(+), 3,477 deletions(-)
- Validation suite: 1,002 files changed, 43,647 insertions(+), 43
   deletions(-), including 991 newly added files (678 .c/.cdoc tests and
   311 .inc multi-TU/include fixtures)

Multi-TU & -include preamble isolation (parse.c, symbol.c, evaluate.c,
inline.c, lib.c)
- Show the include chain again per translation unit (eddd6d516161),
   deduplicate #pragma once headers by (st_dev, st_ino) (68b857549a3e),
   and filter earlier-TU symbols in lookup_symbol() (ca8a7783290b).
- Track and replay preamble symbol/type accesses and direct inline calls
   per TU (7281a9a733f9, 18721a30057d), preserve -include preamble static
   declarations across TUs (a4da40c4ac80), and isolate non-preamble
   file-scope inline declarations across TUs (de03309ce4af, a1f04af06052,
   9f332ff76494, 16b580b275c4).
- Reset/isolate per-TU has_error, ERROR_CURR_PHASE, and show_info state
   around expansion, linearization, and preamble replay (462d8ef57879,
   3ad64575572c, 4af43ec8e4d4, 0234bbcf2601, f2a0f0acb2b0, 9b7c6954b4d6).
- Check non-definition redeclarations and cross-block extern
   declarations for conflicts (aa60f1f230f6, fe967a9e4a51), emit promoted
   external inline definitions (7f4827dd11e9), and allow function
   attributes on later declarations without applying them to returned
   function pointers (23289c8d1497, 18b4223787e7).

C23, deferred typeof(), K&R, _BitInt, and type-safety fixes
- Defer typeof() resolution through declarations, nested
   typeof(type-name), auto / __auto_type, unprototyped parameters, and
   function type checks (a2de71fffead, 184045b2f1a7, 2c7b6558f734,
   129c273f4cb6, 061762c0da6c, e266cc77ceae).
- Form composite prototypes for unprototyped/K&R functions and promote
   narrow integer/enum/float K&R parameters (27a8c697cae0, 6c37bb8e35d7,
   9cc12e3abee9, bff4ccdc97c5, 453289bc1ac0).
- Support C23 [[]] array declarator attributes and label/declarator
   attribute recovery, GNU __attribute__ statements in blocks, strict
   pre-C23 single-quote digit separators, constexpr representability and
   offset checks, and __attribute__((aligned(N))) reduction / typedef
   alignment preservation (91576e7144b8, 8695826171ad, 665f0182a42e,
   32afe51dcdbe, 8c3dc5cb1945, 74bc066220d9, 2c135f99d740, 7fba813a384c,
   c1764e0ca0c9, 571cb830766e, 6b7cee37f44e, 7e6d16d6e58f).
- Avoid fouling/integer-promoting _BitInt restricted types, handle
   bitwise comparisons/casts cleanly, apply i386/arm64 psABI _BitInt(N)
   and __int128 alignment rules, and guard union bit_size overflow
   (>= 256 MiB) (b2638a119347, 0ac55cd8c199, facdb461b498, 2c4e5f087e86,
   b9f3de955dbf, ba24afbc69fd, 7d732af9d79b, f21e809c4683).
- Track unevaluated contexts, clone ASTs/types conservatively for
   probes, guard cyclic structs/anonymous members/sizeof/constexpr
   checks, align builtin prototypes with GCC/Clang, guard init_stream()
   14-bit stream overflow, and widen stream hashing to 1024 buckets
   (7a2b249c5bf5, b60f4961b234, e113f9cbd0ff, 7cf41bebd9b9, 54eb0ae32dae,
   8dd2369ba655, c12b1adc4e33, 6e0963c3c2f4, 29c29c854ab9, e60acbf22bb4,
   56b9aef7e926).

Expansion, IEEE 754 FP, linearizer & simplification (expand.c, ieee754.c,
linearize.c, simplify.c, cse.c)
- Add portable IEEE 754 binary128 / format-aware floating-point rounding
   and constant folding in ieee754.c and expand.c (c0296337e9c3,
   d988abb56103, 14d25c139ace, 2f1c55011b7f, 95aa7a763199, 1bcbfe8c0ae2,
   ae8bdca8e2a9) plus portable OP_SETFVAL hashing (76821efc47b1).
- Handle >64-bit / sub-container _BitInt casts, signed overflow, unary
   minus, 128-bit logical negation, 128-bit/huge-range switches, and
   -Wcast-truncate unfouling/wide checks (e8264d957659, 2cb159e00bca,
   28689237e771, e50afcff4564, e946b18940b1, ddc17e753815, 487b6068657a,
   749c0971cd24, ace8259ebea4, 95ed150bee72, f3734997bd60, b9329a1b6f35).
- Fix initializer ordering, union-switch tracking, nested default
   expansion, strided overlap checks, recursive inline guards, inline
   AST/local-tag/compound-literal cloning, and shared preamble static
   compound literals (0566a1990895, 21decd44b835, a16199b3d398,
   50975243391d, 81dc6cb3cb4c, d9dfa03a6ca2, 94ae388a6f83, ce354e0fab22,
   2ad68233cba0, e80df223f1b4, e9bb40c76d75, 4d28cc34f2a0, b06d6654b4b5,
   2cfbcec494d1, d7d03bd3ce88).

LLVM (sparse-llvm.c, 38 commits) and x86 (compile-i386.c, 66 commits)
- sparse-llvm: Isolate multi-TU static/preamble functions, variables,
   and anonymous/shared compound literals; support >64-bit,
   non-power-of-two, and sign-extended _BitInt, _Float128 and extended
   long double (fcmp une), scalarized union alloca casts and
   single-element aggregates, flexible arrays and struct/bitfield
   initializers, polymorphic atomics, pruned CFG label-address blocks
   and OP_PHISOURCE placement; exit non-zero on expand/linearize or
   module verification failure.
- compile-i386 / compile: 32/64/128-bit codegen and data emission
   improvements covering storage lifetime and register cache fixes,
   multi-TU tentative/static deduplication, string/.rodata/float/struct
   static data, SysV sret and 64-bit EDX:EAX ABI, wide EXPR_SLICE
   bitfields, sub-container _BitInt and forced-_Bool normalization,
   computed gotos, compound assignments, and dynamic assembler string
   formatting.

Tooling & allocator hardening (dissect.c, ctags.c, show-parse.c, utils.c)
- Harden dissect against cyclic structs/anonymous members and handle
   deferred SYM_TYPEOF, EXPR_IMPLIED_CAST, and -include symbols
   (caf451368ac1, 674474ad7d69, dc2a868301e9, cf8d25eef6b1, 83987e8b6bf4,
   ea14053cb311), fix ctags visited tracking/unhandled kinds
   (4764c48cd432, 8f8dc6ce017b), harden show-parse (df0092b6de7d,
   7d71c97faf91), and add alloc_vprintf() / xcalloc() (67e0639f2342,
   cafc3c440b9a, 84f7b996cde9).


