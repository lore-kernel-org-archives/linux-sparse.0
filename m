Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006391;
	b=B4CMSuFnNB6VTrIAbe5RZzbQEDA65q9hTU8zKr4aernB+roZIq3ro5cYNq1IOi7RR79q
	 WxUfJkWecVycUqXvxC7vL8beQ6XqEzXbstlirprwp/H1A0X87qX2rJ7Snz2sNhnAUoCen
	 a1/N6d32KKO+B1Ka0RyEkBtnKdtlfHGP8081aCxrryRb/7P1fDudkfUh2SN7pSLiu3woL
	 HOmHRlqOGSkFhjiCUGrQy3zGTiABQfOHLbacki6xhPAwoNf0gHyUcTJzXrrYboHCGDSEi
	 lEIEOCxxo0VYEL/iwXXEpWIsn3io6ZrXTi2Um8v7wYyQ4B+xAeREoyct+IsdArJCgRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=CfC1lPEETyAhDLFoltewn6k7wOdQOtzoZHnFWdOdUcs=;
	b=3STuHh4yQjoPatBBKv9oZ6cMAILCB6fpgVItzf1chjN5q/hw8BBgN4wLAVCTu789T++S
	 jwnCDOiw7Erizr/PQtSdXUbGc5+lXkXdkh5b9zM8oi9khf8QJ16A9Y1X5y4LaWAdbs3C5
	 pwGvdPCokPENq4A0xn0WYmYMdUSCQB5/8D3Y8yxIgqkbtnwTloekfr9sqQMyt0cejZ4iX
	 R9RLOiJZREj8JEVYrIRqGIp6CxgZbgu0G9IJUcm7x48qiD1GAmAIY0OtB6UwBM0NP7X/Z
	 RDCxUZXQkBNx5FjHCny24MhjYtuu+oSiJ5OswOqOdlSVBHn03rW4+XhyASKeKK2Mzeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=iGYhTHet;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07253606A33C
	for <linux-sparse@vger.kernel.org>; Fri, 11 Dec 2026 16:26:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07253606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=iGYhTHet
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c55410acdb0so172083166b.1
        for <linux-sparse@vger.kernel.org>; Fri, 11 Dec 2026 08:26:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797006388; x=1797611188; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CfC1lPEETyAhDLFoltewn6k7wOdQOtzoZHnFWdOdUcs=;
        b=iGYhTHetYbJQe4AQqPeP4mOQeeZnBiwomDSuKaCYKzVrV3Xp6deJ+CyY9A+j6j+m5L
         uf3RtkXf7+S+hxu2VAqrALjjetyC4Ui4EsQ8J5PhaBFaGbbVRxcIe3VO6Jqmc3MzTOAQ
         Xi85fChFYd0xDvN48jquPXNDSHb7r5INbxvQo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006388; x=1797611188;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CfC1lPEETyAhDLFoltewn6k7wOdQOtzoZHnFWdOdUcs=;
        b=V8TdtQpDeztnndVPzaeL9czAMVlptV49Us/VbHOdLj7iTNQuTFZHaoXwur+1i8N50w
         uLIsxhPPLCjw4Se8OiVGXXkTWE58uY+C0U1qBYHd/6yd/le5YLkSnDRb0CF3k+rb4ypu
         qluV7dIo3Iw+tKYp24jMnZcFsDkO6xp2r/8lKhWbk9P2BxO3se2tt3T5a4vpT6JYkwAS
         45C6G3Ge0ieWrvY7oOh9DR+0IHBlLA7s/20P8FoJVc7Y78TX/UlhMA9xYiTxhS5LqrkP
         1Ojue6oleXYluK8wSUyE+omJWwhS0RjpmiPpoHZ1wv7HAba+A5+/3N29+3xJN/rD7jnX
         bWNg==
X-Forwarded-Encrypted: i=1; AL+hErGKmg65Z4VgcL6sXeEPo1CsZu3YzBUAFsfVlThYgLzc7L/8Yumd23yPk4YcZGWCFHqzh+Dms9OukDguip0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8M2X8i7+cVatFuTi/D2jtiMaACB8uBknfjV3pt/0DLajAjzGLH
	JZ70q6hFN4p434ZbS/g0rNyvitmGQJWQ8ZTe6vIrTtUmsSWTzsnL2Qzs1VKcdQmaLOgw/pHSxOH
	6Kr80txw=
X-Gm-Gg: AZFdTZdtUJstb+Lzlg95MJIb/DQp9sBOOVOyijuLs74d5asOwwT4o54RiXKmwlFNCJN
	VaNTNqcVJSs/2PQrA6fxSJLMRwXgVOx7rU9kz2OuiwTTYfFLQqcy/8tIpcmEyO97vtbhiMJyoNG
	j26KVhK1cp00kWQwNxqDTFeUGn/sS5XbspajppOwMYKsbjN9/En0mo3cBp97Fsdla3VTgD9ngfi
	wmkjXabrmLMl4b8WYNr3DN+5cgyicASbWdds6ZfhPcWWThNdPoJ/kkJmBsuFz7x7mPJRp7ZjeWw
	ZqxKv/oKMVnf0aRecPH9BpetHz/LvCYsDVzGlauMsMN97qAVkSVNitbLJwhI29ns8nzGbSdP1hn
	FVFoXwn+ONVACCZpAswhkHVR26H6lt8jgPfifKLWfFqWg5md/gIzoBoQAZl1NCgEuL3Jv4DN5Hx
	x24aY5icS/M1lehSfSdMIgaftiqlHHue7vxWQxk396HG9tMRJAesV+VtX1rEEXkn2RzXXqks6sp
	RXNvRTlMFdwXOVBoAQ8BKsH6nzfaUG69OGvTgI8IUKLEf9ooHbfRanK153ZNsDSmfq2x3dND9bE
	FZfNnCdToqdLvDKr9KVrKBnGaIuUy2ZEW5QO2yfzcGxr/85FttOE5ZLEj/ctVdRtjkWKyXnQYtT
	hr5g=
X-Received: by 2002:a17:907:c1e:b0:c52:75a6:1640 with SMTP id a640c23a62f3a-c55d11a6441mr230402166b.36.1797006388164;
        Fri, 11 Dec 2026 08:26:28 -0800 (PST)
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com. [209.85.218.48])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0656a80sm96829066b.8.2026.12.11.08.26.27
        for <linux-sparse@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 08:26:27 -0800 (PST)
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c55410acdb0so172080766b.1
        for <linux-sparse@vger.kernel.org>; Fri, 11 Dec 2026 08:26:27 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG0I7e6xNw+l7HYUL4P1F/hGUkzA4owzAmygGcVZI4XbVi+ANZ9jJs+mmrM80QCPTIhzZDLKb5pczUzF40=@vger.kernel.org
X-Received: by 2002:a17:907:c1c:b0:c55:9ab9:970a with SMTP id
 a640c23a62f3a-c55d111120cmr231258166b.16.1797006387361; Fri, 11 Dec 2026
 08:26:27 -0800 (PST)
X-Mailing-List: linux-sparse@vger.kernel.org
List-Id: <linux-sparse.vger.kernel.org>
List-Post: <mailto:linux-sparse@vger.kernel.org>
List-Help: <mailto:linux-sparse+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sparse+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sparse+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sparse+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206214429.50817-1-mjguzik@gmail.com> <axwZuFe_PVDj22yi@infradead.org>
In-Reply-To: <axwZuFe_PVDj22yi@infradead.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Fri, 11 Dec 2026 08:26:09 -0800
X-Gmail-Original-Message-ID: <CAHk-=wh1V+3FDjOK58CSXz1L6usLSQe8BVAtK3e_z5GjcsjNhw@mail.gmail.com>
X-Gm-Features: Aa3M54q4ohDeBhqtbC8e8CqZpre8dVxW6eZxHNs70MoDIT1u9NWh-w1A9WkYXWI
Message-ID: <CAHk-=wh1V+3FDjOK58CSXz1L6usLSQe8BVAtK3e_z5GjcsjNhw@mail.gmail.com>
Subject: Re: [PATCH] fs: fix sparse warnings in fs/filesystems.c
To: Christoph Hellwig <hch@infradead.org>
Cc: Mateusz Guzik <mjguzik@gmail.com>, brauner@kernel.org, viro@zeniv.linux.org.uk, 
	jack@suse.cz, linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	kernel test robot <lkp@intel.com>, linux-sparse@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, 11 Dec 2026 at 07:41, Christoph Hellwig <hch@infradead.org> wrote:
>
> On Sun, Dec 06, 2026 at 10:44:28PM +0100, Mateusz Guzik wrote:
> > --- a/fs/filesystems.c
> > +++ b/fs/filesystems.c
> > @@ -247,7 +247,7 @@ static void invalidate_filesystems_string(void)
> >
> >       lockdep_assert_held_write(&file_systems_lock);
> >       file_systems_gen++;
> > -     old = rcu_replace_pointer(file_systems_string, NULL,
> > +     old = rcu_replace_pointer(file_systems_string, (struct file_systems_string *)NULL,
>
> What version of sparse warns here?  I've got v0.6.5-rc1 here, and it
> does not while it sees the other one.  And casting NULL pointers is
> so nonsensical that even if sparse warned, we should rather fix sparse.

Yes, if sparse warns for that,it's clearly a sparse bug.

We should *not* add casts to NULL. We aren't some hot C++ garbage.

               Linus
