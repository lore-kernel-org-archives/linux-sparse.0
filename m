Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797786044;
	b=2xbm30CeOXMWj+oW6bNh8jXU1AbHWREiHOKxJ6zOny3GErPvXmmHvAP+7KQKfcQvC2bH
	 g1hzic11nVXI0LgO72QNDfaXSARW8Iebv/XWWHzHXnwkFdBp64E3QUEZMmk3bIpOy2Rja
	 A0FECs7z7riPWvlVvSWp7Yfj8M620pggfUlAQJHh8SkBZimvjb0Zh51AexhOFXmllng4Q
	 /c19kqO94KrjPdusGIj+A9A+ySaSL4BJRYsXZY5+EUx3Uboz7fGHBkD6u0gIQhZTlnLgJ
	 ZDCDE0Z2MvIuKuf8+j+kAU/z1/d9reqkAV8vs/jP5+2Hx/Kb6Gux3eLUwyJ79/mjn9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797786044;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=9QyaD06uvQWI+ED3rXw/U7O1FruwdAlYHbXV2NUfkxE=;
	b=hAnFqB8h/AkJvKjMmgNhVeKVvMWltaFLv1AcTop6pv7T3eVnRngtKtEvwzv09qX5K8un
	 Yu0EnAL2YLg3QtnMCW4L9H2cvupFllsuTj8J9O6JPyNtsPGxFMqCXY95SeXwrSsFlWgxo
	 QVx+Mq2QoVZYi0s0TtF0A0QSbV5hfh7u91RCZY8EKPsDvVxZT8VoeYx9kmX+X5zYFyiCA
	 RYnrRq3AW9g4KBcTP+W7r5vtkhLPqJIleUKepd8ZTLMABK9OEOu5u2YG+ghyStdP34a5x
	 RuGP6PIeRV+hp8J+mq5lDslOYf3SYX0HOUHCWfA8KGZj3CtcCswuvtAV0psZGeA/qzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sjmn3Slm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7328C606A31A;
	Sun, 20 Dec 2026 17:00:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sjmn3Slm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AE4A1F000D9;
	Sun, 20 Dec 2026 17:00:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797786044;
	bh=9QyaD06uvQWI+ED3rXw/U7O1FruwdAlYHbXV2NUfkxE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Sjmn3SlmENjLzV7pMvuFHfJz6V3TbR/k0+/17bwfCToxWSL6iV0NYYT8wijVIsYro
	 YEsby2MtiIP9dsSB+bxpwU4spjg+W13VHd1UdaxjDL+7+wht2wUYS64/SY0kgW5sVz
	 WFTQ+iZvd+/XmpSXyEORJvbmDRYelqvTXoYRslEh8Kqfk4yUvfu7EbNsg94B7zN7aV
	 jl+YZ8fWvUFPpjopQduVjkpoz4QdgBfQktJLakDDj9sFnaiGB3/7G6WWJ+38ZMzAX8
	 MQiDK4QMruuXuOVBQcvljyaaFvU+tp0hqgriaot+KHvF0cVHg9t/LTsNn0IwsVYa5E
	 PNsJ9d5X2H+Ww==
Date: Sun, 20 Dec 2026 18:00:39 +0100
From: Alejandro Colomar <alx+linux-hardening@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>, 
	Chris Li <sparse@chrisli.org>, linux-sparse@vger.kernel.org
Cc: Alejandro Colomar <alx@kernel.org>, Kees Cook <kees@kernel.org>, 
	linux-hardening@vger.kernel.org, Andy Shevchenko <andy@kernel.org>
Subject: Re: [PATCH v1 0/2] Simplify implementation of strscpy()
Message-ID: <aygIZVKzfFvmOlvT@devuan>
References: <cover.1793712214.git.alx@kernel.org>
 <auoxn2Pe10D4HPKm@ashevche-desk.local>
 <auprDNQJl90tLBrQ@devuan>
X-Mailing-List: linux-sparse@vger.kernel.org
List-Id: <linux-sparse.vger.kernel.org>
List-Post: <mailto:linux-sparse@vger.kernel.org>
List-Help: <mailto:linux-sparse+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sparse+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sparse+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sparse+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="jwo32vl4wfdgaekn"
Content-Disposition: inline
In-Reply-To: <auprDNQJl90tLBrQ@devuan>


--jwo32vl4wfdgaekn
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-hardening@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>, 
	Chris Li <sparse@chrisli.org>, linux-sparse@vger.kernel.org
Cc: Alejandro Colomar <alx@kernel.org>, Kees Cook <kees@kernel.org>, 
	linux-hardening@vger.kernel.org, Andy Shevchenko <andy@kernel.org>
Subject: Re: [PATCH v1 0/2] Simplify implementation of strscpy()
Message-ID: <aygIZVKzfFvmOlvT@devuan>
References: <cover.1793712214.git.alx@kernel.org>
 <auoxn2Pe10D4HPKm@ashevche-desk.local>
 <auprDNQJl90tLBrQ@devuan>
MIME-Version: 1.0
In-Reply-To: <auprDNQJl90tLBrQ@devuan>

Hi Andy,

> Date: 2026-11-04 00:21:44+0100
> From: Alejandro Colomar <alx+linux-hardening@kernel.org>
>
> Hi Andy,
>=20
> > Date: 2026-11-03 21:10:23+0200
> > From: Andy Shevchenko <andriy.shevchenko@intel.com>
> >
> > On Tue, Nov 03, 2026 at 02:27:08PM +0100, Alejandro Colomar wrote:
> > >=20
> > > Here's a simpler implementation of the default arguments in strscpy(9=
).
> > > It avoids having to build concatenated names, the ignored '...' in
> > > __strscpy0, counting arguments, etc.  It's replaced by a quite simple
> > > macro that takes two arguments, and picks the last non-empty one.
> > >=20
> > > It requires a C23 feature, but it's supported as a GNU extension in
> > > GNU C11 mode, and was implemented a long time ago, so it should be fi=
ne.
> >=20
> > Yes and no.
> > See 551d44200152 ("default_gfp(): avoid using the "newfangled" __VA_OPT=
__ trick")
> > for the details.
>=20
> Hmmmm, so sparse is a problem.  DEFARG() cannot be implemented with
> ##__VA_ARGS__ (I believe), so I think this is frozen until sparse is
> improved to add support for __VA_OPT__.

I got some good news.  Gabriel Ravier showed me a way to implement this
without __VA_OPT__(), and in a way that I like even more: accepting the
'default' keyword.  I'll work on a revised patch.


Have a lovely night!
Alex

--=20
<https://www.alejandro-colomar.es>

--jwo32vl4wfdgaekn
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsoCbcACgkQ64mZXMKQ
wqm0FQ/+LNenDzX2a8uTHWxASkgxZDkKMgmthEQfcR+Vp1HF7s6Y3vYHqSaI3+Nf
vanZMhLRHbwv/h+0af4/M85KCRMW+In1YoxMl8nLQwitnvOizatLk1PZqm8SCnst
hadXXJ4U7nu4ntmAIUApbs/k7y31OmslOOh7o0SLWr0mZAPWJfSRyjdbF4tyZgq0
kghn/35brVvhQ0L/XAXAOaUx4aUAdJoZjiGI4ow2gCYtBr0nxrNSE/QsWCasJFSz
Sf1NJp47GedFzyNd4pAb7TGz4WEFXz8M02Z0/+bFt1ar9QCeWrgsRcyQC6HEOu7U
FUu5Li8Qy4xnGbpEACVc/00pLXwsha06jRtYLUfunagFom845KZxDgdA+RxZGlz7
uTYC+EGucZKrHB1kmySELalTCflHrF6C39NdWsbnlTfOlQfDDARFWixRSdkVzTfi
ljD2JNe3FgXt2TeMXcAUFdIoSXki88jKhECek0gL+90DjtJsdH/3mShalRvKFNJp
tEvtE2SMS9KKeCT5q967ISR2ZLSsukRCg20JBYSOyZMz5puGujK6bvj7S4KFAp67
vR1uvAnyR/Cr9Zdf3Y90G5BfLLOgfKa7sMlkCrXYMmIQ1qzFCOjSh4AGgCl0fWjd
fFYUIxvZTr0dhXBbEZEpq9JZsQ3eIsINWFCA3+FV8JznAjl//hI=
=QnAf
-----END PGP SIGNATURE-----

--jwo32vl4wfdgaekn--
