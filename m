Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723847;
	b=hb6zhfWagi7WKQPZoYCIJ6+3h0HnEs6x9PY1ign4UxC4huGkzddYoV/hwN0+VTSKxIvE
	 hY0jGTK7Djr/liVRS6AXydcV46MyI/SQJFe4BoC17K9d+RwQyb1+IMs8F/dpJgyB8eDwP
	 3RC9V26nZi6iCMg9a60gxlvCTVdziiqg4OyNdlpZdoW2kcwFFyys0k0R4FqhJ8OQcd81L
	 hxEM8XglfQDIst4BaoMHL4THfCxB8pGULR2EmX9e/PQEcpvp3WOoYPrgq7w6JIVztMjJT
	 Eedi0QS3xFtM+hRnU20UQBPvZIXgxsa84Dml8gbujDzMvaiDatZP9MJozU1/Upks2UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723847;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=tHSjbtj1WeUZpJ8zDhmoIm29NlmUB3LntixX5f1OllU=;
	b=YlCilhJIaPq3bRr2tFMSdUepfxMq9x1GfTscZbPEXhCMrBGeWINcgaSDNtF+jracEYjB
	 GjOeCC7wMp96M4ivB81FZQnbXDJW86JY+j6TENKo5s6r+E/004exNR+GIiVbFtmUNT5B+
	 IplB7zNT+eApPJC22y4OM3wnMbmKBed5qxkupqZOnvPwkdWoNfJd0+G4VouQOQpLIGSGI
	 nH3KHav9RGIAYZWgp7OSl7RIWeRux/HbA61EvBzm/OZ2LIeON6by8RDdUm+0Et8k5vClw
	 AAtIMvWiCfeEm0QxDp0FuYm3ZXqhIk8oDH+sdEwloJQyYdydPEFN+2RRX1HHoy5za3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.51
Received: from mail-ua1-f51.google.com (mail-ua1-f51.google.com [209.85.222.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DC77606A687
	for <linux-sparse@vger.kernel.org>; Tue,  8 Dec 2026 09:57:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DC77606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ua1-f51.google.com with SMTP id a1e0cc1a2514c-99e81f5ec91so2260410241.2
        for <linux-sparse@vger.kernel.org>; Tue, 08 Dec 2026 01:57:26 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796723846; x=1797328646;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tHSjbtj1WeUZpJ8zDhmoIm29NlmUB3LntixX5f1OllU=;
        b=xyLVTlTdoQqUHDKvNtVycPdY5C6D50bIOlLylWDue6jWTKoF07UkkEE3DebGutWPc7
         qecSk0/VsaF5I/IbUsEexxhkqwjamNkzlUSObF3gB59OScIxjSYvpbcQOkkgb5AdtoVS
         SNLEwHGmNiG1T32rMtriLEenDfUCofWXsY/atMpti3u7he0z1w5t7Uo/TUs4Kz0iVDtj
         4VSV81j9laKq2j4XQ2Yb38g/ssozVU7y86wOoYrNzx0hCfuXtXexMeFevva7g9Ho4sfw
         viUpeIxylxHA2V7DwwUgX8PmZNKRVZdqVlCcddG9GEgh914ofAi/B7ekxMfubvuzrBck
         obKg==
X-Forwarded-Encrypted: i=1; AL+hErFvBxQPDv1qsHcWwXsADRJ0SHfNp3L4ByMRKTWX6SPQSXWuZt2Jecs4AA20bhTmqbImxIElZmrQb7mtI1o=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5dC8v3jsI3mZ+z8wW0Bn0Xd8MjdxWYi6T966k2AsEu5jbcr/W
	KHzMneZ9JfiTz6Ml1hRmNfO64sC+oZ9f4FIG7pbYgbMhdx5Tu+xPeBUASq2sFquU
X-Gm-Gg: AZFdTZdVCARmgsi4qMhjOQY7yao1pL2N/awB8WW7GudiyKiPEB/SekSC0SWSPB4+1gn
	4YFQwy/nTu4S4ieAU6K4Ap9HMzcUTGu+4Hef/M6AL8lvE9Z5Y8IUbsKqyjYmCKIMeEd/8Xa+27G
	NmJx3HIPgptpfxOLW3oJmrjcPZIA9mADSG4rIpETc5Iw0qQcUY+VRNlzQs0JMdlonatpsi8HxYF
	YPIfgcz2RwFbIy98kyyzs/FM46b+3UI+FxzOIeqiGS0xILWfUrcFsXRkl9KvS1ntwLErMk4ZuvP
	+PXWiIHiebEI0Xn5hlU4LYERjKYNjdHmMlVnRB4ehToxl8WrxYtJdHujMW8d7g3pcQqtipX0JI7
	QB50WmCtkHjq1kVu45zF2WclAFlBVe2efVEZl17uoQ2isxK5jVKOM/yYHtXyESdg7N1QcLnl3Ya
	VNj7kaemBxItp4497Iat2Tl1U7b+TYeNN2gqi5T6vQDcMnvpVbM8ha+LqKCYhpmAoS8htkVfNzH
	UtIo6u+6peGUXFZKvmAPNXRqIKgRUhoGrfE2upI+ZEB4DCSv9hCRZp0aKjT8fKsOeoAWuwj/8Oy
	gFlF9xHUv2mp5dRKWRgLkQDyKACNHq8F5L+IkqEwzGplX4W2q8Zq3GVvahn71tZDlrJx1A==
X-Received: by 2002:a05:6122:e230:b0:5f0:3964:5bf6 with SMTP id 71dfb90a1353d-5f039645c53mr5273974e0c.14.1796723845977;
        Tue, 08 Dec 2026 01:57:25 -0800 (PST)
Received: from mail-vk1-f172.google.com (mail-vk1-f172.google.com. [209.85.221.172])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f03fbbaf79sm2184030e0c.7.2026.12.08.01.57.25
        for <linux-sparse@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 01:57:25 -0800 (PST)
Received: by mail-vk1-f172.google.com with SMTP id 71dfb90a1353d-5f04aa0b54fso255379e0c.3
        for <linux-sparse@vger.kernel.org>; Tue, 08 Dec 2026 01:57:25 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGgKS7ct0RkyTbRWAGr45u8TkvpBz/XVTwXRYdHSjKTP9TstI4S1/YQxFod57BU8b7V1pZHtGt+Uq5agF8=@vger.kernel.org
X-Received: by 2002:a05:6122:1d4f:b0:5ec:4653:2431 with SMTP id
 71dfb90a1353d-5f01d0dcc72mr12915086e0c.15.1796723845271; Tue, 08 Dec 2026
 01:57:25 -0800 (PST)
X-Mailing-List: linux-sparse@vger.kernel.org
List-Id: <linux-sparse.vger.kernel.org>
List-Post: <mailto:linux-sparse@vger.kernel.org>
List-Help: <mailto:linux-sparse+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sparse+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sparse+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sparse+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203094248.DcCJc6HG-lkp@intel.com>
In-Reply-To: <20261203094248.DcCJc6HG-lkp@intel.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Tue, 8 Dec 2026 10:57:14 +0100
X-Gmail-Original-Message-ID: <CAMuHMdVKPxRiNJLDj31wUxDTgsTRxkXwp0nsB+cagpQ+S6G_YA@mail.gmail.com>
X-Gm-Features: Aa3M54rxSNxFWHie2ullaON0bKrsQSffD2M0cav6m4cqTDF8I50b6w2WmEnaEe0
Message-ID: <CAMuHMdVKPxRiNJLDj31wUxDTgsTRxkXwp0nsB+cagpQ+S6G_YA@mail.gmail.com>
Subject: Re: sound/soc/codecs/cs35l56.c:1018:10: sparse: sparse: Initializer
 entry defined twice
To: kernel test robot <lkp@intel.com>
Cc: Richard Fitzgerald <rf@opensource.cirrus.com>, oe-kbuild-all@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Mark Brown <broonie@kernel.org>, 
	Takashi Iwai <tiwai@suse.de>, Chris Li <sparse@chrisli.org>, linux-sparse@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

CC sparse

On Thu, 3 Dec 2026 at 09:47, kernel test robot <lkp@intel.com> wrote:
> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
> head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
> commit: 191a27faf53edf9e9101901e402bfee49c44073c ASoC: cs35l56: Create debugfs files for factory calibration
> date:   1 year, 1 month ago
> config: m68k-randconfig-r2302-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203094248.DcCJc6HG-lkp@intel.com/config)
> compiler: m68k-linux-gcc (GCC) 10.5.0
> sparse: v0.6.5-rc1-94-g0d159c10
> reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203094248.DcCJc6HG-lkp@intel.com/reproduce)
>
> If you fix the issue in a separate patch/commit (i.e. not just a new version of
> the same patch/commit), kindly add following tags
> | Fixes: 191a27faf53e ("ASoC: cs35l56: Create debugfs files for factory calibration")
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20261203094248.DcCJc6HG-lkp@intel.com/
>
> sparse warnings: (new ones prefixed by >>)
> >> sound/soc/codecs/cs35l56.c:1018:10: sparse: sparse: Initializer entry defined twice
>    sound/soc/codecs/cs35l56.c:1021:10: sparse:   also defined here
>
> vim +1018 sound/soc/codecs/cs35l56.c
>
>   1013
>   1014  static const struct cs35l56_cal_debugfs_fops cs35l56_cal_debugfs_fops = {
>   1015          .calibrate = {
>   1016                  .write = cs35l56_debugfs_calibrate_write,
>   1017          },
> > 1018          .cal_temperature = {
>   1019                  .write = cs35l56_debugfs_cal_temperature_write,
>   1020          },
>   1021          .cal_data = {
>   1022                  .read = cs35l56_debugfs_cal_data_read,
>   1023                  .write = cs35l56_debugfs_cal_data_write,
>   1024          },
>   1025  };
>   1026

Recently I've seen several report of this kind. All of them look bogus
to me.

I tried to reproduce this one, but couldn't.
My sparse is v0.6.5-rc1 (Ubuntu 24.04LTS), while the reproducer script
says v0.6.5-rc1-94-g0d159c10.

Is this a sparse bug? Something else?
Thanks!

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
