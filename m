Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796779597;
	b=zjeLmkMar9OF7/WQZ9f61bbszsVIoO8YYAuv6CDSVVr6Iq19ZtP0znsL5hmzA0LVWPkQ
	 dksfR+duQ6JssyLIF3j2DD95IzUMJX9xnmKkPSd6LHYxK0xdb8iiWMGea5ZZZzToOGAzS
	 OZpEdhh2uAnWgNc/aL/WjipXHBIX+hNFttNEHx6Ob2XGZ+ZDl4q5tkotB9Ykh35BFELpS
	 ySvsYJrt2YTGcL2omb86AnC0X0Els0KjukDyGW1ZkEqH6sYFi3YeDtfG5xEQ2emYwO9ZF
	 AVfwW6g5df//xeqUpiVbagk6MVlk7uRlyLDTqipl0JfICgy9i4tyJfLZ2IpUHqyf/FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796779597;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xDUg1drmFPB0Wp3wDZSIAeM+00a3/mA/hWMsUkTL/sk=;
	b=4iGmF06Nx6QPGsso8wmYUFA+T9HTB3inU0+XL6yZJhfVJt+nFA6thmjFDJtSJEs3Vvtg
	 gLawcUXzbYW8kx1S2AcrOfXPPsxbuQAwoAP0yTmjc0T4hJrBbl+01nFTXBiptvogI/eta
	 lnMKnb8Fp7fZh3SmyGHYw7denjq1oBm6hSz9eEiBbXiiLG1RwGA9e/+eAiCFKX1qIz+hu
	 HF2jptS1B73GjAVAwt+d5/HzPt1UcqfKF9HFNxjFsSQB/sOj+ddPnsXYwEGKNhNNjnscF
	 +C9M8kqgZHWqW3VbyzM/G7nuumGzozIerPxA2wQl6XYSZiIX8DCDJqYNC1mA/9eUIxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D08jr3hY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77B0E606A333;
	Wed,  9 Dec 2026 01:26:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D08jr3hY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15FAC1F00936;
	Wed,  9 Dec 2026 01:26:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796779597;
	bh=xDUg1drmFPB0Wp3wDZSIAeM+00a3/mA/hWMsUkTL/sk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=D08jr3hYPAL9EL2JfJVk9TizrWMqD7IEQ8Uq8Rh766Y9vf8cEL62T7fP/+gpOtrx1
	 BludYDwdlkLRqOm+aZpnyn6VDWr6VYYH6+h6SfhaOEfu09E4CNkGlGcCLzsfslhcO2
	 tBAUjUWrBKjM7q7BWtKWMQ4Yz0kDdZfGN/c9zrGNya5eP6OgfvmevDeoDorB98v2SY
	 E0sxarYXnTv8ENn9ugFaEba5KXBxLpVwZ32vqYkw25KjJL8tmExgn1Yn1eOGkTBRjc
	 0XcXRcmoHSTW6MgH7+owuYGJYyUNMk6JuQvumaZO9Z1Vs0SVmujVHJ2npdZ1VjVNu9
	 WkxNNAh/DHeyA==
Message-ID: <sashiko-outbox-257803@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 09/10] arm64: dts: qcom: sdm845-google: Enable 2nd fuel
 gauge
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Heidelberg" <david@ixit.cz>
Cc: devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261209-qcom-ported-fuel-gauge-v1-9-44e9c345ec53@ixit.cz>
References: <20261209-qcom-ported-fuel-gauge-v1-0-44e9c345ec53@ixit.cz>
 <20261209-qcom-ported-fuel-gauge-v1-9-44e9c345ec53@ixit.cz>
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
Date: Wed, 09 Dec 2026 01:26:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: sdm845-google: battery min voltage exceeds
  FG cutoff max
--

commit e4161a15e83fcfb3e9f29da9d465cdbbc51d9948
Author: David Heidelberg <david@ixit.cz>

arm64: dts: qcom: sdm845-google: Enable 2nd fuel gauge

This commit enables the PMI8998 fuel gauge on Pixel 3 (blueline) and
Pixel 3 XL (crosshatch) and adds battery termination current and
temperature range properties.

> diff --git a/arch/arm64/boot/dts/qcom/sdm845-google-common.dtsi b/arch/ar=
m64/boot/dts/qcom/sdm845-google-common.dtsi
> index d811f7cf35e48..08b6711e67d8a 100644
> --- a/arch/arm64/boot/dts/qcom/sdm845-google-common.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sdm845-google-common.dtsi

[ ... ]

> @@ -599,6 +602,15 @@ &pmi8998_charger {
>  	status =3D "okay";
>  };
> =20
> +&pmi8998_fg {
> +	monitored-battery =3D <&battery>;
> +	power-supplies =3D <&pmi8998_charger>;
> +	qcom,battery-thermal-coefficients =3D [d8 50 ff];
> +	qcom,ibatt-sensing-source =3D "batfet-smb";
> +
> +	status =3D "okay";
> +};

[Severity: Medium]
Will qcom_fg_hw_init() reject voltage-min-design-microvolt =3D <3600000>
from sdm845-google-blueline.dts and sdm845-google-crosshatch.dts here?

In drivers/power/supply/qcom_fg_gen3.c, qcom_fg_hw_init() caps
voltage_min_design_uv at FG_CUTOFF_VOLT_MAX_UV (3500000 uV).  With
3600000 uV, probe logs a warning, skips programming FG_SRAM_CUTOFF_VOLT
and FG_SRAM_EMPTY_VOLT, and leaves fg->cutoff_volt_mv at -EINVAL.

Because fg->cutoff_volt_mv remains <=3D 0, qcom_fg_is_batt_empty() returns
true whenever BATT_SOC_MSOC_EMPTY_BIT is set without cross-checking the
live battery voltage against the cutoff threshold.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-qcom-porte=
d-fuel-gauge-v1-0-44e9c345ec53@ixit.cz?part=3D9
