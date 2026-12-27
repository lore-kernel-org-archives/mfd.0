Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798364439;
	b=TxHLo0qoEen/BPI+A8G4ixgEjBJdPJ+4ehaRdWCJUf1mN70t7TTJD2LKL6XrFbB25uNc
	 hZZVL/9+RmA8Z7++eiG29sDFMKuplywXrvl5DCqGuBHDL9RqT+obpx+ovJojVVC+b2zwt
	 4xYUF9LpnhJcvFIkRPYdS+DhAkNSGq/RoIJ9BASsvfv6ajaglrPF4Y8qGPAPOqjXm45iB
	 vWbtHT8I7BUgaQcOES5Ck1fe/o1ykigPAQhSF0uCyrfphUf31z+erhWuxtAqPLASD5/Gn
	 LmUHuZKB3afiax2uiZFiAm+6E4+IpXrWTClNhaM8kvdOCENIzBxvvu5bnZ8CqGbvqyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798364439;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=MbIpHNXVsxGC7kHxPTdHtR43TyOGTG0iKvUbg0Io674=;
	b=smN5/vpcd4aj+UURjdYwf1t+6t5ff8k7B5onAJo0J2trZzlUFlKZnzmyPmKtSWzkiOhm
	 OPbZ/vr4o0Nr3sin8pa3gyOGLxxWuHNJm9dCZtlamMHffDdb6dCCiDG4Rjog3fVSydbeo
	 8bBtuOgwsHjXOIgyv1QKP7L5WLIluxvZ1dFmCGL+uTWpvHl5J03znBveTB4E1yQbu6l+k
	 /DyJ6ZLRBTF1Z951tVFwL2YQ/lSNmwMg6b+WXzoTp9bs4Z65eKpI5uJ2S8pAqXkWrJ1E1
	 qQnakK1LCj5X9cKFRNo/idooAnhTEihdmHX3facDyk/nGO1regQTAPpTGjdnTQEE3ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=InOQxttL;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 118E1606A322
	for <mfd@lists.linux.dev>; Sun, 27 Dec 2026 09:40:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 118E1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=InOQxttL
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so29404635e9.1
        for <mfd@lists.linux.dev>; Sun, 27 Dec 2026 01:40:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798364436; x=1798969236; darn=lists.linux.dev;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=MbIpHNXVsxGC7kHxPTdHtR43TyOGTG0iKvUbg0Io674=;
        b=InOQxttLQ5Nt6sr6K2t/31y+7U1xYR100nxwNjft+zCMV4DxXCKTZwZPUIPjxLmqwj
         Dkd03lNkM62s7BSmvLUSFVLXEg1oljbfuHQMAnVXqJF6UUqZn+EYpUArHb4tsuH9vEp1
         t1e0+VUvWDKD9Szz+KRd8e5ix2pywcOLyeEJSQq+jjQA8WcUXC4EX7+OQISEo7TTmH2n
         LNEBjHbQaEunvMkZ38aJKRvxQOMMp9xTxX2++Db6ONzyz9zuLTvl0s+mlrWzWNmxJOMW
         xnmgp8UcZ/pu91U0ivGdee5GAunHzU/fSTdNlVCD8LB4mcIkkI2gh4hZgG4roOZvqgiR
         P0QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798364436; x=1798969236;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MbIpHNXVsxGC7kHxPTdHtR43TyOGTG0iKvUbg0Io674=;
        b=g/Li8LK+G67UkX50FO8h0wjjOmKFz0gIJjmbF+Kva1Y8Js520B/OiAwpCKOvHJRqVA
         dhAzc1qcLboZfomssejD+CDTZ0MZ5KcWN6snbqT5qlBrvpfuNbC1j/vjDC9NYpeAEgrP
         fVyOB5ehepePctyOndF+4SWSL0VWDE4v79DeZwYKZ3F/ld+/YDGsbMSxKhcx6zJpEfcf
         fJX2czI0zXu/zKCcwnlJEg9aLbhRAE7wtdnXsr0XLNllks1cHh4nmqgsmXXf8M4H+0nY
         st1yfZ+PZ4nHDtx9RwqIDhSaW8oatAnVvrfhSPi3wK0K/2rFNJnulQ8Fu1RwG1CbYCAr
         xycA==
X-Forwarded-Encrypted: i=1; AL+hErFKr//n6/7BA5/hNSQ7Pft9Eo8JSmNJHUSLOHDgVKDG8/Do2OiO5UxK6WxCELn7+4ebrAg=@lists.linux.dev
X-Gm-Message-State: AB4q+uFd8u3UjRm2hvGyZKtzpcYmIS1ucPtoLhKQBj4NSLnSS10WLQLT
	Y7uhPnAETd1b9lgrn3j9tvRZL4k9QNWPKG1Syww9BhovtFil2l5k5FFtjYYuolqcz8k=
X-Gm-Gg: AZFdTZdnFO3jxlcUIc4YhAndPyaQ1GcAQLJ+/OwfeKFFnxHn+2Ncj2tccFUQ2OUHe2r
	VvAke4wKVpkr3bp9+Ab+jdaif7ALFxXfl9nB4WoywSf2qtwBsNoIchJJrgEWGN2IyebF8busQ0x
	96Pi9/8GdAHWqrYutJp8CJG6hqi7Ti7M8eTs6MobaA+Q1uStsxmE9foX0H71laPUusQFEaDOHp1
	us1Q5ProbgjQkuiI1KOTzVzkIJb7rfIoCkEYLpVLv5MO4Z6kHbwksNAcdB4fyRDKtdjHDbaTvjw
	YLQrK9ReFX7+PcDJH1WTvFBL3rXc6sYwB4KKhyDc37fZVO1XTgAqSTQ5trchSRMEIm2mC60xIIC
	JuU6g6pD/JXrNwRfGdq8YfJyvSP2YvGbwjvaYFP5PlA6RpsG38cmoXP7tKhPr3IhpFOQJDGsY27
	0rU2U0viXcMk67AyEKfF9+BXjwyKh9eekOLQNkLe21wJkLof+LKw1MX8IQIn9xFuBqL5oYZk8/g
	H+eHQ7TBer6GbiBY6k6De6w384HvUXsQ6tEzDQ+cb4m9dg0zCrWZF7DQJftT5ZK7IU2LndyVtm5
	AK3xOEcZEwcNitnwsKNJd5aGu2zhe+TBQ04Ht6seaphFaLx0iSD4vSU=
X-Received: by 2002:a05:600c:3acf:b0:4bd:8956:753a with SMTP id 5b1f17b1804b1-4bdcf8b091emr277221495e9.24.1798364436369;
        Sun, 27 Dec 2026 01:40:36 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm555321235e9.1.2026.12.27.01.40.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 01:40:35 -0800 (PST)
Message-ID: <24cc18722111c87bc7d96026d2992b2ddec23414.camel@linaro.org>
Subject: Re: [PATCH v5 4/4] regulator: Add support for Samsung S2MPB02
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: jiangtianyou189@gmail.com, broonie@kernel.org, krzk+dt@kernel.org, 
	lgirdwood@gmail.com, conor+dt@kernel.org, robh@kernel.org, lee@kernel.org
Cc: dsankouski@gmail.com, linux-kernel@vger.kernel.org, 
	linux-leds@vger.kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org, devicetree@vger.kernel.org
Date: Sun, 27 Dec 2026 09:41:24 +0000
In-Reply-To: <20261226-regulator-s2mpb02-v5-4-85b0775f4213@gmail.com>
References: <20261226-regulator-s2mpb02-v5-0-85b0775f4213@gmail.com>
	 <20261226-regulator-s2mpb02-v5-4-85b0775f4213@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1-4 
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Sat, 2026-12-26 at 11:49 +0000, Jiang Tianyou via B4 Relay wrote:
> From: Jiang Tianyou <jiangtianyou189@gmail.com>
>=20
> Register both buck converters, the BB1 buck-boost converter and all
> eighteen LDOs using the Samsung MFD regmap. Look up constraints on the
> parent PMIC and tie the regulator lifetime to its platform child.
>=20
> The two-bit enable field also selects external control. Disabling a
> buck clears the whole field. The generic enable helper would then set
> both bits, bypassing PWREN on a rail such as the DDR supply on
> Zeroflte. Remember the boot mode for the next enable so the SoC can
> still control the rail during sleep. Use the always-on mode only if
> the rail was initially off and there is no mode to restore.
>=20
> Allow COMPILE_TEST builds like the sibling Samsung PMIC regulator
> drivers, since MFD_SEC_I2C depends on I2C=3Dy.
>=20
> Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
> ---
> =C2=A0drivers/regulator/Kconfig=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 11 ++
> =C2=A0drivers/regulator/Makefile=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0=C2=A0 1 +
> =C2=A0drivers/regulator/s2mpb02-regulator.c | 190 +++++++++++++++++++++++=
+++++++++++
> =C2=A03 files changed, 202 insertions(+)

Reviewed-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
