Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997358;
	b=y1SYwrGQ0hS3juuV2qGUGQFJ+MIkirUWNkbgFOcVdayV0meUyUkOCUHjQaMofT/ck8tK
	 zfHeMwJKdySXWCDn1xFFtgnDl13CVBe/zTZIjmoHknGufhprYGqJpUvuB+NlRrVRHRIcJ
	 YW5y9EUKGrWiLqvmPvhpBJq0jUgin1jJ1SbxcR1dqMDsXYcljL9K5P2fWkHaihQkK+hA/
	 roU7qhK1BO1bIncO0KfUsY20WmE2QJ+1QtPnUrzxuGAb7gMkRjpVJRakLxAtDHPx5ZjMt
	 s0bmaOJmiq3DLJo9bkSM1Lhw1s1LFOpFZY7PKP82IvN+2nwIkUpx4nnL9HvuttcPb6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997358;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mUKjk/g4X6vViD0iyUMbb3ARr01Mv5MC7PTq23wz9Kw=;
	b=UQ/5Xl/HL8+eZ4tbDxIvjEv8SswW7r6+UWAW6I2uztqGXGWOzGGr1BB++Tm6okS2YPZl
	 d+Dgb7i7EqEcXRJwipnNYW2uLf9vLaGJXaYiIzVGL9Ag1stLpNGbZYcX23Mn2ALlHVWKO
	 nEDKXvM/VsdoBLwEjLB+T0RG3yKuFeK/4bYpRkYxlA/tZd340BWbJHxmxAqHIahlGM7zs
	 qxUMAzmSrKygPDYaRAfPUR4YLfQh5OoE+gKpa4K4qhtFMridhR1IOsy8Awi03gF0oYptl
	 nsFTjZGM8nk58gxNiunR910ZdM+qXxqaqboH60WHls3Q3ocnhUMQVjZ8mYQRmn4O7tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kTFhIDzi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FE6B606A31A
	for <mfd@lists.linux.dev>; Fri, 11 Dec 2026 13:55:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kTFhIDzi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1C771F0092B;
	Fri, 11 Dec 2026 13:55:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796997357;
	bh=mUKjk/g4X6vViD0iyUMbb3ARr01Mv5MC7PTq23wz9Kw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kTFhIDziJlM3uQZZ50/odAXme3voxwqOrPQbQ1ZCaCIakE7GPxYkacl5X6U6ghzBp
	 zMe77sZezpXWlidECiEihQoyH+hn8uWOHDPmUhrE+t3GbGQbiMaXLsudtDjRs6hp3y
	 SFyiaGhYr8umj1C+6UxdR6g9Nqtc9qv4EZzzfWcyNznto88MuTvKT3wCz77WZB9k1E
	 MgHMMi2oJ6/h6PO71SSBQLxfuCqA8G9mxrFh56e97GzYHfpoRfXWzVopLswZdFsKSu
	 2XrNLfatBVQ/Kuktmi/K0c1LyedfTbicgGx3Yu5Uj5E6LWl0Jv8x6Pey9FIEe+zPEZ
	 zrnI40sntUelA==
Message-ID: <sashiko-outbox-263573@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mfd: tps65010: Unregister the optional GPIO chip on
 unbind
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guangshuo Li" <liguangshuo@mail.sdu.edu.cn>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261211133821.20289-1-liguangshuo@mail.sdu.edu.cn>
References: <20261211133821.20289-1-liguangshuo@mail.sdu.edu.cn>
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
Date: Fri, 11 Dec 2026 13:55:57 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mfd: tps65010: devm GPIO unbind races with the_tps =3D NULL
- [Medium] mfd: tps65010: unpaired board->teardown() UAF after gpiochip
  removal
--

commit 0301c0a8634812c6a2c67126e1041aa3663d70f9
Author: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>

mfd: tps65010: Unregister the optional GPIO chip on unbind

This commit switches tps65010_probe() from gpiochip_add_data() to
devm_gpiochip_add_data() so that the optional GPIO chip is unregistered when
the device is unbound.

> diff --git a/drivers/mfd/tps65010.c b/drivers/mfd/tps65010.c
> index 17137697158a3..35f053b3e38db 100644
> --- a/drivers/mfd/tps65010.c
> +++ b/drivers/mfd/tps65010.c
> @@ -630,7 +630,7 @@ static int tps65010_probe(struct i2c_client *client)
>  		tps->chip.ngpio =3D 7;
>  		tps->chip.can_sleep =3D 1;
> =20
> -		status =3D gpiochip_add_data(&tps->chip, tps);
> +		status =3D devm_gpiochip_add_data(&client->dev, &tps->chip, tps);

[Severity: Medium]
Can registering tps->chip with devm_gpiochip_add_data() race with
tps65010_remove() clearing the_tps?

In i2c_device_remove(), driver->remove() runs before devres_release_group()
invokes gpiochip_remove().  tps65010_remove() sets the_tps =3D NULL before
gpiochip_remove() drains active GPIO callbacks via synchronize_srcu().

tps65010_gpio_set() and tps65010_output() delegate to
tps65010_set_gpio_out_value(), tps65010_set_led(), and tps65010_set_vib(),
which check if (!the_tps) once and then reload the_tps across sleeping
mutex_lock() and SMBus calls:

CPU0                         CPU1
                             tps65010_gpio_set()
                               tps65010_set_gpio_out_value()
                                 if (!the_tps) // non-NULL
                                 mutex_lock(&the_tps->lock)
                                 i2c_smbus_read_byte_data(...) // sleeps
i2c_device_remove()
  tps65010_remove()
    the_tps =3D NULL
  devres_release_group()
    gpiochip_remove()
      synchronize_srcu(...)
                                 i2c_smbus_write_byte_data(
                                     the_tps->client, ...)
                                     <-- NULL pointer dereference

If an active GPIO consumer (such as the OMAP1 OSK leds-gpio triggers
registered in osk_tps_setup()) is in flight during unbind, resuming after
the_tps =3D NULL causes a NULL pointer dereference.  Calls arriving between
the_tps =3D NULL and gpiochip_remove() also silently return 0 because
tps65010_gpio_set() and tps65010_output() discard the -ENODEV error.

Unregistering the GPIO chip in tps65010_remove() before clearing the_tps, or
converting the GPIO callbacks to use gpiochip_get_data(chip) instead of
the_tps, would avoid this.

>  		if (status < 0)
>  			dev_err(&client->dev, "can't add gpiochip, err %d\n",
>  					status);

[Severity: Medium]
Does freeing the GPIO device on unbind expose a use-after-free in
board->teardown() if a subsequent probe fails devm_gpiochip_add_data()?

On OMAP1 OSK, osk_tps_setup() stores gdev->descs pointers in static globals
eth_reset and vdd_dsp, and osk_tps_teardown() frees them without clearing
them to NULL.  With devm_gpiochip_add_data(), gpiodev_release() now frees
gdev and gdev->descs on unbind when unpinned, leaving both globals dangling.

If a later bind fails devm_gpiochip_add_data(), tps65010_probe() skips
board->setup() and still returns 0.  The next unbind then calls
board->teardown() unconditionally, passing the dangling eth_reset and
vdd_dsp pointers into gpiod_free_commit(), which dereferences freed
desc->gdev and cleaned-up gdev->srcu.

Recording whether board->setup() ran so tps65010_remove() only invokes
board->teardown() when paired (and clearing eth_reset and vdd_dsp in
osk_tps_teardown()) would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211133821.2028=
9-1-liguangshuo@mail.sdu.edu.cn?part=3D1
