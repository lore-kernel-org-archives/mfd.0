Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797726172;
	b=z6wLu6rrQ/5xDbPn0Gx+lOgEeIfFoFjWkb6HsBdzT8UN0l4PGYZZ3Ku+OHP0hTPx8S2f
	 TS4I3FEeRqBg2rl4BHXY3jYgalHU2jtOg0KXwAIL1CoPO+DknyQ2Bxhk7b8ltQnafp1j0
	 G4lwe1dYM09QVhM9pqbzwNqia3u4EQCYJXgBTlqVBEcIIT5JcV555FV3Dk5ZiW/gcUVOs
	 d1g2kZhQea4TFptCQuTtySsZ+oXEgNH7Jj5Ilw6PG1eohGnCrjanoUl+Klsf0IpXu0Cja
	 wfpexAwpN1ajs4gHDBFMfmQpkLLdS1xnJxsgSAK+0Wo0qQJC+yldMT/iwdUhkRm2/Cw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797726172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:
	 In-Reply-To:References:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=svWi2YgcAtSQYUa53Rds06rliik7YEQ9ephFUUc4X2g=;
	b=10SB/i/gdZb2pAK2GwRDeDT3OTwBdYHTYcex1Ev/KBfdZHjINEcNIYWOYuf9OFDe0tFy
	 ibJhl57CqXWqVT+wj1gjnPIo31hJYKT5XZ9+iiXx5tJ05My3v+SYWOXAP9uNMuqk8y4BG
	 zjGBXlbPGUc93knyf6h7PscDapVjnBBduAasDexLWHqzMTFIokuK8SqcGe1LD02sYVN40
	 6MLh8J+Y7gmwc5r+cpk9jiGFwwKBOillcypuq0Kd19XM23Aq6q2W1IASRlhBeTPzP7Oqe
	 +88WidWCAsH/0bJLLuMK8+7JyybgpD2dgMNRV2aF+8LfPEVCQklQuzjVPUhCt35AJuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="cOhU/Xqn";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59AC3606A332
	for <mfd@lists.linux.dev>; Sun, 20 Dec 2026 00:22:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59AC3606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cOhU/Xqn
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-92483006dbdso1922916d6.3
        for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 16:22:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797726171; cv=none;
        d=google.com; s=arc-20260327;
        b=mbFdZKXWvp6qyIZJxjHQqzTkd/yteGWhh8Csy/nL3akI8ocW79b1OzGxEFkr/wSRZ1
         OGxHjN4dl3iY2rMtVMqFVsAR73W5IfRMFYvnM1buiDxwDyEwz8964/4In+HuuvT0i+Xb
         44/PMbPUsClQO93uQKuze7HrN2N0PSP8LHC54V7E0A1suixDGoHy44wlrsaDSYtzM8SD
         5kPc2LIkIr8iHVOKCeLI5yB4HF2VnDMSfR4L/vtFm8YkfrH7qaXS4H12LURTVW6s70xT
         7F36l2bj+uzoIHQusnoPjC1QuPsXcPVatbTFxnmdAPeITPqN15izTrAffi7gOqdAjuq1
         gy0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:references
         :in-reply-to:from:mime-version:dkim-signature;
        bh=svWi2YgcAtSQYUa53Rds06rliik7YEQ9ephFUUc4X2g=;
        fh=OiX+I30e1v0fVywdX1THt0emxZZLd6J82c04Pkqp0Mc=;
        b=H0jnAymWGmZMfeMYX12LnBFfWN9CK8f4s92ppKQmBw3U8bnEEVU1UUSfSJ4iRotkpR
         FKbf0/M6/LnRwaTfP5DaQFfB8wZdSbEAKG1WhL3TH1NxJOoF/qmHnwmfJuL6zDqcgbkl
         a2BpVBs35B4MM4ujRiwD3W1qxoRYae5ci9gnQSeMOYKfELspz58cu3J4+qxz0xpV7/TS
         g0Dtpw7Y091MM84hKbR920TyfxB1zhX6a0pzk+h4iMgklx/9i0B11CzCP19wYvNGR+o+
         N+0BGv+b+pFhv8P+nJ3NDfM05zOk1keo9ckmTpQkVXsVcuxvZ7z7yJl+Dec7jTrBDw7g
         FFfg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797726171; x=1798330971; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=svWi2YgcAtSQYUa53Rds06rliik7YEQ9ephFUUc4X2g=;
        b=cOhU/Xqnvjs0pL7fOIEA/FmqrRi8ov9WbUB+FLlIBVKk9HaeI1Ns6sr0IPC8BmDcam
         IF9RZ849Ad11HMW163Hs1Qo57RSrgBv1NRlh1HGWlriFvBWDqCQ/dXHAfEDy78xhng+L
         tHpNXLxecjCwk8xAWbSJeNvmJLONxX5g5fFgY3lkHXWtlxycyIeq0ESXPIHBshCs/wsE
         KM4xrPqhpkv1lRLju0Mt6RLehL755Hx7YslCyLeUWzqKNwg+1pIMDPaxCQt+gOIQ+Vtv
         1MZYEctzn5iCFvgKJyofYCcsC/GSxuiFs/23XLBVzjzpQvSmqLBJQjEM3rsvc+JFX2t+
         vKIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797726171; x=1798330971;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=svWi2YgcAtSQYUa53Rds06rliik7YEQ9ephFUUc4X2g=;
        b=Rt/1ylqCQDGzghGBPvHOmSq3f2BPjrHQrbi/PgX98t40Xfy0cGe3gBW+tY8vkIhkRx
         1M8wGYJSRrRWhbxQzUmthGmCmc8rdC8gJcaZydcbgwQmf80di7E02Kjpl4NnSR86OUm+
         5lKLwXKNCobzH+hV45eGj6JE/VAD5/AahwuWbs77Ad1MaLf6q7a8LJOjwqlz9dpKHiZA
         IjLVUPf6h4wUL80R/H6XctW+jUc6G1op4L9qvW5LVwkaTsh18lp6wr4J+LIpGe3NC9U8
         Fn4k7Q3aYJR7AD9O1uM0UJdc1lN64G/emCdoHHx+f9vaxujdKtDx42B21MpI2Uikqdf7
         odAg==
X-Gm-Message-State: AB4q+uFMhdssDWAKNDhqfuaQcFhettpsuDWQNNS5FFG8UJFcGqEBrqrK
	0eGjLUzGxjxuLC19zx0iEDWcWPkyAxgiWTWj2Q3TJXbxe9K3MlnAiuMg9PCMHunmYgdmNowLugA
	EX+iUTb1zvY89M8cM4elgZ2fpfIywtxKWp8ijbHg=
X-Gm-Gg: AZFdTZcqfer6vbl29ipfRnUcLtAfqUoBwcmPRz7KJF8ZWo7C3alb8608Nb3t9fIiJ7q
	GPKicTe2jPwQk/X/sxJjQq+GsIjbHZemowHPsSHJaPUL6QHHsholUlxStoaeSzm3wfsi556cmVj
	/jj/HksB0Z9iByL4KAJAvHarQbqeYxTWUhtvExlRFSrEHruE6Q+XB9Z+nbRTsOTRYpRgW1uOzfY
	1dK3NDJmJcMCW/+X7QA6HPIGaKXKHvyDqDv+UqtSSqDAarqzXDcdBq7mdgEPw5NOzi+5iQTDc8c
	qkYhLIMSCmf09Nqh8csPLNla2PCH5xPkJC6H7BTIPZyjX1AIImYMbP+bzcBhqluPjl7IJPuttPY
	sPHGt3Zmvp7zruSrkyHjm1pdLj30qEajDHRqzFwtzeCqECn1mEDlDl7VR
X-Received: by 2002:a05:6214:3bc3:b0:921:1632:1f8f with SMTP id
 6a1803df08f44-92471d7d8afmr55842736d6.51.1797726171062; Sat, 19 Dec 2026
 16:22:51 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 19 Dec 2026 19:22:50 -0500
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: yaozhonguwl@gmail.com
In-Reply-To: <sashiko-outbox-274462@kernel.org>
References: <20261217041427.926-1-yaozhonguwl@gmail.com> <20261217041427.926-4-yaozhonguwl@gmail.com>
 <sashiko-outbox-274462@kernel.org>
Date: Sat, 19 Dec 2026 19:22:50 -0500
X-Gm-Features: Aa3M54o1ckAMM4IAKRSf0UqRxZYIfkEYYyAxi7GS8n2jQx01jh9YuYFaAEwEfbs
Message-ID: <CAMMoWhd7styOyN4_tMQSZ-gBK7SgDMdNauAwyUZYUgwMJFCq_Q@mail.gmail.com>
Subject: Re: [PATCH v7 3/3] arm64: dts: rockchip: fix power-off on Firefly-RK3399
To: mfd@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, 
	lee@kernel.org, heiko@sntech.de, linux-rockchip@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks for pointing this out. Please hold off on applying 3/3 while
I check the GPIO assignments.

In the v3 discussion I kept GPIO1_B5 with the backlight because I
didn't have a schematic showing that the assignment was wrong.
I've now checked the Firefly-RK3399 rev. 1.0 schematic [1].

Sheet 14 labels GPIO1_B5 as PWR_HOLD. It feeds PWR_EN through R78
and D3 on sheet 15, and PWR_EN goes to the RK808 VDC input on
sheet 17. BL_EN is GPIO1_A1. GPIO1_D0 is CPU_DET and goes to the
MCU on sheet 16.

In earlier tests with pwm-backlight unbound, B5 was an input
reading low. That doesn't cover firmware leaving it driven high.
The v7 power-off test didn't record B5 at shutdown either.

I'm considering moving the backlight enable to GPIO1_A1 and
listing GPIO1_D0 followed by GPIO1_B5 in power-hold-gpios, in the
order used by the BSP. This would give B5 a single owner. I still
need to check the board revision and test the change on hardware.

[1] https://github.com/armbian/armbian.github.io/blob/main/board-schematics=
/firefly-rk3399.pdf

Thanks,
Yaozhong



On Thu, 17 Dec 2026 04:24:55 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] arm64: dts: rockchip: rk3399-firefly omits GPIO1_B5 from
>   power-hold-gpios
> --
>
> commit d6369a92e4eed0341f070f78c36258f8f01cfe21
> Author: Yaozhong Li <yaozhonguwl@gmail.com>
>
> arm64: dts: rockchip: fix power-off on Firefly-RK3399
>
> This commit adds power-hold-gpios (GPIO1_D0) and power-hold-delay-ms to
> the RK808 PMIC node in the Firefly-RK3399 devicetree so the hold pin is
> released before shutdown.
>
> > diff --git a/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts b/arch/arm=
64/boot/dts/rockchip/rk3399-firefly.dts
> > index 3d22ae64b234f..4de9adad9c784 100644
> > --- a/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts
> > +++ b/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts
> > @@ -343,6 +343,8 @@ rk808: pmic@1b {
> >  		pinctrl-names =3D "default";
> >  		pinctrl-0 =3D <&pmic_int_l>;
> >  		system-power-controller;
> > +		power-hold-gpios =3D <&gpio1 RK_PD0 GPIO_ACTIVE_HIGH>;
> > +		power-hold-delay-ms =3D <200>;
> >  		wakeup-source;
> >
> >  		vcc1-supply =3D <&vcc_sys>;
>
> [Severity: Medium]
> Can omitting GPIO1_B5 from power-hold-gpios still leave poweroff broken
> when pwm-backlight is not bound?
>
> In arm64 defconfig, CONFIG_MFD_RK8XX_I2C is built-in while
> CONFIG_BACKLIGHT_PWM is a module.  When pwm-backlight is not loaded,
> nothing deasserts GPIO1_B5 and rk808_power_off_prepare() only releases
> GPIOs in power-hold-gpios.
>
> If firmware or the bootloader leaves GPIO1_B5 high, poweroff will still
> reboot the board instead of keeping it off.
>
> Sharing GPIO1_B5 between power-hold-gpios and backlight enable-gpios
> would defer or fail rk808 probing (CONFIG_GPIO_SHARED_PROXY is modular)
> and conflict with backlight toggling, so checking the schematic to see
> if GPIO1_B5 belongs in power-hold-gpios instead may be needed.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217041427.92=
6-1-yaozhonguwl@gmail.com?part=3D3
