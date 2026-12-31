Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798705463;
	b=VwR4BzPrfmRUhB8gy5sM/zSFk/SYoyPkBKFPLD5QYLMPu6LPwb8y44GCBwWV4r3AlW8p
	 e0ThiDrOD+iiCgmPQV1h+0JrJaH0+y+4XmP7/bz9F4Pdf67TnPY0+HzKNsoEnQvcho/uS
	 JauTcDLe4/tJ3G44zCV0NpzRgsdLeNml+aepegxopK8jR15rKzVaQplKCdLD63zE7T8wD
	 YVJ1nimzP4So+clNOIjhTbW0NkCrYRQkL+AVtqN4wYdUONO2Ch/QnMKHcwBa9WCF+mMqp
	 QZMcXizTVGwuzlNq9pks3QTM6QjwR3lOJpKV5uex/7B3zKYUuBaww3G+plqphHVHvlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798705463;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2/k3VwT7MKdEyA/1y5HzAIN5VcfTDHvPI+On6CYZ3w0=;
	b=JiDpDOka6nQ1VyUXkFuWAeE087+DDWXgjJYK8Q1XYciQShk7rdJDN1VqhTT/qxSI6/Y/
	 S+Cqzr2KgdexYorFFt135SFcpno+q8r+9ickifs/pTZW+zY1+fWvPeuru/wziSRv0PI09
	 rK7/HXxWTTFqMP1kH4LSLkUqOd/YxKhYg56C20378jHDKew55BV8cijhYSEDmxIc0WA9/
	 xop60iAohU1zC2M9fLQXZNEibefx2yX37gKuJsO7ywdU+t2GqmYhyxSxrrizGEVRjXPu/
	 KJzFVT9HwDtyZvFqOmYRbqufABmN3LhEv/aAS2XrcFwE6JAQTrbm60GCW/I7PwRZ38A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jcGY8JO9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CA15606A31F;
	Thu, 31 Dec 2026 08:24:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jcGY8JO9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 873C41F000DA;
	Thu, 31 Dec 2026 08:24:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798705462;
	bh=2/k3VwT7MKdEyA/1y5HzAIN5VcfTDHvPI+On6CYZ3w0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jcGY8JO9qgaJxLWirpGlXiCfRtQsNJJ7NmcA6MJMBRu7ee8MNG23X20m61xxr6e6J
	 alL+klmxU7poXNpz5rKqhotAEJ35E31LcbIUfgTDOX/W0f4abX5vaSsZKHEi8VmSWv
	 KqxTnEKnJoxbH12VVBZKVE06wfRIzo2DdgCJzKTVFVpGiIWPVszI/4RwiyGuNkceU1
	 bsoIptFDsPPPxMfHeJHR/+j0w3hWQBF3+uBVFZhSb5MkQarlVl75vtVZuZb/8ZSnLy
	 YsC1Wdah5Y5MCAw3wnEUAXmwDcDTInQyaTmk9nYJqpsD3knnI6SV/QC/E0Ho+Qv5bP
	 Ck8ZTtwjgu2Ng==
Message-ID: <sashiko-outbox-293718@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 6/8] arm64: dts: qcom: sm7225-fairphone-fp4: Add
 Pixelworks PX8618 bridge
Reply-To: sashiko-reviews@lists.linux.dev
To: "Luca Weiss" <luca.weiss@fairphone.com>
Cc: linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261231-px8618-v3-6-6d62359c07c0@fairphone.com>
References: <20261231-px8618-v3-0-6d62359c07c0@fairphone.com>
 <20261231-px8618-v3-6-6d62359c07c0@fairphone.com>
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
Date: Thu, 31 Dec 2026 08:24:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: fp4: missing input-disable in
  px8618_xin_default
--

commit 55176b5c9a8a0819f2b9b67535c42d6dab23d4bd
Author: Luca Weiss <luca.weiss@fairphone.com>

arm64: dts: qcom: sm7225-fairphone-fp4: Add Pixelworks PX8618 bridge

This commit adds the 1.8V fixed regulator, enables the PMK8350 clkdiv1
clock, and hooks up the Pixelworks PX8618 display bridge between the DSI
host and the panel on the Fairphone 4.

> diff --git a/arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts b/arch/arm=
64/boot/dts/qcom/sm7225-fairphone-fp4.dts
> index 601ea23bd0f8a..c62406a1d18f8 100644
> --- a/arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts
> +++ b/arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts

[ ... ]

> @@ -1091,6 +1147,25 @@ xo-therm@0 {
>  	};
>  };
> =20
> +&pmk8350_clkdiv1 {
> +	clocks =3D <&rpmhcc RPMH_CXO_CLK>;
> +	clock-names =3D "xo";
> +
> +	status =3D "okay";
> +};
> +
> +&pmk8350_gpios {
> +	px8618_xin_default: px8618-xin-default-state {
> +		pins =3D "gpio1";
> +		function =3D PMIC_GPIO_FUNC_FUNC1;
> +		power-source =3D <0>;
> +		drive-push-pull;
> +		bias-disable;
> +		output-low;
> +		qcom,drive-strength =3D <PMIC_GPIO_STRENGTH_HIGH>;
> +	};
> +};

[Severity: Low]
Should px8618_xin_default include input-disable?

In drivers/pinctrl/qcom/pinctrl-spmi-gpio.c, pmic_gpio_populate()
initializes pad->input_enabled from the existing hardware state, and
pmic_gpio_config_set() handles output-low without clearing it.

If the bootloader left gpio1 with its input buffer enabled, the pin ends
up in digital input/output mode instead of digital output mode.  That
leaves the input buffer toggling at 19.2 MHz and may draw extra power.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-px8618-v3-=
0-6d62359c07c0@fairphone.com?part=3D6
