Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796211624;
	b=wLSyWIYuVpjdB0wrXfXFHWaNciOsx/FThPVslrZdkBV6MaqYeuk/iwthC05u+tS5mYB6
	 23e5uWYy3uDeealFirNMZg9fr7RcbZiBtcOfot3Yd2Bj5/FFPF3w2Gx3zCaJygxUbcHqn
	 E1MsxPtLpA5c54DiC12lo6aYMcBxl+HYfkwRhXaU1wQPNK5IgeZoq4dcbJxFwbQA9o6rP
	 IETQuaACQaBM6vgLNLBMjUQHd6T5fYoyz5ILW5rn+ZD5FtcFwfGATGB9qOQqoEs8ns+P/
	 xrCN54cEZ3yvE+RZHmfdVhM0lBPUXNw1WmbObfm2EZcM8Mv0vNp9olHKUvJcRtISLrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211624;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=3uVDD02vdhqSMp6LjOF+ZCRhv7LWEoaBEfsMv8L9beQ=;
	b=fqD1KeDdSbhsKhV1HI9au2QCnTxEqvf2GCNRsMk2zelcGw93wdwongOQPjiRSZY3gArM
	 M0OeGIS9N5LUvA1Zg7Mnkxq9dEICYB4U2KeLebPGBVLPIQeiq+P+I4cUUxgtDwne8GyIq
	 30nPSEUxzGlUFBfsy6LucLlnPR5DBBKPOlbUob43vvPHeDofVUps0Ds2XMR7FgsaaXCmn
	 rYadqlHTGLxm/B0c0XyWCnBmzCWoV7Mrt47Xp8xWSuoBjMeM/coPtxNrL0RjC6KMf9Shh
	 YIwPVo3FXijGUA6SzENGpz/+HSjKtqcW3E83bugoQsqQcv+kE+NyB2BflBWCTTrbjHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="F/QtzHEd";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CD85606A32D
	for <mfd@lists.linux.dev>; Wed,  2 Dec 2026 11:40:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F/QtzHEd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 898501F00919;
	Wed,  2 Dec 2026 11:40:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796211623;
	bh=3uVDD02vdhqSMp6LjOF+ZCRhv7LWEoaBEfsMv8L9beQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F/QtzHEdcDzuSQx+J0IeoQ7SrhzHP/n+q9lSZ9inIKU4rqxffP09tqFEgUhVmw002
	 PDoKdAJuDXYHgqNX7YtGaOuWSArwko7lsym8S+E9vsQuBkph4tIq1epCBmhlhVhYHB
	 yFQXh+VJ9ptdFaQaJPlZznDT3g7WWjWXzPiZ4m4C2kt2u+GxRfpm2P2GwqNhTUa4+V
	 OJ3BtN9NPZI/2xWJB84yNOiNdJcHRHLm36bjemLxycfpDcJvsRUfKEZ97ZUln5Kaqb
	 xjC2TOHHBRFtyJFnz6SRIGaFllNbhvgLer+BKauLr6GIrv04GQozjVjPo2dGCh2Jbb
	 g9qQDKUxssbvw==
Message-ID: <sashiko-outbox-245619@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mfd: twl6030: Fix potential stale IRQ data on removal
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guangshuo Li" <liguangshuo@mail.sdu.edu.cn>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261202-561e10a4ba-mfd-twl6030@mail.sdu.edu.cn>
References: <20261202-561e10a4ba-mfd-twl6030@mail.sdu.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 11:40:21 +0000
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mfd: twl6030: dangling twl6030_irq pointer on
  twl6030_init_irq() error
--

commit 0d54badd08eaf7b8fa7c297b5af3cca90b1459d8
Author: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>

mfd: twl6030: Fix potential stale IRQ data on removal

This commit frees the parent IRQ with the matching dev_id, disposes of
child IRQ mappings, removes the IRQ domain, and clears the global
twl6030_irq pointer in twl6030_exit_irq().

> diff --git a/drivers/mfd/twl6030-irq.c b/drivers/mfd/twl6030-irq.c
> index 502b1542186be..ffe1b5d750e91 100644
> --- a/drivers/mfd/twl6030-irq.c
> +++ b/drivers/mfd/twl6030-irq.c
> @@ -364,18 +364,15 @@ int twl6030_init_irq(struct device *dev, int irq_nu=
m)
> =20
>  void twl6030_exit_irq(void)
>  {
> +	unsigned int i;
> +
>  	if (twl6030_irq && twl6030_irq->twl_irq) {
>  		unregister_pm_notifier(&twl6030_irq->pm_nb);
> -		free_irq(twl6030_irq->twl_irq, NULL);
> -		/*
> -		 * TODO: IRQ domain and allocated nested IRQ descriptors
> -		 * should be freed somehow here. Now It can't be done, because
> -		 * child devices will not be deleted during removing of
> -		 * TWL Core driver and they will still contain allocated
> -		 * virt IRQs in their Resources tables.
> -		 * The same prevents us from using devm_request_threaded_irq()
> -		 * in this module.
> -		 */
> +		free_irq(twl6030_irq->twl_irq, twl6030_irq);
> +		for (i =3D 0; i < TWL6030_NR_IRQS; i++)
> +			irq_dispose_mapping(irq_find_mapping(twl6030_irq->irq_domain, i));
> +		irq_domain_remove(twl6030_irq->irq_domain);
> +		twl6030_irq =3D NULL;
>  	}
>  }

[Severity: Medium]
Does clearing twl6030_irq only when twl6030_irq->twl_irq is set leave
twl6030_irq dangling after a twl6030_init_irq() error?

twl6030_init_irq() assigns twl6030_irq with devm_kzalloc_obj(), but does
not set twl6030_irq->twl_irq until request_threaded_irq() succeeds or clear
twl6030_irq on its error paths.  When twl6030_init_irq() fails, twl_probe()
calls twl_remove() -> twl6030_exit_irq(), which skips twl6030_irq =3D NULL
because twl_irq is 0.  Once devres frees the buffer on probe failure, a
later probe failure before twl6030_init_irq() reallocates twl6030_irq will
call twl6030_exit_irq() and dereference the freed twl6030_irq pointer.

Resetting twl6030_irq =3D NULL unconditionally at the end of
twl6030_exit_irq() (or on the error paths of twl6030_init_irq()) would
avoid the use-after-free.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202-561e10a4ba=
-mfd-twl6030@mail.sdu.edu.cn?part=3D1
