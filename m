Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840299;
	b=iyWe989SFbwlir+L7g2TucHwkzT9DfjUTHOKUDvdi7WORwBXyLJhvdznoCQfjvrj7l+U
	 KTSie4tRnnQqmkP2G3sOD7ei7ziz48hUtzzllH1oJ/xYbE6jysSxkksW0OOVUss4X65tY
	 SMl1KARci8gGEQXAalAZi3VnH4ac2vE7ZVkhDVNzhLaz4oSW/LJ7aKd2HfNJYCGoRSPCz
	 QeN7+OH2DRbXjJsqZ5Y+S/0HPS92BwLhxdt3+yOOv8I1cxNrESXiUqtcHs8hk+sPpH3Ck
	 mnAKCaixB6JHuefbkFQ/pkoC9tcNvRabyYITMZNX7QgPtuxw5IvlwyDhWDky593x7/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840299;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Wh3UEpgRIo9miyn7mH30OxOlubVQMKk9jY8/2n5XPVE=;
	b=CSXg4xZR2xYjckO/+fPQ/nXkSCjGTFs+idrxjTNIspOr0G5j5RTFvphRiTAIIwKVtTsX
	 s2fAqsr8ETPyWUeuJCehZ365K9mvrAIGXGV/JygbKRRF2zs+MYv3RgQ2Q6yQuJ74+wmuF
	 z5vHA643srYFhGp23wEV73otbUVz1x3mh6zo35loLC6+hp3aaWizYq9ZYeNkg7t+73PNG
	 nHhGKvgC4gLVluhOqXcdXn9MVwlLZkiGVyeO2lCssLpBg647CF0LeeaS0mCbcWfqzjdRB
	 rxTYw0mZAyqqwWg7s1SB4Etbb1obT7r3RaRoo430hbXqOMyFqkxrWE3QUP4if81a0EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h2pDTiqN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A0A6606A31D
	for <mfd@lists.linux.dev>; Wed,  9 Dec 2026 18:18:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h2pDTiqN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E46281F0092B;
	Wed,  9 Dec 2026 18:18:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796840299;
	bh=Wh3UEpgRIo9miyn7mH30OxOlubVQMKk9jY8/2n5XPVE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=h2pDTiqNBTIG57tmaIrFQx0DFdfyliYqXNSpBRIKgvonok1n/5IHZEJfBhnUJc208
	 wxiUjBuehQm4K7DPu0DG38sZQ7d2bcpzwn/dLOtFC9waRjswU8SWoDCwYgXbaSLDIE
	 SVVwwfzussiMXKz5NSNW7o8iElO45HeyWP0nwM/HcmxREGzZyTgcWWXY+2DLhoqe9n
	 3ywSbK6V/TtJdlEtxtsz7xZYBxePOBXA0xL0eqxzrVE0PwZ2n3WN6urcxlB4F5t161
	 Er4TP6+boE200I+eMatQ+BbnFNVK0VaRUFx9CDtoqN07JeGBakF6cmP7kQZgTgnhQT
	 aUAiB/1IHPREg==
Message-ID: <sashiko-outbox-259344@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/6] mfd: max8907: Convert to use device managed
 poweroff handler
Reply-To: sashiko-reviews@lists.linux.dev
To: "Svyatoslav Ryhel" <clamor95@gmail.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261209180645.22996-4-clamor95@gmail.com>
References: <20261209180645.22996-1-clamor95@gmail.com>
 <20261209180645.22996-4-clamor95@gmail.com>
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
Date: Wed, 09 Dec 2026 18:18:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mfd: max8907: dropping maxim,system-power-controller breaks
  DT ABI
--

commit 52ab2abc9cdcc6df92a56b066a8c7d0cb1732eca
Author: Svyatoslav Ryhel <clamor95@gmail.com>

mfd: max8907: Convert to use device managed poweroff handler

This commit switches max8907_i2c_probe() to
devm_register_power_off_handler() and replaces the
maxim,system-power-controller property check with
of_device_is_system_power_controller().

> diff --git a/drivers/mfd/max8907.c b/drivers/mfd/max8907.c
> index 81664f21ab1f5..5ba28ab2f49c9 100644
> --- a/drivers/mfd/max8907.c
> +++ b/drivers/mfd/max8907.c
> @@ -190,8 +190,6 @@ static int max8907_i2c_probe(struct i2c_client *i2c)
>  	struct device *dev =3D &i2c->dev;
>  	struct max8907 *max8907;
>  	int ret;
> -	bool pm_off =3D of_property_read_bool(dev->of_node,
> -					"maxim,system-power-controller");
> =20
>  	max8907 =3D devm_kzalloc_obj(dev, struct max8907);
>  	if (!max8907)
> @@ -242,12 +240,10 @@ static int max8907_i2c_probe(struct i2c_client *i2c)
>  	if (ret)
>  		return dev_err_probe(dev, ret, "Failed to add MFD devices\n");
> =20
> -	if (pm_off) {
> -		ret =3D devm_register_sys_off_handler(dev, SYS_OFF_MODE_POWER_OFF,
> -						    SYS_OFF_PRIO_DEFAULT,
> -						    max8907_power_off, max8907);
> +	if (of_device_is_system_power_controller(dev->of_node)) {
> +		ret =3D devm_register_power_off_handler(dev, max8907_power_off, max890=
7);
>  		if (ret)
> -			return dev_err_probe(dev, ret, "failed to register sys-off handler\n"=
);
> +			return dev_err_probe(dev, ret, "failed to register power-off handler\=
n");
>  	}

[Severity: Medium]
Does dropping the maxim,system-power-controller check break Devicetree ABI
for existing external DTBs?

of_device_is_system_power_controller() only matches
system-power-controller, while maxim,max8907.yaml still retains
maxim,system-power-controller as deprecated.  An existing DTB using the
legacy property will silently skip max8907_power_off() and lose power-off.

Checking both of_device_is_system_power_controller(dev->of_node) and
of_property_read_bool(dev->of_node, "maxim,system-power-controller") would
support the generic property while keeping older DTBs working.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209180645.2299=
6-1-clamor95@gmail.com?part=3D3
