Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653314;
	b=atC0aqQe6YJxV8SJx7Hc2ChTBwY5zofOcnWJu6RDAVhy5XbGgoabWm/BmzHt8CCNUqiz
	 u9R6E0xrIDbyipNyviRYxJB4Ni9uREQRR9FrER4lEGs2VsopVDUhkAUqbyMtipBqW+c/+
	 XpKpkkO8XAdoQFb7rfwYOa+SVW+eeICvoP5KiOBPnw025JVCWEOZMsJK1XMuc+kpCFNhB
	 U8Z0OIrgftq/jtpXnqntJgMIwL0slt8XjyDMGXit8DPoLxDzVFOpsYqYySf8X6b2f8Xmf
	 u/XHOQUgzl3eZuaq++SDlMtTNUhQP0roTTt7m1SdxKQbWKZ8SxnxT9hb+opymp+jEzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653314;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=xpM52uXUU+Fe7eUgtJ4Y8GuABoP6LwVRVeG+iFF4lE0=;
	b=WPY3p73cUH3A3UpBnojQouG/M6R14XEtJo2COW9aX5gROKAgn9VNhcMQQzc5V6mWy1nk
	 O8QaEbXBZ4CWwrD7NMZYogUad/R2SU1kj3YSETm2kq/oorT6ZMLfafluv+1gEsHdtgVBb
	 ryD9psvPMYfsVG4e2wS8UTWaSGJcswZv5MzefZi3y4NebZc7w8075IvQyeSnu+EQeqQ59
	 0JCUG8gnItRqL6Uoax0N5VUkKBYnHqRL+kGZ0xfLxlsBmu6udjaEq3mWONFA8QajTKyb/
	 0YjSYtbtC0OVyYHAmD0bLHOu+MUip8FnKiybSHHRI9se7DMDaRe/N9iTMhO+9ka4uVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KBgwDFBM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E4B8606A31D;
	Mon,  7 Dec 2026 14:21:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KBgwDFBM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCAF31F0093B;
	Mon,  7 Dec 2026 14:21:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796653314;
	bh=xpM52uXUU+Fe7eUgtJ4Y8GuABoP6LwVRVeG+iFF4lE0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KBgwDFBMTNLprbhmJnE861iBfOkzDvpHcHZkY46+/aNWbPu+d+Xb6MQAyV52kCV/6
	 71qfwXcsOB9YRA1Qb2G31KYQ/HxJJhy70cQWOZ8C5pfxW8rCHzLqP4lmoNT2Do4vGQ
	 2yUxBT7cxbug8w91MQd1ra5i02fMt2UzyY+y3t1bMEIt2ggHmZA+dXzEpjN6BekTCA
	 yt279yGcUvQ6B19BlimZ4L2hJl0E4CacK9F1SxSY10kb+fDpIlJ3kvzu+itcvtBBFx
	 lWQ29bHHQ1C/cvjWInEmetoHjE/jJMUHs85nRnvZiSzwa3c66M/A/iNCZwj03RNoGb
	 GSFQrmuRFrJew==
Message-ID: <sashiko-outbox-254228@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 5/5] arm64: dts: rockchip: add PWM nodes to RK3576
 SoC dtsi
Reply-To: sashiko-reviews@lists.linux.dev
To: "Damon Ding" <damon.ding@rock-chips.com>
Cc: devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261207123026.2491912-6-damon.ding@rock-chips.com>
References: <20261207123026.2491912-1-damon.ding@rock-chips.com>
 <20261207123026.2491912-6-damon.ding@rock-chips.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 14:21:53 +0000
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: rockchip: RK3576 PWM default pinctrl missing on
  parent and capture
- [Low] arm64: dts: rockchip: unnecessary #address-cells/#size-cells on
  RK3576 PWM
--

commit c7944864eeb2516b412bd2b513b54c57c76ab9e9
Author: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>

arm64: dts: rockchip: add PWM nodes to RK3576 SoC dtsi

This commit adds the 16 PWM channel nodes across PWM0, PWM1, and PWM2 to
the RK3576 SoC device tree, modelling each channel as a multi-function
controller node with output and capture child nodes.

> diff --git a/arch/arm64/boot/dts/rockchip/rk3576.dtsi b/arch/arm64/boot/d=
ts/rockchip/rk3576.dtsi
> index 9d9e9d7868a0b..5a87511ef6679 100644
> --- a/arch/arm64/boot/dts/rockchip/rk3576.dtsi
> +++ b/arch/arm64/boot/dts/rockchip/rk3576.dtsi
> @@ -1047,6 +1047,56 @@ uart1: serial@27310000 {
>  			status =3D "disabled";
>  		};
> =20
> +		pwm0_2ch_0: pwm@27330000 {
> +			compatible =3D "rockchip,rk3576-pwm";
> +			reg =3D <0x0 0x27330000 0x0 0x1000>;
> +			clocks =3D <&cru CLK_PMU1PWM>, <&cru PCLK_PMU1PWM>,
> +				 <&cru CLK_PMU1PWM_OSC>, <&cru CLK_PMU1PWM_RC>;
> +			clock-names =3D "pwm", "pclk", "osc", "rc";
> +			interrupts =3D <GIC_SPI 100 IRQ_TYPE_LEVEL_HIGH>;
> +			#address-cells =3D <0>;
> +			#size-cells =3D <0>;
> +			status =3D "disabled";

[Severity: Low]
Are #address-cells and #size-cells needed on these 16 PWM channel nodes?

None of the parent nodes have ranges or dma-ranges, and neither the pwm
nor capture children have reg or ranges.  Building RK3576 DTBs with
W=3D1 triggers avoid_unnecessary_addr_size warnings on all 16 nodes, even
while disabled.

Since Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml
currently requires both properties, they would need to be dropped from
the binding alongside rk3576.dtsi.

> +
> +			pwm0_2ch_0_output: pwm {
> +				compatible =3D "rockchip,rk3576-pwm-output";
> +				pinctrl-names =3D "default";
> +				pinctrl-0 =3D <&pwm0m0_ch0>;
> +				#pwm-cells =3D <3>;
> +				status =3D "disabled";
> +			};
> +
> +			pwm0_2ch_0_capture: capture {
> +				compatible =3D "rockchip,rk3576-pwm-capture";
> +				status =3D "disabled";
> +			};
> +		};

[Severity: Medium]
Should pinctrl-names and pinctrl-0 live on the shared parent pwm node
instead of only on the *_output child across all 16 channels?

Each RK3576 PWM channel shares one pinmux group between output and capture,
and rockchip_pwm_v4_probe() allows only one child to be enabled.  When a
board enables *_capture with *_output disabled, neither device binds a
pinctrl state, leaving the pad in GPIO mode so capture sees no signal.

Also, if a board overrides pinctrl-0 on the parent node (e.g. to m1) while
enabling *_output, the child still inherits the default m0 pinctrl from
rk3576.dtsi and clobbers the unused m0 pad.  Moving pinctrl-names and
pinctrl-0 to the parent node covers both functions and avoids that clash.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207123026.2491=
912-1-damon.ding@rock-chips.com?part=3D5
