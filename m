Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798286954;
	b=O52FrodGYpjTi8z0IN/sOypjvhNj/y15IM+cwzbvMpaAzcdAcviDwR2/y6uKAyzVJQ8U
	 W6c1l0+Tku8x1B/Z8WK1sLXoi0toSYkauJDrnD7h/UPwndAHCi8KmZp4ijFk6smfTLuVJ
	 eXCwLnLCe0N5cDsV96U8IWDdyTSkmB6mzMQvchU5IJ+PAKLBkV4XrLmgnpolmvS5+UMrt
	 G4Aqn4zGR3u3EEvXdc9UMW8TMJ61RYUjZgS9l1mcCuijWCsBgGFBEVS7URe/J0UVhmHLv
	 DK64UbEPnCXFkBqcyQH6PWKDzXpC/iSJ+8aWOhupsAzudASILXFMc1mzlNiuGUxs8Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798286954;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=boptsGU998WE5TCw0/pmZGaXbnE/CBTxQY//JURWc4Y=;
	b=Tr9ZwgdhP/JNL7lhykSbShRSbpDkoIbtIz+RMptx65kQPSfwRzyAW4ximiB0CWgnKOYE
	 zuq3aaQsD5yHLyRQD8uTt+ZHWzTn9cV9YhvtUi7jcdZfxm4UHg7ziIO1UJZMcB3thlbxU
	 r/67BKhWbGBAfZYzv/BjvhdX9BW2skYM9Qktav9DwNyMT9TDnfa9aqJ5i8PvCaTswF/Fk
	 OQvhBgSNryNyAKXeSW2FFUg/1jvOMkEZIKK/YixoXpuNEI6UVErYD6TSCCG88gsV8S/kQ
	 lMY83ktekwacW6+d7twkpKx+SvCk5oOPLE0TTq0kMdfzIQFKxjQafAUsikG6Tj0GZng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IFxRf4LD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19187606A31A
	for <mfd@lists.linux.dev>; Sat, 26 Dec 2026 12:09:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IFxRf4LD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8164A1F000DA;
	Sat, 26 Dec 2026 12:09:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798286953;
	bh=boptsGU998WE5TCw0/pmZGaXbnE/CBTxQY//JURWc4Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IFxRf4LDLQr71Smu+M0ACrO/2UnU64hXMEj+JXDpQDSv+xUQA9E+ZZJWwb2pCQRCE
	 TiKHKKNH26f0a2FZExkPhgdBwNbkG2PjsZRfkp/hh+PBRVGe75kBvsmFPMjQjQn/eP
	 dCwy/qVQx0xys8DgasmJAbk4QsH4qL3mxOENwrKZRbiuzmQ4aD8BS+4sirlzGjedzL
	 nftiK15B3WYO85RNAw+WFTjejifAdEftC/VED5ws/qLOaR3tk3D2JXgkjzvXq/xhVM
	 F0f85ndZH6dAFmaPye0llpwcFKQINlBlMIQl7b591foByq0ugjIpRyEsGsJ7cFucZf
	 rtl++cLiEx6pQ==
Message-ID: <sashiko-outbox-288916@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/5] mfd: max77843: Remove children before releasing
 the charger regmap
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261226-power-supply-max77843-charger-v4-2-3ed918e7fe64@gmail.com>
References: <20261226-power-supply-max77843-charger-v4-0-3ed918e7fe64@gmail.com>
 <20261226-power-supply-max77843-charger-v4-2-3ed918e7fe64@gmail.com>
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
Date: Sat, 26 Dec 2026 12:09:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mfd: max77843: Direct inclusion of linux/pm_wakeup.h violates
  header guard
--

commit 16c153b6bae29ed09296e8ac2c47b47411587f02
Author: Jiang Tianyou <jiangtianyou189@gmail.com>

mfd: max77843: Remove children before releasing the charger regmap

This commit converts the MAX77843 MFD driver's TOPSYS IRQ chip, charger
dummy I2C client, MFD child devices, and wakeup state to device-managed
APIs so that child devices are removed before the shared charger regmap
and dummy client are released.

> diff --git a/drivers/mfd/max77843.c b/drivers/mfd/max77843.c
> index d38f1da5e0806..21fcdfd3e13bd 100644
> --- a/drivers/mfd/max77843.c
> +++ b/drivers/mfd/max77843.c
> @@ -6,6 +6,7 @@
>  // Author: Jaewon Kim <jaewon02.kim@samsung.com>
>  // Author: Beomho Seo <beomho.seo@samsung.com>
> =20
> +#include <linux/device.h>
>  #include <linux/err.h>
>  #include <linux/i2c.h>
>  #include <linux/init.h>
> @@ -14,6 +15,7 @@
>  #include <linux/mfd/max77693-common.h>
>  #include <linux/mfd/max77843-private.h>
>  #include <linux/platform_device.h>
> +#include <linux/pm_wakeup.h>

[Severity: Low]
Should the direct include of linux/pm_wakeup.h be dropped?

include/linux/pm_wakeup.h forbids direct inclusion with an #error unless
linux/device.h was already included.  It only compiles here because
linux/device.h appears earlier in the include list, and linux/device.h
already pulls in linux/pm_wakeup.h for devm_device_init_wakeup().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-power-supp=
ly-max77843-charger-v4-0-3ed918e7fe64@gmail.com?part=3D2
