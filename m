Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413511;
	b=ziXJsmYgSdpTS5KlWw3VYZ9t6YuVAhEkXDIHYrvOiybgoIBkWC2Q/jAu1i+iXdfQMRlJ
	 Ane+utz/UVm7dq/2VSJ4/q4cJtnZpi8Jhyi9xBVB70trJDp6kEVbDJh2PbztmsE8vfmQo
	 lnyJr/FQsfQbQlm/GgHxefvzErtR76mMuyYWtUqXySnAjpeHDCUWNKICETmim/mbRRPku
	 OvxgPBjyuEQXiMVYfQHZmiNN8NQetJOoBZDDZnhLoz86JGxLuMTDtYNhQNSFi5BTD840o
	 jE1Zl3WO/th6hjSiI2ZfMdJ2W3CIfzOaooiarrN9ABVGw/qbTe0lc/kqicnyNLyq3gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413511;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=e2n+xnhKtHL6czHcluWQTXS/+Kko+dsj/HrBMI1MI/0=;
	b=BVdDu1DpfYkmwzsrF8mjPh55K5THRwxsqve0dqMd0irWIq/Bh6rs++7avAHrMZkdlYlO
	 vhb7FlxpWJS7HAkf7zZq0AccGALdIQuVvEviRisK9oGr7+Il4nfI/vb/5PmxFWX/+KSAk
	 5/74lg5AoB4aGEJNGyUV6TofnrIABkrRH3fbGBwTUi05BXvG88vDR91cLQeihGVy0V8IP
	 Bkjh11uYf1lSRvRJVnXasHsuJ1miLkuqpwAVapb/aiVQ9CaHzg1Z5vod0EzgPwNloVFXd
	 Z2gIdHuPb3D1XHvT4Bs9RCltD/Mgm4JHYKLbdjUP6EdzmYExLu/iHKTmbzFHtNJ+LMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lJtdFOsd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E78F606A332;
	Fri,  4 Dec 2026 19:45:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lJtdFOsd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E77141F00A18;
	Fri,  4 Dec 2026 19:45:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796413511;
	bh=e2n+xnhKtHL6czHcluWQTXS/+Kko+dsj/HrBMI1MI/0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lJtdFOsd2Wz9aJKq3wv3jAizZ4C9BrSNOxCQgSWOsaAyxN4R/1t9mq+AFT4ufg9la
	 q2gTr1PbghlEnTCZSVqT0Q3teT1i8SZ+v+KUhDxOMf5EOpAl4A3LRfjWwFBs4DoVlR
	 aZMAkdY4rBVllIZlFshD61QbG26Ricmv3XfNoCPBeIOvxA5PBZVaYHXpwJJsLn3Gfj
	 uAsPFpdjOuUVfMt1Fn19PcDcBCARvHRPBHWMrecX+oMNDSkTl7DDnDulbdJXuZE1dE
	 MJq+e6IRjSRmuoo8WQ1MwftYPh/nzQ3ZuN8pieLFzKePMlifF2GQq2CQOkR3/Hal6b
	 naNNmuec/3dXA==
Message-ID: <sashiko-outbox-250562@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] dt-bindings: mfd: airoha: add #pwm-cells to
 AN7589 gpio-sysctl
Reply-To: sashiko-reviews@lists.linux.dev
To: "John Crispin" <john@phrozen.org>
Cc: devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261204193857.3801624-2-john@phrozen.org>
References: <20261204193857.3801624-1-john@phrozen.org>
 <20261204193857.3801624-2-john@phrozen.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 19:45:10 +0000
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: mfd: airoha: #pwm-cells placed after pinctrl child
  node
--

commit f1b243d911de5965e31542d858a6b32f5d703bda
Author: John Crispin <john@phrozen.org>

dt-bindings: mfd: airoha: add #pwm-cells to AN7589 gpio-sysctl

This commit adds the #pwm-cells property to the Airoha AN7589 GPIO system
controller binding and updates its description and example to reflect that
it acts as the PWM provider.

> diff --git a/Documentation/devicetree/bindings/mfd/airoha,an7589-gpio-sys=
ctl.yaml b/Documentation/devicetree/bindings/mfd/airoha,an7589-gpio-sysctl.=
yaml
> index 0785b61bdda3e..476f7241bb1b7 100644
> --- a/Documentation/devicetree/bindings/mfd/airoha,an7589-gpio-sysctl.yaml
> +++ b/Documentation/devicetree/bindings/mfd/airoha,an7589-gpio-sysctl.yaml

[ ... ]

> @@ -29,6 +29,9 @@ properties:
>      description:
>        Child node definition for AN7589 Pin controller
>
> +  "#pwm-cells":
> +    const: 3
> +
>  required:
>    - compatible
>    - reg

[Severity: Low]
Should "#pwm-cells" be placed before the pinctrl child node definition in
properties, immediately after reg?

Documentation/devicetree/bindings/writing-schema.rst and
dts-coding-style.rst place standard properties before child nodes, which
also matches the order used in the example below.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204193857.3801=
624-1-john@phrozen.org?part=3D1
