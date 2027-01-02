Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798897922;
	b=CjGLSuP+yuuadFaOovOcqBIp2DuOMiaaPmuHcMkPPxfZ28unlDG4ZFF3fR1IVHUW+nae
	 QTHKnfK74dUsZ7kYZaRMkyXKsEfJy6TX1m+W4pkPftetXnDPao/J1ymMXQDxyPDKUaE8j
	 +aHDaazsVky9+TsbViKBeBLPK46/SfW/jeE0x5rEJAYH3l4j7vBq2w/H5R8g8e5qVrn2u
	 wtjSFdXlpHu9wtqSKvwQcyf0Ab7cXDFeZKEOsFFOa+SQ2oxAIBKbM0hgw34bsgk8PDcna
	 KNWPnwIhT/YIZFObB8vKEkZLoOB7d52sg/tf83P0A+gVgBNU715vsGekGypH1+eHHEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798897922;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:In-Reply-To:X-Scanned-By:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Disposition;
	bh=05viNXzpJ65FmxhSvCgjPXfkjWkLATtoCwypBR9yF9E=;
	b=CWNxxgGxjXKkyloPDYLdublXLahYLpyrM00Ljkie4vb1zL68LGHHhoUrXFGp4jQxj3/K
	 X9V6zy2GWPzXxq/jeNM+BRf0v/YKejhDy6Lw6PUVpuL1/9LXFcmvmhLb4thhJDr0BzA4k
	 /frPdDFa074SGEdiM4E2FAZB3TBwEqaHOQ7z+jpCfU147b3MuQtG36sxa/K84H8wqaYaz
	 p8tnuVcH9MkyqyNIK+cOSzWuqIPSVwyLrNP6UnGv1suTiDS3zaT/LaxrFVtIPlCZCzAuF
	 TMBnfzAQHEXznFsUHmZhwIZBNyZnqQJQJkrG2ddLfNCJ/Tl5J3M4mkmTIxWYWhssmVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eaM3xt0y;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A54F606A31F
	for <linux-sparse@vger.kernel.org>; Sat,  2 Jan 2027 13:52:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A54F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eaM3xt0y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798897921;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to; bh=05viNXzpJ65FmxhSvCgjPXfkjWkLATtoCwypBR9yF9E=;
	b=eaM3xt0yFC5MbFLBvH+o+tApF20DCl29uuTL7SdPWmV75bPsAp8+QSaljaDIwK4EfUZUmO
	CukZM5k2yDTzuxlo6mZad/aeuDErYQRTzp81DVdA2dvdReSxO3pEkR2kcWMAkQXIMzrvQd
	Gdvd+HH4mlr+Q9sfs+331gnTEPFM0ZQ=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-492-54r0TbWfMAaCgfSOg-mY1A-1; Sat,
 2 Jan 2027 13:51:56 +0000
X-MC-Unique: 54r0TbWfMAaCgfSOg-mY1A-1
X-Mimecast-MFC-AGG-ID: 54r0TbWfMAaCgfSOg-mY1A_1798897915
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 1851118004DA;
	Sat,  2 Jan 2027 13:51:55 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id 02A4618005BD;
	Sat,  2 Jan 2027 13:51:53 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Sat,  2 Jan 2027 14:51:54 +0100 (CET)
Date: Sat, 2 Jan 2027 14:51:52 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Bart Van Assche <bvanassche@acm.org>
Cc: Alexey Gladkov <legion@kernel.org>, linux-sparse@vger.kernel.org
Subject: [PATCH 10/12] sparse/semind: change r_member() to use r_symbol()
 when mem->kind == 'e'
Message-ID: <azkA-P2fz7l6yilt@redhat.com>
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
X-Mimecast-MFC-PROC-ID: nyxcHrovHKartqAJPHMd0zLeRC1LKCmERQep96diPTk_1798897915
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

dissect() tries to provide as much info as possible, but from the
semind's perspective it doesn't make sense to store the enumerators
as members; this just complicates the searching.

Signed-off-by: Oleg Nesterov <oleg@redhat.com>
---
 semind.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/semind.c b/semind.c
index ad8003ba..3cb2873d 100644
--- a/semind.c
+++ b/semind.c
@@ -746,6 +746,9 @@ static void r_member(unsigned mode, struct position *pos, struct symbol *sym, st
 	struct ident *ctx = &null;
 	struct index_record rec;
 
+	if (mem && mem->kind == 'e')
+		return r_symbol(mode, pos, mem);
+
 	update_stream();
 
 	if (semind_streams[pos->stream].id == -1)
-- 
2.55.0

