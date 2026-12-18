Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612722;
	b=rVta8gPU07DA4REXvFHmH8JlwJenNbqcRRU32kcgEJZJ1hl23v1oXYjTq7zNLCLalqP6
	 rVIjyt1Igin5f0KgEpd9z+FNQ7mNFRuu9mq+XsNX4bbxcxdeWOoK2GmreXxh2QPctFQm8
	 APUUYGYHWJMpJqlcvl/OnAHkL7Afi7gz5KYAezTi0/w/hnL/SaTc3XTS2dKpSL+cns/pK
	 AICz0//82CpaE3EBVki9iCydFoPEZGm6rlUvJRfr9jSURklw8tjBU5RgHNpnWjZkV1tm3
	 kSQtBCc+8GWVw9bw9bMzLFSI8KvXccbhwjotHE1GkeEx4GirXCDocWgX/iAJCo6pBVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612722;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AgjtX2IR4m1fTvPr66bF30QZearCE9QZWG4DaWb4DcI=;
	b=kSUED1JJT16fOjp+PCHJw/2UWFBJSosw0UmR4Q1+23ALgZOcKnHNunOZ0p6DB4ynwQfw
	 1sv7wJkB6RWfIz7VeRyXFSV7hhJ9Z5/ALxk3J/ui9cj0sPY9UIRQINzhtbKX8Xcg80NLK
	 9ncJbrvVzBBwgMJmoVI5/eQzTQMYk/bKr5zA42uYmfI/A5Zg+nzQIlzSafW0hBdIcGWvu
	 smXdG73jOf5do5DUtyPjW5MPIAgU1VXDIT0Me6SBcIIJjWxTONcxW8CN8+ZwWljZ/1rb9
	 pR7NV8gZgpvKOTKL0k9Maz+2ajN04SavWSELuazHPmMh60dhww6aM4lm1M4aOSBTsjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OnX2PzaS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9310606A32D;
	Fri, 18 Dec 2026 16:52:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OnX2PzaS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 624F51F000DD;
	Fri, 18 Dec 2026 16:52:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797612722;
	bh=AgjtX2IR4m1fTvPr66bF30QZearCE9QZWG4DaWb4DcI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OnX2PzaSQ2JztwV8wepqchumjB9INcVQOb07qMH2APxZUuVudYJOJ3LEhOPZTXGiK
	 vRZnd5GTnK8UmRBm0V0kxoOgDQ6f8kcWZCvonGuIYfeNvSKg9Y9nYgtUmsMnf8yMNR
	 Q7AEG5IjsDtLWiY+QhlcX/JMB4HGnAjz3TMHcHju/xIs+OWtfJkslyu+reKMk7yjXX
	 xFkzny0yDtl5NDNjf+nLYEY2M6h1S4D1y+QtXqi8Ne6j1zyPAnSP3z8DLUEtReOt49
	 zXoByYGZRMbToXCA1wUEPLAygMVX/N/PVdlssTe1ESY5ihBubJ01FYVrZVjVXSWtbo
	 z4So+XZBX9RTg==
Message-ID: <sashiko-outbox-278208@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/8] arm64: dts: qcom: sm7225-fairphone-fp4: Add
 Pixelworks PX8618 bridge
Reply-To: sashiko-reviews@lists.linux.dev
To: "Luca Weiss" <luca.weiss@fairphone.com>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261218-px8618-v1-6-ec6569ea3b1c@fairphone.com>
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
 <20261218-px8618-v1-6-ec6569ea3b1c@fairphone.com>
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
Date: Fri, 18 Dec 2026 16:52:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] arm64: dts: qcom: Fairphone 4 display breaks without
  SPMI_PMIC_CLKDIV
--

commit 55be67f4949e29afb4aad79e4b9a2e328080379c
Author: Luca Weiss <luca.weiss@fairphone.com>

arm64: dts: qcom: sm7225-fairphone-fp4: Add Pixelworks PX8618 bridge

This commit adds the Pixelworks PX8618 bridge node along with its 1.8V
fixed regulator, pinctrl states, and PMK8350 clkdiv clock, and rewires the
DSI0 endpoint and display panel to route through the bridge.

> diff --git a/arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts b/arch/arm=
64/boot/dts/qcom/sm7225-fairphone-fp4.dts
> index 601ea23bd0f8a..fc4ff55feed62 100644
> --- a/arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts
> +++ b/arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts
> @@ -81,6 +81,23 @@ lcdb_dummy: regulator-lcdb-dummy {
>  		regulator-max-microvolt =3D <5500000>;
>  	};
> =20
> +	vreg_px8618_1p8: regulator-px8618-1p8 {
> +		compatible =3D "regulator-fixed";
> +		regulator-name =3D "VDD_PX8618_1P8";
> +		regulator-min-microvolt =3D <1800000>;
> +		regulator-max-microvolt =3D <1800000>;
> +
> +		gpio =3D <&tlmm 10 GPIO_ACTIVE_HIGH>;
> +		enable-active-high;
> +
> +		vin-supply =3D <&vreg_bob>;
> +
> +		regulator-boot-on;
> +
> +		pinctrl-0 =3D <&px8618_1p8_en_default>;
> +		pinctrl-names =3D "default";
> +	};

[ ... ]

> @@ -804,7 +821,45 @@ vreg_l7p: ldo7 {
>  		};
>  	};
> =20
> -	/* PX8618 @ 26 */
> +	bridge@26 {
> +		compatible =3D "pixelworks,px8618";
> +		reg =3D <0x26>;
> +
> +		clocks =3D <&pmk8350_clkdiv1 1>;
> +		assigned-clocks =3D <&pmk8350_clkdiv1 1>;
> +		assigned-clock-rates =3D <19200000>;
> +
> +		reset-gpios =3D <&tlmm 28 GPIO_ACTIVE_LOW>;
> +		wakeup-gpios =3D <&tlmm 49 GPIO_ACTIVE_HIGH>;
> +		ready-gpios =3D <&tlmm 8 GPIO_ACTIVE_HIGH>;
> +
> +		vdd-supply =3D <&vreg_px8618_1p8>;

[ ... ]

> @@ -844,7 +899,7 @@ panel_in: endpoint {
> =20
>  &mdss_dsi0_out {
>  	data-lanes =3D <0 1 2 3>;
> -	remote-endpoint =3D <&panel_in>;
> +	remote-endpoint =3D <&px8618_bridge_in>;
>  };

[Severity: High]
Does rewiring mdss_dsi0_out through bridge@26 break Fairphone 4 display
bringup on arm64 defconfig because CONFIG_SPMI_PMIC_CLKDIV is disabled?

bridge@26 requires pmk8350_clkdiv1 (provided by CONFIG_SPMI_PMIC_CLKDIV),
which defaults to n and stays disabled in arch/arm64/configs/defconfig even
after commit "arm64: defconfig: Enable Pixelworks PX8618 DRM bridge".

Without it, bridge@26 defers probe indefinitely and dsi_bind() never
completes devm_drm_of_get_bridge(), so the MSM DRM display pipeline never
binds.

With no active consumer, regulator_late_cleanup() then disables
vreg_px8618_1p8 (which sets regulator-boot-on without regulator-always-on)
and drives TLMM GPIO 10 low, powering down the PX8618 bridge and blanking
even the bootloader simple-framebuffer display.

Should the defconfig patch in this series also enable
CONFIG_SPMI_PMIC_CLKDIV, and should the commit message note the DTB
compatibility impact on existing configs and older kernels?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-px8618-v1-=
0-ec6569ea3b1c@fairphone.com?part=3D6
