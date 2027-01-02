Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798899105;
	b=AAiGlG7Wa9vmcr4y7EGCzOecqaS2UTnkxL05qinL+SXvyAhwu5gHV5uz/ZjqAturP5Rb
	 TfS0T5oBxjizVTdw6Zd1NJXS94+RjDOyB0ZwYGu9TmqKbyHkHswie2XylJbNnBrfdoMF3
	 H/6Dw6mfCxTRlPHib+uXuMj1JoAuD0f56eZ3RUkvDiLiz1ddFDizobSpgJrq3QPj0e3ow
	 gr1xmodHv9IfXiB0Ufj6x4I/OrJyWY0H0LP9SYMcoLRsEBPpfAq8jf9OowzJf0J5Dh7IW
	 qz8vUs9CwOA6xzFNnBdfN+O9XDoZ1mSq6Dz6JEAb/Pzt+NgoZkFlnEtV++4+Z7rHY6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798899105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=GAzzYBBo8DkQCzrNakTSOEd7Gw2UUpY9S91bUnaY3n0=;
	b=Dhi9y0RGGoPYukXd6Kc/9MO8lag+bv/fYNWjdBCBXFGNk7CBdknI0r8XTzpZjVSAJTNC
	 VwZ6krasV1oBej/GQcMvrYF+nJ/U54g5v69Vy3DZUpDW0rS+NQcHuVpJNOkuJnUtGatJE
	 kyGIkTCDTFBgRmT9AJhjDbc0RweppubXFoLERljOCY3SPsJI9/OBh3xrQIDjKxFstMknz
	 YOXpMe0nVCbAhZJDSKqeD4X678MWe62qpfZuwkamtF8moj0dwq7pKmxGIy0beam0Cq2N2
	 otGMbUd/ySE36InrSEnp5GoFlh6gQEi4jPNgAAddxnZfiePhZ89TZUya5Ri/9n41OeA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EGzcWmBg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F1D8606A689
	for <mfd@lists.linux.dev>; Sat,  2 Jan 2027 14:11:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F1D8606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EGzcWmBg
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-71e022635e7so4684709eaf.2
        for <mfd@lists.linux.dev>; Sat, 02 Jan 2027 06:11:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798899104; cv=none;
        d=google.com; s=arc-20260327;
        b=KqPgldQpzvAnDucbpktey7ubIfObpa15iGPpmAWnRxkzmMkz2KKWg5Cb+2kc8m7C0T
         UKppX++qfoS6snxTNhcigzjqdDoBmq+iqS9Ork4O45sR/tWqNGi2LUNKEFuWwkUznZFa
         UbM1watjbSLRYYFTG62xInLtTFNYvUBlYjqeRy3tJIlZgGfKHpLEJWLtSbdr2jSyOGS3
         TPsHc2kOB6BmW7J9y3Z7TcwJWBTvKAiMONLhIOFeF+JKDyVullv84uenv8qIfq9Zi1Ig
         SSOCyAxE8bR9FVAr917zXIlS+LoMJKb78nmes3i3796sdVLSgheqIuG2wsR/uCtCn/sI
         Cyqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=GAzzYBBo8DkQCzrNakTSOEd7Gw2UUpY9S91bUnaY3n0=;
        fh=nzMi/Xh6QfqJJwMUecQbjy+HClyE4skr3dOkeV+th6s=;
        b=klgnfTiA7UYMyqzuweSr3ZXzCSye6OTZADeF0JwPQpQeqU6NCVzV7EFPDItadd0gAE
         S1KltAkbZEtkdeN7yn7My2MaH4aIByGx5ZFkobjnnvaK6UO5HN1bs9RRiETmZLzNoP2c
         WF5zxgTnVnEpAUL7R3WUpttRXIARvEO7GX/zNpHJwzX7S+0i5T7ZaxuMDrliuUDPpg2g
         ZK91g3nF/Hr18DICws3sTIm1t7qAUiyV2x/+KAhi06pQQqibRL/1QFQzk4AnHmsyNGbN
         Rw3x7+0BS7lLXzqfB8dzPxWS5Y6XO3gDI8o11LtaCt9BsoW2zTv8ZNl/R9B3mcoS/FtW
         JNZg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798899104; x=1799503904; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GAzzYBBo8DkQCzrNakTSOEd7Gw2UUpY9S91bUnaY3n0=;
        b=EGzcWmBgqHiWkxuqihEO51JEupMLFjdcK3/v9rTj+/jbMigIIWGFv61pdJ+HlK+fJO
         g4vvG+Zfc3PI4xibd01GLwETXoyu0WCuRuAUOPK/zq9p6+jMxnmEkKAe12YgSBI7lRgQ
         L+61c8HY7AI7I43ra3dfK3kgxN6TZC9K2/Sd/4AsZVRZ+M0+CbI2gzdNEUVZBUm87QFo
         4Vb/GTsQEvh0xsC91qgBumVIvY7ZD/dZ0DW5mvjObtEmFsbpaZcjdI3Xceb1Y63RycEY
         0m6TlmmJz/jcCPdw8KCb8BkbD2Y3u7p066pUeWmx9efv7N+IhSypBsEsqwO/wWLyvIp6
         MFZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798899104; x=1799503904;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GAzzYBBo8DkQCzrNakTSOEd7Gw2UUpY9S91bUnaY3n0=;
        b=Skwdr+1gFw2t+B99Im4L+ZNzyQ0vXrE4oi2O2BB7uUW6qBwiEWyLC/pYPeD0EjKa1y
         8ONM2LT8gQA4tbbABfl9uDSDeuvpVjEMbNkDUG7msOmp1die25o9vNjk1iT6b+MlVNPh
         Q6VQRbir7Kh1vSjOfLucIWTB6m5usZluWhJtkbQm6F5KljxDSBascKl7vRTynvPTFQKK
         GpUSq+7AHskFhpHBP9ulUEeiDxYWj0n3/G1PGQ5pED/flSEoQ6kb8OGjJlcAljm+Z59K
         mmfVqTE3Sk7mHZWaRrQpJgnS2aYe6+xB+d9Jstd5+Fl9M9CUCcWCMRliXxYfO9ad5UbC
         /geQ==
X-Forwarded-Encrypted: i=1; AL+hErFOLa0BxLlw3lniqQskp4l+C/xvNBbJ1aXcKifrcQ3JtG0mxD+s3uAroEq1+Jg8KYZxMeE=@lists.linux.dev
X-Gm-Message-State: AB4q+uFFZg2T5cLsG/00SBzz7r4ZCeLsRwhG/cJ04txqCF1GiJdY1oTx
	KIeC6k2VSMTUgodSgZ+UoWNuAxqNj8kd9yR8VpztgnoXuBe3FyAFBC9kG2hYvCaRoBCjYtml4DU
	Dm6EZh1T28hdPNHLgvaQ8aIRGeyHiSHI=
X-Gm-Gg: AZFdTZcq6XShg88OAte8LidBqVmx866dIiNSBkIqhYgdEpo2HBwvzchqVvqcbXj7Pe0
	tToX5HLi7qjz/rcGceyuvmPXWNpmSohbT1j2WRS2CLZg07Gf4Isj5YW+YxqmANSJNhwY0IHVTlE
	lW2VdWrFp15980vYVeMY5WmozP1es/b2v841QSxdtIGJ/Babuf2fQV0MZCukWAPdjvjx6YPS9ER
	LYFLX80ksYNheFlkYVAg8WYKKRjYrx3txHcSs75eBoKe/KFZZhLGdPBDzIhpI5fyJICysQG5PND
	2/Hcr9Rw9iLGNsnqOCZn1f9F2WiwaXP2YN2+DoO5u7zPJ65pDLFw4utzkdim5A015IDMsycxn9M
	3LAo8SpJKrIA52Uc33TLFttYmpJiYCXsY9pfUPtsFENbnnqtrRiBiGE3sJkhtCEhp8IC/WNHO2E
	wpMMPN/+wiQ4PBszi7cN0nY4aD7U4KCjtq24xr5E8opXbFgKHyd0Qe
X-Received: by 2002:a05:6820:3385:20b0:71c:2198:c597 with SMTP id
 006d021491bc7-73abd9df875mr20276342eaf.8.1798899104315; Sat, 02 Jan 2027
 06:11:44 -0800 (PST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261224073316.285601-1-hjf3108@gmail.com> <20261224073316.285601-8-hjf3108@gmail.com>
 <852ba3c3-29cd-42d9-a321-bfca47e19426@broadcom.com>
In-Reply-To: <852ba3c3-29cd-42d9-a321-bfca47e19426@broadcom.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Sat, 2 Jan 2027 22:11:08 +0800
X-Gm-Features: Aa3M54p2U8INH3hYYLnAdpAQcoqk5VSDPN4WwSFpdwsU6ypWnVQBeYA_l7aQ9t8
Message-ID: <CABOQOSVMYsEnfz6p_T9_46Mit==6x70o1HWvHJw8fFqmp3jWgg@mail.gmail.com>
Subject: Re: [PATCH 7/7] ARM: dts: broadcom: bcm47622: Add PMC
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Lee Jones <lee@kernel.org>, Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	William Zhang <william.zhang@broadcom.com>, Anand Gore <anand.gore@broadcom.com>, 
	Kursad Oney <kursad.oney@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Guenter Roeck <linux@roeck-us.net>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Ulf Hansson <ulfh@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, mfd@lists.linux.dev, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-hwmon@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 30 Dec 2026 at 01:28, Florian Fainelli
<florian.fainelli@broadcom.com> wrote:
>
>
>
> On 12/23/2026 11:32 PM, Ho Jie Feng wrote:
> > The BCM47622 has a PMC3 complex with the Power Management Bus.
> >
> > Add it with its own specific data.
> >
> > Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
>
> OK, this one will have to go through the same tree as the binding, I
> could take patches #1 and #7, or provide a tag for this one, which ever
> way works best.
Thanks for the review. I think the tag works best, since the binding
it extends is only in Lee's MFD tree so far.
> Acked-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
I take this as an Acked-by: in v2.
> --
> Florian
>
