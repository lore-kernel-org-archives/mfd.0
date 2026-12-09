Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825778;
	b=NVE1v/c0KDZS1xj4YgC1ESC2R/h9pcYKPKRxRy6dxAFAhBER7OV5dsEJO10lDLDUdCbN
	 Up9yTxJOpOrF165xT4eRTD+1LhR2oquEZiFdpeQDXXudp6XQHZYt2+rRbdYONER7s/cm8
	 cYfVV7en8aKqYVG7qPal1ILeyE+4hHxU6WyTvXGHCo1zAS//e41nGUTbCMSbdPP4Hr3WA
	 K8M8qBVfdkOK7heXZSzKkvCvTJ0vg0zz0gG97ujCd7W9uvU7zlC30qhynWtf8CUWSrKNK
	 zhzAu2IFxz2T6JMEu5n2dBypTsAigYXp7TNPp5XFcD/4Db8weAYR6lVuzI3ZN/UNo3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=DkRPLHTJu0V0rFKPa2CQZhftFUeouZytXNoahIrJCHg=;
	b=pXet6vYABYsPrnLDvpGAiS1TJB18ULU0pRey53KcrJ0qc6GpGhxwSyhxbj07sRbM7Tac
	 oFNa4zNlKNAKDBilNL4aPNZXQtANOjpciu+nXcnuMcupRuAEKMSr3RQukI0CAVYMlIQHj
	 E5lKtkTXQsa8OVETHeeO2ziN+9/i6oGDWeJPirSur9vZHz+1LdDTd2QuKJn5jKcRyFWSr
	 V1lAYF3Bw/gyONpNHUE3qnyxPBGPMyZydPBJz7eDV7cNxuyNUrNyeh4RsePYf2L39tstd
	 6ou3oXRFUKUMBhxNRH70+fXaZ8LsBhi+NBCLfVwVHNNXAJEbUdjDuUnArbptqySUaRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="ZKdMdw/e";
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B58E606A32D
	for <mfd@lists.linux.dev>; Wed,  9 Dec 2026 14:16:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B58E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ZKdMdw/e
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso9767645e9.1
        for <mfd@lists.linux.dev>; Wed, 09 Dec 2026 06:16:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796825776; x=1797430576; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DkRPLHTJu0V0rFKPa2CQZhftFUeouZytXNoahIrJCHg=;
        b=ZKdMdw/eECVNNMILEcNG0EzdEbNHkuSu7aN+JnOPF6Tlczu1SjhMPP5rjmf5EFaWJW
         vu9W4DCUHGLzqLGRByFMn3FoeMAANfhJ4PUOPD4GNrzBVU/C7QjU6UlsAMA8AqS4W4Du
         vtD9tuYYrpnoZmsdi7rv85EQOq1aiEEaVBJCjSjU13VxTvwH9+6i8XDgdulYpcH4ltFi
         J5C5s4qm0IpbRE723zEesHO1uCrC3rNln+/w1FmGbjVIfCwIfQHXd9sYGS0QdM7PSYH5
         DwdeHlFBoAICJq4fWYsDPh213iZCaPQd52L0J1oQx81ApokuD+HVqgk5iRaDPXh2L8rq
         BMBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825776; x=1797430576;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DkRPLHTJu0V0rFKPa2CQZhftFUeouZytXNoahIrJCHg=;
        b=GatsQWutuT2r1rvpAiFgod4fne3P4vtMaAE6fBb6+gGlK6IhOKqxgHq7XXfQ1NsKvN
         Nh24C7O409ARwcGt7hg8kxcZ25MSAgxN8U9sUXOp+OAV6VLcsWBWlU79lHGeQQiVFuHI
         tmdk8AlPYpGrS/4s6959lwMDULcouh9xxIgcZxQxrHpp8MLsw2SpUU5gBR1bREiiyMv3
         qF4OsZ7kyGN8khV7T2nnccXuoZc32O4/XYF9mE0JAEoynQY4vsC1THntQpTt5d+zol1F
         awPgWfpgrim10oCSgj88H1CGeBmrl8unOyYWZv2OIjsfToGa2aT1cNxuOWkursnAOAP5
         peJg==
X-Forwarded-Encrypted: i=1; AL+hErG9S7YSiwNlV8DRCXpAwgVxrwKzaX7dyhKDfnlHsDoygj2A7pEgJqnDOV+NithrT+w8A6E=@lists.linux.dev
X-Gm-Message-State: APuU4Z9KrozZd4nCpPA/8oRFtqwvxD+8ko+o/wK8vSDpc/kgBXaRDUrn
	mlCUXtArsgarrC7wxsqSn8T8u5dd9bQi5owDMMyzOlfue0TVi3dQAAhzybRKyIiOovM=
X-Gm-Gg: AZFdTZeyhcnnU3TsVcZiwLZuZJdBVGN7cr9+jaeodZ19z/yKy1ygaz5KHmwbBaKhakl
	RQo9P7f0PJo/tI3LtvMhVEWmoZnBy4KIQsL5FwRlsoIL/w6imspXw37bMq1hEpmhto+7HzTSotA
	cwxT0kg2V/dn1CwxJ7fneMSjsChEWVQTekglGr8El9uDbzBTKTVFNyvKYa/5xS8UBZRhVIzvOOJ
	fOEeVunA+suxPANbeeii2nh+5VrYWbtMydYeMios6GYQj1e/mPssTbVoj7nSzK7ZsKeomvCud/I
	g+Jn0kTgu01gjUAlyAMyL2yMkX67zcjZvxu4BK43xwwzCUZrPLcDDz65kkfO5pkfB5cZppVcYPg
	xG0fNl1qT/oH6SCh0r3DcRGa89ouSWLFnqohHOv2qBYCaAOJzwqqfDQqRU7kJQdRdlaU6CWHJFz
	k0wEDTiXRXJ0z1kSSf2DxA7CMOjmhoyPh+mEz8HX1+Ke4UA9pgWxA8AfF+wSQaxcVlt7VAtm4YW
	rQXeWlyvp8nnR1ou9R85xSkeOnIrqBRrpZCyaBiKZPcARAL5Y9J/SiGSG6x6AIdvHlV8EiseVLn
	6t9/iM1Otwnu64TE6j1V/dMUr+VidH7WeuZFluJ3kcVyPQaX
X-Received: by 2002:a05:600c:3507:b0:4bb:71c1:3ca6 with SMTP id 5b1f17b1804b1-4bc0ed1d19bmr56245275e9.21.1796825775729;
        Wed, 09 Dec 2026 06:16:15 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11ceaa10sm37681055e9.6.2026.12.09.06.16.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:16:15 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: Lee Jones <lee@kernel.org>, broonie@kernel.org
Cc: Andre Przywara <andre.przywara@arm.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, Liam Girdwood
 <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Hans de Goede
 <hansg@kernel.org>, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev,
 linux-sunxi@lists.linux.dev, Sashiko <sashiko-bot@kernel.org>, Conor
 Dooley <conor.dooley@microchip.com>
Subject: Re: [GIT PULL] Immutable branch between MFD and Regulator due for
 the v7.5 merge window
In-Reply-To: <20261209083310.GG12361@kernel.org>
References: <20261127-axp318-regulator-v9-0-986b68f3c4a0@baylibre.com>
 <20261209083310.GG12361@kernel.org>
Date: Wed, 09 Dec 2026 15:16:14 +0100
Message-ID: <1jy09ybkup.fsf@starbuckisacylon.baylibre.com>
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On mer. 09 d=C3=A9c. 2026 at 08:33, Lee Jones <lee@kernel.org> wrote:

> Mark,
>
> The set without the Regulator patch which does not apply to v7.4-rc1.

It is based on v7.4-rc2 to deal with the devm_kzalloc rework that has
triggered lots of conflict in next.

Mark please let me know if prefer it rebased on something else.

>
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7=
e4:
>
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
>
> are available in the Git repository at:
>
>   https://git.kernel.org/pub/scm/linux/kernel/git/lee/mfd.git ib-mfd-regu=
lator-v7.5
>
> for you to fetch changes up to d339479e1aa758dd50f1a66f601ee144f6dc1d23:
>
>   mfd: axp20x: Add support for AXP318W PMIC (2026-12-08 18:53:26 +0000)
>
> ----------------------------------------------------------------
> Immutable branch between MFD and Regulator due for the v7.5 merge window
> -----BEGIN PGP SIGNATURE-----
>
> iQIzBAABCAAdFiEEdrbJNaO+IJqU8IdIUa+KL4f8d2EFAmsZEbwACgkQUa+KL4f8
> d2GfOA/9ES23QTL7BM0Fv5HC1RXYEewj+Tfsc0dE/z1kMz5COXenqB/yc5RSrQ31
> GO8TQreu1rvu9oSX/isCPxEd7GthnXWaJcA1N/RgvrqOWa8/q9njZ0cIQsqEKXLm
> TZmx2WVP0J8LL79GhuNkkUp690dmA1mhaogekMTT4fTuMRPuB5+nJ04Fn1p+uQkM
> J3uw5hENLPNGP3TyWiyjyv/fDbFSsI+cnidfkcGpYfkaCua7NFdpXyjiMM/FQeMi
> X+gHDRbydBUvL88a/e/FKNeEvOtfMyjQl0ilO7zLBYqXncycfir1UkMrO4ars32r
> khsAjJZePzEEFP7OAchXbrA+DxKacop6dasjNB1PBomw36uukfZ/Ae/fvWOpf2zK
> ghGRB6jQl5bakkH7pgLlGaFKIeNPZTIWCuFW/mPx37TAosgvcBT2NsJI6JMPsCVz
> wn3gHcp0Q4Bdjslsh7y+6MAlgiQlP8XR1kMW1RaeTWPBRueYWEvFhEY+ckdzNIuT
> uLQppSaaoNFLJdcdtt/PXjLu1zpcgnzZDLrXjhKX5pesGjvXhhuwLxEgeXF/tYay
> UUy+QRh2SsxIaD8lQz7Lcrm/4/phX7JkzmAxTko7ITK5/YFd37y7lcb8YzJjls9E
> 057Zfh320MnbYd3j5R9h87g+6F/JRe1DUkVVtbdWtoRamghPw70=3D
> =3DPRdl
> -----END PGP SIGNATURE-----
>
> ----------------------------------------------------------------
> Andre Przywara (2):
>       dt-bindings: mfd: x-powers,axp152: Document AXP318W
>       mfd: axp20x: Add support for AXP318W PMIC
>
> Jerome Brunet (2):
>       mfd: axp20x: Constify axp313 and axp717 cells
>       mfd: axp20x-i2c: Fix i2c instantiation
>
>  .../devicetree/bindings/mfd/x-powers,axp152.yaml   |  29 +++-
>  drivers/mfd/axp20x-i2c.c                           |  26 ++--
>  drivers/mfd/axp20x-rsb.c                           |   1 +
>  drivers/mfd/axp20x.c                               |  93 ++++++++++++-
>  include/linux/mfd/axp20x.h                         | 148 +++++++++++++++=
+++++-
>  5 files changed, 280 insertions(+), 17 deletions(-)
>
>
> --=20
> Lee Jones

--=20
Jerome
