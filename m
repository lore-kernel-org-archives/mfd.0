Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797890511;
	b=hDx9h3TTcwDQhatPW98/cdRRG+ZumsEyFIQnY7r7uJUq5b18zAO/eol8ASkEgFBDrMK0
	 Hcmck6HDcgFE+KaugipGQu/b0dwRyyQayqMPZrgA5/HbyYepRm5xLNnXP2nYtfrfww06u
	 77oviO81WzHgDvr5CVrvoQBnbq29UKD/gGzGQejDNWnqhj1NbHSRSx7Usbv2MJPW/Ap62
	 Xn0EGdH7iY14CKNjnr77RCxng47/B9mRza2si2Qa/zsQn5nQQ9Vo3vFdChUatR/e7q3QE
	 gGJkenNfDcCGmbhOQ9Fa6QFBT+j9GyR14ylrlcTVk1ljsCW8zmV/GiVnWLiqGqfL6eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797890511;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=E1poJvKYy5CAK3P1tIY5ej3Qm5x/eX/mP+dqPqXXE2o=;
	b=XIFJeU/E3p06qZ4r7vQxqnKcwNuF3SA9ey3/2psMrGhe7eUuD2s4inA0e+dXbGB50Vos
	 3tNwvHt3dQjJPi/Bay04kHr2+hucGecFSUCfWGWgfDiD9ZdbhnxwrSXcC6FhBKjWdNNh/
	 FRbttXV04I6w69RJi+ijLxWPIk2xcz7QJb3aoaiSZ7A8FgwBtqGoPUEiIiEK9tOJ4ueud
	 5Drp30rqA7xvCmb8BArY3N7RqywIcrOLYc2SeKYlo3c8V4k7AABc/JOlhZNQARCvHdwmB
	 R52wmoSR/SGaf+ECJzn5JCKtjFZbqRgjh8byD/i6DeYghwmiNoGrmYg3+tK0u29MlJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oRnmrTOo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75428606A31A;
	Mon, 21 Dec 2026 22:01:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oRnmrTOo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96E9B1F000D9;
	Mon, 21 Dec 2026 22:01:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797890511;
	bh=E1poJvKYy5CAK3P1tIY5ej3Qm5x/eX/mP+dqPqXXE2o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oRnmrTOoD+s9ttdXEEgY628bwq7vkcg5m8lZY8uJa+oZmtTkSh7t4e/9B+DOJrA7c
	 cKSgud6D0V27+FSX/iBP6w5Cg3lbbzSYHzRbGZQaxnxxcBJBhxIz9iXZwmNQf5VBYn
	 qfKiqU4c3SOg8ZhEwaJPf5cpElYkGBkQLQwUUDMhMNC7p/s9v0TT0x0z+zNo4RZNQr
	 Ej0mACoiBJcCc6UWQhspUp/RZMhmDxV/3UjeIRS2motyrxyWO0OuU/eti4T/uBY1Wf
	 71kVyPDtPap2grlgx6ifawwz9M/vpeW0fjmWgZZKdI999Zto4M/7xXaxDbQbE+TyNS
	 tnXGqYfwzZhBA==
Message-ID: <sashiko-outbox-283381@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/6] ARM: dts: zte: Declare nodes to enable the
 board's dwc2 controller
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?U3RlZmFuIETDtnNpbmdlcg==?= <stefandoesinger@gmail.com>
Cc: devicetree@vger.kernel.org, mfd@lists.linux.dev, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com, lee@kernel.org
In-Reply-To: <20261222-zx29usb-v2-5-24b72874c3e5@gmail.com>
References: <20261222-zx29usb-v2-0-24b72874c3e5@gmail.com>
 <20261222-zx29usb-v2-5-24b72874c3e5@gmail.com>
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
Date: Mon, 21 Dec 2026 22:01:50 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] ARM: dts: zte: board-specific USB enablement and dr_mode in SoC
  dtsi
- [Low] ARM: dts: zte: missing SoC-specific compatible on dwc2
  usb@1500000 node
--

commit 8f5795c677b0f0807670abb7c97d354c6a915504
Author: Stefan D=C3=B6singer <stefandoesinger@gmail.com>

ARM: dts: zte: Declare nodes to enable the board's dwc2 controller

This commit adds the socsys syscon node and the dwc2 USB controller node to
zx297520v3.dtsi.

> diff --git a/arch/arm/boot/dts/zte/zx297520v3.dtsi b/arch/arm/boot/dts/zt=
e/zx297520v3.dtsi
> index ebac3cd137df4..2fc888b100065 100644
> --- a/arch/arm/boot/dts/zte/zx297520v3.dtsi
> +++ b/arch/arm/boot/dts/zte/zx297520v3.dtsi

[ ... ]

> @@ -176,5 +185,19 @@ uart2: serial@140d000 {
> =20
>  			status =3D "disabled";
>  		};
> +
> +		usb@1500000 {
> +			compatible =3D "snps,dwc2";

[Severity: Low]
Should usb@1500000 include a SoC-specific compatible (such as
"zte,zx297520v3-usb") before the generic "snps,dwc2" fallback?

Per Documentation/devicetree/bindings/writing-bindings.rst, SoC devices
should use a SoC-specific compatible before any fallback.  With only
"snps,dwc2", future kernels cannot match zx297520v3-specific quirks in
dwc2_of_match_table without breaking DTB backwards compatibility.

Adding a SoC-specific compatible before "snps,dwc2" in dwc2.yaml requires
no driver change today.  Commit "ARM: dts: zte: Declare the HSIC
controller node" repeats standalone "snps,dwc2" on usb@1600000 as well.

> +			reg =3D <0x01500000 0x40000>;
> +			interrupts =3D <GIC_SPI 41 IRQ_TYPE_LEVEL_HIGH>;
> +			clocks =3D <&topcrm ZX297520V3_USB_WCLK>, <&topcrm ZX297520V3_USB_PCL=
K>;
> +			clock-names =3D "otg", "utmi";
> +			dr_mode =3D "peripheral";
> +			resets =3D <&topcrm ZX297520V3_USB_RESET>;
> +			reset-names =3D "dwc2";
> +			power-domains =3D <&socsys ZX297520V3_PD_USB>;
> +			phys =3D <&topcrm ZX297520V3_USB_PHY>;
> +			phy-names =3D "usb2-phy";
> +		};

[Severity: Low]
Should usb@1500000 carry a phandle label and status =3D "disabled" here,
with enablement and dr_mode =3D "peripheral" moved to the board dts?

Documentation/devicetree/bindings/clock/zte,zx297520v3-topcrm.yaml notes
that the USB PHY may be absent on some hardware variants and never signal
ready, causing phy_zx29_init() to fail with -ETIMEDOUT if dwc2 probes
unconditionally.

Peripheral-only operation is also a board-level limitation due to missing
VBUS power, and without a phandle label boards cannot cleanly override
status or dr_mode the way zx297520v3-dlink-dwr932m.dts does for uart1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-zx29usb-v2=
-0-24b72874c3e5@gmail.com?part=3D5
