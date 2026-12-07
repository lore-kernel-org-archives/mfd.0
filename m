Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796682717;
	b=ttDvHiy9l8bXYjFnSJEawIXFp+yUiR/XmicN/c6n/O8vvp8BpogzIDbYmxVXfnBbMEdk
	 4VsAlCTnw53Oa+axSDveEf791xUj9/DvhDcq5PfNsPHLg1mSxhFmjch+Qgj/5BnxHcTcw
	 1kiR0QVhB3hZv092srK9AC/UFfmwKgWmehYOjRNi4ZiO6rAyS7dRq81VQI2T0fqhdexq6
	 k9VxFFuheBmojIu4m9SWMfa+j/ah307WJ7lKN5JJdPKcf3aew2TizEnBTydwEvsIxaAUV
	 kkZ2UWevYtRgAWHzKm5zqDUk6bO2Qi2nnzuYID5ZXvoimMSQmZOeuYbNV/06sjsHC4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682717;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=HpHRb5sSkjDZdxSMehBHmwTi485mFNQXovfsau5pKMo=;
	b=sYVcY5pVA5uLZZjqRZ/yBF9xTUz91NU8keLpKUmkrwa+5NMq2wiWSDjFHrjeH8nlP/Pg
	 zanZFozI2H6QEoZw4Cm+reT62EqETSmcuUsORZ9Uvdx7v2u1Czsip39+GRqvB2X4np0wT
	 FK21RUNS0PykFla0JFZkB03+JePZWkcXqdc81OhXkUi2/GQX+hOLpYwKG6miKoZBY4hap
	 PnoA6ozUIcx7o63Vd1JrytSZp5/QTDTtkebIZqGp5z37PFiDYpPjKN9NqelYPeO00OKjC
	 VTAqRlR+gp5/T2h7JljhOJJMa2wlEGHttXUWdeA5BkNpdIEM11HhuumSAJFTxBLDzkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j2rGmYLb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 680A0606A686;
	Mon,  7 Dec 2026 22:31:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j2rGmYLb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9C3B1F00936;
	Mon,  7 Dec 2026 22:31:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796682717;
	bh=HpHRb5sSkjDZdxSMehBHmwTi485mFNQXovfsau5pKMo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j2rGmYLbRPriSJVZij/eMx4sNbTS0Z0ucG6pDDXBPPeUIOlKCr+7es8SbyH4FqQfx
	 E9K0FBq30qkNLViAVaW0GVxAWEUAmLDuhcSWuiv0g4dJlgGI48ZPchk2/LZ9XNUtLn
	 MRy33aqtx1K/Ayqarc+E1vulbw1lNoL0JiEpbpQxOEGkEnMcglx+OpHkwl1Q4j+09x
	 GW/FNzCzMe0aYjAcTLegmAiQ5qHN0zpNJ1r8gavBWB3CrmZmDHZB+/IbG+y8qV79LT
	 9uf59PAan5UNV5jiKQx4o4U9+HcCiSOb/D4N4GSiUiYmWqC2rPZxgbppZbSTpPjpTk
	 fZn2STXvnYPdw==
Message-ID: <sashiko-outbox-255293@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dt-bindings: mfd: nokia,retu: Convert to DT Schema
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shaunak Datar" <shaunakkdatar@gmail.com>
Cc: devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261207221902.425000-1-shaunakkdatar@gmail.com>
References: <20261207221902.425000-1-shaunakkdatar@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 22:31:56 +0000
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
- [Low] dt-bindings: mfd: non-canonical property order in
  nokia,retu.yaml example
- [Low] dt-bindings: mfd: unused node label retu in nokia,retu.yaml
  example
--

commit 3432434b586a4514ea9b776945b33733738a6dee
Author: Shaunak Datar <shaunakkdatar@gmail.com>

dt-bindings: mfd: nokia,retu: Convert to DT Schema

This patch converts the legacy Nokia Retu/Tahvo MFD binding from
retu.txt to a DT Schema YAML file at nokia,retu.yaml.

> diff --git a/Documentation/devicetree/bindings/mfd/nokia,retu.yaml b/Docu=
mentation/devicetree/bindings/mfd/nokia,retu.yaml
> new file mode 100644
> index 0000000000000..f3570cae4ff31
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/mfd/nokia,retu.yaml
> @@ -0,0 +1,52 @@

[ ... ]

> +examples:
> +  - |
> +    #include <dt-bindings/interrupt-controller/irq.h>
> +
> +    cbus {
> +        #address-cells =3D <1>;
> +        #size-cells =3D <0>;
> +
> +        retu: retu@1 {

[Severity: Low]
Can the unused retu: label be dropped here?  DT schema guidelines in
Documentation/devicetree/bindings/writing-schema.rst discourage
unreferenced node labels in examples, and scripts/dtc/dt-check-style
flags this in strict mode.

A generic device-class node name would also be preferable to the
device-specific retu@1.

> +            compatible =3D "nokia,retu";
> +            interrupt-parent =3D <&gpio4>;
> +            interrupts =3D <12 IRQ_TYPE_EDGE_RISING>;
> +            reg =3D <0x1>;
> +        };

[Severity: Low]
Should reg =3D <0x1>; be moved immediately after compatible?
Documentation/devicetree/bindings/dts-coding-style.rst places reg before
interrupt-parent and interrupts, and scripts/dtc/dt-check-style warns on
the current order in strict mode.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207221902.4250=
00-1-shaunakkdatar@gmail.com?part=3D1
