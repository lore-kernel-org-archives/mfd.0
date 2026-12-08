Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721333;
	b=qVhnvqAThVbUsRdcO0/LL6H5XsKExZgmI98OdSyvGLlg/H0NWrMu1ByFYlB2NydLBjeu
	 fQJACdJyZh6M53jAkzQtnWSfMeo3LRj49Lv/+oV8pBiKxH53S/Pm0tYRdQVaQ7iYgkFe8
	 GDMACpP4FT5OAhCaNwHV8fj2kjWR8oaCxNvEbvbhEE7ZnV2Av/B9y0EPb9N587zq9TW0j
	 FkR+T/wbc0HsUvpqw3mpaLSm9doK3W1Agb21GOZ9G2YgbO5kWiHDWg9j1YWlw7PdwJ/N3
	 NEh35Q/F/L6eL1+qybE614fZv/Bkj5CQuH592j6pjdZdPKK311QUI3gboodHE9ELlUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721333;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ld2I28jegfQbRzx+PEW/G51QqKaKVHOyvUXMxh7ahs8=;
	b=094mGp2/2dZ1AvCeg0t37l4lY2Xes4xr86qGvjAuxI53YuXusMjRT2RxzqaMBYV7ka88
	 aaWr5ABouDYWLNSbpq7WxX8ZczF52ORsgkSwLE5/zaQoJpBQWVGkhNWZzzQRQzSw0FYVp
	 Es2qQRdHb9tosEF1/jJU2qmBqTKxIxTWsCZkq86eM6wPCUlyM9G8t4FW8WLP2DQtGzefv
	 JFJcfkZLpk7CQSGv3lbSrAzl3VDKy6yIfrH/QlwOIeEJx0K3scUr7U9nQXd/UoSn0XAOf
	 6b73Yb+BYWAsGLtRxWpAevwWP5YOekE1Xsj036YfDyf+DB9w0trM9/r2GvW94KcibDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="U3f2/YMb";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99789606A31D
	for <mfd@lists.linux.dev>; Tue,  8 Dec 2026 09:15:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U3f2/YMb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07D7D1F0092B;
	Tue,  8 Dec 2026 09:15:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796721333;
	bh=ld2I28jegfQbRzx+PEW/G51QqKaKVHOyvUXMxh7ahs8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=U3f2/YMbtPy80S2LUAd1hPSb5APdo0Peah5lRxcme9nNTN30O5QIVxEnjt+HOfv8t
	 F4EYYddNFxZ5wlomjfCYu7AdzU3JWzpt5tZyompPhKr2VTyg4l0tPDBLkvoSBmKIuZ
	 EiToXqaePm+zrsY5aZ5BBx8IWQaKk8MiP4vt91wNSqGIgUnmMWb2WJrnVZgFmsoS9V
	 DVaGedUsP2Z4OwbKksxJzLbmrT+l/zBxID5EN1hGAzOJIpjW+6zr68KLH/DsnWMGMz
	 va3045Wwtek18Md0yau0Vx6A2CixWqHdIU33ehJOENg+u9wfObji5tHQ3E6Op6RA8B
	 y24fke/2hQKaw==
Message-ID: <sashiko-outbox-256061@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] mfd: qcom-pm8xxx: Use raw spinlock for SSBI regmap
Reply-To: sashiko-reviews@lists.linux.dev
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261208090233.214120-1-shanshanzhang711@gmail.com>
References: <20261208090233.214120-1-shanshanzhang711@gmail.com>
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
Date: Tue, 08 Dec 2026 09:15:32 +0000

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
> The critical sections only perform MMIO accesses and short udelay()
> polling, which is valid with interrupts disabled under a raw spinlock.
>=20
> Fixes: c013f0a56c56 ("mfd: Add pm8xxx irq support")
> Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208090233.2141=
20-1-shanshanzhang711@gmail.com?part=3D1
