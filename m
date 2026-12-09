Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796779628;
	b=HkuKyjRSKsUVuO+QWVJHhs2DhwaZUO7SHSq53HEP6Gi1CZ2jMT+J6EcokdycsWaEvnhD
	 QhrAZ6ZAQTNxj9RQ4+2v1CCLiYdI+2a6O/OJC/tBxS+QSymM/qmpZXUXSteqU8grVwXRo
	 EkIRPAMA8OP5OUFODaMWbwoLAgFCh27ZPdC9KFyecyMybXeJDG0cx9BfeHJHMBNCQo9g3
	 j5DQwlPaGj+yqIrL2xgb8KAM7W6Tlzq9vQ2NnakNd4YgFqBEVvbLUNQ4quxN5S8hpNP6x
	 77lJ3b2ai/dp9nrC8Lg/9yNYekzcoMr7qyOLifXCC4CT3Yg3f/LK88l6aO/Q9/sD71Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796779628;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cB/iPnbgqbwdp8RYr2nrmGmy+6mraRegxVTI2MREXWU=;
	b=oxF5ZgSF0wuJr78XBq1pczlhhuI3gxGjLviBqVarlz9CknXouZLmA5eQlLfXxUa8k0Fh
	 mipuUfIiKsK98qAqlpq7/tQPQyeYclwnLf5nxLZMpm1eBU7JMT7hlu+jEt5dQj7yuAoAJ
	 XvCVBfi3KL2fp3s25CxGVqb67tP943b6XVDWmEv36hmt1RjYr2tPywotFODlBD9EtpA+p
	 4Dzt+C6sA4eLycTAk2IW4igbeVxSPkR7wYHcgpwFz965cJd989O3x1hIg9uSQhrfgxj28
	 +MqluP8Vdkb5Jzx0RuanphpZhEbJGgpbXSY03dRx8LJPR+gCXQIt/Cf52Y/X6WV7Tig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CewJVo19;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40FA5606A31D;
	Wed,  9 Dec 2026 01:27:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CewJVo19
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D61911F0092B;
	Wed,  9 Dec 2026 01:27:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796779628;
	bh=cB/iPnbgqbwdp8RYr2nrmGmy+6mraRegxVTI2MREXWU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CewJVo19hbekDduaJPDtNe6SRCvhnFdIAFQQkavbuXhtJaiUbWyyh080JI/qipsbn
	 WqWUe0N0ZyyRkuGSgDEMGu4xgho9u+/1YUP8ZLx4RhDIhzrYpeIQWTAiWNfZuaPRXh
	 A+LIOa1ZLJ7uowSV+ks3lQD/rJ55zAqf4Lwb1lOPusmzGonEIk0IrtGxef4blBfi15
	 QFXTN+iWqIGZAhSvh9lJdaBP9PSKR3r8iSGrELhrd0QyAje9HqeDEqowXN/WKZNZsF
	 uO+YIUEOps0TlgroV+hdH0Ac+dDU2Ul8Z0ho9MzvDR+GCtPl2CjJ0d7NZe3Zf23ijF
	 ff/v0LDEi7cnw==
Message-ID: <sashiko-outbox-257804@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 01/10] dt-bindings: power: supply: Add Qualcomm Gen3
 fuel gauge
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Heidelberg" <david@ixit.cz>
Cc: devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261209-qcom-ported-fuel-gauge-v1-1-44e9c345ec53@ixit.cz>
References: <20261209-qcom-ported-fuel-gauge-v1-0-44e9c345ec53@ixit.cz>
 <20261209-qcom-ported-fuel-gauge-v1-1-44e9c345ec53@ixit.cz>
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
Date: Wed, 09 Dec 2026 01:27:07 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dt-bindings: power: invalid YAML syntax in
  qcom,ibatt-sensing-source
- [Low] dt-bindings: power: use items list for
  qcom,battery-thermal-coefficients
--

commit 8d19e2432b7509bbae4160c3941043fddbc100a0
Author: David Heidelberg <david@ixit.cz>

dt-bindings: power: supply: Add Qualcomm Gen3 fuel gauge

This commit adds the Device Tree binding schema and MAINTAINERS entry for
the Qualcomm Gen3 SPMI PMIC fuel gauge found in PMI8998 and PM660 PMICs.

> diff --git a/Documentation/devicetree/bindings/power/supply/qcom,pmi8998-=
fg.yaml b/Documentation/devicetree/bindings/power/supply/qcom,pmi8998-fg.ya=
ml
> new file mode 100644
> index 0000000000000..1e2f4562dd3e2
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/power/supply/qcom,pmi8998-fg.yaml
> @@ -0,0 +1,219 @@

[ ... ]

> +  qcom,battery-thermal-coefficients:
> +    $ref: /schemas/types.yaml#/definitions/uint8-array
> +    minItems: 3
> +    maxItems: 3
> +    description:
> +      Three hardware coefficients (C1, C2, C3) characterizing the battery
> +      pack NTC thermistor curve, programmed into BATT_INFO_THERM_C1..C3.
> +      When omitted, the bootloader-configured values are preserved.

[Severity: Low]
Should qcom,battery-thermal-coefficients use a three-entry items list with
per-entry descriptions for C1, C2, and C3 instead of minItems/maxItems?
That enforces the fixed length directly in the schema and avoids restating
the count and entry order in description.

> +  qcom,ibatt-sensing-source:
> +    $ref: /schemas/types.yaml#/definitions/string
> +    enum:
> +      - batfet
> +      - external-rsense
> +      - batfet-smb
> +    description:
> +      Battery current sensing path configured in BATT_INFO_IBATT_SENSING=
_CFG:
> +      "batfet" for single-charger BATFET sensing, "external-rsense" for =
an
> +      external sense resistor, or "batfet-smb" for parallel SMB charger
> +      sensing. When omitted, the bootloader-configured setting is preser=
ved.

[Severity: Medium]
Does this plain description break YAML parsing in make dt_binding_check?

Because description lacks a block scalar header (| or >), the trailing
colon after BATT_INFO_IBATT_SENSING_CFG is parsed as a nested mapping key
and the quoted "batfet" followed by unquoted text triggers a YAML 1.2
syntax error.  Using "description: |" or "description: >" fixes this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-qcom-porte=
d-fuel-gauge-v1-0-44e9c345ec53@ixit.cz?part=3D1
