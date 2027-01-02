Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798897916;
	b=NAuENAxFUuJR9AaCYP1y7ntHYDMBKoBOKtwgLsDc9vuiC3mHlIk/gKT64l/ToMfxjnFu
	 jumQU82neDhiJ1bA6ioLRIcVwbu1+U6Y4f/d8RFbw7GcpO/ilVkzJFmKd4JOALoowrdEl
	 BsmacM8hQ32Jxh/Z9suP6IOf+wb7DjLPx3ki7lCSHDtnYyzwDd89Y4noiJPQyR6WILtAT
	 +U+NLey8T+dwMNmpndASs8cOsZA9ig+qzazjCWZStzFe+peeOZo0Ln66uBoQF3bNUvBcQ
	 /3mgtT6x7luq3AwUzBfu+YqgSO5obCi1oHFY/qZzktGjvJh7NMc/rwd8fUZb+8rviJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798897916;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:In-Reply-To:X-Scanned-By:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Disposition;
	bh=vs5BoMrs0yzukrPLngkzGOlVhxphk+PZE1fPuDKZ+eI=;
	b=APx6qT0Agv6fyR8v+SZuI8nySce+H7qAczidWho7RF88dtQ4WY6fs255zn4aMbwpm6tt
	 x9Fk7bxjxUNyrHn3AxLDxLrZ0jfP6JEQkeXuFBbvfj5YnaVmIh0OkTuKr8eb+ofFNyzjX
	 dRsm8uTDklaxOpaOtMhVC0xh/iNX8J3bNRDUrXxS6mVFDNWs1+yy5Z/xzu4suhPb/tfJB
	 YwGmPGBHAebH3ZFIvkTf/U2oTrhfPN/G5ohMMoQvInz2zvqzxOpC6LQj4qoOWeggFTDL2
	 m4Y9UmE/QamN54zBYEiyzo2XjlraLtTD5DPhQvOnKg8ngit+UfNeNMCHKcjJrtkzyZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GKqVh8F3;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09C5F606A31F
	for <linux-sparse@vger.kernel.org>; Sat,  2 Jan 2027 13:51:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09C5F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GKqVh8F3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798897915;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to; bh=vs5BoMrs0yzukrPLngkzGOlVhxphk+PZE1fPuDKZ+eI=;
	b=GKqVh8F3zYbrEVlnTa2ZbQfU493qHxUv1vZjEHjCPjIWD5/dVWaZ3/iTeV2+1VOqXcz17K
	ipMHxzwe9ArVE0xYrqiC/qrJOcfvcnqJudh9QP4IcmaVkBZ3pPb4fIYtGgGpEw2Eg9iRnG
	5mBqtD7GNggHUGbb+/SeCdEk6UfuXks=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-503-UnBbHWS_OD6rDGX_WSis4w-1; Sat,
 2 Jan 2027 13:51:51 +0000
X-MC-Unique: UnBbHWS_OD6rDGX_WSis4w-1
X-Mimecast-MFC-AGG-ID: UnBbHWS_OD6rDGX_WSis4w_1798897910
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 5D713180047A;
	Sat,  2 Jan 2027 13:51:50 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id 40E333001D9C;
	Sat,  2 Jan 2027 13:51:49 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Sat,  2 Jan 2027 14:51:49 +0100 (CET)
Date: Sat, 2 Jan 2027 14:51:48 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Bart Van Assche <bvanassche@acm.org>
Cc: Alexey Gladkov <legion@kernel.org>, linux-sparse@vger.kernel.org
Subject: [PATCH 08/12] sparse/dissect: sanitize the de-anonymization of
 SYM_ENUMs
Message-ID: <azkA9Pp1huOo3Fcd@redhat.com>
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
X-Mimecast-MFC-PROC-ID: ot-R2-J1nfE61n1A1ClP6luupyNXuI2-RCbrF1kQaaE_1798897910
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

examine_sym_node() tries to de-anonymize enums just like structs,
and sometimes it makes sense:

	$ ./test-dissect - <<<'enum { X } x;'

	   1:6                    def   E :x                               unsigned int
	   1:8                    def   e :x.X                             unsigned int enum :x
	   1:12                   def   v x                                unsigned int enum :x

But it doesn't make sense to de-anonymize enum types using the name
of its enum_member.

Test-case:

	$ cat -n ENUM_3.c
	     1	enum { A, B };
	     2	typeof(B) x = A;

	$ ./test-dissect ENUM_3.c

	   1:6                    def   E :B                               unsigned int
	   1:8                    def   e :B.A                             unsigned int enum :B
	   1:11                   def   e :B.B                             unsigned int enum :B
	   2:8                    ---   e :B.B                             unsigned int enum :B
	   2:11                   def   v x                                int
	   2:11                   -w-   v x                                int
	   2:15  x                -r-   e :B.A                             unsigned int enum :B

With this patch:

	$ ./test-dissect ENUM_3.c

	   1:8                    def   e A                                unsigned int enum <noident>
	   1:11                   def   e B                                unsigned int enum <noident>
	   2:8                    ---   e B                                unsigned int enum <noident>
	   2:11                   def   v x                                int
	   2:11                   -w-   v x                                int
	   2:15  x                -r-   e A                                unsigned int enum <noident>

Signed-off-by: Oleg Nesterov <oleg@redhat.com>
---
 dissect.c      |  5 +++--
 test-dissect.c | 13 +++++++------
 2 files changed, 10 insertions(+), 8 deletions(-)

diff --git a/dissect.c b/dissect.c
index 38115c2e..60aa0435 100644
--- a/dissect.c
+++ b/dissect.c
@@ -312,7 +312,7 @@ static void examine_su_members(struct symbol *base, struct symbol *parent,
 	if (toplevel(base->scope))
 		dissect_ctx = NULL;
 
-	if (base->ident)
+	if (base->ident || base->type == SYM_ENUM)
 		parent = base;
 	DO_LIST(base->symbol_list, mem,
 		mem->kind = 'm');
@@ -531,7 +531,8 @@ static void examine_sym_node(struct symbol *node, struct symbol *parent)
 
 				if (toplevel(base->scope))
 					dissect_ctx = NULL;
-				if (base->ident || deanon(base, name, parent))
+				if (base->ident || (!node->enum_member &&
+						    deanon(base, name, parent)))
 					reporter->r_symdef(base);
 				dissect_ctx = dctx;
 			}
diff --git a/test-dissect.c b/test-dissect.c
index 4d7cd62f..88c9bdeb 100644
--- a/test-dissect.c
+++ b/test-dissect.c
@@ -88,19 +88,20 @@ err:
 static void r_member(unsigned mode, struct position *pos, struct symbol *sym, struct symbol *mem)
 {
 	struct ident *ni, *si, *mi;
-	int mk;
+	int mk, ms = 32;
 
 	ni = built_in_ident("?");
-	si = sym->ident ?: ni;
 	/* mem == NULL means entire struct accessed */
-	mi = mem ? (mem->ident ?: ni) : built_in_ident("*");
 	mk = mem ? mem->kind : 'm';
+	mi = mem ? (mem->ident ?: ni) : built_in_ident("*");
+	si = sym->ident ?: (mk == 'e' ? NULL : ni);
 
 	print_usage(pos, sym, mode, mk);
 
-	printf("%.*s.%-*.*s %s\n",
-		si->len, si->name,
-		32-1 - si->len, mi->len, mi->name,
+	if (si)
+		ms -= printf("%.*s.", si->len, si->name);
+
+	printf("%-*.*s %s\n", ms, mi->len, mi->name,
 		show_typename(mem ? mem->ctype.base_type : sym));
 
 	if (sym->ident && sym->kind != 's' && sym->kind != 'E')
-- 
2.55.0

