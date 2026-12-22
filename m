Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797950063;
	b=cbleTVvDmZ1xkDKiahXDGQZii5JbXFvDcknrUAg4/wiHM7rp9Ro0eswi9GT5LFRNlNFg
	 yVUy96XtU036AFXx9RUdYWnJV6F/6Nc3st49Yoz4GyKD+PvG8MmCiM71xl0E+urMWWoFI
	 U+NuILrv2ZQ4hmzN4ttP1a7hvgrTRkXss/fIlzepM0ADxkIPXaKFt4hbESkC+mlotqTA9
	 M4x5GLsRr3cwdmDkl0vkTwzfHL1tVhzyKXZvtKzyEwTckJImBQG6OoYcAByYGNPPo/AE+
	 H17tZyFen+3SlcdGY1R5069/coIvxRm1KlUbd1MMvupQiVeYILshuSzChpJngPwALzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950063;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=vST+RHscmARgCNR5r3uJtPhGRAEm635kjnDYEDUEOqI=;
	b=iBP1maHGae4sRP5PC0lkKVBf/tludt5PH/K7UAcNjthINcU54FaBDFk8AezE/dEtrelh
	 0ZF1PEJThdMHRVrkz5onTwCrh75oPw4IJlK38eg2nlhPkgeKY15Pfjr8tK18t8q1OCbM9
	 Vy0cJZwWBC/MCD3xTBlT0BoXX2muPqtRBh2bT9Gi1MfLjSqemSsxZW/CCAdASgxZ/qc2v
	 OSBZb6lGS+6gfpkcXQJDIn8i4rSHG2dyn6mUDmaI4h7Um54CU7AkiwvgtaWzC4z9xBLNj
	 NQ/nL0GArUa2d0po8Jua2JdjmHNZoniCUXUL/cm1pKAkU2kAK4ExxLRpxCf+/TcSOCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=1es6xmLZ;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6260E606A31A
	for <linux-sparse@vger.kernel.org>; Tue, 22 Dec 2026 14:34:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6260E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=1es6xmLZ
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jtyLc3qFPzlfvpW;
	Tue, 22 Dec 2026 14:34:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1797950053; x=1800542054; bh=vST+RHscmARgCNR5r3uJtPhG
	RAEm635kjnDYEDUEOqI=; b=1es6xmLZpauzYmYdL0hOJb6a6sD8OeMaNOfD9urs
	4WG86HeDVdbW/ixEVDrKYErYjLFcvPC4um9fvtuyuBUztitMeDBd8N30dCRDiXRd
	xCb/ueqLZkb4Y4EfZE3EY8xiVhegRvYKyS35G8g24gyFBxbHBZfw+1W6Q0oneKCM
	sjAyLTFqwXXmwPSAYmH9yBpb7X9wu2r0xZFVuSwyukS78WSIuKpTBgv7swDn+LVO
	S0UFWIM8HiyWJZaihlC1OWu5R/X3Rp+O+NVXWcvrOafB/uzR2etGzQEaddlI4NIO
	+0vdIdf0qdFNyYM+YlZ2W3FPuaiIHZo+mthCZyNE62fxzA==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id MVR0yWc5GJHJ; Tue, 22 Dec 2026 14:34:13 +0000 (UTC)
Received: from [192.168.51.14] (c-24-6-239-25.hsd1.ca.comcast.net [24.6.239.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jtyLY37MFzlfvpH;
	Tue, 22 Dec 2026 14:34:13 +0000 (UTC)
Message-ID: <2e9cfd92-0c76-4c52-b8dc-06c17765ee89@acm.org>
Date: Tue, 22 Dec 2026 06:34:12 -0800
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
Subject: Re: [PATCH 01/21] split copy() into "need to copy" and "can move in
 place" cases
To: Dan Carpenter <error27@gmail.com>, Al Viro <viro@zeniv.linux.org.uk>
Cc: linux-sparse@vger.kernel.org, chriscli@google.com,
 torvalds@linux-foundation.org, zxh@xh-zhang.com, ben.dooks@codethink.co.uk,
 dan.carpenter@linaro.org, rf@opensource.cirrus.com
References: <20260316065622.GA607739@ZenIV>
 <20260316070415.768839-1-viro@zeniv.linux.org.uk>
 <aypn0W2WxnWDUEYY@stanley.mountain>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <aypn0W2WxnWDUEYY@stanley.mountain>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/22/26 4:06 AM, Dan Carpenter wrote:
> Al wrote this series to add __VA_OPT__ support.
> https://lore.kernel.org/all/20260316070415.768839-1-viro@zeniv.linux.org.uk/
> 
> Do you think this is something you will merge?
Hi Dan,

That email thread was posted before I subscribed to the sparse mailing
list. I hadn't noticed that thread yet.

Please take a look at this commit on the master branch from October 2:
149ed8771353 ("preprocessor: Add support for __VA_OPT__").

Thanks,

Bart.
