Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966998;
	b=IanivsnkLsEWEx2cOp2STMNBcKnE9oJbimmvbce3ZTxmITpsuXFrBnnaaQtXuSZHyne7
	 dL+XKKZ8OPq1qQM6xbZyGzR8cIlgNHrUrDgJ1OSaLwyTDRB7LWV98uwcAbUxp/DWYge5D
	 XhnmH9CxrqRWDRHDPjGvYTu4s15V6eb51iW0ALuAQuQVqJYAhsP5YBJXlLDRbisTvnCuI
	 /IDzUDuTWVPPXaHMrxAEuW8J4B4zAdSaZ1W96Gt86+ZB8m3wwa9/iMgYb/stotmmYSDag
	 h90Hq4rSJ6duXFXvJ8EkQ4cp6NsDA7yqFjRBSANOprMF5nwF2jZtU67Old6RMhuZ0kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966998;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type;
	bh=jzve5RSxSYWOVLkooB2FKyxd2zSGH2+SVHsAzHW2efQ=;
	b=LzZhzriBJyENQxabM7K97FW+/pNEt15kzCuq8EV9zJRL4gFtp37yw4On4klS2ImKL4Jg
	 H6qB9kTxVxF9rHPtKtYfsOsrnhVxhoKuDzsVS6DT3lNTHUgiOwQosQF0M+848LntAAeVq
	 Hr4MeWucXlhiN9PTOYlu+p/yTFhX158czPFyShHpUKyCNTtGWXpqpgXiHQdFfCPHja9ef
	 nhRhpHVrX9Vr9I8nMNNySMKxE7kBsUblmioj5GnMflvyfMYC6j74VDTZcV38vF0QsMDkg
	 qvF6WmW4A0MTOwW6bGz/VBTdKTaFMKWQ2CRaUv1MX83OpqFDukLtxZ0fszkGs9y4KVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s0dLigXo;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B2D7606A31A
	for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 19:16:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B2D7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s0dLigXo
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f738ca2b60so6223305ad.2
        for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 11:16:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797966998; x=1798571798; darn=lists.linux.dev;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jzve5RSxSYWOVLkooB2FKyxd2zSGH2+SVHsAzHW2efQ=;
        b=s0dLigXoBrXf02LG+dO8E00ifuwm5DFtusOIkT6swef3wSEWTW88wAaykjWyqIz5tW
         gi9Ja4k3pFP4Tpss8NaU4H8q5I/4TXVqyPG01UHwuMIwVZGwR2f5NmNWu6TFf7JftV7E
         HfzTPDLqACVV5YEIOF9n0OuGaBKDuQe9Hqs2Ey2tdTXGjY3YloceKuxypYr20UYj7v9v
         oYW3c/KWQUWZL/O6Y6mjpLaAO9UkURP1TvPvwrkWQtv2um/4mONNEmkxqw9Rtoaf1cTg
         amCCOo83aB3eER7shq+/pKDscOQO3eRyAvZ3/k4dgPZxyQ6VIQlj/W5GiEJ15mqrcad7
         M8sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966998; x=1798571798;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jzve5RSxSYWOVLkooB2FKyxd2zSGH2+SVHsAzHW2efQ=;
        b=RMS2uIj61kLZn/Uj1SIh5hHbf+VH6Wuzde4TlqoVdO5vUe3Fz4KJYlGsYhLjdjE7bE
         m6znHBBBFKF42kZVOp/l0Noyy0VSp+UTQ5ZXCQzDVr6lYcVZ0Al94RuAJFjfcF4Mgs5C
         sjY/WCDFK66zU+n5mv471kpu7oIOLi7TEvf7rpMSdZfHySlJlmXVtbUvbNEBRlqPvZ3y
         MOYsGq0mv3iyyhgGiJNCM/6NKYdue+3beviF9qtXU2bA7p9BnCQtDDZxHKkVcHSQmPup
         GhpUo2DChXQXr88yLhbTtOC5rfvxHHu3LtdGb3UzC8+GQP5hI64NQ3K/uKKbMx4UZ5oG
         my9g==
X-Forwarded-Encrypted: i=1; AL+hErFeI3hgU0L76zty0p81JZNOrVts27g9bPfYAuWrD5DWJAqPprDjh1+cns+AnEONcS+sGpQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uElqLONmyjcSfi49YvAYnLap0G2CGm32yMNVDF3KXxN2SEJ29lC
	dk149spviiAgn98IetpEqD/172ymTAw87r3OxCbd4ZS74Dm2TH/cEorq
X-Gm-Gg: AZFdTZfU7oKdRkOLUq3HwOmb5toQxX3mxKHZh4kKyRZAajSbMWE7vYZlQrqa641oeT1
	OeL0HtyTaO+JpwgfGST/Cn0b3pYcn7fwY01wkDjiFGVYJitKqPkAhlPitza5Ew5nEqf3LafqEoY
	In7rGpv4E5G9+1zAaja0pHVajqPZtfR0i05uBxYqFJMUtEfpmUk4iCmyTK8KJbyYN3huJUApqPa
	ZzDHlNYycWKDaou0SMDR3IwQoJOlbrACO8k4YlJjHL92jNUE3KQB632WeqXaYtmQO0y5K4OU3tP
	UFPI/nSor5RPyGah7GOMJWGbN8wcdrwvnghflU42YPJfDWcLpqztwwNDlauL5pS2xjkvuKyXHBC
	/8r5VPJkgDuJ122C8BBkU9cQ1hK20Su3rMsXY1ozGS2+EtMmQGgk4AutoL0l2NtTmOfmLS3teWG
	hYvDdU8H+7jMxhuv/hTBDVg0xlGnBuLilMiFcTc7OAvYkEWrQrU0v+cUScYRGDixfpE6PbNwHyg
	mgieKDni5StvYp28MzpA76KT6pMSAbxSkYi+gi2ebEYLY8SC3FYbGqgB3rCBXXLbe634FksaRTi
	Qq+EWGN7HmnhLy63DtnQ+t+hH5RxlqaOg+46X+sMxg6flruCA4JV8knG03F//Hc=
X-Received: by 2002:a17:902:d58b:b0:2ef:e20f:3eeb with SMTP id d9443c01a7336-2f77237b45cmr25451565ad.20.1797966997544;
        Tue, 22 Dec 2026 11:16:37 -0800 (PST)
Received: from silicon.doe.home ([197.250.83.30])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462928c5sm8912724b3a.51.2026.12.22.11.16.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:16:36 -0800 (PST)
From: Stefan =?UTF-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, mfd@lists.linux.dev,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com,
 lee@kernel.org
Subject:
 Re: [PATCH v2 5/6] ARM: dts: zte: Declare nodes to enable the board's dwc2
 controller
Date: Tue, 22 Dec 2026 22:16:10 +0300
Message-ID: <PD7XRT92Qfu6e5sfX04GfQ@gmail.com>
In-Reply-To: <sashiko-outbox-283381@kernel.org>
References:
 <20261222-zx29usb-v2-0-24b72874c3e5@gmail.com>
 <20261222-zx29usb-v2-5-24b72874c3e5@gmail.com>
 <sashiko-outbox-283381@kernel.org>
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPartgitm1HOIRTqRcTwntn8BrA";
 micalg="pgp-sha256"; protocol="application/pgp-signature"

--nextPartgitm1HOIRTqRcTwntn8BrA
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"; protected-headers="v1"
From: Stefan =?UTF-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
To: sashiko-reviews@lists.linux.dev
Date: Tue, 22 Dec 2026 22:16:10 +0300
Message-ID: <PD7XRT92Qfu6e5sfX04GfQ@gmail.com>
In-Reply-To: <sashiko-outbox-283381@kernel.org>
MIME-Version: 1.0

Am Dienstag, 22. Dezember 2026, 01:01:50 Ostafrikanische Zeit schrieb sashiko-
bot@kernel.org:

> [Severity: Low]
> Should usb@1500000 include a SoC-specific compatible (such as
> "zte,zx297520v3-usb") before the generic "snps,dwc2" fallback?
> 
> Per Documentation/devicetree/bindings/writing-bindings.rst, SoC devices
> should use a SoC-specific compatible before any fallback.  With only
> "snps,dwc2", future kernels cannot match zx297520v3-specific quirks in
> dwc2_of_match_table without breaking DTB backwards compatibility.

I have no particular opinion either way. Having a zte,zx297520v3-usb 
compatible for quirks possibly discovered in the future sounds like a 
reasonable precaution.

Is the DTB backwards compatiblity concern true though? An old DTB that uses 
only "snps,dwc2" would not get a device specific quirk, but it would work just 
as well as it does before the hardware quirk was discovered and implemented, 
right?

I guess Sashiko is right re "writing-bindings.rst".
> - DO use a SoC-specific compatible for all SoC devices, followed by a
>   fallback if appropriate. SoC-specific compatibles are also preferred for
>   the fallbacks.

So I'll put a SoC-specific compatible in place in v3.

> [Severity: Low]
> Should usb@1500000 carry a phandle label and status = "disabled" here,
> with enablement and dr_mode = "peripheral" moved to the board dts?

I prefer to not add a phandle and extra enablement until I run across a board 
that does not have a working USB port or otherwise needs a custom 
implementation. It'd add extra code without a clear need that can be added 
later (the DTSI/DTS split and per-board enablement aren't ABI as I understand 
it). That's not a strong opinion though so I can implement Sashiko's 
suggestion if maintainers prefer it that way.
--nextPartgitm1HOIRTqRcTwntn8BrA
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part.
Content-Transfer-Encoding: 7Bit

-----BEGIN PGP SIGNATURE-----

iQJPBAABCAA5FiEEQxb0tqoFWyeVMl1sPRO8yFRPGiIFAmsqzHobFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMywyAAoJED0TvMhUTxoi4TsQAJgyRPyVAK4AmpH0l+4E
RRBsnpPxGQEyA1+iUEmUDfSd8lYXIF8Lzsvc4sARO0dXPZ8IgTNtEVwMGnJt0EHd
jJAtAtvF4P/sLOI6Ba2JtFjzy4WBi24u5cxCPTS4j7qVZ+sc94joT6ifxLt6X/+p
Lv+PMsCFuEP0Ad0+X45bB12vTlW2JK2vvEBjfExUoXPTyI7HrTVakqesDDT18DaH
POFRe7KP1vcrGTlowt0xo8DuNvHm4vZqsNdFVE/KopTs8ztXVrtPWt9n7AER4oJ8
R2uooS5fktzYJZEzKsbsrKrebceYGfqAYdJGeVWcAaFGHE0GjcVbKZPnWJAA6t27
7g5lZAmN4KzdKO9nJOEcYBSimMq6DsmAhKHo32msy9WI7aQ7gZtWPXNm2k7w8GCZ
MO5cSlypDJOaNPRufpbA1cfLX2ttiZ4K0q+H19SjU1XbiiWlNickfM+HtqLCI4Ms
q15hVka6ZgU81gLInHQoRDlR/Svbh4XsGrLi0ts6NzKwc62VwjBrT9B3qi4T4zzk
o8NCZyvdzHRIw4J+DF2/K6J+IRbDR1BPFDRVoE1DQ7wp4eOSQyt76rpoBCQy9FLo
1VvScFD+gWfoQDe769HndOg8PnZziU/NMx+x1uc8KkzZAXNI49MRkz79AAfwl6Na
MmT2+VRACVplZinFgjtMNbyO
=hMba
-----END PGP SIGNATURE-----

--nextPartgitm1HOIRTqRcTwntn8BrA--



