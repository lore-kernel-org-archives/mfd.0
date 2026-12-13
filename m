Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797151583;
	b=clQnKu5i6aorGZwKdhUYmP8qTgnEFGjOKtialV6Uxh7zmj2ASKaIIDYLeBdX3xZrfZ5P
	 OkKQG53/vXZCskhBcBrkyPR1fWmeDdicf4S3MDuTGYbRTUWxF8WgQxxeXQNqr7fvp2YcA
	 mIj1I7/Ib0mdtcqX3M1SMMTVuUr65Ooz2Y3FK7t0YT6CnLjY+7mlyAQb97Knq/Q0LhRcc
	 g1XdkeblaAQj7UaUPvnSBEUKrpH3BRkQpfNa3Sg/iDIqS5Gji9zMnNcKtNoS6h7MEFFsG
	 a/NTDv0Hee3hXzpgJHa0811e+ztZEsrhpuj5Md3bCy0PX7nSH9zvlTad3gyU5/UsBAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797151583;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uoS6PC3UcpzT0vRrOIxNfu+ULZFuSOfBzwaKpv8gHiI=;
	b=5PTiWZWfDc8U72moXrW4VqgAs3rMMav9zAm4ddHcEOvX1lq5dAcYDcgBBhxfdQnFX0nu
	 UK9hHpVwMmfl7HBX+Py5Qj7vh8SjnWVuJ23wIUsVMqt+GjF+pkUtALFtqQquUq1xwfkPA
	 cXhRk/YDFFtvYTLZLX1N3dwyJ1qTkcZmLBHBK4+tMnM2hM/syNSY/nFHXbQColjaNF/se
	 kKYOiuzWvmp/kmdoM/S8i/UUKKgKztKahzYS++NHt+wndzOe8yubtWTERtV+/T0PuvFfq
	 A+qoVeNY/XVIj13FMRHuXa2/iDnhJZUEqqTO4KTaHw1g1BUt1Al1SYK1Ql/nseH/yQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=McE7Iy7C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF4EB606A31D;
	Sun, 13 Dec 2026 08:46:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=McE7Iy7C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F5211F00936;
	Sun, 13 Dec 2026 08:46:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797151583;
	bh=uoS6PC3UcpzT0vRrOIxNfu+ULZFuSOfBzwaKpv8gHiI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=McE7Iy7CCGwfiObeA7ykiuugW0IIJN/rgAfTd9qTfSa0JFooZYDqaCxXgo47hpnCQ
	 dXRMM8vJmxWgMa0Al8CUa68z9XQPvT1WFclRHWZXzFMmVmH/Zsu86HCszxf1CxgvYl
	 +lLftmExdOBR8kISTtDZa7QqLx3UCkXDwQUHwRIh5rcfKEoJp5HQ5vYqEpYncoAET3
	 pRjSaQvevErtjw8yvfFs4ENbXYjO+J4KiP1KdA1K1acq2dk7hzn1jV4GyAIeisPzTN
	 PRJozOkobGocVi+ZhTPOEcSTZInpYmw4XBrzjtOryhSXj7h6vsajFWtjwpiqDl3asD
	 Q9o+1++5X6ndw==
Message-ID: <sashiko-outbox-266468@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/6] dt-bindings: power: mediatek: Add MT6983 power
 controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261213-aries-pmdomain-v1-1-325880e0685d@yahoo.com>
References: <20261213-aries-pmdomain-v1-0-325880e0685d@yahoo.com>
 <20261213-aries-pmdomain-v1-1-325880e0685d@yahoo.com>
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
Date: Sun, 13 Dec 2026 08:46:22 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dt-bindings: power: mediatek: mediatek,vlpcfg workaround and
  schema conflict
- [Low] dt-bindings: power: mediatek: omit mediatek,mt6983-power.h in
  reg description
--

commit 4ec78793784b39e92cbf64a15f0b7d8ad69f3ce2
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

dt-bindings: power: mediatek: Add MT6983 power controller

This commit adds DT bindings for the MediaTek MT6983 SCPSYS syscon and
power controller, along with the power domain index header and a
mediatek,vlpcfg property for VLPCFG bus protection registers.

> diff --git a/Documentation/devicetree/bindings/power/mediatek,power-contr=
oller.yaml b/Documentation/devicetree/bindings/power/mediatek,power-control=
ler.yaml
> index d03e4a9251635..cc07d6ad4e1f7 100644
> --- a/Documentation/devicetree/bindings/power/mediatek,power-controller.y=
aml
> +++ b/Documentation/devicetree/bindings/power/mediatek,power-controller.y=
aml

[ ... ]

> @@ -59,6 +60,10 @@ properties:
>      minItems: 1
>      maxItems: 6
> =20
> +  mediatek,vlpcfg:
> +    $ref: /schemas/types.yaml#/definitions/phandle
> +    description: The passive VLPCFG syscon contains the VCP bus protecti=
on registers.
> +
>  patternProperties:
>    "^power-domain@[0-9a-f]+$":
>      $ref: "#/$defs/power-domain-node"

[ ... ]

> @@ -175,6 +180,23 @@ allOf:
>              - description: handle to IPE_SUB0 register block
>              - description: handle to VLPCFG register block
> =20
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            enum:
> +              - mediatek,mt6983-power-controller
> +    then:
> +      properties:
> +        access-controllers:
> +          minItems: 1
> +          items:
> +            - description: handle to INFRACFG_AO register block
> +            - description: handle to VLPCFG register block
> +    else:
> +      properties:
> +        mediatek,vlpcfg: false
> +

[Severity: Medium]
Should mediatek,vlpcfg be added to the DT binding to work around Linux
fw_devlink probe deferral?

DT bindings describe hardware rather than Linux probe-ordering behavior.
Commit 29a799917947 ("dt-bindings: power: mediatek: Document
access-controllers property") deprecated per-syscon vendor phandles in
favor of access-controllers, and MT6858 already lists VLPCFG there.

The allOf block also still allows VLPCFG as the second item in
access-controllers with no mutual exclusion against mediatek,vlpcfg,
contradicting the commit message and letting a DT node specify VLPCFG in
both places or neither.

Finally, the mediatek,vlpcfg description uses Linux-specific "passive"
wording and mentions only VCP, omitting the ADSP_INFRA and AUDIO domains
listed in the commit message.

[ ... ]

> diff --git a/include/dt-bindings/power/mediatek,mt6983-power.h b/include/=
dt-bindings/power/mediatek,mt6983-power.h
> new file mode 100644
> index 0000000000000..4c4b39303cc29
> --- /dev/null
> +++ b/include/dt-bindings/power/mediatek,mt6983-power.h
> @@ -0,0 +1,22 @@
> +/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
> +
> +#ifndef _DT_BINDINGS_POWER_MT6983_POWER_H
> +#define _DT_BINDINGS_POWER_MT6983_POWER_H

[Severity: Low]
Should include/dt-bindings/power/mediatek,mt6983-power.h also be listed
under the reg property description in
Documentation/devicetree/bindings/power/mediatek,power-controller.yaml,
matching MT6858 and MT6893?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-pmdo=
main-v1-0-325880e0685d@yahoo.com?part=3D1
