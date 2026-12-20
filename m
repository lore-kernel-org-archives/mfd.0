Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797758097;
	b=hOV7asQ3bBVlHHXFZz5kXykrKaL00z0obj7Shb6BJCaiXCRDKWDeqa6jL23T85JweWlp
	 1lmOSGBM/T8rSpW9FK724USnz8J6cEo3LK5zW+Px4tsxaGoc+OTmsUnyC1Py1OHK3CG/J
	 NqYJ0gysBgES9m/IASGZm3Rggzsivv4TjSfTxIGnQHzGJ+s173UvoECzJllhpv97iopE5
	 ZIRR9W4V8yMDKNxZ0CnWUrAdiCbEnhV5znRI6pqpOS7zgDvPrJFC8DfIRgB7cc8JBzRiu
	 uesvkMuwz6NjMLr6KfIJifx1tMGRm2zs9NbpvBEJtrdc16H7jLXLV5BlgAydgQIJLHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797758097;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2Mib5dqr5jyQA3xMfjWbgBMGQhiF818XHwAgJjr2b2o=;
	b=x1NBPdT4kM6S2PO42hy640fMpSQKU9r/maI20qPfM3Ocai1ocMqo+eDMrqHEHPn3Mpxf
	 7oSwml5FuTiWPmxqO7ndz21je+KY5fQ74pMRjcJhPKA3+Nz2vwTPkqwdHQj7xGGbAFKOu
	 dFIZs7g2MwhI86fFqpPByPqiXeBkq81mcLvwBAD25YTDJCFI04WSeZQMTD7hXTYrEyXrC
	 QUmUl7SwZFFJ/Q59khQkb4lz7s599+ou7+ljHv8d+0HUWBF/z23WpXnAkcy3WTMaUeoPL
	 KhCENpAqDd2isUKZ3ozswzWy4oYoAujRfGBQa0GS5X+Sx3XZAMDvmf97Xa5cL5KmYWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ahLHq7i6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9759F606A325;
	Sun, 20 Dec 2026 09:14:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ahLHq7i6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1D061F000D9;
	Sun, 20 Dec 2026 09:14:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797758097;
	bh=2Mib5dqr5jyQA3xMfjWbgBMGQhiF818XHwAgJjr2b2o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ahLHq7i6Oif0cOY/gdlSKTbD2LMLQRPXU/jx+muF7v1mCIuRRNJEUHp4ru4U75ljd
	 GjVIku+jgopi/LBR/eGCd8FTzXgMRdZpgJRWOFFcP5Su8m2gYJYda8b6jKPy+J752/
	 AxM7DaKT5evfKU/8Rh8C6U3zJ/GrbArYmK9Pa62NzCFAGRaKbN1FPft+i9xXZEpvpb
	 neEXHuijH6fLQij/AGNoZkhzM0H+m8N4onkmwAGSXKp7ucE7m4RMKkdyOFRthwOUiG
	 fmnQRXoZF101Y2DmtvASr5hIfmUMzCT3XRNzgDJOj+nFgVcT/ZZrSwBiYhpbL15mz0
	 Edg2x4syRIcdQ==
Message-ID: <sashiko-outbox-280205@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] mfd: exynos-lpass: Add Exynos7420 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261220-mfd-exynos-lpass-exynos7420-v1-2-76a3c0d303cf@gmail.com>
References: <20261220-mfd-exynos-lpass-exynos7420-v1-0-76a3c0d303cf@gmail.com>
 <20261220-mfd-exynos-lpass-exynos7420-v1-2-76a3c0d303cf@gmail.com>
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
Date: Sun, 20 Dec 2026 09:14:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mfd: exynos-lpass: Exynos7420 requires unprovided ACLK_SRAMC
  clock
--

commit df7474bd5bcf89e8b6bf6a33cc87dacb12472b48
Author: Jiang Tianyou <jiangtianyou189@gmail.com>

mfd: exynos-lpass: Add Exynos7420 support

This commit adds Exynos7420 support to the Exynos LPASS driver using
per-SoC match data for clocks, interrupt masks, and reset sequences, and
converts clock handling to bulk operations with error unwinding.

> diff --git a/drivers/mfd/exynos-lpass.c b/drivers/mfd/exynos-lpass.c
> index 646bdb8889157..d8f80d122e65b 100644
> --- a/drivers/mfd/exynos-lpass.c
> +++ b/drivers/mfd/exynos-lpass.c

[ ... ]

> +static const struct exynos_lpass_data exynos7420_lpass_data =3D {
> +	.clk_names =3D { "dmac", "sramc" },
> +	.num_clks =3D 2,
> +	.intr_ca5_mask =3D LPASS_INTR_SFR,
> +	.intr_cpu_mask =3D LPASS_INTR_SFR | LPASS_INTR_DMA | LPASS_INTR_I2S |
> +			 LPASS_INTR_PCM | LPASS_INTR_SLIMBUS | LPASS_INTR_UART,
> +	/* Release SRAM before the DMA controller can access it. */
> +	.resets =3D { LPASS_MEM_SW_RESET, LPASS_I2S_SW_RESET, LPASS_DMA_SW_RESE=
T },
> +};

[Severity: Medium]
Does the Exynos7 AUD clock provider supply the sramc clock?

Although the commit message says the Exynos7 AUD provider supplies
ACLK_ADMA and ACLK_SRAMC, aud_gate_clks[] in
drivers/clk/samsung/clk-exynos7.c and
include/dt-bindings/clock/exynos7-clk.h only define ACLK_ADMA.

Because exynos_lpass_probe() fetches both clocks unconditionally via
devm_clk_bulk_get(), samsung,exynos7420-lpass will fail to probe until a
prerequisite patch adds ACLK_SRAMC or the clock list is updated to match
the clock provider.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-mfd-exynos=
-lpass-exynos7420-v1-0-76a3c0d303cf@gmail.com?part=3D2
