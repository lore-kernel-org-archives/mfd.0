Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796966968;
	b=hNGZxrqRYIj/YM3x7VZz2KbtNbw887CY3slz52v8G0TzFwGtGiJC2p+fxBberaoiDH/b
	 eJPbAaXMCvn44NNPUGLtl6w/v9u46FZbkfnHNYRdeX455zoOASVTjubsxQS/liVRzoIXB
	 GoalLiSsdWIJzLCC+7s4EMozcO5bUbNlk1HKhTn1U+r7KUDmp9lRwxZ/IwnR3HfZm6m6J
	 kaYxLHbbIjWN6rFNDKHX8k6sWwZbeSF5pw1QUUxLEi5blJaBON9X9X8ombN5GN4c552Lo
	 9OPIa7hH3GPm43Zsfq1756ybr41p4sDzye0L41FWrSprL4Q9LfjjMFCbJK1igzfmxHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796966968;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lChTqdf7Wl0fKUI5ZE7Ll7Ii2EFwvBuVK66YM3TS4rg=;
	b=tiaHelM4tltXVmucr48CY5akXPjqB1KxKs+sUgUafrGsEuzTpsXJliJWqyu4aBwkdw52
	 vL0fNA+HiIHJ5j5c5AhXVL3RkBSL5ESixbhbi/9IUCUFzDmTreJ+MBMlbDJx+uVmtgc2q
	 z3Pauc6KkC7mzYOAsw688Aeef9QGGCYXnXkoZ8hH1Yz0kICLI1qq1g9Tj/Qip9vYChf2W
	 ma6RJjfCY9V0yDlBQ7xeemp4zYOiRlhrsCAlyjnK4Eye2PPc/mymhEpUdk5YAeLuq+456
	 iUPtWZrm0m6j4PXa7QnDwDDLfJWG8GN5g6u92MVnnYTWJtmg3Y9B254aoJG5C16RIEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KYJG5Ov+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EE2C606A31A
	for <mfd@lists.linux.dev>; Fri, 11 Dec 2026 05:29:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KYJG5Ov+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C10E1F0093B;
	Fri, 11 Dec 2026 05:29:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796966967;
	bh=lChTqdf7Wl0fKUI5ZE7Ll7Ii2EFwvBuVK66YM3TS4rg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KYJG5Ov+Bx15BGnwiC4quVQGWi8Dlol3pKZpPZH09sXrQr6p+C8cWCRvDzByR9k3T
	 qgl+PxTvtImXjdt4/DjQ9ayhTyWFpBRDJ0wOPcJZUJs3nMq4bTqUJnn9FZEFamZY3T
	 /iwx8mNcqGU/Nz5Lo9DROHTS32SGTcBJTV3fx3/VMCDQETTHzLkTbYbwRiqbpGyhaq
	 DpMKHtxJX6+TKGDQyX62pPCqmFDvQp5Pf4CGiTTHmF5nqeDnEbWruSKfuD+EC7ShLI
	 y1ihGTq7FL9bldV6Snbu8+sGsg9c8REOD+og0CgKTBVktkyCyV1QbFvMSmqR2bTUhf
	 qapw6ciD/jAJQ==
Message-ID: <sashiko-outbox-262602@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] soc: airoha: Add EN7581 GPIO system controller
 provider
Reply-To: sashiko-reviews@lists.linux.dev
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261211051729.542007-1-shanshanzhang711@gmail.com>
References: <20261210074442.386124-1-shanshanzhang711@gmail.com>
 <20261211051729.542007-1-shanshanzhang711@gmail.com>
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
Date: Fri, 11 Dec 2026 05:29:27 +0000

> The EN7581 GPIO system controller is described as a generic syscon.
> The pinctrl and PWM children fetch their shared regmap from the parent
> DT node. Child probe order therefore determines which driver creates
> the regmap.
>=20
> The pinctrl driver calls device_node_to_regmap() on its parent node.
> The IRQ core holds the raw interrupt descriptor lock and then calls
> the GPIO irq_chip callbacks. Those callbacks use regmap update, clear
> and write helpers, so the access path is:
>=20
>   raw desc->lock
>     -> airoha_irq_unmask()/airoha_irq_mask()/airoha_irq_ack()
>       -> regmap helpers
>         -> generic syscon regmap lock
>=20
> [ ... ]
>=20
> Cc: stable@vger.kernel.org
> Fixes: 1c8ace2d0725 ("pinctrl: airoha: Add support for EN7581 SoC")
> Suggested-by: Uwe Kleine-K=C3=B6nig <u.kleine-koenig@baylibre.com>
> Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211051729.5420=
07-1-shanshanzhang711@gmail.com?part=3D1
