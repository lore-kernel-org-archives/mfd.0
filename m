Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942906;
	b=xaUv08USeBJLKr2NQFTvww7wRV+6eWpPneNDJIbChgOlBnIcUHzafWT9L0uzh10gHChK
	 Kos509TCUvo46e703nxz8bGf51TnKn8QYUF9jWy2k+OKXBfLQ0BgTD58PyWbg6zbpuTN1
	 VclXhlcTVTO5/F8khLxCiJ0X2RZRR3Gdkm6VZp8E3l8YVR+J9JK8dkdCgLsndUgWHnc76
	 ktFy8Caz1U0WoZS4akYVB8BXXsnjSKhYT1zf/xR6SCPghEFOo9ms1qLE0pgODWwt4IkVq
	 Vh61EzVjESUrSKWMcbwCX/52vtZILM1XJj3hC8McdqoYimVdEG5wfeuaRx3F5Hm9gTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942906;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=V07nJVJ6+aSxmK4X5j8Qy9kb5Re/CKDd8yrA+R8PwCM=;
	b=R8m7WH/rQ8cCvSOVwtaNMUgNVulXrVp6oQrwpeoOEEiMlXScIBoDJ44nakeAzgZ4nPE3
	 bX6MtHQX2lwBl24caQCKb/SNnHJk7S/U0NuZCIO4+T6tBNy7v8+JqkgA8I2hnJWu+tiqM
	 qTjkXjzX9JIrs0p0EH59JIUeZQByIEITgepbWLvTjlOwvratyxt77aU6GRvYIy0Ao5sHu
	 BaRhZpBu4Kx7JVeL8JkZ3JD2vaKzjVuM0ilAC2F5TVA+nZZvoaKNCLHjFKG7K6EG8c7aT
	 8dWkThBqpfQ5EVLTTssEFUrVRcQWAMz16LO1a9iOiUY2vjfkDkdysPvOnMpNyvxCAgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oRi8hdng;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DCF3606A334
	for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 12:35:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oRi8hdng
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F4361F000DB;
	Tue, 22 Dec 2026 12:35:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797942906;
	bh=V07nJVJ6+aSxmK4X5j8Qy9kb5Re/CKDd8yrA+R8PwCM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oRi8hdngf9I8e3+mCZHNsQ9RsdR9RJ0ezIdRBSzPYPtUktCp6IIAZozh+dHWwlnWE
	 U6yXnQ7FS2sABZd5kGXdmT8X+UlsVkLh8/JV/dCQmrJPbOizD+3/6XnIJkWiRua54T
	 Q1dzVDw7kJqvcJJd5RNCyfWf/q9FAREFAFsZEEEPGekIDMpWYDO+WfyYN//9cwwpgs
	 haDi7tg4F40kmDxlyCuTpwABmujgTYi9CuSXto4rM+ceozzp1JCUaS4yR0Y7xozak/
	 vvlnXSYIScOgcIp4iLcb0rOyTQKEtZy4vLsOtP+nOGu5UwZGEAzstEkMIxUmA4Y2AC
	 TwL8mTwGXtw7A==
Message-ID: <sashiko-outbox-284267@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/4] mfd: 88pm860x: Release the PM8607 IRQ domain on
 removal
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guangshuo Li" <liguangshuo@mail.sdu.edu.cn>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261222122519.1097131-5-liguangshuo@mail.sdu.edu.cn>
References: <20261222122519.1097131-1-liguangshuo@mail.sdu.edu.cn>
 <20261222122519.1097131-5-liguangshuo@mail.sdu.edu.cn>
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
Date: Tue, 22 Dec 2026 12:35:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] mfd: 88pm860x: device_irq_init() exposes raw hwirqs 0..21 when
  i2c->irq is 0
--

commit 54e614100f7d8107312d6070902af6a30bc50ab4
Author: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>

mfd: 88pm860x: Release the PM8607 IRQ domain on removal

This commit skips IRQ descriptor allocation and legacy domain creation
when i2c->irq is 0, starts descriptor allocation at IRQ 1, and disposes
of the PM8607 IRQ mappings and domain on request_threaded_irq() failure
and in pm860x_device_exit().

> diff --git a/drivers/mfd/88pm860x-core.c b/drivers/mfd/88pm860x-core.c
> index c64a13e677a73..f0ac213d103c4 100644
> --- a/drivers/mfd/88pm860x-core.c
> +++ b/drivers/mfd/88pm860x-core.c
> @@ -611,29 +611,42 @@ static int device_irq_init(struct pm860x_chip *chip,
>  	if (ret < 0)
>  		goto out;
> =20
> +	if (!i2c->irq)
> +		goto out;

[Severity: High]
Can this leave chip->irq_base at 0 and expose raw PM8607 hwirq numbers
as global Linux IRQs to the child drivers?

When i2c->irq is 0, this jumps to out: and returns 0 without allocating
IRQ descriptors or creating the domain.  This happens whenever 88PM8607
is the companion chip, since pm860x_probe() creates chip->companion via
i2c_new_dummy_device() with irq =3D=3D 0.

Because device_irq_init() returns 0, device_8607_init() still registers
the PM8607 subdevices with irq_base =3D=3D 0 and a NULL domain, so
mfd_add_device() passes raw hwirq offsets 0..21 as global Linux IRQs.

As a result, 88pm860x-onkey hits a WARN() on IRQ 0 and fails probe with
-EINVAL, while the other child drivers (rtc, touch, battery, charger,
and codec) request unrelated host IRQs 2..21.

Skipping IRQ-dependent subdevices in device_8607_init() when
chip->irq_domain is NULL, or returning an error from device_irq_init(),
would avoid registering children with unmapped hwirq offsets.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222122519.1097=
131-1-liguangshuo@mail.sdu.edu.cn?part=3D4
