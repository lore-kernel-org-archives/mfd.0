Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431425;
	b=Kp5/GjJdEPdjCU2icojkoXKkoIHRDpS39F1VmC28ZKgGm0O122gwr7OqLMmmsk2UYKrC
	 1dOFHZ3z2fdU9JuMY3PvtMLe8lSTHrhiVxcjetkRJ2+v4HrC8+S3gjSB48PIPTxcg8rr9
	 2KfvtMabHR44R1z2QmvehobhPLa08QXjAA6R3zTvwsuxo/LzF0tzjf7qH1ctUfwtyxC5T
	 nvI3qj7mIDe5TCFSjDzbCW6dYwiZXjr65w4GLUYlvNPPJmEueAqiMHeyjc/XxszXvO+ir
	 TQQ188MagoHvWH3UNs145uxmV9lDp6WZoT0YC1sIIbbC+B6ZYD2DL9O5XoRufeK/NQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431425;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PBfivQzgkKTSZugK/Xx/gBpEUAGYrQkI2RqtX4OXv1U=;
	b=xGpcdte8ntkCmwGNIDkj+D7zSp0tEBNLnA6EEFcaKEXfbQOAqtaDeKhtO4LkvroyqWs0
	 labsMwqgrlZv9SWMR3ZMdSAJSwIYXGfOhZP9n4apB19oHIF2qpF6WzF3XRnvqinFWoWTh
	 hiQ/ZCI/DL3hPFt3IFXpb0RKfAbd/DOiJFWPV5/MZJDGxyu7agKrfgWPbRSRpghAgUqSP
	 9HMnR+6A84ni2mx+VZ5P6NrehcDMA+zTgyPvA9ULu70aRlwMQS0hxWeEt7vHSFb98D7zH
	 frzt4vEqaD3GHEI+uKgD7G35/0O09VxP5OomH1JooIuD/Nb1bn7hr6621aKw70NX0JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IDhXPZ+2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C98E1606A31D
	for <mfd@lists.linux.dev>; Wed, 16 Dec 2026 14:30:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IDhXPZ+2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4808A1F01565;
	Wed, 16 Dec 2026 14:30:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797431425;
	bh=PBfivQzgkKTSZugK/Xx/gBpEUAGYrQkI2RqtX4OXv1U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IDhXPZ+2cqiuwchw1cb3HdHCCQJW1zH48Notsi8vifz0i8P/81Jp3hfFacwl/4V0b
	 F9v5q8kxe52H4wOiE3Xrk1x33CG1LN1N6hOEdJYP8cAnkdqMsWvwpQka80EEtko0mP
	 o1z3RhvYVdkK4mdiR7mv+p21ftKzCtPvjAGWEEU7S5HtXMysDmZ9jvYQDBkOlQEyFy
	 emR2xJa64w36f4E32Uycmw8zmFxWKZ5xi+3T+xlZQv0wKZb1kJ9ILtvJW3SVzqzDVC
	 B4mODgD38sqnkjXoDFm+VS79Q00vWyJ0r5BeJzdSZBtFFv4CT+RmihzDvBJCWn0M74
	 yYpn2zWOo2jtQ==
Message-ID: <sashiko-outbox-273222@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] mfd: sec: Use REGCACHE_FLAT_S for s2mpg1x
 regmaps
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIERyYXN6aWs=?= <andre.draszik@linaro.org>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261216-sec-acpm-fixes-v2-2-6f20d64def7a@linaro.org>
References: <20261216-sec-acpm-fixes-v2-0-6f20d64def7a@linaro.org>
 <20261216-sec-acpm-fixes-v2-2-6f20d64def7a@linaro.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 14:30:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mfd: sec: unqualified Cc: stable targets v6.18 LTS lacking
  REGCACHE_FLAT_S
--

commit 908f0e0ed5f391ccb527be8061d2aeaa3af7ca4d
Author: Andr=C3=A9 Draszik <andre.draszik@linaro.org>

> mfd: sec: Use REGCACHE_FLAT_S for s2mpg1x regmaps
>
> All S2MPG10 and S2MPG11 regmaps in sec-acpm use REGCACHE_FLAT with
> .num_reg_defaults_raw. This causes two problems:
>
>   * REGCACHE_FLAT does not implement .drop, so when an ACPM write to a
>     non-volatile register fails, regmap cannot invalidate the cached
>     entry and subsequent reads return the failed write's value instead
>     of hardware state.
>   * The common and meter regmaps on both PMICs, as well as the S2MPG11
>     PMIC regmap, have unreadable register gaps left invalid in the cache
>     bitmap by regcache_hw_init(). When debugfs inspects those gaps,
>     regcache_flat_read() warns about a zero-initialized flat cache and
>     returns 0.
>
> Switch all seven s2mpg1x regmap configs to REGCACHE_FLAT_S so failed
> writes drop their cache entry and unpopulated entries return -ENOENT.
> Also drop .num_reg_defaults_raw so cacheable registers are populated
> from hardware on demand instead of triggering eager probe-time ACPM
> reads.
>
> Fixes: 5338709089b7 ("mfd: sec: Add support for S2MPG10 PMIC")
> Fixes: 3a17ba6557e2 ("mfd: sec: Add support for S2MPG11 PMIC via ACPM")
> Cc: stable@vger.kernel.org
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>

[Severity: Low]
Should the Cc: stable@vger.kernel.org trailer carry a version qualifier
such as "# 6.19+"?

Because Fixes: 5338709089b7 ("mfd: sec: Add support for S2MPG10 PMIC") is
present in v6.18, an unqualified Cc: stable targets v6.18.y, where this
patch will fail to build since REGCACHE_FLAT_S was introduced in v6.19 by
9c7f7262bc1a ("regmap: add flat cache with sparse validity").

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-sec-acpm-f=
ixes-v2-0-6f20d64def7a@linaro.org?part=3D2
