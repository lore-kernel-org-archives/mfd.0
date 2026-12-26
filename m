Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798286560;
	b=SELZ+rVbYlWsxL4DqhWm+djTsotkaNcIUUqgkz2eFub2GmwonGmp0E5YlVHz0nlV1ZmM
	 vRhc9KLjzswTwwRDRxAuvaRElv51AsXIaiHzfTSkOt53hfQeSaSIFwCc4Be2enPoo1v6q
	 EaKHxcyxbCODgL7Hle0TS9X00KFwhgO4j8jH4zewtXZEi/dVu/OqrAyh8Yy/UtRIdo939
	 aUf+yM9bsNX0nDtfxhd7I8QnJQoZB8bs/CqYuWyy1KyF/b2JyKWgjfXAnK5Z/vEETLL5R
	 L5UI1W7t9Ti2RTQ9YKpb42uIPz1HqjbuaPTu04WkRrzFDz71yggBVma1Smj+1zkOWYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798286560;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=c/QWVdDRK6MKoRIdRQX1ngF69dRc1/tCL3wcmqAGV4I=;
	b=epptHgSKoBARKBbD7E+kps3PM/z+CnHjoiyr/1LtJVXYuQ8qj4CPUw/R9R3g+ECdewri
	 4ShELClFzQ78taP3pHjAQG37Eu2fNx/krD7pgd0D/HVAv8ll7+dfN88Kk9BSrbfjRAuBK
	 wilal1YZc/TNDzKDA1MasqSJLGncfiadBMWu1sEJ2wZs88JoEzf02Duvk7iBDQQMI9zF9
	 QIIrkFZDUZSGTyuADNPFnuuvvOfj9h80mfo9XVnG8UqqwSce4yu8G0D/hR4FBVPGZfgq9
	 BHIW3A8fHfcm3MrkH1QYtbCULePvFpmP82iJNcPPVovCziSoMk7A2mKwA8pblabVJiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MzBSAzrt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 795F9606A31A;
	Sat, 26 Dec 2026 12:02:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MzBSAzrt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB4F31F000DA;
	Sat, 26 Dec 2026 12:02:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798286560;
	bh=c/QWVdDRK6MKoRIdRQX1ngF69dRc1/tCL3wcmqAGV4I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MzBSAzrt1RfYWQ/BBQ8SdIkyzKBufHIkA4Jw+zHvNG5ofgwKRCKybXHKFlpCnoGzu
	 5Q3XQ3Rluw13JqDCCRPE1dv8J+FdsRldyrN0/B7w5R3hEaG2jBGobz6BTrXWjecpkF
	 iIpzGD5JFbPwQXZPowJxaE63J4rftamTnls90L5YRNhUYRx+xf7h1C/qkbQyZfDaMO
	 65SMGvlv8pSigey+Eo3excYYFiCLY4ZLmq/aQIYi/8/kfitTjMDU4pVSIwswL4Tl01
	 DqEvT4Hu6gnqj/hSfIm+Mzhm/UyapwqKZq6TYc2WaK56h2aAGo8DLlK4c+F2znaCh6
	 gIpAfm2QBhVbQ==
Message-ID: <sashiko-outbox-288901@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] dt-bindings: mfd: samsung,exynos5433-lpass:
 Describe Exynos7420
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261226-mfd-exynos-lpass-exynos7420-v2-1-88eb74fe39b1@gmail.com>
References: <20261226-mfd-exynos-lpass-exynos7420-v2-0-88eb74fe39b1@gmail.com>
 <20261226-mfd-exynos-lpass-exynos7420-v2-1-88eb74fe39b1@gmail.com>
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
Date: Sat, 26 Dec 2026 12:02:39 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] dt-bindings: exynos5433-lpass: omits sfr0_ctrl and puts dmac
  on parent
- [Low] dt-bindings: mfd: exynos7420 example uses nonexistent AUD clock
  IDs and files
- [Low] dt-bindings: mfd: exynos7420 example child nodes order
  interrupts before clocks
--

commit 30bcfe4c92eb92f1525df012b9dafe1f332b25da
Author: Jiang Tianyou <jiangtianyou189@gmail.com>

dt-bindings: mfd: samsung,exynos5433-lpass: Describe Exynos7420

This commit adds samsung,exynos7420-lpass to the Exynos5433 LPASS
binding with per-compatible clock constraints and an Exynos7420 example.

> diff --git a/Documentation/devicetree/bindings/mfd/samsung,exynos5433-lpa=
ss.yaml b/Documentation/devicetree/bindings/mfd/samsung,exynos5433-lpass.ya=
ml
> index f154103f32cc2..6aa6a76136288 100644
> --- a/Documentation/devicetree/bindings/mfd/samsung,exynos5433-lpass.yaml
> +++ b/Documentation/devicetree/bindings/mfd/samsung,exynos5433-lpass.yaml

[ ... ]

> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: samsung,exynos7420-lpass
> +    then:
> +      properties:
> +        clocks:
> +          items:
> +            - description: Audio DMA controller bus clock (used around D=
MA reset)
> +            - description: Audio SRAM controller bus clock
> +        clock-names:
> +          items:
> +            - const: dmac
> +            - const: sramc

[Severity: Medium]
As reported by Krzysztof Kozlowski on v1 [1], should samsung,exynos7420-lpa=
ss
still describe the sfr0_ctrl PCLK and leave the DMA controller bus clock
(dmac) on the child dma-controller node?

In the example below, the parent audio-subsystem node and the child
dma-controller node both take <&clock_aud 5>, mixing the DMA controller's
clock into the parent LPASS binding.  Not having a registered pclk_sfr0 gate
in drivers/clk/samsung/clk-exynos7.c does not mean the hardware lacks an
APB/SFR clock, and merging this binding with commit "mfd: exynos-lpass: Add
Exynos7420 support" would lock in that clock topology as DT ABI.

[ ... ]

> +    audio-subsystem@11400000 {
> +        compatible =3D "samsung,exynos7420-lpass";
> +        reg =3D <0x11400000 0x100>, <0x11500000 0x100>;
> +        ranges;
> +        /* ACLK_ADMA (5), ACLK_SRAMC (8) from exynos7-clk.h */
> +        clocks =3D <&clock_aud 5>,
> +                 <&clock_aud 8>;
> +        clock-names =3D "dmac", "sramc";

[Severity: Low]
Do the raw clock IDs 6, 7, and 8 in this example exist in
include/dt-bindings/clock/exynos7-clk.h?

exynos7-clk.h only defines AUD clock IDs 1 through 5 (AUD_NR_CLK is 6),
without ACLK_SRAMC, PCLK_UART, or SCLK_UART.  clk-exynos7.c caps nr_clk_ids
at AUD_NR_CLK and has no aclk_sramc gate, so <&clock_aud 8> here and
<&clock_aud 6> / <&clock_aud 7> in serial@11460000 fail with -EINVAL.

The commit message also cites exynos7420.dtsi, sound/soc/samsung/lpass.c,
and drivers/clk/samsung/clk-exynos7420.c without qualifying them as
out-of-tree paths; none of those files exist in mainline.

[ ... ]

> +        adma: dma-controller@11420000 {
> +            compatible =3D "arm,pl330", "arm,primecell";
> +            reg =3D <0x11420000 0x1000>;
> +            interrupts =3D <GIC_SPI 69 IRQ_TYPE_LEVEL_HIGH>;
> +            clocks =3D <&clock_aud 5>; /* ACLK_ADMA */
> +            clock-names =3D "apb_pclk";
> +            power-domains =3D <&pd_aud>;
> +            #dma-cells =3D <1>;
> +        };
> +
> +        i2s@11440000 {
> +            compatible =3D "samsung,exynos7-i2s";
> +            reg =3D <0x11440000 0x100>;
> +            interrupts =3D <GIC_SPI 70 IRQ_TYPE_LEVEL_HIGH>;
> +            dmas =3D <&adma 0>, <&adma 2>;
> +            dma-names =3D "tx", "rx";
> +            /* PCLK_I2S (3), SCLK_I2S (1) from exynos7-clk.h */
> +            clocks =3D <&clock_aud 3>,
> +                     <&clock_aud 3>,
> +                     <&clock_aud 1>;
> +            clock-names =3D "iis", "i2s_opclk0", "i2s_opclk1";
> +            power-domains =3D <&pd_aud>;
> +            #clock-cells =3D <1>;
> +            #sound-dai-cells =3D <1>;
> +        };
> +
> +        serial@11460000 {
> +            compatible =3D "samsung,exynos7-uart", "samsung,exynos4210-u=
art";
> +            reg =3D <0x11460000 0x100>;
> +            interrupts =3D <GIC_SPI 91 IRQ_TYPE_LEVEL_HIGH>;
> +            /* PCLK_UART (6), SCLK_UART (7) from exynos7-clk.h */
> +            clocks =3D <&clock_aud 6>,
> +                     <&clock_aud 7>;
> +            clock-names =3D "uart", "clk_uart_baud0";
> +            power-domains =3D <&pd_aud>;
> +        };

[Severity: Low]
In these three child nodes, clocks and clock-names should be listed before
interrupts to follow the canonical DT binding property order (compatible,
reg, clocks, clock-names, interrupts, power-domains).

[1] https://lore.kernel.org/r/20261222-cherubic-artificial-cockatrice-0fe68=
d@quoll

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-mfd-exynos=
-lpass-exynos7420-v2-0-88eb74fe39b1@gmail.com?part=3D1
