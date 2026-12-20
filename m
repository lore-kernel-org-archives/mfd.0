Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797781934;
	b=1vG0sLpIy3+iuL30VQOHKgGAix8HHGx22ESqoFGS4RoCcXfONRh+1OTlQff5H7gVzCEq
	 tY7/4qx0LRNTwIWAVV45+z4NnV5EJN28WlViCPuKuY0psvnroH7y1YZmYHf/sSt6SOtLN
	 oPSc2NFhDZv8GMjDQcLT6a6ehacBt4AW7A5EIsmevHXPtpWjtuLb3I4DtFgf/lbzfZwWk
	 aHaX6ip5eAw9BKHwPUtUGnzDJ32JNFoVik85kxsZcOY9XVJ4jtaTKPxMKvZKlOfSMyFb2
	 GuR0Nz5gmsBfz76cxninFd8Z7bUxaBWfDKZp6GKMbEUauzulz5GzMOSJdWwUq+NspVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797781934;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=c0lJqVRHhMzqQ0CtyZtZ6u612arGzlH019nBGB+iOJI=;
	b=Ji6j7kRrNWqULhTxd63Xq6+67bdAaoHs66IPQxlWpiyOWm2zPvecg31yCp0LsWEHbliP
	 Ii8hPtm1TjB1aV+MLH5jjukCNk6E7njcvYT4vO9so6fc5R3X0sIzNS+tMyGpQJF3ATSsu
	 JDjMwvtUDwttOtEwIXiMJvOK3CnPQKj1f+7BF4oG//yvrLTSdsiqFXytFjH8toyxDo2o1
	 MHkvLl0Flb/Gy9N4I1WkUyHn4xkn4TdM49hxGraWjH7G/wzjAHhJbcoZst5T6V2h267VV
	 EtRZIE5cm+eRx3vl+Mr8VRgeCwfGgNh/0Ajlj+fD3t1qIjnhl1K7vlhYpU9S+cP/kTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o0zWKjtr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC4E3606A337;
	Sun, 20 Dec 2026 15:52:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o0zWKjtr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A0871F000D9;
	Sun, 20 Dec 2026 15:52:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797781933;
	bh=c0lJqVRHhMzqQ0CtyZtZ6u612arGzlH019nBGB+iOJI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=o0zWKjtrnm2WCgEp2l1CFWyIEFz1kI31zFn8HQPx5tyrFTo7ZYIhSEhnNLYkUCmTC
	 f4cAgvEsJTFanyd2AzEcFz+gFQi1+1kCULaKE6NKn5S4rTfuidNSGnaIVlwzDHn1AG
	 KVxDuNjy+2mUUvvtKKrfAes6OrmNWhuzesPfL3XS7eUkvVdnpWP0kiSHZ0Dqq0Xi+R
	 /JxyINWNiaL6P/N20tZv8TWPCgtUqIOrxkVP4PqdIWhOoEg4Ur54TSRlg6wGCjwXWi
	 li8g1UJZVSfhKkYrJYnSuxWHbQYTl20DVJzEV2diWU4IXYSPedRr9vNvE92g1JbvkO
	 EKQeKG0FJGbsw==
Message-ID: <sashiko-outbox-280495@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/6] dt-bindings: mfd: Add RTD1319 and later system
 controllers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yu-Chun Lin" <eleanor.lin@realtek.com>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261220154408.2351892-2-eleanor.lin@realtek.com>
References: <20261220154408.2351892-1-eleanor.lin@realtek.com>
 <20261220154408.2351892-2-eleanor.lin@realtek.com>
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
Date: Sun, 20 Dec 2026 15:52:13 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] dt-bindings: mfd: simple-mfd required while all child nodes
  are forbidden
- [Medium] dt-bindings: mfd: interrupt properties unconstrained and
  cells undocumented
- [Low] dt-bindings: mfd: unevaluatedProperties used without
  syscon-common $ref
- [Low] dt-bindings: mfd: commit message omits RTD1325 compatibles added
  in schema
--

commit 2c32f2dd712cbdbb37e7a025c710c20347249656
Author: Yu-Chun Lin <eleanor.lin@realtek.com>

dt-bindings: mfd: Add RTD1319 and later system controllers

This commit adds a Device Tree binding schema for Realtek RTD1319 and
later SoC system controllers that also act as interrupt controllers.

> Add device tree bindings for Realtek RTD1319, RTD1319D, RTD1619B, and
> RTD1625 system controllers.

[Severity: Low]
Should this list also mention RTD1325?  The schema adds realtek,rtd1325-iso
and realtek,rtd1325-misc, which are only noted in the v6 changelog below
the --- separator.

> diff --git a/Documentation/devicetree/bindings/mfd/realtek,rtd1319-iso.ya=
ml b/Documentation/devicetree/bindings/mfd/realtek,rtd1319-iso.yaml
> new file mode 100644
> index 0000000000000..bb35aa6b9ec66
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/mfd/realtek,rtd1319-iso.yaml
> @@ -0,0 +1,63 @@

[ ... ]

> +properties:
> +  compatible:
> +    items:
> +      - enum:
> +          - realtek,rtd1319-iso
> +          - realtek,rtd1319-misc
> +          - realtek,rtd1319d-iso
> +          - realtek,rtd1319d-misc
> +          - realtek,rtd1325-iso
> +          - realtek,rtd1325-misc
> +          - realtek,rtd1619b-iso
> +          - realtek,rtd1619b-misc
> +          - realtek,rtd1625-iso
> +          - realtek,rtd1625-isom
> +          - realtek,rtd1625-misc
> +      - const: syscon
> +      - const: simple-mfd

[Severity: Medium]
Should simple-mfd be required here when the schema forbids all child nodes?
No child node schemas, patternProperties, ranges, #address-cells, or
#size-cells are defined, and unevaluatedProperties is false, so any DTS
placing child devices under this node will fail dtbs_check.

If these controllers do not host child nodes, simple-mfd can be dropped from
compatible; otherwise, the child nodes and addressing properties should be
documented (as in Documentation/devicetree/bindings/mfd/realtek,rtd1xxx.yam=
l).

[ ... ]

> +  interrupt-controller: true
> +
> +  interrupts:
> +    minItems: 1
> +    maxItems: 4
> +    description:
> +      Contains the GIC SPI interrupts mapped to the external interrupt l=
ines.
> +
> +  '#interrupt-cells':
> +    enum: [1, 2]
> +
> +required:
> +  - compatible
> +  - reg

[Severity: Medium]
Should the interrupt controller properties be constrained and documented mo=
re
strictly?  As written, interrupt-controller, interrupts, and #interrupt-cel=
ls
are all optional and uncoupled, so a node can declare interrupt-controller
without interrupts or #interrupt-cells (or vice versa) and still validate.

#interrupt-cells also allows 1 or 2 with no description of what each cell
encodes (single-bank hwirq bit offset versus bank and bit for 2-bank
realtek,rtd1625-misc) and no per-compatible constraint.

In addition, interrupts has no per-compatible count or ordered items
descriptions.  Because of this, the realtek,rtd1625-iso example lists only 2
interrupts even though rtd1625_intc_iso_cfgs requires 3 and fails probe on
platform_get_irq(dev, 2).

If per-compatible conditionals become unwieldy across variants, splitting
into separate schemas may be cleaner.

> +
> +unevaluatedProperties: false

[Severity: Low]
Should this schema reference syscon-common.yaml# via allOf (as in
Documentation/devicetree/bindings/mfd/syscon.yaml), or use
additionalProperties: false instead?

Without a $ref, unevaluatedProperties: false leaves standard syscon
properties such as reg-io-width unevaluated, so dtbs_check rejects them on
Realtek syscon nodes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220154408.2351=
892-1-eleanor.lin@realtek.com?part=3D1
