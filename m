Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797941207;
	b=0hstcXcnDWgAAHVHoICzOrgTcDjWym2VxoectCvCdXYojSdsI3+qGnO6XqjYjjtGfIPI
	 4xPtTe72cgPBndoD1ww1a45cutfppjkFmfnZk1YOoP9LGk8QpBJjfMRKKloJ9VDG1Tprl
	 VFmiJ6qlySLRsxBUp+wzk70ezUHD3kXUiAPCeUu2wC73vpKWH+QQVw6zitRs+8LhkWQ6b
	 4yJX1ohpGU93N/i0Ugq2iqFARiGaKGpgRnkaEfb1Ay/qjxfseD0dHMcsDsBp7nHXgj9X+
	 pVilCH9zL2Mvkw/Rilq0vDn4ttCuSX+E/H/4Eaz7zDGoibRYNQcX/toEWKz/ALwi9KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797941207;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=WeziSOW53L7wJe1HtnBMz4E3DzAu51c8ahbPSP9UTFI=;
	b=TavVmNrxqx4yn6beXWLWvyQfsDB4B6uwGzxZHVcufTwda9nomcuCMoYsgqJlo5TbJNBE
	 7OY6F+haY7aS0+MIcV1aOyWIsIaq9YioSLwSl1y5nCPKKLC11atx+9asb6qqosDpDszmX
	 iclg+zoGHKevj3ud8LsRTX2UnpWeiTbKnh1lBYbblO92ylXPWVWVhL4QF93HAJZG2pVPW
	 SLrJwKmUjaOjDrnR52DolBWX6UH4u6Jg0sc+0Rj7OA8qlPWIyX3pGeutwTpVYUTH3WTV1
	 KPr1DnXPi1MpDd5zUx8JBpLGf3LxL7SIjmDNuOcRArIzPFReYILqSbAatzWLFUt+AGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uCTWBGbN;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 467E6606A31A
	for <linux-sparse@vger.kernel.org>; Tue, 22 Dec 2026 12:06:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 467E6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uCTWBGbN
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4eb2bb4c578so517119f8f.0
        for <linux-sparse@vger.kernel.org>; Tue, 22 Dec 2026 04:06:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797941205; x=1798546005; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WeziSOW53L7wJe1HtnBMz4E3DzAu51c8ahbPSP9UTFI=;
        b=uCTWBGbN6bFLWxMIKn7UedIXttB1DZHIW/xJxRcL3yPknWQzrM4DRRetxMZl6WjU3X
         fdcowkGNSVK8ydPuzlaJaK7gL1wogl5kJa7s1X4394kNDhRpizUATm1QT3yrBFAUGIc9
         +YMgcNDJa204qtLzS7GtLT+3r3g99qlRGZBIuu3pgU8US5BSbZIq/xEd/UCymj733tuc
         C3H306joeRD4JFWqA67memwb8ez1herO4KMX79VJNBhO/TmF3BYAoNQt6otoAHePnxdx
         fYdw17COk0E0+/itylmHJcRg4IHxcrYx87dYDB5kI8Og6jIcx1NrmunBz2ArUFeWYf0J
         2CWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797941205; x=1798546005;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WeziSOW53L7wJe1HtnBMz4E3DzAu51c8ahbPSP9UTFI=;
        b=mL5s+7XNLbcwvRWSM13hpgSFkkAPuR22KyILxsksH5Zl0UuvMix5TMxUZZAa34DShf
         dVqvnTOP7jsItihjoM6C+z14+sb+65qQkWNWbWcMICl+2xGpFCK4RCV2RS6L2qptiWqa
         nawpErGC2Sivd+xnE+KayGQf8zmBB5OnjOGVv/GuXr0dKcxrzO73TnemQGvm7zLtMD1y
         m+10HdqoeYaDRusosclB7rkPfxjoasksMA15F5Yd6dD5ExgHxVQ2wHROeBx2mQozVXmB
         oPy6liqytkDh3mSe5AOAYCwvgaf82ZhGYj2kCt7reP1QtZgROYTB3UTkwminKxmglryq
         nH7Q==
X-Gm-Message-State: AB4q+uHCIIK/eKXVrpdYalHOGPVYWtT6MB12rpRffjfy87h4RcXmzGyX
	yJDbQE0nlrcg/1sjTFi+vvBF4EnhHnIrgZbb4Jl7r9k4wwcjF1V5xhuwYgRnAL+CEZSVdw==
X-Gm-Gg: AZFdTZcfJgTJoc4LpQtNcd8jY94cU02VgisFjLIQBdHJq/JYtwNku6Ed4DdjjO3Qwtp
	F5Pp+RjhUyFRmmhzHVxozq5DU1+K9uAGm7ZBxLp72q0jFLwKs4Ukvtp3ejKL2FIOAtXFP7HnyKR
	4E3Wl/RbagGK/VE/KPaSf48TZPsa4ljjTO6P8l5PY57RWU2ixAG9yA9krFkxsjXqILTcvVzMEIP
	fZcCGUuXZ8071RqJazHfdLSiO5upz0ZxucnV9BxYuPyN2E8DvkqAUr5gKSrzvrsYV/mm1XSQ6/+
	oEdz9Z60Brzo+MQgcI7kHlygFwRu4wq59CuIiHOkVw0Ea2vNosMEzoDebhLiTgUVsVh7Zqgen/l
	P1trCE9TJLCrZEeeDcuNRkLwT1cHNMI4g/lwz9S+ArbWFZt7jm3HrBWQmSGUbQP0hi+zuHy2eVK
	N+UAtZuyzvxb5RHGY22ynM739MA7UAgUWLX/ooxj1D97uqKtr0/NR2HaWEuhILp+x4FsMsn+TRo
	V6fqcBQ1VRyaopV7JgnYE+1Od5GWQd58rx9Rw3biQLLul4kZR+963AsvkjCN8BWvkDyyLQ/PDWl
	5Gq2mECvpKhCDCLAUvSRiWZKdTo//942ds1/TwI3XL6aszdDgW/wsqzt7/8LLaltlsKIg1puVJT
	6yGWpjP53Cv+wY0zvM93lt9VfGheX/+JBroHbymQ9Uh/YO8ZeJOdfTiGj2ZPkVwRa3NBP5aCoCO
	bO0h+fHV3qzWlu
X-Received: by 2002:a05:6000:4b07:b0:4ed:3542:562c with SMTP id ffacd0b85a97d-4effb7a702fmr3895983f8f.3.1797941205370;
        Tue, 22 Dec 2026 04:06:45 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff5baad8fsm7714074f8f.34.2026.12.22.04.06.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:06:44 -0800 (PST)
Date: Tue, 22 Dec 2026 15:06:41 +0300
From: Dan Carpenter <error27@gmail.com>
To: Bart Van Assche <bvanassche@acm.org>, Al Viro <viro@zeniv.linux.org.uk>
Cc: linux-sparse@vger.kernel.org, chriscli@google.com,
	torvalds@linux-foundation.org, zxh@xh-zhang.com,
	ben.dooks@codethink.co.uk, dan.carpenter@linaro.org,
	rf@opensource.cirrus.com
Subject: Re: [PATCH 01/21] split copy() into "need to copy" and "can move in
 place" cases
Message-ID: <aypn0W2WxnWDUEYY@stanley.mountain>
References: <20260316065622.GA607739@ZenIV>
 <20260316070415.768839-1-viro@zeniv.linux.org.uk>
X-Mailing-List: linux-sparse@vger.kernel.org
List-Id: <linux-sparse.vger.kernel.org>
List-Post: <mailto:linux-sparse@vger.kernel.org>
List-Help: <mailto:linux-sparse+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sparse+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sparse+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sparse+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20260316070415.768839-1-viro@zeniv.linux.org.uk>

Hi Bart,

Al wrote this series to add __VA_OPT__ support.
https://lore.kernel.org/all/20260316070415.768839-1-viro@zeniv.linux.org.uk/

Do you think this is something you will merge?

regards,
dan carpenter

On Mon, Mar 16, 2026 at 07:03:55AM +0000, Al Viro wrote:
> For one thing, rechecking the flag on each iteration of a loop is rather
> silly, especially when there's very little in common between the "copy"
> and "move" cases and the loop is pretty hot.
> 
> For another, it's better to have the counter-related logics lifted
> into substitute().
> 
> Signed-off-by: Al Viro <viro@zeniv.linux.org.uk>
> ---
>  pre-process.c | 25 ++++++++++++++++++-------
>  1 file changed, 18 insertions(+), 7 deletions(-)
> 
> diff --git a/pre-process.c b/pre-process.c
> index 4e322855..ae493dc2 100644
> --- a/pre-process.c
> +++ b/pre-process.c
> @@ -598,15 +598,23 @@ static struct token *dup_token(const struct token *token, struct position *strea
>  	return alloc;	
>  }
>  
> -static struct token **copy(struct token **where, struct token *list, int *count)
> +static struct token **move_into(struct token **where, struct token *list)
> +{
> +	*where = list;
> +	while (!eof_token(list)) {
> +		if (token_type(list) == TOKEN_IDENT && list->ident->tainted)
> +			list->pos.noexpand = 1;
> +		where = &list->next;
> +		list = *where;
> +	}
> +	return where;
> +}
> +
> +static struct token **copy(struct token **where, struct token *list)
>  {
> -	int need_copy = --*count;
>  	while (!eof_token(list)) {
>  		struct token *token;
> -		if (need_copy)
> -			token = dup_token(list, &list->pos);
> -		else
> -			token = list;
> +		token = dup_token(list, &list->pos);
>  		if (token_type(token) == TOKEN_IDENT && token->ident->tainted)
>  			token->pos.noexpand = 1;
>  		*where = token;
> @@ -698,7 +706,10 @@ static struct token **substitute(struct token **list, const struct token *body,
>  				continue;
>  			}
>  		copy_arg:
> -			tail = copy(&added, arg, count);
> +			if (!--*count)
> +				tail = move_into(&added, arg);
> +			else
> +				tail = copy(&added, arg);
>  			added->pos.newline = body->pos.newline;
>  			added->pos.whitespace = body->pos.whitespace;
>  			break;
> -- 
> 2.47.3
> 
