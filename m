Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331952;
	b=hc4W0Q3hFs8/GACE3K+xwMFnVVAkgGqZwp7XjQNLLPGuYp3FqsHCPDUcgJmxHT591j4A
	 ExWAwgw7b1chyjf8B7mVN4pfyL6TWbCQpSdMSKORaK8jWY1BLCVhmaB3eRMX3KZqf0aPY
	 xlMUrCdbq3rUXBmjFJzOfA/kpXrVuz64xtjKdcnHpZnWAZnkBBlKbU9qgkKe4ZuDZIYUz
	 uzp6cYAd/eFpXWSFp0/Mppo0Qx/SZx3/jJTFc9uQGpvCSnBRcD5w4nwB8XEvatmRBxdKY
	 PFkQrVVdpy2xMeP5daMURBxP7D0WjN6VWlo3Qb2mniQMp3ujgfGRFIDI925ItSaX2Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331952;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=173Bt8AuCbTcth4q8D9m1aXUEpyLmO0Ad990O1T8g0I=;
	b=wHI0tqLgjcxLOUsuHk+GRAQMRsjXFouqDyS+5HIOk3OKRIrHY7P7RojqzawDWyAFWyQh
	 Ou2A2Nzpn19MZdGyWeHuB20nd3Ga3Wf3ozN2fd+TNlOUtXdLvf04Bzr7Bp0mFcCZWEB5M
	 xZMJD3zUg0LUVdRlNBR6ZkBTvH/jYBZGO0BqHcw5Y8MPBBGPBViteOYcCkcq7Survy5LP
	 gB7wko2BquZRQN8p498uoZ+Yl/KS8Ek8uLvoVMrBzHu0VegvESW8gqo71qiz9f07eO14x
	 3OmsM2DgexCQwRSNgy3TaLgSN3setg6Q8Grww3ox73cmC/L2y6FIE0auvANiZbZpHdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LZdbtJFa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54001606A33F
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 10:52:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LZdbtJFa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 023B11F01567;
	Tue, 15 Dec 2026 10:52:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797331952;
	bh=173Bt8AuCbTcth4q8D9m1aXUEpyLmO0Ad990O1T8g0I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LZdbtJFaogqpFdG+TPoAZZR+MGrnxgXAq38ILYxByKJ7Lft0MwsCU/RLYuc255w/y
	 Ayo0WP5fIt2y8rGZpLqHUSZ/Fleuhe17KriaFZY14QGVp9DYQSK+hN5iRgfc547d/R
	 BUoVpWkiogAONeUBuyiDWUa2s8bRt8DgLijGaYgao052GdcBg4Hhxq1Be77yrn/eBc
	 vs7p/nTe0yY7H/Q4fwwwoLqZzzwQiv2xabpKMkM/A+5CeSn8De5/YYcy17+bT3u332
	 MuqQ3vIcyPDujGKi63ecjOOonK9isUafRgRsGZW/hCj2k8vnb59KzepBQr3ky71keI
	 5RqD2Nn/cRvNQ==
Message-ID: <sashiko-outbox-270427@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] mfd: stpmic1: Do not ignore main IRQ mapping failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Romain Gantois" <romain.gantois@bootlin.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261215-stpmic1-main-irq-v2-1-e3bce7f3322b@bootlin.com>
References: <20261215-stpmic1-main-irq-v2-1-e3bce7f3322b@bootlin.com>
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
Date: Tue, 15 Dec 2026 10:52:31 +0000

> The PMIC's main IRQ is found and mapped with of_irq_get(). The driver only
> errors out if this function returns a negative error code. However, a
> return code of 0 indicates an IRQ mapping failure, as indicated by this
> function's documentation.
>=20
> Treat a return value of 0 as an error case, when calling of_irq_get().
>=20
> Fixes: 51908d2e9b7c7 ("mfd: stpmic1: Add STPMIC1 driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Romain Gantois <romain.gantois@bootlin.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-stpmic1-ma=
in-irq-v2-1-e3bce7f3322b@bootlin.com?part=3D1
