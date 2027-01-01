Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798764918;
	b=1IcaA9bQLBCVshpZWD3AQfeuAJUIbWFKPTux7EUKjTwJS4hQd6BEp4ETxb0TPBtcMOS6
	 vctH/RNBRljJ3TXN1DgIYY60WYM4yksxxtsMpqNoTG18Em2+xJis2ZXPMR/oHKOELlo/1
	 G/kH8a/Yb03PrVfN/dk4gBfcoSY3YXj1l39qED1MCTTyknnxw/LhD4ZM6G9cn3BRpQ4MT
	 PzbIcZh1Wzngo+xNSA2wapWOBjUwmWdHVGnOeEjXtKPB6v34C79HKjyLpjDQrx8nvvkF9
	 w6JNWV5X+lwBSc3NWPRDRAuR/C2GP9I49eFyCFnAwqjCurMSLHN+ElIewRPDMQ8WQGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798764918;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wZ/EizahkqpDiN5kwnzokb7Z7imX8Kb9g9K+bXBYMtg=;
	b=tBb1jKoYX+w2knmQ0/Tf36T/blR+cXjZf54eYkOvcIcqg9LpyS11yCEfVyF2G+CoYWxX
	 xSiCOUhMjapyvkztKugjQsL/9NVyuQQ8dDy6GWpQ1nIyjmunlc+VLgpqTLAz2o/t6CDrs
	 NdqJnrd60ggqk6Whz4Q/0YqFjxpw/t8X1ilQrKnSCBAmCyWkS3LQbJ9JAPDsxtVOMgmvV
	 GQ5g+GiGzcWVENieE8bReBypKcxjs8hv75OabIwLQuSh026wdcoYiNHrWAJGLe4EdIZuq
	 +c+9DoqkMUUZTtG+By4XkqyrU2IWx2VyXtfupooD/IYzISdlOHvcqKId//qLws8J3ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XJq0iReG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03948606A31F
	for <mfd@lists.linux.dev>; Fri,  1 Jan 2027 00:55:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XJq0iReG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 661C51F000CA;
	Fri,  1 Jan 2027 00:55:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798764917;
	bh=wZ/EizahkqpDiN5kwnzokb7Z7imX8Kb9g9K+bXBYMtg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XJq0iReGnp60MEEtag+5G7rOo/ox4AusJnw92lXTcZtONwXcZ2A0w1ZCr9pWY2u21
	 LNaY3eIVNVVX5W3rdnIR7gbS+kvlviNMWz1iU+jOT6GJ6NECTdh+KcrW9AsBDprzZK
	 Cd9SXXk0ZlfjHmQLFasgns8Iy/vGSVHqa9VnwVYjgrqebdcuKFVacn3BVph+HG4q4b
	 3XyQeJXE2fIWfH+yW1SdRttnfpmEBknJTHop30vHs+wtGXIIvK8T6ARysdMipZpIWp
	 iv4ADXQQvLQWPPAtbmDoVdxL+1GoGnUtU1/kNn40eEVgpEZSsQ4vvGPEnvTPUcJPWn
	 RVR/4C1jADGGQ==
Message-ID: <sashiko-outbox-294405@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] mfd: rk8xx: Move the poweroff handler before
 efi_power_off
Reply-To: sashiko-reviews@lists.linux.dev
To: "Heiko Stuebner" <heiko@sntech.de>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20270101003506.929992-1-heiko@sntech.de>
References: <20270101003506.929992-1-heiko@sntech.de>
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
Date: Fri, 01 Jan 2027 00:55:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] mfd: rk8xx: IRQ-disabled SPI power-off hang on RK806 in
  rk808_power_off()
--

commit 2d634a66790a7f29dff3307eacf8abfbc4d6d1df
Author: Heiko Stuebner <heiko@sntech.de>

mfd: rk8xx: Move the poweroff handler before efi_power_off

This commit raises the rk8xx power-off handler priority from
SYS_OFF_PRIO_HIGH to SYS_OFF_PRIO_FIRMWARE + 3 so it runs before
efi_power_off().

> diff --git a/drivers/mfd/rk8xx-core.c b/drivers/mfd/rk8xx-core.c
> index d4dd36b71057d..91a51a1c68616 100644
> --- a/drivers/mfd/rk8xx-core.c
> +++ b/drivers/mfd/rk8xx-core.c
> @@ -874,7 +874,7 @@ int rk8xx_probe(struct device *dev, int variant, unsi=
gned int irq, struct regmap
>  	if (device_property_read_bool(dev, "system-power-controller") ||
>  	    device_property_read_bool(dev, "rockchip,system-power-controller"))=
 {
>  		ret =3D devm_register_sys_off_handler(dev,
> -				    SYS_OFF_MODE_POWER_OFF, SYS_OFF_PRIO_HIGH,
> +				    SYS_OFF_MODE_POWER_OFF, SYS_OFF_PRIO_FIRMWARE + 3,
>  				    &rk808_power_off, rk808);
>  		if (ret)
>  			return dev_err_probe(dev, ret,

[Severity: High]
Can raising rk808_power_off() ahead of efi_power_off() hang power-off on
SPI-attached RK806 boards?

On arm64, machine_power_off() calls local_irq_disable() and smp_send_stop()
before the SYS_OFF_MODE_POWER_OFF chain runs.  For RK806_ID,
rk808_power_off() updates volatile RK806_SYS_CFG3 via rk806_spi_bus_read()
-> spi_write_then_read() -> spi_sync() -> rockchip_spi_transfer_one().

Unlike i2c-rk3x, spi-rockchip has no polling path:
rockchip_spi_transfer_one() schedules an IRQ or DMA transfer, and
spi_transfer_wait() blocks in wait_for_completion_timeout().  With IRQs
disabled and CPUs stopped, rockchip_spi_isr() and timer ticks never run.

As a result, rk808_power_off() hangs indefinitely instead of setting
DEV_OFF or falling through to efi_power_off(), regressing EFI-booted
RK806-SPI boards such as RK3588 systems where EFI power-off previously
worked.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101003506.9299=
92-1-heiko@sntech.de?part=3D1
