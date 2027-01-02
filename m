Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798918051;
	b=qnA+BT6fp+GD/VoLb7GSg81yvzVBnVyoiHlQzEdKYGt0/ksNvEo970mLE0H9/JmtaJCr
	 VFuM9A7uarPcn+o/IESkQQacF2X2otrvye8xg3n0nxIgkLiWgCQNlC16T9gCAmZ0DvzF7
	 zs7uZiaKy+d+wNTXgX8C6wqj2DhpscebdvXfo1UUHpil2d0/tOWLRL3B1soYHQ+GQDu+f
	 9MgKXZzye6ZL2xy8X7+Hoqco8xP2LUy4l8ulWTa9BZTEksutHDJJQcgbwaStZK53rf3Ia
	 OjlZRa2Lk9XDYy8k3RX8uqWIxz9fEX1+Z6FpZ/ibRor4fx3PLuECuIFyBbueF7Le3Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798918051;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:X-Scanned-By:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Disposition;
	bh=WVNhJrJRUX61wwykTMEZ849wW6wewq7Dxsguh7oLNzY=;
	b=IYVlY0x+StKQ0i+TRm0kOti2wG39Uyz8sCrU6Guvc+y7vUqMnorthdBWKjqRffxSiPXR
	 5tNbNWP9+DJ8hjlfV4dmFZ3Q/hLa29wLtGLX+bzugsjAx5sGpJRzHS704pqxdyvVOl4ks
	 HIxIfG/KapbxpKPTTPigDzr+1s/HGE8dO9BjFWyawf32GB2yrIyNh7+ug3Jif7NHWHTn2
	 K7u3+0U0Cfrfj/OmeXnz5wxo6R0yZefq+8DKf2dD1z/BLUIPZaic5Wf6kBZAk5HfRYSvb
	 bYH5KhJcx7WXwukA50Yf6fgW2GyFHD1y9TarV8Wt+X1PRAvmxemoI0frb79C2PzzDYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JI6doJA0;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96D30606A31F
	for <linux-sparse@vger.kernel.org>; Sat,  2 Jan 2027 19:27:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96D30606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JI6doJA0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798918049;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
	bh=WVNhJrJRUX61wwykTMEZ849wW6wewq7Dxsguh7oLNzY=;
	b=JI6doJA0Nwo48K44VQBkoCuK6GibsFQXuU0TjD5YIXRxapNl6MFH2fyiM72hVMX4KYJsip
	Ie/wpxQRWDONlew8Jr07cfRdDOEYbengUJaJs0G0eJVJ79xFQz3qLxi/dB2N2g8mptwTMY
	ARvlCU+mfgcA4lqqREJCq1Kvqy524dw=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-249-ZNL6kJT7PtG1aM_3MGfaCg-1; Sat,
 2 Jan 2027 19:27:25 +0000
X-MC-Unique: ZNL6kJT7PtG1aM_3MGfaCg-1
X-Mimecast-MFC-AGG-ID: ZNL6kJT7PtG1aM_3MGfaCg_1798918044
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 362AA18004D8;
	Sat,  2 Jan 2027 19:27:24 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id 2753D3005377;
	Sat,  2 Jan 2027 19:27:22 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Sat,  2 Jan 2027 20:27:23 +0100 (CET)
Date: Sat, 2 Jan 2027 20:27:21 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Bart Van Assche <bvanassche@acm.org>
Cc: Alexey Gladkov <legion@kernel.org>, linux-sparse@vger.kernel.org
Subject: [PATCH 0/5] sparse/dissect: support unnamed struct/union members of
 named types
Message-ID: <azlPmZYXEPqhDmBp@redhat.com>
X-Mailing-List: linux-sparse@vger.kernel.org
List-Id: <linux-sparse.vger.kernel.org>
List-Post: <mailto:linux-sparse@vger.kernel.org>
List-Help: <mailto:linux-sparse+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sparse+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sparse+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sparse+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: cETocA-vOfLYGGU_swtmaclCbI_zqPWaLDaHliwgV3M_1798918044
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On top of

	[PATCH 00/12] misc fixes/improvements
	https://lore.kernel.org/all/azkAzG97N9x6JEue@redhat.com/

Again, the patches are old, just rebased. Claude helped to rebase
1/5 and 5/5, so I added the Co-Authored-By tag.

Oleg.
---

 dissect.c | 94 +++++++++++++++++++++++++++++++++++++++++----------------------
 1 file changed, 62 insertions(+), 32 deletions(-)

