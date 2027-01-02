Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798897902;
	b=5pXlbUX34qwaIFaVOIbgdOPE2tK2ExD6nPLFBucIQqflFzT8766Wqs0oNfO/AoL8FAjI
	 4YAvOrvYhosjZxuJP6fuix0q1FopGb4o3/ugDAX+RLynVd+mgSjz2nJ0HlHhgDMZ9/UMz
	 tu2wksHNKnTqagGxgT0LPfvRsC1D/B2pyYqSyiOo0NSMh1n+UVxkPrsGM/8COdI1D3mR2
	 9/bsxHBlhOst5hBfJP23CxIaFcaf8JRjKe3qPxmh2p/kQVurGHB9NpqlUEd6RCLtf0goM
	 83C7l8aNyW8mf/zxraYfYXjKXfG/WtGOX3w1W35e1+RIMUNqtM6OPfXk7laADXPdTWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798897902;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:In-Reply-To:X-Scanned-By:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Disposition;
	bh=pjQfmIVO5A6JhgiX93g6TlZnKY6gE1y6cJ9Hu/gc0mU=;
	b=lIXsfoDTm6YNPPp6pjaEN9672ssEuMA6jBflZGg6WlT+4vMo9Gea5CQgzoZZUtfbssdW
	 1LLV8OEHiqRVYrFHbKPYEKPgRmv6heyMXDb9ATUbDjwnjbQQRNEHqwKDA1niTMW6WxaCu
	 Bfbfnv/WqPlkx8JA2HY2hmu8cl/xRyI7E+Z757on6/DxfbcEA/C8rxWsgyKtYMWovIFDf
	 m4I+oB+dA+s2mvMF7DXV5RysJGS6djgKnqA0//cf/Mjr3HayCqiijxqOkB8+PZXjVmpqq
	 REFIbqztFJvi1lRY2jA8lmSWINGkapkUSzJ8Hue3EiItTA11xmtCeMCKVXinwjPFD+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="HRv2U/S1";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46B01606A689
	for <linux-sparse@vger.kernel.org>; Sat,  2 Jan 2027 13:51:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46B01606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HRv2U/S1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798897901;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to; bh=pjQfmIVO5A6JhgiX93g6TlZnKY6gE1y6cJ9Hu/gc0mU=;
	b=HRv2U/S1Upf4P13J5ht+AeQPk43m0/ViSGDMd0x2UU+VgJHpgInTSgzAN5QQrwVDuIKm+K
	DnGVN2fRl+wdsNL1nN+6t09T3idd5zatyHkFBb0mfchricIzdBVprQeHaSK+IvKxt+5u3/
	UKsg5lg0ry6wwisZa7UZTiBjehacJr8=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-538-tNnZyCwTMc6gN-cbdGf-mQ-1; Sat,
 2 Jan 2027 13:51:39 +0000
X-MC-Unique: tNnZyCwTMc6gN-cbdGf-mQ-1
X-Mimecast-MFC-AGG-ID: tNnZyCwTMc6gN-cbdGf-mQ_1798897898
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 244A11956088;
	Sat,  2 Jan 2027 13:51:38 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id 19E0E18005BD;
	Sat,  2 Jan 2027 13:51:36 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Sat,  2 Jan 2027 14:51:37 +0100 (CET)
Date: Sat, 2 Jan 2027 14:51:36 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Bart Van Assche <bvanassche@acm.org>
Cc: Alexey Gladkov <legion@kernel.org>, linux-sparse@vger.kernel.org
Subject: [PATCH 03/12] sparse/dissect: change do_file() to use __sparse()
Message-ID: <azkA6KmviSjUNfn7@redhat.com>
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
X-Mimecast-MFC-PROC-ID: wl5jMG8B2QeDBaXqicrtIT0PsPSoJQFghdCxUkQh1H8_1798897898
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

rather than do sparse_keep_tokens/clear_token_alloc by hand.

dissect/semind doesn't need/use tokens, we can safely do
drop_all_allocations(token_allocator) after parsing.

Signed-off-by: Oleg Nesterov <oleg@redhat.com>
---
 dissect.c | 16 ++++------------
 1 file changed, 4 insertions(+), 12 deletions(-)

diff --git a/dissect.c b/dissect.c
index ee06be3f..64bab6ee 100644
--- a/dissect.c
+++ b/dissect.c
@@ -1048,26 +1048,18 @@ static void do_scope_symbol(struct symbol *sym)
 	do_symbol(sym);
 }
 
-static void do_file(char *file)
+static void do_file(struct symbol_list *res)
 {
-	struct symbol_list *res = sparse_keep_tokens(file);
-
-	if (!dissect_show_all_symbols) {
-		do_sym_list(res);
-		goto end;
-	}
+	if (!dissect_show_all_symbols)
+		return do_sym_list(res);
 
 	DO_LIST(file_scope->symbols, sym, do_scope_symbol(sym));
 	DO_LIST(global_scope->symbols, sym, do_scope_symbol(sym));
-
-end:
-	/* Drop the tokens for this file after parsing */
-	clear_token_alloc();
 }
 
 void dissect(struct reporter *rep, struct string_list *filelist)
 {
 	reporter = rep;
 
-	DO_LIST(filelist, file, do_file(file));
+	DO_LIST(filelist, file, do_file(__sparse(file)));
 }
-- 
2.55.0

