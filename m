Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343648;
	b=FAX+PzXd08+q6LR9VGruEfgihQADzCsajbztk01wLQ02lGT3EzgOr9diMCMx97qVhnJJ
	 oJZzLxhaf6UbSQS2/tMH3SQjGfRdNjJhzpbCczFOhwri3X6h1bUAsXBIesyMpGBuEKyVH
	 +e9SkaMIL20G+2eUcBULZiE5nP6ppFQkzSRItUZgmdFSURQfYgAJxx7F48RIlHHjJwYEM
	 QXKYzQYRpCF5ECsvMjVLu+DVpJnlIHvXxPpEdELdi3Fz+qYvRHhmrjfBJh49l4S9fTvuw
	 wAA91vKYCagiZ726snbRa5qbTVzxy+uQGp2V8BoTVxzzUMScSJisTxQnVOmOMFaVsZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343648;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=m+BIy2R1ePw1ZCECkh3xZ6k92uuIs1pev+Q3rrq61LQ=;
	b=NCr5l236hI7yYM0E3WvfGoiS7/9JCMw+NgTIhf/DEp/XLgH94eyeoNT4kP2zO/LNeqB5
	 yfrldBCb6QvUG0I0U9KH6XY9CrzfbbsgagMEee+/jV4TipJrXU03wGGqVsrtgvpIh17OG
	 cfi2/vgHhOgha2TnkOqPqNWmbpYooPuE5HQhKaErKPa1H9WrL2UoYvG/6nqzeEHGvftXT
	 kG5RlXuF9bGCMa/P7BNWl10aMtX4+snV6w5WhofTsYP/hCkj/1aNfIVf23Ri5vD36mMVS
	 SbO7Wl3z4ZE58oczLdiuIW4L9ZswkQdGq9g7X2dAmuJnO5KvXVXsJrOqNCWZO5E6FOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JruMAadT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C63B606A31D;
	Tue, 15 Dec 2026 14:07:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JruMAadT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 778E51F00936;
	Tue, 15 Dec 2026 14:07:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797343647;
	bh=m+BIy2R1ePw1ZCECkh3xZ6k92uuIs1pev+Q3rrq61LQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JruMAadTup+DNyObn9RN05kWcLhG1FcoPMqhs9RM+2OGDQdfVWD58KZXIgl/Oe+WI
	 nIl/V/s+cy1kBGLXld6fmDMyrNSh6dc6jTv3jsVU0gQS99RYUsfdrwUywlmMfqQxuq
	 DtBtmlxUea7lE1vC3NGEm1gCWV9rZWzD9LYvCoixgq7rD0VtQuT4ooAi6PLobuhZqR
	 8gr7OQaZef3PlDJRwZ6mDJYyEMQNERX0slaXya4XOcsPBUehqmcXTjol2DUMnHSt14
	 vm8oFM+GtQAZaY/NQZ3r7KTV3mmVfiGEa9haf2lWzlMeFSj7mOCuZq7I0lu2kPy2h9
	 0tis5JAOuud+g==
Message-ID: <sashiko-outbox-270771@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 6/7] dt-bindings: mfd: pm8008: Make interrupts
 optional
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kamal Wadhwa" <kamal.wadhwa@oss.qualcomm.com>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261215-pm8010_i2c_support-v7-6-928aeadb71e7@oss.qualcomm.com>
References: <20261215-pm8010_i2c_support-v7-0-928aeadb71e7@oss.qualcomm.com>
 <20261215-pm8010_i2c_support-v7-6-928aeadb71e7@oss.qualcomm.com>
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
Date: Tue, 15 Dec 2026 14:07:27 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: mfd: pm8008: missing #interrupt-cells: false in
  else branch
--

commit f4d23c7f3b56dea1be997449e5b8152db4ee0d45
Author: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

dt-bindings: mfd: pm8008: Make interrupts optional

This commit removes interrupts, interrupt-controller, and #interrupt-cells
from the required list in the qcom,pm8008 binding and adds an allOf
if/then/else block to couple interrupt-controller with #interrupt-cells and
either interrupts or interrupts-extended.

> diff --git a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml b/Doc=
umentation/devicetree/bindings/mfd/qcom,pm8008.yaml
> index 19db1cec46214..8ea3534890e13 100644
> --- a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
> +++ b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml

[ ... ]

> @@ -141,6 +138,21 @@ allOf:
>                  regulator-allowed-modes: false
>                  regulator-initial-mode: false
> =20
> +  - if:
> +      required:
> +        - interrupt-controller
> +    then:
> +      required:
> +        - "#interrupt-cells"
> +      oneOf:
> +        - required:
> +            - interrupts
> +        - required:
> +            - interrupts-extended
> +    else:
> +      properties:
> +        interrupts: false

[Severity: Low]
Should this else branch also disallow "#interrupt-cells" with
"#interrupt-cells": false?

Because "#interrupt-cells" remains permitted under top-level properties and
core dtschema allows it without interrupt-controller, a node that omits
interrupt-controller and parent interrupts can still declare
#interrupt-cells and pass dtbs_check.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-pm8010_i2c=
_support-v7-0-928aeadb71e7@oss.qualcomm.com?part=3D6
