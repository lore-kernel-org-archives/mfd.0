Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648001;
	b=Ol7QEbNQgDl9LosPQV4dpYTNRtZeEeXrxV+6msf2TRnz7ZXaD3DSnOlwl2Njzxi1yJuR
	 C5YAVGXHMc55u/HfMKjhw+hUdb72s0h6EFIIo5GF6Kl6EJS/dw7e9bza9VSO+wsOUOlaq
	 uLniPhoca8DWAWFqnh13wb93BZNjF9OTiz9+mv/J6jyRXXJK79h3MKsWWCwGs4HKRLp7T
	 Bh5QMAxP8ToctQgrZSFBE5X0317Go7MNg+3U0cZ/4v7QODmqTqavBpcKYB69cqO7zarMJ
	 e4y39Z2pT07z4MHbnT/shb/t/yva6tyxrjFR5wilCojaYH+Hxd/KOo51I80QVB8WB/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648001;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=19Icf62RKG4sqtkYIC6ZaA1tWps6db//W2zOChSbaJk=;
	b=AgPSvcL5I8Y5egAjf1PmNypsoU4Dl8Oukc2PK4nVfHxscS7LAWZgtF0XuPUq9YXk3v5V
	 Bjp6hKomO5e/6Q8vhAaQTYOraM6isHZcPe5mrtlI8Nhvn5CglIK0OnOe+GINtN1+4ll+v
	 i9pEvuMmf6N2uI7DIv0KiF7Hk1vmQp1K8Wqhd86SrPG+5Ez5D3Oz+QXKkiz/+j86+bnYk
	 caQDTBDTX4GH8SBTaK1uh3StfR5HmvbWp7weT8oqplNW8nnzXC++3pfsFjKsTWc7LJrNS
	 1ZZwWweJSJ5KulS4DjIvqdb3+5D2Fh0DLndKtox9cZZRLLGHKZ8gPwPN7cGGdpATz6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hXanY5s4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44374606A31D;
	Mon,  7 Dec 2026 12:53:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hXanY5s4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3F8C1F00936;
	Mon,  7 Dec 2026 12:53:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648001;
	bh=19Icf62RKG4sqtkYIC6ZaA1tWps6db//W2zOChSbaJk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hXanY5s4SiMkWy++fhKB/dpjnklhuIzFah082AHlbNCw7nGrlP1q10X5mCN5wv6oq
	 ItDTS16KZsY61ActhX2dvk7LmYSltAIvZGOYMSCO3OpEutvz705f2j9kzDp0tpbz3a
	 G431Udz36GpkUuxdTE0ySzS7OGi7E8AmXPIm3J1tRtpw+ICExFxkXw2mDERQSesvPX
	 M239GWvaq90TydKARogyj1KiGW6kdaVYvviBIYwbSULfcVYBqk5F8/o9j7UZsqRNgz
	 uKARZiQUnI0QWFn9TQ9yTzjmOGqUAM4kAPQECKsb98z12x1O0nrZjZy+JqfhEgk2mQ
	 W13vVwjcnG7pw==
Message-ID: <sashiko-outbox-254059@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/5] dt-bindings: pwm: Add a new binding for
 rockchip,rk3576-pwm
Reply-To: sashiko-reviews@lists.linux.dev
To: "Damon Ding" <damon.ding@rock-chips.com>
Cc: devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261207123026.2491912-2-damon.ding@rock-chips.com>
References: <20261207123026.2491912-1-damon.ding@rock-chips.com>
 <20261207123026.2491912-2-damon.ding@rock-chips.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 12:53:20 +0000
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] dt-bindings: pwm: resource-less child nodes and Linux wording
  in rk3576-pwm
- [Medium] dt-bindings: pwm: required #address-cells/#size-cells trigger
  dtc W=3D1 warnings
- [Medium] dt-bindings: pwm: rockchip,clk-src encodes software policy in
  Devicetree
- [Low] dt-bindings: pwm: rockchip,clk-src ordered before standard
  interrupts property
- [Low] dt-bindings: pwm: example fails dt-check-style on node order and
  status spacing
- [Low] dt-bindings: pwm: subject repeats redundant word binding
- [Low] MAINTAINERS: unmentioned ROCKCHIP PWM entry has dangling paths,
  omits binding
--

commit 90fed9d4d5d617d545c56b2e6c58533b16146e82
Author: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>

dt-bindings: pwm: Add a new binding for rockchip,rk3576-pwm

This commit adds a Devicetree binding schema for the Rockchip RK3576
PWMv4 multi-function controller and creates a ROCKCHIP PWM entry in
MAINTAINERS.

> dt-bindings: pwm: Add a new binding for rockchip,rk3576-pwm

[Severity: Low]
The dt-bindings: prefix already indicates that this adds a binding, so
"a new binding" in the subject is redundant per
Documentation/devicetree/bindings/submitting-patches.rst.  Something like
"dt-bindings: pwm: Add Rockchip RK3576 PWMv4 controller" would follow
subsystem conventions.

> diff --git a/Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.ya=
ml b/Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml
> new file mode 100644
> index 0000000000000..b9ab894c94850
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml

[ ... ]

> +  rockchip,clk-src:
> +    description: |
> +      Select the clock source of the PWM controller. The "pwm" clock com=
es
> +      from the CRU, "osc" is the 24 MHz oscillator, and "rc" is the inte=
rnal
> +      RC oscillator.
> +    $ref: /schemas/types.yaml#/definitions/string
> +    enum: [pwm, osc, rc]
> +    default: pwm

[Severity: Medium]
Does rockchip,clk-src encode software policy in Devicetree rather than
hardware wiring?

All three working clock inputs (pwm, osc, rc) are already supplied via
clocks and clock-names and are wired identically on-chip across boards.
Fixing one statically in a custom vendor property prevents the driver from
picking the best clock dynamically for the requested period or capture
precision; if a static mux parent is needed, standard assigned-clocks and
assigned-clock-parents should be used instead (as done when deprecating
ti,clock-source in ti,omap-dmtimer-pwm.yaml).

> +
> +  interrupts:
> +    maxItems: 1
> +    description: Used by the individual functions to signal events.

[Severity: Low]
If rockchip,clk-src is kept, it should appear after the standard
properties (interrupts, etc.) rather than between clock-names and
interrupts, to follow canonical DT schema property ordering.

> +
> +  "#address-cells":
> +    const: 0
> +
> +  "#size-cells":
> +    const: 0

[Severity: Medium]
Won't requiring #address-cells and #size-cells here trigger dtc W=3D1
warnings on every conforming DTS node?

Neither the parent nor the child nodes allow reg, ranges, or dma-ranges,
so scripts/dtc/checks.c:check_avoid_unnecessary_addr_size() warns under
make W=3D1 dtbs whenever both properties are present, while omitting them
fails dtbs_check because they are in required.  Both properties should be
removed from properties, required, and examples.

> +
> +  pwm:
> +    type: object
> +    allOf:
> +      - $ref: /schemas/pwm/pwm.yaml#
> +    additionalProperties: false
> +    description: PWM generation function.
> +
> +    properties:
> +      compatible:
> +        const: rockchip,rk3576-pwm-output
> +
> +      "#pwm-cells":
> +        const: 3
> +
> +    required:
> +      - compatible
> +      - "#pwm-cells"
> +
> +  capture:
> +    type: object
> +    additionalProperties: false
> +    description: PWM capture function, exposed through the counter frame=
work.
> +
> +    properties:
> +      compatible:
> +        const: rockchip,rk3576-pwm-capture
> +
> +    required:
> +      - compatible

[Severity: Medium]
Should the pwm and capture child nodes be dropped in favor of describing
the channel directly in the parent node?

Per Documentation/devicetree/bindings/writing-bindings.rst, multi-function
devices should not add resource-less child nodes just to instantiate
drivers, and a single node can act as multiple providers.  Here neither
child owns DT hardware resources (#pwm-cells can live on the parent), and
selecting between mutually exclusive modes via status =3D "disabled" on
synthetic children bakes static mode selection into the DT ABI without
being able to enforce mutual exclusion in the schema.

The binding also refers to Linux-specific concepts ("whose drivers live in
their respective subsystems" in the top-level description and "exposed
through the counter framework" in capture), which writing-bindings.rst
asks bindings to avoid.

[ ... ]

> +            pwm {
> +                compatible =3D "rockchip,rk3576-pwm-output";
> +                #pwm-cells =3D <3>;
> +            };
> +
> +            capture {
> +                compatible =3D "rockchip,rk3576-pwm-capture";
> +                status =3D "disabled";
> +            };

[Severity: Low]
If these child nodes are kept, the example fails scripts/dtc/dt-check-style
in strict mode: unaddressed sibling nodes should be in alphabetical order
(capture before pwm), and status =3D "disabled" must be preceded by a blank
line.

> diff --git a/MAINTAINERS b/MAINTAINERS
> index 93abbb315065d..fcd38d1dc9485 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -24281,6 +24281,19 @@ F:	Documentation/userspace-api/media/v4l/metafmt=
-rkisp1.rst
>  F:	drivers/media/platform/rockchip/rkisp1
>  F:	include/uapi/linux/rkisp1-config.h
> =20
> +ROCKCHIP PWM
> +M:	Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
> +M:	Damon Ding <damon.ding@rock-chips.com>
> +L:	linux-rockchip@lists.infradead.org
> +L:	linux-pwm@vger.kernel.org
> +L:	linux-iio@vger.kernel.org
> +S:	Maintained
> +F:	Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml
> +F:	drivers/counter/rockchip-pwm-capture.c
> +F:	drivers/mfd/rockchip-pwm-v4.c
> +F:	drivers/pwm/pwm-rockchip.c
> +F:	include/linux/mfd/rockchip-pwm-v4.h
> +
>  ROCKCHIP RK3568 RANDOM NUMBER GENERATOR SUPPORT

[Severity: Low]
Should the F: entries for drivers/counter/rockchip-pwm-capture.c,
drivers/mfd/rockchip-pwm-v4.c, and include/linux/mfd/rockchip-pwm-v4.h be
added in the commits that introduce those files (or in a final patch)?

None of those three files exist at this commit, so
scripts/get_maintainer.pl --self-test=3Dpatterns emits "no file matches"
warnings here and splitting this series across subsystem trees would leave
dangling entries.

In addition, the commit message does not mention adding the ROCKCHIP PWM
section or taking maintainership of drivers/pwm/pwm-rockchip.c, and the
entry omits Documentation/devicetree/bindings/pwm/pwm-rockchip.yaml even
though it covers the legacy Rockchip PWM driver.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207123026.2491=
912-1-damon.ding@rock-chips.com?part=3D1
