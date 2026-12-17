Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797481496;
	b=Z1aP6Ge7uqsnC8QFyO3YduHMLb3a16HI6hvjpxEosIZIpet2krT7V9JiRmU1IcUxxu9O
	 aaie8jRzCq7GDLY89KHeSvOwn35uZAkomEPjWfAE5NZJqlRwOVCh4CpwquSN+fYwzJERJ
	 /ir5l0JcoPa6mRdfrHiOHw6UOqv35tv1uhA+COKHfY09QI6kl4WVGW0ZjN6X7p/7XlsY8
	 cs5pIVZlAyvkLHMJcaRECfECRRyeL2Xbj+R+V5+G4Z6FZDt4E4dNlXO3nkfJ0lUFVGsh5
	 jt6pYp60RcwYMRe3xTnrmyWeE9ItHS2k5ktzs3BTwM+7XgURCW4eIpY+5ZXWLxwGF7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797481496;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RupcBW9BWZBLXQfrgUd/NDzTz0xcQfo6ZEpXarc+klQ=;
	b=K643rpLb05/8rHYwfORxLLPMZ+7DD93U4EZVDhfpejIxglDgo+Nn1b5NhuUCKJQx/1lJ
	 9jfbQgRnvOrkZINeJ9ZHF8YrZWVICMKyjvyxjmSVM74a14ptHJRbAzk4SuZZgad8eRliC
	 HiWcDnE8U73P8rjANGlaDnlasCNwC3eNFYQFegCPu12tVkt24F+538CVX84eGFNkQ8UuZ
	 Z0jxxgBDGw7sHM5XYFjoCI1kuiorYCFPyEjnS3Mtku1LGM/EyQN29ZIXyt0vRA7Tlj4US
	 bbhTM31uSazxMjsTWzfCKvQtwybE8hSnhCtuhif9M0XrC4WvZousKwLOudAZv/X8lpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gD9NSJ0i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87D81606A31D;
	Thu, 17 Dec 2026 04:24:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gD9NSJ0i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07A1B1F00936;
	Thu, 17 Dec 2026 04:24:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797481496;
	bh=RupcBW9BWZBLXQfrgUd/NDzTz0xcQfo6ZEpXarc+klQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gD9NSJ0ixOeO/athrwi39D8PCVgpFagshH2YGSsV20+GT/SmuZKiEugoOP73XYefC
	 aeUBspJlcUndpj9fkEmdShbJKgDIOBLFM5wH/5TYUdkgUPGaSpl1nT5Jq/5fFJ9X8u
	 UjuQXd032VYmGbkKBQ+t7MWCZB6sp1N0hiUVtP+HeysxAz9yUTA4nJs96XDXPw3oqq
	 AkWb/xMa7kKgGA96sZ0F4Yqa7EUhVqj4t+8bKINmKgctA4xjcLX9d97FJbZCaLB+/l
	 KavUWZsmPcA+q2w0vg75RWCInHqDwKUB2GCJLRN4uMWyWd1QtNXGbPWN4OLZEK12Uw
	 KY/W+HakYwkcw==
Message-ID: <sashiko-outbox-274462@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 3/3] arm64: dts: rockchip: fix power-off on
 Firefly-RK3399
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yaozhong Li" <yaozhonguwl@gmail.com>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261217041427.926-4-yaozhonguwl@gmail.com>
References: <20261217041427.926-1-yaozhonguwl@gmail.com>
 <20261217041427.926-4-yaozhonguwl@gmail.com>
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
Date: Thu, 17 Dec 2026 04:24:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: rockchip: rk3399-firefly omits GPIO1_B5 from
  power-hold-gpios
--

commit d6369a92e4eed0341f070f78c36258f8f01cfe21
Author: Yaozhong Li <yaozhonguwl@gmail.com>

arm64: dts: rockchip: fix power-off on Firefly-RK3399

This commit adds power-hold-gpios (GPIO1_D0) and power-hold-delay-ms to
the RK808 PMIC node in the Firefly-RK3399 devicetree so the hold pin is
released before shutdown.

> diff --git a/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts b/arch/arm64=
/boot/dts/rockchip/rk3399-firefly.dts
> index 3d22ae64b234f..4de9adad9c784 100644
> --- a/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts
> +++ b/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts
> @@ -343,6 +343,8 @@ rk808: pmic@1b {
>  		pinctrl-names =3D "default";
>  		pinctrl-0 =3D <&pmic_int_l>;
>  		system-power-controller;
> +		power-hold-gpios =3D <&gpio1 RK_PD0 GPIO_ACTIVE_HIGH>;
> +		power-hold-delay-ms =3D <200>;
>  		wakeup-source;
> =20
>  		vcc1-supply =3D <&vcc_sys>;

[Severity: Medium]
Can omitting GPIO1_B5 from power-hold-gpios still leave poweroff broken
when pwm-backlight is not bound?

In arm64 defconfig, CONFIG_MFD_RK8XX_I2C is built-in while
CONFIG_BACKLIGHT_PWM is a module.  When pwm-backlight is not loaded,
nothing deasserts GPIO1_B5 and rk808_power_off_prepare() only releases
GPIOs in power-hold-gpios.

If firmware or the bootloader leaves GPIO1_B5 high, poweroff will still
reboot the board instead of keeping it off.

Sharing GPIO1_B5 between power-hold-gpios and backlight enable-gpios
would defer or fail rk808 probing (CONFIG_GPIO_SHARED_PROXY is modular)
and conflict with backlight toggling, so checking the schematic to see
if GPIO1_B5 belongs in power-hold-gpios instead may be needed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217041427.926-=
1-yaozhonguwl@gmail.com?part=3D3
