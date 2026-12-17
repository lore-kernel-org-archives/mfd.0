Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507010;
	b=d1SSrXvG/lxJ6bnp+fqnMXNJ6XKsu9xUQrstVNgmULMf2YC/YUU61esl4bh9q+qUiv2V
	 FUz0pdlPwiyC+GKkifbZ2SNDn/ix8jwKTonQ0RhVWTn9k1qWS/G7HSc+ofMwAdMCbv8Tk
	 cnQsMLjI+4APiUn5mGoRZjcN6qtFjg/CxDnGB7aPDTQvHh9F4qFV6v/P18tej56+9zMXP
	 8lL8h6tlUDKrVix66MLaH1e9z1LWGVwVxw31Sc+cIe5pNltLRvqBFh30b8KWuS5+hh889
	 lQPPK0XQtSIWrp4XQKsayTyxxp7c2nr1VHhC7fJr/g0iYkCS8EbKk97Znf0rr6lo4LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507010;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=g4cVt4gw0d+sfB76SZ1CiGSvaxW/Z3MJrY+cd/sw24o=;
	b=0OBPrtnEzIkoACg8yyw58/Lw15wj6Xax9kY9BCPU7WL4FZ0Lay0xlA8ZxlqHn8tPr3wW
	 HdcZdg7/+Reg/VUZq1oPp/kdJ3eSrUF9vDidQoECcE+6qOAQXYTxr46gbHzCYQEZL7SlA
	 QMtrhqQ5u0KjN54VeptYmJMgl4EdYgQlpHOqe4Xtb08BIUxfd+IML/kD83exUVTmE6nzx
	 Otyxn+xKuYVDcS+jddDQGxXU3LNrFcoa+A/B+7uiMFx+i/zviiRpTSSd0ASOuvyOKVhID
	 uNsmJCkNg+2QYjv+yAWrNaHV2TypYyXVeTZMtZ0YoL5O8ji7ziPf3XKr+N8zq2o72cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Nf71df/D";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 013FA606A693
	for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 11:30:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nf71df/D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64D2E1F01568;
	Thu, 17 Dec 2026 11:30:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797507009;
	bh=g4cVt4gw0d+sfB76SZ1CiGSvaxW/Z3MJrY+cd/sw24o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Nf71df/D39aWKTUMu/mYHcSqgA0Z02kCleAg2BN+Y5QNEfmZHaskJ+Kj8mQx0ValV
	 7gCNL+gQ3hOme4E2DygyIH5kNC9/NAwppyq/t2DQozNVobD7ZE0D5dxNVPY35tuAvx
	 6WtzLXRjhBnOQ8+XH4LOGnk1vS1VEWa9Hn77zlss/5R/ZFy6kwDbBs1jz0urDm8EFs
	 J618MqBm08Gx2aLHbWZHrZYZETF7mqHZsGsCo+kIo0Wowgtm1Y6Ys0KjcdHLoQcTQE
	 Hr4m0DtFrccJv14bSQFgVGovurK0fKsQ5Jj3WftMA+rHsy395MPlD6TC5+LCGYWnSK
	 fkQmRxbYt0SLQ==
Message-ID: <sashiko-outbox-275137@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] mfd: tc3589x: Fix resource leaks on probe failure
 and unbind
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wanhui Fu" <fuwh1120@163.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261217111934.3848234-1-fuwh1120@163.com>
References: <20261217111934.3848234-1-fuwh1120@163.com>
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
Date: Thu, 17 Dec 2026 11:30:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] mfd: tc3589x: parent IRQ freed after MFD children causing
  unbind deadlock
--

commit 80a76abcb5c493eacd0ba49fbc43601e5f9f9e52
Author: Wanhui Fu <fuwh1120@163.com>

mfd: tc3589x: Fix resource leaks on probe failure and unbind

This commit converts IRQ domain teardown, parent IRQ registration, and MFD
child registration in tc3589x to devres-managed helpers, and drops the
remove callback.

Link: https://lore.kernel.org/all/tencent_B020C4282210FCEB4C140D22B8A5E7C4C=
307@qq.com/
Link: https://lore.kernel.org/all/20260921104730.354304-1-lgs201920130244@g=
mail.com/

> diff --git a/drivers/mfd/tc3589x.c b/drivers/mfd/tc3589x.c
> index f812e7551f096..1be992a5169ed 100644
> --- a/drivers/mfd/tc3589x.c
> +++ b/drivers/mfd/tc3589x.c

[ ... ]

> @@ -410,13 +421,11 @@ static int tc3589x_probe(struct i2c_client *i2c)
>  	if (ret)
>  		return ret;
> =20
> -	ret =3D request_threaded_irq(tc3589x->i2c->irq, NULL, tc3589x_irq,
> -				   IRQF_TRIGGER_FALLING | IRQF_ONESHOT,
> -				   "tc3589x", tc3589x);
> -	if (ret) {
> -		dev_err(tc3589x->dev, "failed to request IRQ: %d\n", ret);
> +	ret =3D devm_request_threaded_irq(tc3589x->dev, i2c->irq, NULL, tc3589x=
_irq,
> +					IRQF_TRIGGER_FALLING | IRQF_ONESHOT,
> +					"tc3589x", tc3589x);
> +	if (ret)
>  		return ret;
> -	}
> =20
>  	ret =3D tc3589x_device_init(tc3589x);

[Severity: High]
Can requesting the parent IRQ before tc3589x_device_init() deadlock unbind
inside free_irq()?

Because devres tears down in reverse order, unbinding tc3589x removes the
MFD children before devm_irq_release() frees i2c->irq.  Unbinding
tc3589x-gpio frees its nested virq without masking or clearing the GPIO
interrupt registers, and dummy_irq_chip leaves the source unmasked too.

unbind thread                     tc3589x_irq thread
devm_mfd_dev_release()
  mfd_remove_devices()
    tc3589x-gpio unbind
      devm_free_irq(gpio_virq)
                                  <parent IRQ fires>
                                  tc3589x_irq()
                                    handle_nested_irq(gpio_virq)
                                      no action; IRQST stays set
                                    goto again  <-- spins forever
devm_irq_release()
  free_irq(i2c->irq)
    __synchronize_irq()  <-- deadlocks waiting for tc3589x_irq

With no child action left on the virq, handle_nested_irq() returns without
clearing TC3589x_IRQST, so tc3589x_irq() loops on goto again and free_irq()
blocks forever waiting for the thread to stop.

Requesting the parent IRQ after tc3589x_device_init() would let devres free
and synchronize it before the child handlers are torn down.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217111934.3848=
234-1-fuwh1120@163.com?part=3D1
