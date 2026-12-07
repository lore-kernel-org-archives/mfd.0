Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680991;
	b=KIi3WUwb4gFugubxin9oj3hEjGjZt1nQ8l1tGAlPAJ1FkTZm/wF+rYGlxch6dSJYMC4X
	 1eGFy3n0aSNDpvfVJeZAonI1oEp60RkETnLGo57tFXUt1WnSgAVlnZTmJNiuXJZkmAlcz
	 csyedesmt8TyGhkPVfxVpKILkBeBQBnB3HNetkvDrm0goxj5XFWrf0poTeJR9YVoBUlv7
	 4pCY+EmyVDh+38wZ89nKU3Dwc4EYECVbo1HIDq3erhGqwhFfyuI38wHspDTTgiQ2qT9bD
	 0lb9hfbE0BZ+hJbqvUF7kYz8zfdr6U/Dz8EYWzQO/neioiYvn99g0YdBcHKr67iEmiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680991;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=yeGrCLaITvcKsFjPhzakrfsEuyqHHX5T0AIvUIh74aA=;
	b=KZyhLq4atduSlW3vPLxF77A9C7enFcl67O2Xbi0jje9KpS8RKjOKGpGojYjwNpVfl/Cs
	 DDAPsvwVkNW4339id0TIt6f/qWz6sbn5QM+YgMVkozcY0V+Wb0yl7iw42XKbKhvJKvTRP
	 TB9r5j1lOQ3eOcHn4Wx40ESRehYhNDcZPGp21WbQUieqwK71VyutgKC4PsV+2NB3mkLDc
	 65yRnbuwRl8oo7557gd43DQhk7vUc04WDBTsYmhmFaFBZ8/JPlx9N8g9Sz23zBSrFfaq9
	 q8A7Us/ieD5yITxnLmVC4Kf8yQSqr55JJziTzesEkpgKC+IscteeHxwS28Jn5yqQIlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z7b3o8mU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E61D606A682;
	Mon,  7 Dec 2026 22:03:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z7b3o8mU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 781B71F00A06;
	Mon,  7 Dec 2026 22:03:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796680990;
	bh=yeGrCLaITvcKsFjPhzakrfsEuyqHHX5T0AIvUIh74aA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Z7b3o8mUuxRNJECPuGXSyfPgXVXNbay5Bu4QukGiel1bhJ2uv6xzMKZkxYu3NivKz
	 QiLn/KSI/XRoJgSjPEBrZ3Q6KPRbKALA8sW6tOM8nPJqXRNnF414SqFwfq67Khvz00
	 P5vNR+GNHh7iWR6vdUf5zEsdjKXWNhEA609vcjvd4GDp43RcQ1SO3qM5+JACHDrDoO
	 dVWGhohQot+NKdNMo3F1daqJJA0UQprx67qycHw6tXXPF1/agMHOZ97+CED3fu7QtE
	 yiiEIhbvmz5hOsZ7lscLOe5FbKlk2BhvTJqThpI4XhsJ3uykF1al8IfbqkPPPb5Zs3
	 HG8tmsWQsFlig==
Message-ID: <sashiko-outbox-255232@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] dt-bindings: mfd: atmel,at91sam9260-smc: Convert to
 DT schema
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shaunak Datar" <shaunakkdatar@gmail.com>
Cc: devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261207213950.415419-1-shaunakkdatar@gmail.com>
References: <20261207213950.415419-1-shaunakkdatar@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 22:03:10 +0000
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
- [Low] dt-bindings: mfd: list clocks before interrupts in
  at91sam9260-smc schema
- [Low] dt-bindings: mfd: require HSMC properties for sama5d2/sama5d3
  SMC variants
--

commit 59a95d8ffcbb941a10d51bf3215d6535cb034d31
Author: Shaunak Datar <shaunakkdatar@gmail.com>

dt-bindings: mfd: atmel,at91sam9260-smc: Convert to DT schema

This commit converts the Atmel SMC binding from a text file to a DT schema
YAML document, adding the sam9x60 fallback and the sama5 HSMC properties.

> diff --git a/Documentation/devicetree/bindings/mfd/atmel,at91sam9260-smc.=
yaml b/Documentation/devicetree/bindings/mfd/atmel,at91sam9260-smc.yaml
> new file mode 100644
> index 0000000000000..d9c6e9a75bd17
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/mfd/atmel,at91sam9260-smc.yaml
> @@ -0,0 +1,99 @@

[ ... ]

> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    maxItems: 1
> +
> +  clocks:
> +    maxItems: 1

[Severity: Low]
Should clocks be listed before interrupts here to follow the canonical
property order (compatible, reg, clocks, interrupts)?  The same ordering
also appears in the allOf then/properties block and in the smc@ffffc000
example node.

[ ... ]

> +allOf:
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: atmel,at91sam9260-smc
> +    then:
> +      properties:
> +        interrupts: false
> +        clocks: false
> +        "#address-cells": false
> +        "#size-cells": false
> +        ranges: false
> +      patternProperties:
> +        "^ecc-engine@[0-9a-f]+$": false

[Severity: Low]
Should this conditional have an else branch requiring clocks, interrupts,
#address-cells, #size-cells, and ranges for atmel,sama5d2-smc and
atmel,sama5d3-smc?

Without an else branch, sama5d2 and sama5d3 nodes omitting these
properties still pass validation.  All in-tree SAMA5/SAMA7 DTSIs define
them, atmel_hsmc_nand_controller_init() fails with -ENXIO without
interrupts, and atmel_ebi_probe() fetches the HSMC clock via of_clk_get().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207213950.4154=
19-1-shaunakkdatar@gmail.com?part=3D1
