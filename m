Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006853;
	b=1pL0heOWz18WCUppFL5+s4DjuUmErD/pjxirlNnC2+rH6/ec9YJKykSlrxUdGLOz1LgS
	 ZmAXob/vqvy66a6hU9Mel8LNiIYgUz76GqOQ+5sE5KD9zmAJRWeimLUCFG67ybGYmnvaX
	 La6XdV5fbGdHtgobMgYupib07r/wDcLr00xGXBEWOe/fQi86m8i0dzaru5Vef11KvNcUa
	 IQ8pSFb3x7Mw8HUUomVeL7TFcR1g9+PfLy4enTMau6gew4JQANvA4SgMu4BEI6ULU1Ogt
	 /evEQsvEt8DuUadXZiBuxfkZ7uwynG6ASaOdbJITNgYZ9/Ezv98vWq0lFMQ2f7TusrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006853;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=DtY0SgD/bwUNRtjFMTT1UWU0JCvt+hob9ztlT7m4j5w=;
	b=IG6YG+Qny85tAIFUNkI5qmKrguwJoe801LOTAcHD3RNiNnigfiKrK+4Liwo+lj99jcG9
	 qFMlrzlp7L45HlN8yOmuzTHv/bBp2lZcyNjQ63KGr9CB9NRMhGv5M0QJCYnPqcvcw+net
	 7Z0mCr555EMRQYN3OpZSbOHM+N0/9Z5gvw/+rFu8I99Q15xwwoDXIOxiVqM5EMbfhYy9L
	 mE8GiC+JU6dSqcV0bX9h7PPDeEOWh6xZf9VAnaHXVXWHiFNWhLRGo0i3MF54KzWnKLtrT
	 5D0BW98vph46Go3UObRaVjK/U/ai95MMiplPfIMUJ1sOV/A2XXvE02ATzLMfZCqC1eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=JD3HeCdD;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1440F606A31A;
	Fri, 11 Dec 2026 16:34:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1440F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=JD3HeCdD
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jmFX43gWvz1XMYJL;
	Fri, 11 Dec 2026 16:34:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1797006848; x=1799598849; bh=DtY0SgD/bwUNRtjFMTT1UWU0
	JCvt+hob9ztlT7m4j5w=; b=JD3HeCdDksj9pPydxOGHAYvt7dOGO9Z0711eSPXk
	wfNAHRyApvTOsabwXBsUWuKvpWCoXRie9oA63xMhq4lVkEw0VVx13eO5nQ1o9j0G
	Et+TY9F0xeD7jmMwj+IFpRycJVEcDw4ZxXsMT82NijGmkbTyBQ1P2sHFgLNZ7iqH
	8vihwvAnLMIJawJ6apH9ngFO2cfGtJUGOegR49oP2EadK4wjCEYxX7K9Sm++6uK3
	9oDT9IxW5GrLeLhWW8g0VpYhTHTqrEp+L+Fz6ZYSEuot2rZfVD6JqHDqTN0a6Ika
	1uJddYqfhi6/7VqCS/nlXon2dRI59Jr4IL3o1hS7o+ZOZA==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id 0RsmcSFEzwaK; Fri, 11 Dec 2026 16:34:08 +0000 (UTC)
Received: from [100.80.227.187] (unknown [104.135.182.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jmFX039q7z1XMYJK;
	Fri, 11 Dec 2026 16:34:08 +0000 (UTC)
Message-ID: <8a2c69ff-3133-42b9-a03c-1ab4ec1bebed@acm.org>
Date: Fri, 11 Dec 2026 08:34:07 -0800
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
Subject: Re: [PATCH] fs: fix sparse warnings in fs/filesystems.c
To: Christoph Hellwig <hch@infradead.org>, Mateusz Guzik <mjguzik@gmail.com>
Cc: brauner@kernel.org, viro@zeniv.linux.org.uk, jack@suse.cz,
 linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 kernel test robot <lkp@intel.com>, linux-sparse@vger.kernel.org,
 Linus Torvalds <torvalds@linux-foundation.org>
References: <20261206214429.50817-1-mjguzik@gmail.com>
 <axwZuFe_PVDj22yi@infradead.org>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <axwZuFe_PVDj22yi@infradead.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 7:41 AM, Christoph Hellwig wrote:
> On Sun, Dec 06, 2026 at 10:44:28PM +0100, Mateusz Guzik wrote:
>> Fixes: 36b3306779ea ("fs: cache the string generated by reading /proc/filesystems")
>> Reported-by: kernel test robot <lkp@intel.com>
>> Closes: https://lore.kernel.org/oe-kbuild-all/20261205021350.CpVtXk0E-lkp@intel.com/
>> Signed-off-by: Mateusz Guzik <mjguzik@gmail.com>
>> ---
>>   fs/filesystems.c | 5 +++--
>>   1 file changed, 3 insertions(+), 2 deletions(-)
>>
>> diff --git a/fs/filesystems.c b/fs/filesystems.c
>> index a09f4fd95ac0..319fd02e1667 100644
>> --- a/fs/filesystems.c
>> +++ b/fs/filesystems.c
>> @@ -247,7 +247,7 @@ static void invalidate_filesystems_string(void)
>>   
>>   	lockdep_assert_held_write(&file_systems_lock);
>>   	file_systems_gen++;
>> -	old = rcu_replace_pointer(file_systems_string, NULL,
>> +	old = rcu_replace_pointer(file_systems_string, (struct file_systems_string *)NULL,
> 
> What version of sparse warns here?  I've got v0.6.5-rc1 here, and it
> does not while it sees the other one.  And casting NULL pointers is
> so nonsensical that even if sparse warned, we should rather fix sparse.
The Linux kernel test robot uses the sparse master branch and that
branch is ahead of v0.6.5-rc1. While adding C23 support in sparse a
regression was introduced - sparse no longer handles typeof((void *)0)
correctly. I have a fix ready and plan to publish it later today.

Thanks,

Bart.
