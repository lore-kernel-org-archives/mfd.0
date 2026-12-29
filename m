Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798524596;
	b=Gtv52VzKHo+uNlDhCg/zEip5CBsWCVfOOon+VBsWIoVDVX8KywAGGipT22gWbgC2tYPW
	 ooGYJTELNoBOgT23prBmoiSG1tUPEgahs8uuu9m224ZZqV2vUC9Yy2KCrhthgypNsHq7e
	 ZmuJV6r3BnHdd0tPq0MEmCZdpHSggD0UL82G35mJ03deg54D6GksrzZl2RgvzjejAITs5
	 gNeBCU2N/is7o6nzXL9Mlv1Ht4mteuGn8AUoY1hEZ4k4RAbHSTnP3EnJwsKYrQG2zMPTc
	 2Zf4wtrfTCRGB5ty7DNBlCc6cLx5dZSqnPBeOKwol8PsVdadc2UOEpFBmgNBqVUT6Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798524596;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YpGJfmVIUQKfqoMu1QLxChuaUuCuHw9aEjXtK3sXl84=;
	b=s0mGMizmPvYFA4iki3Q2lODMkSzbD5WupfNeAC/C/eZQAq0sCnbyN+biP++FTkLXs1WX
	 sIRkbXkui29f8uR4W9ckyfWmxksmruwkxexqbpCOrJSINopx7afVN4Tq4diyt1otq/ZKS
	 RrhXzJEaU7r9WcI2Dzk3KdVTkMq6CHuTxRuETNydTItsHn5rIi6rCmp+N/IUtAHV//tSF
	 sBU/xYyg1skU6FlJf93uCdVoQmLz0Cqy0vNkOVbD6NGTu4tdJTAuTqLp4K9j4Ap4nhAAo
	 GZd5YwpOYn67n7/ZuuS9f45yFGNQz6oBNc7MSvEaq2BnBi7HnBKmWp1MVavwEAKHptA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nxu6MAx0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E90A2606A31F
	for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 06:09:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nxu6MAx0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3DA91F000D9;
	Tue, 29 Dec 2026 06:09:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798524595;
	bh=YpGJfmVIUQKfqoMu1QLxChuaUuCuHw9aEjXtK3sXl84=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nxu6MAx0SglYY7R3qaXcKMNXn/qm6wV66yItPiM8p2P4hHhOLTNnBtwaAwPC+UZ6q
	 qceOr1aiK/tlRu5MPw/qcSWc41gtD9TDyW3DiDvGPZp2hU+C428DaCCkBMkjbCIIRY
	 eP7RSEEsCCyvfhg6rU51DCvv/0ek+mttk0Qy80JcuAsalsc44rz8j/M+6EM1WZtD4m
	 +Yczee9vF3BaqqmeE7QM/Za0v0rBVXa1hFXzSqQuQG3mBgyIZRnxE1c7NvVrgeVnTM
	 H5GZbm9XSbOZBIswOtnn/BtrFk1B+9a1BUWVOoCCm308DZ+d8ftC87QLkiOUokmsox
	 sEp/Eajglrb2w==
Message-ID: <sashiko-outbox-291197@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/4] mfd: tc3589x: Free the interrupt on probe failure
 and remove
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuho Choi" <oss.patchbox@gmail.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261229060013.3907266-7-oss.patchbox@gmail.com>
References: <20261229060013.3907266-6-oss.patchbox@gmail.com>
 <20261229060013.3907266-7-oss.patchbox@gmail.com>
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
Date: Tue, 29 Dec 2026 06:09:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mfd: tc3589x: devm IRQ freed after child removal deadlocks
  free_irq()
--

commit bc6df265b005f9778067e3ab5dee7020fe951cab
Author: Yuho Choi <oss.patchbox@gmail.com>

mfd: tc3589x: Free the interrupt on probe failure and remove

This commit converts tc3589x_probe() from request_threaded_irq() to
devm_request_threaded_irq() and drops the error log on failure.

> diff --git a/drivers/mfd/tc3589x.c b/drivers/mfd/tc3589x.c
> index ca506c157bde9..ae9e72f4f455d 100644
> --- a/drivers/mfd/tc3589x.c
> +++ b/drivers/mfd/tc3589x.c
> @@ -409,13 +409,12 @@ static int tc3589x_probe(struct i2c_client *i2c)
>  	if (ret)
>  		return ret;
> =20
> -	ret =3D request_threaded_irq(tc3589x->i2c->irq, NULL, tc3589x_irq,
> -				   IRQF_TRIGGER_FALLING | IRQF_ONESHOT,
> -				   "tc3589x", tc3589x);
> -	if (ret) {
> -		dev_err(tc3589x->dev, "failed to request IRQ: %d\n", ret);
> +	ret =3D devm_request_threaded_irq(&i2c->dev, tc3589x->i2c->irq, NULL,
> +					tc3589x_irq,
> +					IRQF_TRIGGER_FALLING | IRQF_ONESHOT,
> +					"tc3589x", tc3589x);
> +	if (ret)
>  		return ret;
> -	}
> =20
>  	ret =3D tc3589x_device_init(tc3589x);
>  	if (ret) {

[Severity: Medium]
Can deferring free_irq() to devres deadlock driver unbind when an interrupt
is pending?

tc3589x_remove() calls mfd_remove_devices(), which runs before
device_unbind_cleanup() -> devres_release_all() frees the parent IRQ.
Because gpio-tc3589x has no remove callback to mask pending GPIO interrupts,
a bit in TC3589x_IRQST can remain set after the child handlers are detached.

CPU0                                irq/N-tc3589x
tc3589x_remove()
  mfd_remove_devices()
                                    tc3589x_irq()
                                      handle_nested_irq() /* no action */
                                      goto again  <-- spins forever
device_unbind_cleanup()
  devres_release_all()
    free_irq()
      __synchronize_irq()  <-- deadlocks waiting for thread

With no child action left to clear the hardware source, tc3589x_irq() keeps
re-reading a non-zero TC3589x_IRQST and jumping back to again, so
devm_irq_release() blocks permanently in __synchronize_irq() while holding
device_lock().

Freeing the parent IRQ before mfd_remove_devices() in tc3589x_remove() (and
on the tc3589x_device_init() error path) would avoid leaving tc3589x_irq()
enabled after its child handlers are gone.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229060013.3907=
266-6-oss.patchbox@gmail.com?part=3D1
