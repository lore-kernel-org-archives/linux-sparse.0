Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798897924;
	b=2YrH5RMy7ZTXzW3JIDYnv8EpXthXyNQP3+ygjzlgcygjVoXAZhH9sv2QPEeEF1Imrl3g
	 rEYkigy2cp2/JUG2kxLSARbmdu4lZo0J8lfCArMq/iGk7fTBwuSBcpqNZ10DYXWEgHuSz
	 bQKc0aJruK3syTQ9M1BxKQNjHRZQ7p2uWHPWJ/K/mrmGqsdk1ZDzXXtSqay/4JmUNQWut
	 vYjsvqTx4zbXVe4n1K3S9yXAwv2huhrqMIY+0gVYx37VzVk1IabhG8SU/uKcXqocI9Y2T
	 G/qlUuWsOp5mf4sZFwogDQU5DRTdbtfyp6wo2u6cT9FgaEo1d/7tPgIExjzUqowRi3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798897924;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:In-Reply-To:X-Scanned-By:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Disposition;
	bh=gH7T1iSOpLAt5zl2lHHda/TaKPSP+QOkevLnCH659+0=;
	b=GEbmM94YoIMVdNYa1K36IlnG74LTATYdflxtkploGLy5oFM2BP0AkLpFMfJVT26+MVin
	 5hUqCxTrzgllbY2jK9G6EyA91eataQVPE87FsZ4dwxAsckmjNjTC7milJEkR2AxqItqfh
	 mSRam50faU/T+6Cp0vCWDiIIp/1SA35QFNhaEZk+nK+dTY5CiK0VNnrmz2dxVepS2+pSn
	 Br5I7vII3x7uHYzsjAjKNse7D3Bg31lIjeRFShbzW9oET+gROoJYwCx4ic6nDpRQshfDv
	 n0iowziQ+/6KH/ceDQFJzSfBum01dEyh9jBXL3rLj59T5Pv2TIW5sStD+J3HiNLmlLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QtxBYiYC;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52800606A31F
	for <linux-sparse@vger.kernel.org>; Sat,  2 Jan 2027 13:52:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52800606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QtxBYiYC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798897922;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to; bh=gH7T1iSOpLAt5zl2lHHda/TaKPSP+QOkevLnCH659+0=;
	b=QtxBYiYC2v9AD4YmOsoI9P8gESTIg7LOxikh2TeVUAh53Pw9BuiJCL/JJ/GyYuH8cLfC3x
	zuENHaB3yEfVhraUd1QMPBO2zSY7HVYcZTTU3OOU4k34+TyiP+HeL9DfB602TwxoOXQChP
	aMJb+thxx1IYESxmnNfiMXejOr9Zv4M=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-211-oLuCjQQRPb-PJgZcxAhNLg-1; Sat,
 2 Jan 2027 13:51:58 +0000
X-MC-Unique: oLuCjQQRPb-PJgZcxAhNLg-1
X-Mimecast-MFC-AGG-ID: oLuCjQQRPb-PJgZcxAhNLg_1798897917
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 613CB1800590;
	Sat,  2 Jan 2027 13:51:57 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id 5FD4C18005BD;
	Sat,  2 Jan 2027 13:51:56 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Sat,  2 Jan 2027 14:51:57 +0100 (CET)
Date: Sat, 2 Jan 2027 14:51:55 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Bart Van Assche <bvanassche@acm.org>
Cc: Alexey Gladkov <legion@kernel.org>, linux-sparse@vger.kernel.org
Subject: [PATCH 11/12] sparse/pre-process: don't update next->pos in
 collect_arg()
Message-ID: <azkA--Mu6tvgGp5V@redhat.com>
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
X-Mimecast-MFC-PROC-ID: nXszUn_mYsugPJ8oIC1yBTnUocmBtWTIa4hbkTxH9OQ_1798897917
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

I don't quite understand why the expand() -> collect_arg() path
updates ->pos for each token in the input *list, but this breaks
dissect and thus semind.

Change collect_arg() to update next->pos only if "preprocess_only"
is true, the "if (preprocess_only)" block in sparse_tokenstream()
relies on the current behaviour.

Test-case:

	$ cat -n PP_POS.c
	     1	#define READ_ONCE(x) x
	     2	#define WRITE_ONCE(x, y) x = y
	     3
	     4	int R, W;
	     5
	     6	void func(void)
	     7	{
	     8	  WRITE_ONCE(
	     9	     W,
	    10	     READ_ONCE(R)
	    11	  );
	    12	}

	$ ./test-dissect PP_POS.c
	   4:5                    def   v R                                int
	   4:8                    def   v W                                int
	   6:6                    def   f func                             void ( ... )
	   8:3   func             -w-   v W                                int
	   8:3   func             -r-   v R                                int

The reported positions of the usage of R and W are wrong, and thus
./semind doesn't work:

	$ ./semind add PP_POS.c
	$ ./semind search -l PP_POS.c:10:16

With this patch:

	$ ./test-dissect PP_POS.c
	   4:5                    def   v R                                int
	   4:8                    def   v W                                int
	   6:6                    def   f func                             void ( ... )
	   9:6   func             -w-   v W                                int
	  10:16  func             -r-   v R                                int

	$ ./semind add PP_POS.c
	$ ./semind search -l PP_POS.c:10:16
	(def) PP_POS.c	4	5		int R, W;
	(-r-) PP_POS.c	10	16	func	READ_ONCE(R)

See also the changes in validation/, the updated positions look more
correct.

Signed-off-by: Oleg Nesterov <oleg@redhat.com>
---
 pre-process.c                          |  9 ++++++---
 validation/bitwise-array-size-macro.c  | 26 +++++++++++++-------------
 validation/c23-variadic-error.c        |  2 +-
 validation/parsing/attr-cleanup.c      |  2 +-
 validation/reexam-post-attr-offsetof.c |  6 +++---
 validation/sizeof-void.c               |  2 +-
 6 files changed, 25 insertions(+), 22 deletions(-)

diff --git a/pre-process.c b/pre-process.c
index 54a91a3d..2730948f 100644
--- a/pre-process.c
+++ b/pre-process.c
@@ -297,9 +297,12 @@ static struct token *collect_arg(struct token *prev, int vararg, const struct po
 		} else if (match_op(next, ',') && !nesting && !vararg) {
 			break;
 		}
-		next->pos.stream = pos->stream;
-		next->pos.line = pos->line;
-		next->pos.pos = pos->pos;
+		/* See "if (preprocess_only)" in sparse_tokenstream() */
+		if (preprocess_only) {
+			next->pos.stream = pos->stream;
+			next->pos.line = pos->line;
+			next->pos.pos = pos->pos;
+		}
 		next->pos.newline = 0;
 		p = &next->next;
 	}
diff --git a/validation/bitwise-array-size-macro.c b/validation/bitwise-array-size-macro.c
index 9a8a816f..8ccb7d43 100644
--- a/validation/bitwise-array-size-macro.c
+++ b/validation/bitwise-array-size-macro.c
@@ -24,19 +24,19 @@ unsigned long f(int n, bw_t m)
  * check-command: sparse -Wbitwise -Wno-decl $file
  *
  * check-error-start
-bitwise-array-size-macro.c:17:16: warning: Variable length array is used.
+bitwise-array-size-macro.c:17:18: warning: Variable length array is used.
 bitwise-array-size-macro.c:17:16: warning: restricted bw_t degrades to integer
-bitwise-array-size-macro.c:17:23: warning: Variable length array is used.
-bitwise-array-size-macro.c:17:23: warning: restricted bw_t degrades to integer
-bitwise-array-size-macro.c:18:16: warning: Variable length array is used.
-bitwise-array-size-macro.c:18:16: warning: restricted bw_t degrades to integer
-bitwise-array-size-macro.c:18:46: warning: Variable length array is used.
-bitwise-array-size-macro.c:18:46: warning: Variable length array is used.
-bitwise-array-size-macro.c:18:46: warning: restricted bw_t degrades to integer
-bitwise-array-size-macro.c:19:16: warning: Variable length array is used.
-bitwise-array-size-macro.c:19:16: warning: restricted bw_t degrades to integer
-bitwise-array-size-macro.c:19:45: warning: Variable length array is used.
-bitwise-array-size-macro.c:19:45: warning: Variable length array is used.
-bitwise-array-size-macro.c:19:45: warning: restricted bw_t degrades to integer
+bitwise-array-size-macro.c:17:26: warning: Variable length array is used.
+bitwise-array-size-macro.c:17:30: warning: restricted bw_t degrades to integer
+bitwise-array-size-macro.c:18:24: warning: Variable length array is used.
+bitwise-array-size-macro.c:18:28: warning: restricted bw_t degrades to integer
+bitwise-array-size-macro.c:18:57: warning: Variable length array is used.
+bitwise-array-size-macro.c:18:54: warning: Variable length array is used.
+bitwise-array-size-macro.c:18:57: warning: restricted bw_t degrades to integer
+bitwise-array-size-macro.c:19:23: warning: Variable length array is used.
+bitwise-array-size-macro.c:19:27: warning: restricted bw_t degrades to integer
+bitwise-array-size-macro.c:19:55: warning: Variable length array is used.
+bitwise-array-size-macro.c:19:52: warning: Variable length array is used.
+bitwise-array-size-macro.c:19:55: warning: restricted bw_t degrades to integer
  * check-error-end
  */
diff --git a/validation/c23-variadic-error.c b/validation/c23-variadic-error.c
index 85032625..0515b46a 100644
--- a/validation/c23-variadic-error.c
+++ b/validation/c23-variadic-error.c
@@ -33,7 +33,7 @@ c23-variadic-error.c:18:27: error: not enough arguments for __builtin_va_start
 c23-variadic-error.c:19:27: error: too many arguments for __builtin_va_start
 c23-variadic-error.c:20:9: error: incorrect type in 'va_start'
 c23-variadic-error.c:21:9: error: incorrect type in 'va_start'
-c23-variadic-error.c:22:9: error: assignment to const expression
+c23-variadic-error.c:22:18: error: assignment to const expression
 c23-variadic-error.c:23:29: error: incompatible types for operation (+):
 c23-variadic-error.c:23:29:    void
 c23-variadic-error.c:23:29:    int
diff --git a/validation/parsing/attr-cleanup.c b/validation/parsing/attr-cleanup.c
index ac64649c..fa3cb1ca 100644
--- a/validation/parsing/attr-cleanup.c
+++ b/validation/parsing/attr-cleanup.c
@@ -24,7 +24,7 @@ int test(int n)
  * check-command: sparse -Wunknown-attribute $file
  *
  * check-error-start
-parsing/attr-cleanup.c:10:17: error: argument is not an identifier
+parsing/attr-cleanup.c:10:27: error: argument is not an identifier
 parsing/attr-cleanup.c:11:39: error: an argument is expected for attribute 'cleanup'
 parsing/attr-cleanup.c:12:40: error: an argument is expected for attribute 'cleanup'
 parsing/attr-cleanup.c:13:43: error: Expected ) after attribute's argument'
diff --git a/validation/reexam-post-attr-offsetof.c b/validation/reexam-post-attr-offsetof.c
index 436b35fe..9e92b820 100644
--- a/validation/reexam-post-attr-offsetof.c
+++ b/validation/reexam-post-attr-offsetof.c
@@ -35,11 +35,11 @@ struct s_old {
  * check-command: sparse -std=gnu23 -Wno-decl $file
  *
  * check-error-start
-reexam-post-attr-offsetof.c:16:26: error: offsetof of incomplete type 'struct s_post'
+reexam-post-attr-offsetof.c:16:50: error: offsetof of incomplete type 'struct s_post'
 reexam-post-attr-offsetof.c:16:58: error: bad constant expression type
-reexam-post-attr-offsetof.c:21:26: error: offsetof of incomplete type 'struct s_nested'
+reexam-post-attr-offsetof.c:21:52: error: offsetof of incomplete type 'struct s_nested'
 reexam-post-attr-offsetof.c:21:64: error: bad constant expression type
-reexam-post-attr-offsetof.c:26:26: error: offsetof of incomplete type 'struct s_arr'
+reexam-post-attr-offsetof.c:26:49: error: offsetof of incomplete type 'struct s_arr'
 reexam-post-attr-offsetof.c:26:62: error: bad constant expression type
 reexam-post-attr-offsetof.c:31:61: error: using member 'b' in incomplete struct s_old
 reexam-post-attr-offsetof.c:31:27: error: cast from unknown type
diff --git a/validation/sizeof-void.c b/validation/sizeof-void.c
index 0fd917a2..6792ff02 100644
--- a/validation/sizeof-void.c
+++ b/validation/sizeof-void.c
@@ -36,7 +36,7 @@ sizeof-void.c:16:14: warning: expression using sizeof(void)
 sizeof-void.c:17:14: warning: expression using sizeof(void)
 sizeof-void.c:18:14: warning: expression using sizeof(void)
 sizeof-void.c:19:14: warning: expression using sizeof(void)
-sizeof-void.c:20:14: warning: expression using sizeof(void)
+sizeof-void.c:20:27: warning: expression using sizeof(void)
 sizeof-void.c:21:14: warning: expression using sizeof(void)
 sizeof-void.c:22:14: warning: expression using sizeof(void)
 sizeof-void.c:23:14: warning: expression using sizeof(void)
-- 
2.55.0

