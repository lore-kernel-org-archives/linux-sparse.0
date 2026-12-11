Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797007000;
	b=M8EQVH29Mf7+iAnWRPGgkrCuZO9lsllXmk4OBtdWz8htFs3HIpT3K/y2gLAfriUwPwmL
	 f0WczyP1X5EwkP/tVC2SCfunfvgIRCcC3ibeN6D/YohnpQi63uQBIK+dAr0WG6vVNaDuL
	 KuynLZ1Y5izvWRbjpzxrWQGwSIwElWBqgrMQ9v4J7NmB7auDy5uLicCylMcCn3HkiS6dB
	 vSArylW/4USe9BbA4qnsltIWhhS+g2dyvWW+MVpSNVjZTZFFFh9g5B9nv3p+oBw+fA4/l
	 7weDQc6NHVwQZsO5qq0vop1dhfAF9oMFNGBRmvlFX4dEbVcHVVzcY+zdeWdjDt0Ueew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xmGUDDmZgpvdsMEAPgkzUH/cHNqIai4t52wg2XjbXoY=;
	b=vbjOcncFTQZOnA9egivmoddGfEOhrEu9PmDxkzceK4dwMaodJ1VsiJCnQ+CjT5ECYK7r
	 HRuZzDSMk7jjemebCax/W2ocwTw4l0b+UZYFS733Ucqy0044B4IcSQVbHdLrapfll+enH
	 1llImiW0JLZca1BAU9ozGDP0Xkkokb0T+bGIuY+KpUPI7QwL3zOdiI0SDSnzbvtF9cXXx
	 1tnPwOV76lAryXARICPeBCk1n4xcby+pegcXy++oTlPkVr2KPro6KwUvZSR/uQVnGvH0n
	 44pQiqY1LYr+DCHrZqu0X5bK5vSYOXhFrbFRFVXhcbbEn6UnO7hmQjlHyoeGJc75Vxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xp5ZTJ+U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62610606A31A
	for <linux-sparse@vger.kernel.org>; Fri, 11 Dec 2026 16:36:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62610606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xp5ZTJ+U
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so1112562c88.0
        for <linux-sparse@vger.kernel.org>; Fri, 11 Dec 2026 08:36:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797006999; cv=none;
        d=google.com; s=arc-20260327;
        b=onYCMPf4AUWQBoBvg2HL4bRkRv8kJPC15HasWvBD/Lwc2vy18j0gNcNKG0/7TAeREw
         rzprVtfh24jHMZ5ojw0XH0dtLWlT97ApG/wTqKrmKn59u2Y3/cg7oSYHg2EJ9g/fEJdW
         WS6UFQfiUD9iaiWkaGxaJQHTZHBAamQveIlOVeCNrdc9HDExWG1/RZvbX5NMaFLC1F9/
         iYp8BH65VjXLZaCbd9U2MbEy5WRtLBigx6kPjBZjP3biczfBy4b5mLfDve5d6FAk/VJV
         pjqa3H+ctAG0m8YSjaSWdBUq6JVOl4rYg1V0NoE2+KgQ8vaC5ApC9v9mjRr1x7XlxQOv
         sq5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xmGUDDmZgpvdsMEAPgkzUH/cHNqIai4t52wg2XjbXoY=;
        fh=9gIoLPsrU4QnGsuC5IvScIR9eXYsvYCsOxgiysi97fA=;
        b=RH7DJ2b2BIAVeI6p7xF6LoEilVT6/MhEp7tqKLN7PlYKVOdSMgZJWBkeKN9ZXhKKba
         ct6A2Gs5YXieNUq8BwjKxCCzUlN5S4ZZeN9407er1KcMSe986SjSM3dUkCoDlk11XhAE
         kpaOsK1tlpk8PfvQYpOlB/I5qAQ+pEvNY/hXWik0GGfn2bgpYMC0wmozMJuTlYvZ3e48
         H/TsWtvsrwNPjZiS0ZP5OkaDIqB71w/e6YGgY63o4YwYgbhDirIsdnFb5mNrTiRoNsXz
         YTM1Rd/4P7aAs38wTGGcnnIMKnzpByZCXRa7RzjYzlSdznWPRMcnXyHjjwF2IAP4qtA/
         DXhQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006999; x=1797611799; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xmGUDDmZgpvdsMEAPgkzUH/cHNqIai4t52wg2XjbXoY=;
        b=xp5ZTJ+ULgcbLNs7mHzUmIzXPeZfolPAlB8VtAvdLGD7chQixAa+wysz5EIGpHgYsi
         2LvOzZEKIt6N2atjFhbASIWRBJ9/9RHsC/Kww3VyBL/vD/FeUdDpNbPBfkddSpKBRi+b
         Qysnt+40ZgbNHehYevCpAsP5hWF8TGcmMuYSD34fDJ/3oFIswmJUuhD8eBQ7xvjHZ4F7
         9HOZ1vEMwPnKz7Tfl5hVPccakMkKD8Mm/McK40pABuOjvoRV1cTaeM5ffTLsxVBxaGkA
         r4AKMGr9k2xkX+XzllQYXOT9iRRKOtwqusJbpvIzkNr6Qaw9zZqAI93OrYOVUGRnVvuv
         UMPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006999; x=1797611799;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xmGUDDmZgpvdsMEAPgkzUH/cHNqIai4t52wg2XjbXoY=;
        b=TlR2czh6jpVkCDYJR+/v4ydNu6WqI70/tkUmGVD+W61QPynWit4yUsn+k5W6ndorEQ
         rPPobeyfwen7sWVT8dMVu4le8MKWbKvbJBJKRPlQ5cuUnfv6qnLA3iPwDZ3rm5HqDjv8
         hnPPXby5Y7+sowPa4NZNMRTfBtQcWY2fx35o0Ui8jGNi+mU1HKrAN2z0M2X/H/l5SIsG
         KspUZFQQk1s2yJCKO2IrlsSsQ2QwWjr5g+R8gcvccpVBk+z4tX/lTkiXqwjZcKAWxkSz
         oRhS3H9yJM9HuYkL9JRgTX9sHQiuRUZ45o7x/v6efQ6WKdwFUPvdJEJuEkuKzO5e9QPF
         TYZw==
X-Forwarded-Encrypted: i=1; AL+hErEEBKkNPv34WmS6iVILGuJ3nrsQ8bA2pVhR6cGvQyhZOcMSqT8AFHtZZ2Szlp7bRf2vDGcmAR7l2WClO4s=@vger.kernel.org
X-Gm-Message-State: APuU4Z/fl1qBBo/1hDhrM1WAL0FH8RHCx/nqUrpcW7PqvbCTI21wJH1v
	XwzONTaNW3GYbvFdlv02g3RfjkfF6wqkR0QAhO0trJx0CnU5rg4JO0aAzyNPeBWmcJpchx3cQdA
	s0SSGXHkzhOrWwJFRzzSwhAeJj7BFhdo=
X-Gm-Gg: AZFdTZcrxVtqfruULtm94V/bKrU7o2rfAZv19J5to8FxM/J4nOi4yRBqHy/jOR6yt0v
	bZOmwtxVjBtl/dHcreg6wkkvhWXVYe587rMwAfKuLF6xmduOGa6cEgKyyp8Wiaoj5N1aMbkPnhR
	8GgS6BqrS+AY42dlavOd00G3GUyvj0cBosT/TilCLzzsh7dpcsobWCgL2MANhBLjd8XpdonZhz2
	CbNxigjUgUbmRHFX8pzETpcRfPo5Aohh4YtbMdqGJN2XjS3Su2TGAuNAqwky+VjKZLLOKw5NOgo
	qef6S/SKV61rO5TJRr6/4wKAWWXBDK28iV/ts+qMtAegNN1j88Qap/Scrjq9A9ciZ7yEqUtTG46
	lcADcY637D8UOd1Qu1DHPgRkIbmUQSjX629P5Kploqxh/H+KmoyIdR492uL86YBPNgemSveEdu4
	Zd9cf10XgAWCE7Cp+l4R9blOwC49pM
X-Received: by 2002:a05:701b:464a:b0:1b2:3497:5998 with SMTP id
 a92af1059eb24-1b614e006c9mr2375859c88.36.1797006999325; Fri, 11 Dec 2026
 08:36:39 -0800 (PST)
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
 <8a2c69ff-3133-42b9-a03c-1ab4ec1bebed@acm.org>
In-Reply-To: <8a2c69ff-3133-42b9-a03c-1ab4ec1bebed@acm.org>
From: Mateusz Guzik <mjguzik@gmail.com>
Date: Fri, 11 Dec 2026 17:36:28 +0100
X-Gm-Features: Aa3M54qfOBJ0_q1vmyxN9GgfCc60rmGNWc7A-xtDtdO5gQ6RH3R17QACBrpxfv8
Message-ID: <CAGudoHEPOTn0avWc65wyAe7G-L4aB6UH_c1fLh=wNAt9SgCWCQ@mail.gmail.com>
Subject: Re: [PATCH] fs: fix sparse warnings in fs/filesystems.c
To: Bart Van Assche <bvanassche@acm.org>
Cc: Christoph Hellwig <hch@infradead.org>, brauner@kernel.org, viro@zeniv.linux.org.uk, 
	jack@suse.cz, linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	kernel test robot <lkp@intel.com>, linux-sparse@vger.kernel.org, 
	Linus Torvalds <torvalds@linux-foundation.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 5:34=E2=80=AFPM Bart Van Assche <bvanassche@acm.org=
> wrote:
>
> On 12/11/26 7:41 AM, Christoph Hellwig wrote:
> > On Sun, Dec 06, 2026 at 10:44:28PM +0100, Mateusz Guzik wrote:
> >> Fixes: 36b3306779ea ("fs: cache the string generated by reading /proc/=
filesystems")
> >> Reported-by: kernel test robot <lkp@intel.com>
> >> Closes: https://lore.kernel.org/oe-kbuild-all/20261205021350.CpVtXk0E-=
lkp@intel.com/
> >> Signed-off-by: Mateusz Guzik <mjguzik@gmail.com>
> >> ---
> >>   fs/filesystems.c | 5 +++--
> >>   1 file changed, 3 insertions(+), 2 deletions(-)
> >>
> >> diff --git a/fs/filesystems.c b/fs/filesystems.c
> >> index a09f4fd95ac0..319fd02e1667 100644
> >> --- a/fs/filesystems.c
> >> +++ b/fs/filesystems.c
> >> @@ -247,7 +247,7 @@ static void invalidate_filesystems_string(void)
> >>
> >>      lockdep_assert_held_write(&file_systems_lock);
> >>      file_systems_gen++;
> >> -    old =3D rcu_replace_pointer(file_systems_string, NULL,
> >> +    old =3D rcu_replace_pointer(file_systems_string, (struct file_sys=
tems_string *)NULL,
> >
> > What version of sparse warns here?  I've got v0.6.5-rc1 here, and it
> > does not while it sees the other one.  And casting NULL pointers is
> > so nonsensical that even if sparse warned, we should rather fix sparse.
> The Linux kernel test robot uses the sparse master branch and that
> branch is ahead of v0.6.5-rc1. While adding C23 support in sparse a
> regression was introduced - sparse no longer handles typeof((void *)0)
> correctly. I have a fix ready and plan to publish it later today.

Ok, cool.

I'll submit a v2 afterwards with this bit removed. Alternatively
perhaps Christian would be kind of enough to whack it from the diff.
