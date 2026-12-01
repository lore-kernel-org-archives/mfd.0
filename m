Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796119018;
	b=M/enaUevYgMeAloIqn7xJFr0Q3sEesDNYqOQoWYy9oKHqORhpkwoMk/Diedd3pV5gIjw
	 HwYp6xOqUQCOjCJPKlYJIVwd6fEcM+kL9qLuJZ8ZKibdWACuNNoRAXoMQpa0jgssaT9k5
	 nY5OEtneMey24W11XzGp7FGrNtnLcD7VJt7tDxj2JPk0r/2y/L+WcXeBOACVVeuMQ+rKy
	 B5C+ikstjuJFwR1vrSi0yornVwoxs01LvHOr9qRrEdfvd0Tbf/ZJlpo5RFiL1ZVvPRc8j
	 u2lFNMEfmDNNwntt7f5Y5sUNrhsEs7quqJj2IResAGdcNdVAucS2zYqAiZf75in7ohA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796119018;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=iHd6KAJJ/B/zN7lzYhHvkBoRG7OVHaWZTKvHq21etEk=;
	b=Wwm7cO8ggVcq7a6q6BIqIfQAxNCHmyI8LIOF1Oi9srWz4oWgs33UrUUEWw+QqJKuA+kw
	 KxBCRuYGFnKVk0nSt1yiKdZlfOpaeE4F1tUBQRdyIDzlVVeWI6ST0qhpJbC6Hg4Ck6m6T
	 2uMy/ghX0s4y+getmQHzoGPX78Yw0GVERZVdI/s8zVmIm/OJh3vMf7rvAp1lFaUQfrN+d
	 SXAXkCeijnzV3QlPOvzPsq+zbGgFKUvY8oQOyPaBNIP/wta4BJ8g8LqqWEhhAA5go3FtL
	 Jg3MnAZl2PXFBGcMhTzSSTgiuCHUim2qVl41JXigxKGbBWcq99fWjWZPS9fqAIkwK/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NF3BGGnS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32C1E606A33A
	for <mfd@lists.linux.dev>; Tue,  1 Dec 2026 09:56:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NF3BGGnS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7469A1F00893;
	Tue,  1 Dec 2026 09:56:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796119017;
	bh=iHd6KAJJ/B/zN7lzYhHvkBoRG7OVHaWZTKvHq21etEk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NF3BGGnSeEEHL0TJDrvI7zk5RPj+357TymTo4/Rk4kBzOfwfHsB5VykITiE7zfM3a
	 PIjgqqVkLkRQXCzBdT+fHvoiaqB8ZOsfFTwCCuZ5Y8dfnLCiupdqHYOEmrunZH5GAR
	 p+AiUr9EttnPyArayfCOD5VrXptbfyNTPEthX2EnjiSOFXY9lmWIiH8wVPmhxWgtcE
	 ptBtezEaK8T5vW/GUBq/wuJtjaI3QDPZESOMKXLdP5ssF7yo3tJuQUL27GGz+itfVD
	 +Kvj40ATMNTtAXii6n83Nj727SIUyT2H8qzL0dBIwA59SZHF9hh/74eJWsS/abe17q
	 co0fv9n1a4Hqg==
Message-ID: <sashiko-outbox-243011@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] mfd: Convert to subsys_i2c_driver()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Peng Fan" <peng.fan@linux.dev>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261201-add-i2c-subsys-mfd-v1-2-e7b1db408abf@nxp.com>
References: <20261201-add-i2c-subsys-mfd-v1-0-e7b1db408abf@nxp.com>
 <20261201-add-i2c-subsys-mfd-v1-2-e7b1db408abf@nxp.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 09:56:57 +0000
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
- [Low] mfd: exit-less drivers converted to subsys_i2c_driver()
--

commit 14a41c42fcfdc5229494b4b2ee13de3e1844671c
Author: Peng Fan <peng.fan@nxp.com>

mfd: Convert to subsys_i2c_driver()

This commit replaces open-coded subsys_initcall()/module_exit() I2C driver
registrations in MFD drivers with subsys_i2c_driver() or
subsys_i2c_driver_probe().

[ ... ]

> diff --git a/drivers/mfd/as3711.c b/drivers/mfd/as3711.c
> index b123195d911cf..ef5ceaa2fb071 100644
> --- a/drivers/mfd/as3711.c
> +++ b/drivers/mfd/as3711.c
> @@ -203,10 +203,5 @@ static struct i2c_driver as3711_i2c_driver =3D {
>  	.probe =3D as3711_i2c_probe,
>  	.id_table =3D as3711_i2c_id,
>  };
> -
> -static int __init as3711_i2c_init(void)
> -{
> -	return i2c_add_driver(&as3711_i2c_driver);
> -}
>  /* Initialise early */
> -subsys_initcall(as3711_i2c_init);
> +subsys_i2c_driver(as3711_i2c_driver);

[ ... ]

> diff --git a/drivers/mfd/wm831x-i2c.c b/drivers/mfd/wm831x-i2c.c
> index 7fbeae088b244..3049406684ada 100644
> --- a/drivers/mfd/wm831x-i2c.c
> +++ b/drivers/mfd/wm831x-i2c.c
> @@ -97,15 +97,4 @@ static struct i2c_driver wm831x_i2c_driver =3D {
>  	.probe =3D wm831x_i2c_probe,
>  	.id_table =3D wm831x_i2c_id,
>  };
> -
> -static int __init wm831x_i2c_init(void)
> -{
> -	int ret;
> -
> -	ret =3D i2c_add_driver(&wm831x_i2c_driver);
> -	if (ret !=3D 0)
> -		pr_err("Failed to register wm831x I2C driver: %d\n", ret);
> -
> -	return ret;
> -}
> -subsys_initcall(wm831x_i2c_init);
> +subsys_i2c_driver(wm831x_i2c_driver);

[Severity: Low]
Should as3711_i2c_driver and wm831x_i2c_driver use subsys_i2c_driver_probe()
instead of subsys_i2c_driver()?

Neither driver had a module_exit() callback prior to this patch (both are
built-in only via bool Kconfig options), so converting them to
subsys_i2c_driver() adds an unused module_exit() callback and differs from
the other exit-less drivers in this patch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-add-i2c-su=
bsys-mfd-v1-0-e7b1db408abf@nxp.com?part=3D2
