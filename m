Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796779457;
	b=gjJohv3l45sziDRIfkFTbeoPJ0YqgTbLN/eg8N+DE5up7Phbg1pxKED6e825LXJyO0c6
	 hlfXKcLLoAlXvV9+Cq055V41JTwAg+VZ2WcXrSrR8y6M6h9odPqYs/JwZGZofhIL3Coe7
	 2FF44KdvEKHUZL4d9HfKTJHqNl9IwUPx/n8Msy8TbQWrkQSwno8fGzBOxZAYz1Psz0MNp
	 pJ0tpAtCIcrmmesfCNUkD+yfOYYJ6GXXFoAO+/6p+XxMpWP418G2T9J0TXO788fMqAuQY
	 9rAEGEQrfFcKU5o++19/dhF9JwdcTUF9WanZ6/f841smdiKHhnQzJzKOBEy+Wryf5Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796779457;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HSOKutyEHO8gLQZs1rqojYuhX4xTOf6NvwAz/UcoreE=;
	b=EuUwCVjZmMrg7q0Lid4gOB6tg0TMszg9cGRTaXTzD13+hWPJrDs0BuSxqnv2hhbFMUjK
	 hQjUbGZanYzQ8E1FECGID9DGkw/DQpoQpt+nm0rAqOqz3GC41iXzFEpL7+nj9tJo2+Jhq
	 QzB4Am11dgfEdW2Exqzk6BxoFjMrJgw1nYDz1yMeHKWNbEJCBF+mCTmhk95CQjWHT4i9E
	 F8REIXYe4BtmuacL6Aity74+h+3XL6EfkALyCGwc9cJQDv1qSK2xlPyLwQ22fwYBr/LZi
	 NiNxHsbUxSa2WmckpSjdd65Z9Kau+1id9WqIr0ufMDxnnBzELSEfKjdIIHJTTCkjqKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=orcSR7rt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07DBB606A31D;
	Wed,  9 Dec 2026 01:24:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=orcSR7rt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 572DC1F0092B;
	Wed,  9 Dec 2026 01:24:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796779456;
	bh=HSOKutyEHO8gLQZs1rqojYuhX4xTOf6NvwAz/UcoreE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=orcSR7rtjLGbsXiEZH5jdWZEMUpohawT3VoXRE9gAaswcZU7pFopJskxR9xlq/vBI
	 7UaDPOvR7giS0OwX6T7OVVdCSpnNEQbmEupzDQPTzCYOSt4gDa0slU08fQFYCvouEm
	 XY7fsLbEPeXyV3Kl0Ty9M1TsbpEhxNgncCi6wpND0FSQROeJpXJ1UjR1uhSSq0F0Fl
	 7SeBahQi7uEBy3ud7Wefl+mcHbdCIj6emO9fInmEKAZLVOlwERPCe3GoeZkyuEACIp
	 Tt/zIA4SV7NLRI9sZWODWlnIme6eXSjxKLKGCiNtFmzxWgc35w1fSuwqz6hq9DJv1N
	 9dokgd3bpORqg==
Message-ID: <sashiko-outbox-257799@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 07/10] arm64: dts: qcom: sdm845-shift-axolotl: Enable
 fuel gauge
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Heidelberg" <david@ixit.cz>
Cc: devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261209-qcom-ported-fuel-gauge-v1-7-44e9c345ec53@ixit.cz>
References: <20261209-qcom-ported-fuel-gauge-v1-0-44e9c345ec53@ixit.cz>
 <20261209-qcom-ported-fuel-gauge-v1-7-44e9c345ec53@ixit.cz>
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
Date: Wed, 09 Dec 2026 01:24:15 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: shift-axolotl min voltage exceeds
  qcom_fg_gen3 cutoff
--

commit 4f60a93a3dad9ffdd813bb11d23e5a1152dacc19
Author: David Heidelberg <david@ixit.cz>

arm64: dts: qcom: sdm845-shift-axolotl: Enable fuel gauge

This commit enables the PMI8998 fuel gauge node on SHIFT6mq and adds
charge termination current and JEITA temperature properties to the
simple-battery node.

> diff --git a/arch/arm64/boot/dts/qcom/sdm845-shift-axolotl.dts b/arch/arm=
64/boot/dts/qcom/sdm845-shift-axolotl.dts
> index 45f63d361ea9f..afd3b12a0f02b 100644
> --- a/arch/arm64/boot/dts/qcom/sdm845-shift-axolotl.dts
> +++ b/arch/arm64/boot/dts/qcom/sdm845-shift-axolotl.dts
> @@ -85,8 +85,11 @@ battery: battery {
>  		compatible =3D "simple-battery";
> =20
>  		charge-full-design-microamp-hours =3D <3850000>;
> +		charge-term-current-microamp =3D <200000>;
>  		voltage-min-design-microvolt =3D <3600000>;
>  		voltage-max-design-microvolt =3D <4400000>;
> +		operating-range-celsius =3D <0 50>;
> +		alert-celsius =3D <5 40>;
>  	};
> =20
>  	vph_pwr: vph-pwr-regulator {
> @@ -614,6 +617,15 @@ &pm8998_resin {
>  	status =3D "okay";
>  };
> =20
> +&pmi8998_fg {
> +	monitored-battery =3D <&battery>;
> +	power-supplies =3D <&pmi8998_charger>;
> +	qcom,battery-thermal-coefficients =3D [9d 50 ff];
> +	qcom,ibatt-sensing-source =3D "batfet-smb";
> +
> +	status =3D "okay";
> +};

[Severity: Medium]
Does voltage-min-design-microvolt =3D <3600000> exceed the cutoff range
accepted by the PMI8998 fuel gauge driver?

In drivers/power/supply/qcom_fg_gen3.c, qcom_fg_hw_init() requires
voltage_min_design_uv to be within FG_CUTOFF_VOLT_MIN_UV (2800000) and
FG_CUTOFF_VOLT_MAX_UV (3500000).

With 3600000 uV in the battery node, enabling &pmi8998_fg logs a warning
on every boot, skips programming FG_SRAM_CUTOFF_VOLT and
FG_SRAM_EMPTY_VOLT, and leaves fg->cutoff_volt_mv at -EINVAL.

As a result, qcom_fg_is_batt_empty() bypasses its live battery voltage
check and reports 0% capacity whenever BATT_SOC_MSOC_EMPTY_BIT is latched.
Should voltage-min-design-microvolt be verified against the hardware
specification and adjusted into 2800000..3500000 uV?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-qcom-porte=
d-fuel-gauge-v1-0-44e9c345ec53@ixit.cz?part=3D7
