Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798917911;
	b=MCDC7Jw/hFvZeJBL5qrAvM+3SFECP1NYy8U8zuUP7cb/U2ToZytOIAIs9y0NccxINhIc
	 FVPPs5QkF7gcRv+O86h+hd9SSTnQVyggj205HfWIm9+zqM5YSJf5yTl8oPROVGhkgifdE
	 YLCEtNAgWvJEq8ZKpjnYv0VtziStMFJBKqz8adE1drEpwtn1W9Dja/nGleQwWmwne0YaH
	 Okk12yIlyRhMGs1095DrzoaixQ6SZbh7G969wAT451bm1hy8YSWqy6UON64yaPHmWHySn
	 +M5nZcwPRaKvUgB0FhWRBH6i75gPHEDz6ZF9gD8/euU6X3VQRN3+wuNCPGjfE9RO0lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798917911;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:In-Reply-To:X-Scanned-By:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Disposition;
	bh=8JoqHI4V0oYcznhyRcrBRwbDlSmvsONgCTEtNZkjZdI=;
	b=MjHpv/JZFzN2M1Pms90SG6+oLgaR1hoYNIv8PneGrtmExbTUhJvMz0U2kgdU0FTuwIjq
	 NPdbWAg2zmDzl4SH05CfjA6KjYw9gJ0kLjxNg05I5h4EM6c9veTOKcqB1WGv4ZOAc7ehQ
	 vawQMZ3T2lqOFKd6YpiWuIKN2W2ks3rZfkdjJ+siDwiTbKviKlFEuR4rdZ4S5QQP7I5AD
	 ohM0CL2eqi9wtd/fA+kHhx7yo2eK/HvtfVVeWqMoGjem3N3AgImR45LoTKKB/iJ0UUDc/
	 s/fAFk/j0hpdiMNwweQ90iZS+t8FslNXBX8ePTi/kw+4aX5MX00z5Z+v7j951AOpYSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="LxUc2s/2";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AC44606A31F
	for <linux-sparse@vger.kernel.org>; Sat,  2 Jan 2027 19:25:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AC44606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LxUc2s/2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798917909;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=8JoqHI4V0oYcznhyRcrBRwbDlSmvsONgCTEtNZkjZdI=;
	b=LxUc2s/2FmTGqgdmI/nRByfEmhY8YvMoYHKicuJOBNWTHv8ULfOX2XJDIMQ1xC/XSsyYLW
	qkaZRSpJQQ+tZYTXONMFtVadQEceIQRM0Q5Y2pQ+ejCJiMZ3dDHXNTRTietVKHO17xvSQO
	J+fgEQlfRfh3yt0mt6/PURY3Umg3I2Y=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-386-PPVEtTE4P4aKo1c07GvGYQ-1; Sat,
 2 Jan 2027 19:25:07 +0000
X-MC-Unique: PPVEtTE4P4aKo1c07GvGYQ-1
X-Mimecast-MFC-AGG-ID: PPVEtTE4P4aKo1c07GvGYQ_1798917906
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 1235C1800476;
	Sat,  2 Jan 2027 19:25:06 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id D7CDC18005BD;
	Sat,  2 Jan 2027 19:25:04 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Sat,  2 Jan 2027 20:25:05 +0100 (CET)
Date: Sat, 2 Jan 2027 20:25:03 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Bart Van Assche <bvanassche@acm.org>
Cc: Alexey Gladkov <legion@kernel.org>, linux-sparse@vger.kernel.org
Subject: Re: [PATCH 00/12] misc fixes/improvements
Message-ID: <azlPDz5re3E2RCTr@redhat.com>
References: <azkAzG97N9x6JEue@redhat.com>
 <c2a61b14-c626-47c0-ae58-4344009d0a84@acm.org>
X-Mailing-List: linux-sparse@vger.kernel.org
List-Id: <linux-sparse.vger.kernel.org>
List-Post: <mailto:linux-sparse@vger.kernel.org>
List-Help: <mailto:linux-sparse+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sparse+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sparse+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sparse+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <c2a61b14-c626-47c0-ae58-4344009d0a84@acm.org>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: upEu4FrHKPkuCD1iA5ek4T68jslfkLtq9BnndgK_tS0_1798917906
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi Bart,

On 01/02, Bart Van Assche wrote:
>
> Thanks for reviving and rebasing these patches. Please take a look at
> the feedback below, which has been generated by an LLM.

[...snip...]

Thank you!

I'll try to understand this feedback and address the concerns, but most
probably not before the next weekend...

Meanwhile, let me send another short series on top of this one right now,
at least for the early review.

Oleg.

