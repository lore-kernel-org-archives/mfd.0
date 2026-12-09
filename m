Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785831;
	b=KSVGgrkcS0rZDC9BSK/C3PfID2dZ3HVsNM6mgEmJJEfn7wh/dmVRIvktlQYzXxxj7Vmz
	 6tFJI0bVegehUjrY1kB7gIt6PfWbTuRVW4VTasZ4TrIgA3HpB97X9KfyZvx16BPpiV8oA
	 bsluvshPtkQi/43vXwNrtCoDQJHzUWKQTd1gPoBE3DFb+FaZJen1NAW1SuWKO2+G9YTQf
	 ClCee6JjS2QcvXw8a+CAcwIWgcNx6rr4M4bZlEeEG901Y89wYHHAJNEbPB6P4f1FyXH+N
	 /mDgpFpFmtR3UE/19JX2+RcNW1bIp4/Yx1GwSmG4E5meyFVXY1J+F0s6GWFLMeDZ+bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785831;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8q8fDmgQbkNCCqqxMYzaikn2Y6RcjC2PdNPtMsvs5wQ=;
	b=ibwhiQLkE+UGuUk/2NBDwIYOcRD68pC0WOBvqJsZoSAIMY2Leg61rN6OlyN8Q4DeCNWO
	 7V8U+uX3rvxoM6Drds2zUFQPR+Knc8E6t8F2a0sD/rZ8VXrG2VHVocjbAb1mfZvF00XUK
	 LkujMfkcfIM8CuljnrdDTAV3E7bB5+emtoG+jicgEQe0grrqnkL8M8Ff8Hgr70hqKU93C
	 /7tQ5TDX0UyQ2ZRfFq+GByEeezJvF1r+M7ls/9XMXP8MuCuwg3MyOeGKTMZ7QtiSYioW+
	 Ba2HBHF0Iuln38p9b66x/KBZUvVh/GUfkaORTCFtZ1d3hkLILl0VaWzhKLfoHJEO3uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FuggLnLR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77955606A320
	for <mfd@lists.linux.dev>; Wed,  9 Dec 2026 03:10:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FuggLnLR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CBFE91F0092B;
	Wed,  9 Dec 2026 03:10:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796785831;
	bh=8q8fDmgQbkNCCqqxMYzaikn2Y6RcjC2PdNPtMsvs5wQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FuggLnLRu+eTLL1Y++1gwmkUoJjfGumZdjH/ljgIcdHOtSdxuw/tLQYwHrWtu7ru2
	 mydWRIQBx1+5UwsXadfOGKKLRSPCxj+I4uik1k1SdIk/8ukyk6oy8BZKsYw6fUlJij
	 8MPRCKVjvY5Igzpv8OeXlvmfdWctNPXlIRa3XfQD88G/Go9MuEOc2OF8BEh9BRadHy
	 pCW25Rx9Kooblv83Hua1YNsr3q8hPyEDvcbtj71rVxsXpLE0hdCUM/R4sIxIZqee0k
	 1VfhKopFZywZiuPbz14y7Rz1a+H9olMSiH5ObFvnVuCrwL7VkfSv2mmFkCoeCDBSO9
	 SclZdBTk71KDQ==
Message-ID: <sashiko-outbox-257962@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] mfd: qcom-pm8xxx: Use raw spinlock for SSBI regmap
Reply-To: sashiko-reviews@lists.linux.dev
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261209030106.222878-1-shanshanzhang711@gmail.com>
References: <20261209030106.222878-1-shanshanzhang711@gmail.com>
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
Date: Wed, 09 Dec 2026 03:10:30 +0000

> The PM8xxx PMIC interrupt controller is a regmap whose .reg_read and
> .reg_write callbacks go through the Qualcomm SSBI bus.  The regmap is
> created with .fast_io =3D true and without .use_raw_spinlock, so it is
> protected by a spinlock_t; the SSBI bus serialises ssbi_read() and
> ssbi_write() with another spinlock_t; and pm8xxx_config_irq() takes a
> third spinlock_t, chip->pm_irq_lock.
>=20
> On PREEMPT_RT all three spinlock_t instances are rtmutex-backed
> sleeping locks, but they are taken from atomic context:
>=20
> - handle_level_irq() calls the irq_chip ->irq_mask_ack callback with
>   the raw desc->lock held, and from hardirq context.  This leads to
>   pm8xxx_irq_mask_ack() -> pm8xxx_config_irq() -> pm_irq_lock, the
>   regmap lock and ssbi->lock.
> - request_irq() -> __setup_irq() -> __irq_set_trigger() invokes
> [ ... ]
> spinlock.
>=20
> Fixes: c013f0a56c56 ("mfd: Add pm8xxx irq support")
> Reviewed-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
> Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209030106.2228=
78-1-shanshanzhang711@gmail.com?part=3D1
