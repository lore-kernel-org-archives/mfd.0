Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796579288;
	b=Z69dngTUMOYsI+EFhBUGm4LTgaZt7+yCT97rfQAQnbH5z6JFHOuys7cwulO2/V6lqv24
	 kFX8s2mTPhCV7KRzxz5Q4BNEOCxC+eUSq7G8VLjuojlXpEHqwfZx+FmKxQ9qmq1xXquRq
	 PBkXNm7eanrsS/3bgaT5ZO0cbwHAAxpX7pnUJLA3CV4yNoooYgpmJ+G6S/dQqMzFt7NLC
	 xYCmjvIMCF2zhWEl0OztQeoefeQ4afaux5RxGtNquoQ4zzSX1lALBgxScHp7ex/ZXw1hx
	 Tb0ugwNRppNhIFN4tCZDdMt+fHJVkSDOlHDVrffFS0rdA/5fXOJbzF9wbhCle8g40Lg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796579288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=VOB8Nbg5nHjgKDr2DNwUlFEf3JRXR1xc/8ViKAx2qag=;
	b=JgJmnhBrC1AHkqSkuIAvotklztVecadDB8AHaZkTyKN6mPB6oPhW+yrpxuflkKFpVfSn
	 sPiHXjLCAcjpRyub4SnPiEkeb6gy1WWMovEbqG5iJ6k/i4AO4OI30h7ymxf8XiszgNZDO
	 4k1gKkradiByqaqa/CNeCRuP3jEGp7bOsHx/0GBMDCurOL3xCDMCliqSoXDpv1ZJh6H0j
	 TEW33X3DA7bYFyGcgFjlfj+cGC0YLxJrmTel1FmxFiz3CEUS98FQkrziRwpgju0mrOwvf
	 Oek5kijMozJVMYgCGVprT6EkBYUtgo87PQhdlLEcIzxxDEJ6opFy5qylnr1GuWZF46Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sHuyrLVn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0081D606A31F
	for <mfd@lists.linux.dev>; Sun,  6 Dec 2026 17:48:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0081D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sHuyrLVn
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-451a49abd8aso2547015fac.3
        for <mfd@lists.linux.dev>; Sun, 06 Dec 2026 09:48:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796579287; cv=none;
        d=google.com; s=arc-20260327;
        b=iAjVOH+tWH2E1Yc8f00RlEKKgZ5w+A4+UbydgetqHJwJk++0F+LKEMN8lXk0DtGTOk
         kxjSWSY6UA/HTFPAySDIB/ELpbd6XYlPbhaxf6g2aXM7h4DQVTxZUOwoxiNolmltLpd8
         fKbEooNhLdQTOBy8o+0nlT3cthn3vVd5KKpCmZYLzDPaCvuxSoyETSUUd72Rt6bAzHP6
         9bewQhlpELWApDv6vn//JjT7YaQhiHPiOpmDGPGOj04s/iRxfdQyiaCSQQNoODoU+/Gu
         05LKmR+5wQskf7hvzYOJu73TSi3D0aJ/zaC/TxZkGQ5Rs/P9IvCBk1NuWTgOlK8cN5Ao
         2yZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=VOB8Nbg5nHjgKDr2DNwUlFEf3JRXR1xc/8ViKAx2qag=;
        fh=R8MfCKiOzwk7ZXb+QLewVeh9xLwl/umjMc9ZGqv7X0g=;
        b=FZhMckb+dEjTzTGSLDAR3ZZHG1X1DoK9wc8YkXdHzePpAYpuNfD8DVwPO757lGn+sg
         UlQGNeatAozdG41oXC2SwmyOXemj+mxxK32z/3OK1+eKqiqGf5CyAKFlbtSn4nEaHu96
         8cl0tXLpppJsWBhHcjt5OwEcPnQnxZTnW4Ul12c43NzHjRH52q9NJ4ZV1f6jZSMQ+fNs
         TSGYIwUfGDAh7VKmPsNY4qsk1faQxKYF6E2F06bg+Dk99P9vZ8PEvphcLjiuy5Fu0o4/
         N4xzy+viocwD2RNcPzFF7XY02Wr61xlmNgWaTjoeB5IUexidDCa5z58WdtPqFRvdm1Co
         wauw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796579287; x=1797184087; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VOB8Nbg5nHjgKDr2DNwUlFEf3JRXR1xc/8ViKAx2qag=;
        b=sHuyrLVnwX0JmNjlcCjOzujQE8IF4FiGFJeC8zCt5Y97BRKVWD2LZUsWzBIJroz/th
         Lohdv3YEfweD89qzP3KaSr0KOUYnitztaTgNzgvSDYRkMM+CSQOHAEwMfFgv3CYYvjAR
         Az5n/gPrsHkBAn6qW6JaYKO47SLzG9JHR2PpgA8xnqddVe90RaAjyJYMO8NJX0G2g+33
         dHD2iHQQ00R1oWcG/iqaB7CBAarm5RmB+3Ok7G6vEgAXXzBWdKRGvOUOYd4b++yElK6u
         kbk1kEtDFHLW95E58HYlXVia+rd+LexqK5icB+X8pEe1xIMP1AvQ2n2EzLi3dMzqBin1
         VgMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796579287; x=1797184087;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VOB8Nbg5nHjgKDr2DNwUlFEf3JRXR1xc/8ViKAx2qag=;
        b=BER0VnjN6AWIzJj4n+ONDktfQGpSfsREUNsK//FCgE8TPeXJCfBH1xR8Bw3Ay0bA5G
         33SRcuHP6PLnr7YBmFFaE08QSSLmPxhicfjj+b6shgcAws8/k5dDQcIWWBMXIwJUSNge
         29LW0siZhrohi8eFqHduGKYghiyWyOCHNc9lt3ByxzG57SYUfGjKDPMHw4TTLCzIbZs3
         +u2JooqgFYUoQCO3qBS97LS2l4PQW+IlpCig9z+nGbQ7UWVOBFuCm8uYqoa4Odo91FWV
         SpdczBT1miCgAAKyUoEjOkd6yoxPlLTP9ze9BO4hLqnWAoJ8FDmccZpjp1lPbtMBDu4v
         kg4g==
X-Forwarded-Encrypted: i=1; AL+hErEPe/mzvlkR3KtCtvU5yEzI12r/Yqc62pnm50tcOrJnuwP7xp9Zn9npPpAxjBFQSgmN3M8=@lists.linux.dev
X-Gm-Message-State: APuU4Z++z1VFLz8K/78v7IgdOFZETVAOd13s60kD56o3XwodOjNAC2U9
	+6grU1wKzMrhwUcUA8N9aa2xcWCkgpQfT9gnkB24EyKx/FZXjywxrcyTKvFIkYueSDntUNk1ZvI
	Pa61RJOZLKtvPyp2bz7FWiun/k+YS23w=
X-Gm-Gg: AZFdTZdQIhp+RP1L/7XstQs35D3fM7FiyAykXO0886S+3H7mzDdp/O8m0M5XvZYeOsb
	qY8xnx8+NQ0MPgnrdSPm6w4mvyghXLMFZerw4u1riIiGJmZp+domyj9myxKBas/lJPoI2pAPPBm
	vZld4sPPbAofYF3GkJOJb2rZ04ygLzro8Yg3EWdGNT/dEq0pM0u4+pnILiSEayKuPM+Jhh4Uhai
	09OGD51jj4nmpJO2hYqHIjnGF4e66f2BwHCwkKT04+zg1chlIfjY5iIGvhhfYHwLwnVAy1LW9KQ
	HI6SH/0SZ5jS2n8gLuc0Ke2m7SxR7uK+xsRREMvJQ1yqYaUQ5fmhrHFDuNiVUmy0qev8ewKOrAq
	KvN2VvfHazD2LKV130SePCDnfQTliaX7DibPGgG9kONE4w29106UBeFrvARznvH56cH7JtosSIN
	hLcKEh4DSi1PEhnRQGaU/Jb+v7yf242a8=
X-Received: by 2002:a05:6870:176f:b0:4e3:7cf0:5705 with SMTP id
 586e51a60fabf-4e3d73d445fmr6713377fac.35.1796579286891; Sun, 06 Dec 2026
 09:48:06 -0800 (PST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261204151052.393800-1-wafgo01@gmail.com> <20261204151052.393800-3-wafgo01@gmail.com>
 <CAHi4H7FF6FNFumAcQYNSC2P9SuexwRp7C_08fEoTbqtZ3gp0ww@mail.gmail.com> <20261206165727.71090-1-wafgo01@gmail.com>
In-Reply-To: <20261206165727.71090-1-wafgo01@gmail.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Mon, 7 Dec 2026 01:47:28 +0800
X-Gm-Features: Aa3M54qOEFTrC3cz-QR1oeXoIw_TNXkAO6dZW3WBUwdGrH-DvqkqFguauJH4jpo
Message-ID: <CABOQOSWoMPD5YR5pEXTNnjkJg74ZS3W+OHFoq90nKWp+Z-f3Hg@mail.gmail.com>
Subject: Re: [RFC PATCH 2/6] ARM: bcm: Add brcm,bca-smp enable-method
To: Wadim Mueller <wafgo01@gmail.com>
Cc: William Zhang <william.zhang@broadcom.com>, linux-arm-kernel@lists.infradead.org, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Anand Gore <anand.gore@broadcom.com>, 
	Kursad Oney <kursad.oney@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Lee Jones <lee@kernel.org>, Ray Jui <ray.jui@broadcom.com>, 
	Scott Branden <scott.branden@broadcom.com>, Russell King <linux@armlinux.org.uk>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, bcm-kernel-feedback-list@broadcom.com, 
	devicetree@vger.kernel.org, mfd@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Linus Walleij <linusw@kernel.org>
Content-Type: text/plain; charset="UTF-8"

Hi Wadim,

On Mon, 7 Dec 2026 at 00:57, Wadim Mueller <wafgo01@gmail.com> wrote:
>
> Hi William,
>
> On Fri, Dec 4, 2026 at 09:29, William Zhang <william.zhang@broadcom.com> wrote:
> > This smp enable method was already added by Linus recently:
> > https://lore.kernel.org/all/20261105-genexis-xg6846-smp-v7-3-rc1-v5-2-4103df2588d3@kernel.org/
>
> Thanks, I missed this. I will drop my binding patch and rebase on
> Florian's soc/next.
>
> There is one difference on BCM47622: it has four cores and CFE wakes
> up all secondary cores together, and they all jump to the same address.
> Linus' code only supports CPU1, so with more cores I need the holding
> pen. In v2 I will send this as an extension on top of Linus' code, it
> keeps reading cpu-release-addr from the secondary CPU node, so XG6846B
> should work like before.
There is already a patch for additional CPUs, see:
https://lore.kernel.org/linux-arm-kernel/20261202-bcmbca-smp-gicv2-v2-1-da89fbb5dbb8@kernel.org/
https://lore.kernel.org/linux-arm-kernel/20261205080738.1477219-1-hjf3108@gmail.com/

This patch can be dropped entirely.
> Linus, I hope this is ok for you, I will put you on Cc.
>
> Thanks,
> Wadim

Best regards,
Jie Feng
