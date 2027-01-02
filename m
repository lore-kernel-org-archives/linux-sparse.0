Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798897878;
	b=RnhJZe1386c95bUooBqHgAmrtkpjgdR1SbEENvsua01cxW3i4yO803fYvo6MJQlH6MIf
	 5gE5pZXH08p94+fVFkgAdU/i+a4MTTJbcrnRkRzNR5UdfkqcD0VavSygVZij55SPJBzLu
	 6MKX6GjYMKAJvGUnhi7S3ZawQgN/LropIM5Do4cGlInzzk1qJ8HxTt0RGfzuJs3pH+OVC
	 WW9QAp7c46xUMycngT85mFL/BI7gwVHbECqrC5TGA9TnGcahHeBP1IQYGmIQbnwWEHbs1
	 NO8dPxQaYN3YMBR13Mp92acOi0UpQMi19V0KUfnopwL9l89n+Ms3w0ltpPwbiUg0csQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798897878;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:X-Scanned-By:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Disposition;
	bh=DfwEGYxdI24mUwo3yEZ+b1/v2/fMkSZx1tgb9S12jIw=;
	b=GMMXgYFWYHTEzE96tmpwfWX+7MOzn9FgfS7h8McQsceToiZWsVS9ChqlBK8c1noMcrUo
	 l1bNu8ePg9mRvyTXIOBeELSvf0WVrQYWutbOseAiGtEFxoPqgL4Lx6HrrnsDU76j/eZlo
	 6MgBE4spVPsxhyPg14U276+S34mNskRlgXKdq4YnZPKsSze2BurkXngM843yJ8+ZrjFCz
	 ynsInKinm7VCStbkc8Mq1S7cSQQMkwt1WQqEgQzsFAnW5fght4SofRmpL/3y/xppVSjuX
	 1DJ/FpTH9dqE1sW3xMpPycbJ5ANE6TUAAn+Eym5FiXkquQ5K0nCAY7dl7WDxIWg5G7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AusKzHEW;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51113606A31F
	for <linux-sparse@vger.kernel.org>; Sat,  2 Jan 2027 13:51:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51113606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AusKzHEW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798897876;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
	bh=DfwEGYxdI24mUwo3yEZ+b1/v2/fMkSZx1tgb9S12jIw=;
	b=AusKzHEWydPWj78N9fVDeyY+TKfA9Hpt7Foooivh+cSoP0IORC+TWm4HH6mL+b4u3ojMis
	TONtbAAD8z3eLKLKPnUAA6NprkYoH12c6FyOKWyO3s9ssYp5fpTd73bgdMe8zTpq+tHHf4
	XhOG8JDTbsb7tjq0USoHdFsU3hCME2k=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-135-kIqnLZR8NGeYD8RJ3NKTQg-1; Sat,
 2 Jan 2027 13:51:12 +0000
X-MC-Unique: kIqnLZR8NGeYD8RJ3NKTQg-1
X-Mimecast-MFC-AGG-ID: kIqnLZR8NGeYD8RJ3NKTQg_1798897871
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 1E0F6195608D;
	Sat,  2 Jan 2027 13:51:11 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id 0BD541804707;
	Sat,  2 Jan 2027 13:51:09 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Sat,  2 Jan 2027 14:51:10 +0100 (CET)
Date: Sat, 2 Jan 2027 14:51:08 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Bart Van Assche <bvanassche@acm.org>
Cc: Alexey Gladkov <legion@kernel.org>, linux-sparse@vger.kernel.org
Subject: [PATCH 00/12] misc fixes/improvements
Message-ID: <azkAzG97N9x6JEue@redhat.com>
X-Mailing-List: linux-sparse@vger.kernel.org
List-Id: <linux-sparse.vger.kernel.org>
List-Post: <mailto:linux-sparse@vger.kernel.org>
List-Help: <mailto:linux-sparse+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sparse+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sparse+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sparse+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 9jEIktR6gaNlcVdop8YbmnUy8Vo2QLMpAgdfwIAqJpU_1798897871
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi,

I already sent these patches (originally based on commit 37156835),
but they were ignored while the project was inactive.

Now that sparse is maintained again, I have gathered and rebased them
on top of 28d5bf99a88e ("ci: Cross-check C23 validation tests against CC").

Please consider them for inclusion. I alos plan to rebase and send more
changes next week.

Note on AI assistance: dissect.c has changed significantly since
commit 37156835, so I used Claude to help resolve conflicts while
rebasing patches 05/12, 06/12, and 09/12. So I've added the
the Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com> tag to
those commits.

Oleg.
---

 dissect.c                                         |  66 ++++++----
 expression.c                                      |   1 +
 expression.h                                      |   1 +
 parse.c                                           |   4 +
 pre-process.c                                     |   9 +-
 semind.c                                          |   3 +
 symbol.h                                          |   1 +
 test-dissect.c                                    |  61 +++++----
 validation/bitwise-array-size-macro.c             |  26 ++--
 validation/bitwise-fouled-type-difference.c       |   8 +-
 validation/bitwise-typedef-invalid-redecl.c       |   8 +-
 validation/bitwise-typedef-typeof-composite.c     |   4 +-
 validation/c23-auto-error.c                       |   2 +-
 validation/c23-bool-error.c                       |   6 +-
 validation/c23-constexpr-error.c                  |   2 +-
 validation/c23-constexpr-qualifiers-typedef.c     |   2 +-
 validation/c23-constexpr-vla-deferred-mutable.c   |   2 +-
 validation/c23-constexpr-vla-probe-err.c          |   4 +-
 validation/c23-keywords-error.c                   |   8 +-
 validation/c23-nullptr-error.c                    |   2 +-
 validation/c23-variadic-error.c                   |   2 +-
 validation/dissect-member-anon-cycle.c            |  10 +-
 validation/dup-defs-local.c                       |   4 +-
 validation/extern-redecl-block-include.c          |  16 +--
 validation/extern-redecl-block-typeof-after.c     |   4 +-
 validation/extern-redecl-block.c                  |  64 +++++-----
 validation/extern-redecl-include-inline-as.c      |   8 +-
 validation/extern-redecl-multi-tu-unused-inline.c |   4 +-
 validation/function-redecl.c                      |  16 +--
 validation/kr-typeof-proto.c                      |   4 +-
 validation/parsing/attr-cleanup.c                 |   2 +-
 validation/redecl-address-space-mismatch.c        |  12 +-
 validation/reexam-post-attr-offsetof.c            |   6 +-
 validation/reserved.c                             | 144 +++++++++++-----------
 validation/sizeof-void.c                          |   2 +-
 35 files changed, 278 insertions(+), 240 deletions(-)

