Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797004278;
	b=0icX8P42piAXICfDaCO1NFciL13MMmaYb4601xOeDIcDgOAzMGUDUN2qiqjTEtAD6L87
	 K7OV43ndf72nfA9oa2PksqKMaKo45ytg29RtZ0kO/aZroAGWS0G6CYUZlr52rGfaf8pcL
	 f2EwncHeh4OGCGO5grgT0/DYJDWPl7UWeG37fL6KUnQGcKcusVdBZcHeQEmVX+6C2RnOl
	 lEixk7l3hhhYqLHVrgauw67023XAh6EotlT4jb9xpblbOIeU8VIaf4HbO0IAiuPvEC+Dh
	 /izKXDgf4TNaBinOTDAX2YmTExhfjeN0ipeStvbM2xmjIjMQRUgig9asLY07/bjhn3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004278;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OCfHgt+kp56282BRv5JsPVZY1CQw++IBK8Ati3s7JdM=;
	b=XAh4ce9Dj4tmgpCzq0fvEsuv1tisd/islgSBSlgMID81/HWs+J2GXTc3gR8BgYQe45NK
	 joY4iEV3rFGaDtozJAuOTQDPDbnzYTQsWU0T7H9udpoGob5qyVRLAQZbJZDmwY/AcjFtn
	 VIzX5f6FFToomqy+myg8AnRDrrjDbsumjxfYOFKrxND0hVhn0WqjNYy53YtIWRnfmxuwT
	 YvxGaNarhE3JK2ueGHYFJ1s2elpOv5BFD4qDorGV0oczLbfFAs/oPBz9VEg4KFQX4pYTP
	 PEu7uWcWVZSxT0fM3vOrtyqMF5RXjsKd9qG9FzlCXQste307WJ+J7w0CKlqdJ0xvb3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q+nwdPPt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8CAC606A325
	for <linux-sparse@vger.kernel.org>; Fri, 11 Dec 2026 15:51:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8CAC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q+nwdPPt
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-15ea896ddc8so1427377c88.0
        for <linux-sparse@vger.kernel.org>; Fri, 11 Dec 2026 07:51:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797004277; cv=none;
        d=google.com; s=arc-20260327;
        b=V/4w+NEqiYfPuf5Vl4V83SuOBkqb+/WedcNAJxIedJ8ekMvcE8vX/hYaU1OZE/aRZs
         iqTMGzOEqcwDVCIOkbCLIi0BAQKKmwEmGjRKKnokRq5eJLkKrXUyJe64A+J0GkPG/vJO
         pPrh+gL39OEsdNCa8q+b4T8Iji/ItFdQrhgOnrrIb5nhoem/Hoby5SvjrcTFFy+Rd5By
         UHJlKJkjwHhZgLs/c6eLdslmCgaJINvarILqikUmgawkn2MO4JNzh9Afp2Pu237pDvFW
         WRyQBAlA9AB1pv7/WCjeay4L66LRBrwCoFiKZrxXzJWNSZUVr1frbW710bkp5HFsk3he
         /zPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OCfHgt+kp56282BRv5JsPVZY1CQw++IBK8Ati3s7JdM=;
        fh=qBLpqCqzakxJ4Rj7/i27THdnT8ElaF+PBRx642700qE=;
        b=So5oUahr9Wj5vcIuHevVe5F0Hcq6uHFc+/rgGhCVJtXQFlsmOHDizwgE2aKR3sOsF6
         1WN5Ing4o0cwnu2GyB9hMCb7RssdEg/u5sXpEgIVp+MRdtEpuKLC1KPtcGMq5JalJD8h
         ZpsrLrR6yYKwPO6YYcgUoy3ymb8oQ09KoaEYKt82WAtvuzmb78Qsn9VdEOc7ioe6x/4T
         YeUkU3juPGGfzZghWvOp8dEy1egMr7jrpL4rhttZfIlYyRaVgLVCRt0pTmlBexj0uqX7
         dXpm02CVl+pCAhIWrP/BNQivaJoiMk4NeYkvxox6X7Toova5exVyeF1AIx5tNk+PJJWx
         Kc7g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797004277; x=1797609077; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OCfHgt+kp56282BRv5JsPVZY1CQw++IBK8Ati3s7JdM=;
        b=Q+nwdPPtVFUlAEXG6Agrkqkj5KXj2Z2tdTCyd5X8Ms96USNtlIfNFlZmPuypWWb5Jp
         e8fjq4LbnvK8CLo9pt49YJwiVBopoqc7e0NrPyqPyMar8vjoykjA9M6zs3KvxYot7g3Q
         GZbkKcgO0ej6igm4fbNHGcfYtcBApYcVjJNOA8cwriSnUOgQFxN9UgbDVm+BE43lCpZY
         vtum6K9is2lzlYB1W6GFnyOjUazZHKl1W26TVafGjswRbGjVw8+a0lbgcoYNJvRbUPuB
         GWbHVwYZ7HwC4lbvRphGB3gqA2FpxJAM6O0e+rLSWJZR8NWASBAdvLX9DI8QO41dXxWW
         QJog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797004277; x=1797609077;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OCfHgt+kp56282BRv5JsPVZY1CQw++IBK8Ati3s7JdM=;
        b=nvWcJ2v05dJFdOpIkWcj55q3XOC/0jHXdYVSpOipQq3kLx20aiEkg+eEwWVXPP6Vev
         GCusp9cj6CyjCRgy19pJmNAHH8K2p9x6ehKYAG5bqoge2xxfrlCi5x5eBwPH5YzigTxC
         IIA+iRMvTV7eAOE4Ce93Jb9EYdXWCWB2I3RnlfKx9twpH700jEYNxlcvYaNbg3/4MPqw
         RM5ovuHkpQk6pHEoGjVRzPi6m+fVyfEI97qRLQcfhqsbdRIkgZC2cZjZTQGNEC14odhl
         4seqARe7SF3tqshv9YFYy1hE8dcpasMIVD98fUF5Y3e9Rm2TXIRfjXR5Na5ubqsmhsBk
         xBUA==
X-Forwarded-Encrypted: i=1; AL+hErGQsr0BMvrxIUYPIbCYvUwS6LEp2CB8KWU8jbYn8c7k6reEBKlPmWTi3u9PcaLj1Z335PmVhl0U73QC4mI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Jp+HKGd/UZHeHV9bZsFXIiIeX0Y6JaUkPOsa3z+rUMyDXthj5
	LZr5QTDDpLjPYua1PdvfUBB/Dw4u/CAF9rL+YbnWZstKtDWyq1gokDGeHjGDADhYN2fyVintMEd
	aeIj6jy1lj77T48FxRASFgLSYH3jr0zs=
X-Gm-Gg: AZFdTZdHCyMHAeThsH+BkJPS/PdbifguXzZUT+lWJoCDDQPcfnYvoaVwpJEiEumLH12
	DZoNVG/r1G1VUXYzAwLgSoq5NDJPxk27kkY1vcIKH5TZ8+gjWaTFwUrQc69loxyHRtpLMTPUrXw
	t4zbEEhmFBwtkcOtG2J7+Ws+1RqkeDXbTCDGcMrg9VtdYOxpbMBpYJQL0sDcE4pSvu9UsWExMVj
	lYdB2emmzu0E1/5HKgS0vCUwH+cuuEpO5RfhQs9KFAF8ElmYRDmV/M6OJxpwHxZHuzA2L5PBYyn
	2u60xbcmvl7LKGSycV0bcbAxqNf8oNMqRSFG5UJmmTMF5FcuGo+axi64rfcLoUiu4q2p3hUx6gA
	QC2J+KvG+kvAl5IZhSgx72hD/S1q9kn27ocvGW43zZj1n+LnICRdZjSlYUw/EFRMVfR9fNjo+nh
	l1jd0yaZJZSR+B4lDmOzE16zYzE/1S
X-Received: by 2002:a05:701b:2301:b0:1a3:87c8:7efc with SMTP id
 a92af1059eb24-1b614e0c5f0mr2225491c88.39.1797004276735; Fri, 11 Dec 2026
 07:51:16 -0800 (PST)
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
From: Mateusz Guzik <mjguzik@gmail.com>
Date: Fri, 11 Dec 2026 16:51:04 +0100
X-Gm-Features: Aa3M54p24R5t2gpwly9pvLid9pWiUEwggfwp9SyeoluCkaFlZdcu3fsXGPAZPGM
Message-ID: <CAGudoHGZw_sqrnUaq-+iE5b1hNtTWGALfbCgZiJR4M5Wa85rOQ@mail.gmail.com>
Subject: Re: [PATCH] fs: fix sparse warnings in fs/filesystems.c
To: Christoph Hellwig <hch@infradead.org>
Cc: brauner@kernel.org, viro@zeniv.linux.org.uk, jack@suse.cz, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	kernel test robot <lkp@intel.com>, linux-sparse@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 4:41=E2=80=AFPM Christoph Hellwig <hch@infradead.or=
g> wrote:
>
> On Sun, Dec 06, 2026 at 10:44:28PM +0100, Mateusz Guzik wrote:
> > Fixes: 36b3306779ea ("fs: cache the string generated by reading /proc/f=
ilesystems")
> > Reported-by: kernel test robot <lkp@intel.com>
> > Closes: https://lore.kernel.org/oe-kbuild-all/20261205021350.CpVtXk0E-l=
kp@intel.com/
> > Signed-off-by: Mateusz Guzik <mjguzik@gmail.com>
> > ---
> >  fs/filesystems.c | 5 +++--
> >  1 file changed, 3 insertions(+), 2 deletions(-)
> >
> > diff --git a/fs/filesystems.c b/fs/filesystems.c
> > index a09f4fd95ac0..319fd02e1667 100644
> > --- a/fs/filesystems.c
> > +++ b/fs/filesystems.c
> > @@ -247,7 +247,7 @@ static void invalidate_filesystems_string(void)
> >
> >       lockdep_assert_held_write(&file_systems_lock);
> >       file_systems_gen++;
> > -     old =3D rcu_replace_pointer(file_systems_string, NULL,
> > +     old =3D rcu_replace_pointer(file_systems_string, (struct file_sys=
tems_string *)NULL,
>
> What version of sparse warns here?  I've got v0.6.5-rc1 here, and it
> does not while it sees the other one.  And casting NULL pointers is
> so nonsensical that even if sparse warned, we should rather fix sparse.
>

I used top of master, at the time:

commit 0d159c10fe7d2c1478a399b8f842757a8ba4b87b (HEAD -> master,
origin/master, origin/HEAD)
Author: Bart Van Assche <bvanassche@acm.org>
Date:   Sat Oct 3 10:59:53 2026 -0700

    ci: Add Linux kernel GitHub Actions workflow and build script

> We also have lots of other rcu_replace_pointer(, x, NULL, ..) calles
> that all seems fine..
