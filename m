Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796348311;
	b=SNnOtnt2RC661D7bQTcjvsYsFcy4ZCcknrNXK0Pyxdc+lTxIqr89kigy+JSK/ChUOSMc
	 BdWhcybHfo1kFitSKle7G31o0fXgbkmE61gzReVdUlMuJ29E0Es0XvUyD4fRbNzdwl5L2
	 WP1EzTWm8TATgW8xRXdAqBgaX/FFK+8u/0LqMBy1Io0yJx94U0MpfNPu3p3wRqEkBKYa6
	 a120m05vp4AQbGATWFmLjf8S0ObcMkAoxkwTwwAMGidM79iSgNctUoe4XZn6laOZiUO+M
	 ZC/GHpA3SEM87ds87PdXtmWSx8+NmRDUFZDUqTjvaH5GguRuknalZLq9P4eHd5WkUvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796348311;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=mjIDGlUmYQMeMMu+5yYxG8W5plSdMtGv6rW9qKU3hy0=;
	b=r1LqzmIoexM7Nlzdt5BXjAJpAtiL9RrMrsLik7tfyhXPpXrxwonjsG404PXpqkJkCakU
	 hSE00IaN+SDN1czFTmdkQg5f54zBpxCJSSyicYn9WGJ7okrvmvyxDCKm3CEcJHWNBJ2vL
	 B0BvksnY89yePrFSTo4Xknz1FpmaoxIcsNhw6T8BWBi2KhrBQBwmW1yrOCNLpVya5kKsj
	 fugzGQJjoJA8UnWucmr530OdRbJ7l2whmjbUYDmMwEssZKiBpzhEStU3Zs24g+FgKZb86
	 Jv/kpIB2VBVt7+svl3Hfcq97f3ay5jnbgONE2U/pq05OcQ3lyb5Vfklg4p/rPZTYSwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QiE6e+7W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1E51606A322
	for <mfd@lists.linux.dev>; Fri,  4 Dec 2026 01:38:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QiE6e+7W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51DBF1F000C2;
	Fri,  4 Dec 2026 01:38:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796348311;
	bh=mjIDGlUmYQMeMMu+5yYxG8W5plSdMtGv6rW9qKU3hy0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QiE6e+7WyyTvFUU1TPC3kqGAWBbKWph7L7TJntjN7lj1MXSbpWGaKa3OfofbJgejR
	 WXeseoqerbIA3Z5JW9el6Ym7MH/+fF+iSuUVrbX/jo2ZoiI5jiVginz1e67Wh61ef8
	 PSzntyXPXWIKZPTZfYplrVYbDAAQUgof2pprP05eyAmFv5A40x2Zm6FBwuDVo0KNgX
	 bc/v/tM5nDMUj2TDCjK8r/rb/BZXI0cA/5CpWqgPbSy9pwiFisEPdzqJUFRs0ucZ8+
	 y3wUZh/BChtmU6KZN1XVeq7yhAQRjkBYMRcmLvBd12fd831caAL8R0566z500S0yf3
	 C1YCvCd7NKrwg==
Message-ID: <sashiko-outbox-248905@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mfd: madera: Assert reset when requesting the reset
 GPIO
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fabricio Akio" <fabricioakio@gmail.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261203-madera-reset-request-v1-1-fcad9aca3996@gmail.com>
References: <20261203-madera-reset-request-v1-1-fcad9aca3996@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 01:38:30 +0000
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list

> From: Fabricio Akio <fabricioakio@gmail.com>
>=20
> The reset GPIO is set by raw value, low asserting reset, and the probe
> releases it after turning on the chip's core supplies. It is requested
> as GPIOD_OUT_LOW, a logical value, though, which drives it high when the
> device tree flags it GPIO_ACTIVE_LOW, so the chip is powered up with its
> reset released.
>=20
> Request the GPIO as is, then make it an output driving the line low
> whatever its polarity.
>=20
> Fixes: 16b27467f46c ("mfd: madera: Add common support for Cirrus Logic Ma=
dera codecs")
> Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-madera-res=
et-request-v1-1-fcad9aca3996@gmail.com?part=3D1
