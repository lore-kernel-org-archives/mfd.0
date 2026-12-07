Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647527;
	b=CwGhpue0ma+u4bqMOlXeA1d0z6vVvlFLjVhGBaYZgl+Wz1BcXRxEgueBGmxnv18tIeM0
	 RJ8wuBaOFOces5hKS/IlRbGIIxSPWhZRkkv2ulNL3aoHrkF/xN0nVxTrbmNmY46PcPJfs
	 m/IjDb/5ELgO2fMtcgkP2S3psC9UkxfcPc9ZO8F+hvvVtE1JaVFO6sAfYmVTpT6KBzYJL
	 ppoJnP8hExmq9YyhTTVlORZdGCFaSJ324lGhgZuuY7ERo9to4bsGsFO1vGX5xNuuQU06u
	 eRSAFxRvLQbePFn6i0XaUA5MsAckoVl5YFY9x38FqOIPyn6W1uOSHP0lKinZ3EmdAfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647527;
	h=Received:DKIM-Signature:Date:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:From:Cc:To:In-Reply-To:References:Message-Id:Subject;
	bh=/RzchYhGGnxbyzunv8VvDP7NG+98fN1UkDcvo5gExeE=;
	b=utANoI1lRDZwE6PymKwLxCKEGeJ0lya9xV67weslOxh0nlJbZbWw6Q50sClSswOABcsI
	 xOVV76vgwW5y73NwilCbIIe6DLwStMlOefZeEy7CfA+uUebtcoWeD3DmjYXCzy9o2WXQg
	 2ohKhp7tnfjX3CDUu0g/0jFaEXCaWnYDiUzgIbAv34borFUUZvw2NBjnA6fl3ujKO5uuz
	 mHBl57kDDlR8gaoqQ4OpyOd7VIlWheMqrqJVhJo0zBha1YD3Omz008k294mqfOIAtoBu+
	 JSUXXQ1+8jg2X9YZpKP5tEEQHzNoHnp9kRBuTyWkHRHB2C4z17KWB69G34VhFwlLuog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OJjousPs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0000E606A335;
	Mon,  7 Dec 2026 12:45:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OJjousPs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B4311F00A13;
	Mon,  7 Dec 2026 12:45:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796647526;
	bh=/RzchYhGGnxbyzunv8VvDP7NG+98fN1UkDcvo5gExeE=;
	h=Date:From:Cc:To:In-Reply-To:References:Subject;
	b=OJjousPsN2aLLn0KqNiZf7LCILmsJ1UlsMvHGwl9bYWUW9t3cbU4AGUy7e57qXu67
	 D3KuCTdYe3XsiX0XqsYe0sIBK3oOmP8ViILhLX81CELtZHSmygJsRNmfaUuDC+tkcY
	 retKfLnFPydMlXw96GQCkOnJ+ysfPnG/NfT+VRPkhQs9HDZFaPnTlbnZ97VOqTxuIS
	 0ombckHg2wqgxWlu7FGjNN0EJf+HksbVIkPU5Y9/u0nIQmdfFYxDQuFuq/zPlzJuQK
	 UNUK7CqrrcYx/aOtRqX5JM2G+wU7FkZBZOeZVL7t5g+tb4oQTpcbXQZX8RQzRfl6Wr
	 J/Aq6pnrh9azQ==
Date: Mon, 07 Dec 2026 06:45:24 -0600
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: "Rob Herring (Arm)" <robh@kernel.org>
Cc: nicolas.ferre@microchip.com, devicetree@vger.kernel.org, 
 mfd@lists.linux.dev, alexandre.belloni@bootlin.com, lee@kernel.org, 
 conor+dt@kernel.org, krzk+dt@kernel.org, 
 linux-arm-kernel@lists.infradead.org, claudiu.beznea@tuxon.dev
To: Shaunak Datar <shaunakkdatar@gmail.com>
In-Reply-To: <20261204213115.366227-1-shaunakkdatar@gmail.com>
References: <20261204213115.366227-1-shaunakkdatar@gmail.com>
Message-Id: <179664749518.3211398.7580172672868007464.robh@kernel.org>
Subject: Re: [PATCH] dt-bindings: mfd: atmel,at91sam9260-smc: Convert to DT
 schema


On Sat, 05 Dec 2026 03:01:15 +0530, Shaunak Datar wrote:
> Convert the Atmel SMC binding to DT Schema format.
> 
> Changes during conversion:
> - Add the "atmel,at91sam9260-smc" fallback for sam9x60, as used in DTS
> - Add "simple-mfd", interrupts, clocks, #address-cells, #size-cells,
>   ranges and the ecc-engine child node, as used on sama5 SoCs
> 
> Signed-off-by: Shaunak Datar <shaunakkdatar@gmail.com>
> ---
>  .../bindings/mfd/atmel,at91sam9260-smc.yaml   | 105 ++++++++++++++++++
>  .../devicetree/bindings/mfd/atmel-smc.txt     |  22 ----
>  2 files changed, 105 insertions(+), 22 deletions(-)
>  create mode 100644 Documentation/devicetree/bindings/mfd/atmel,at91sam9260-smc.yaml
>  delete mode 100644 Documentation/devicetree/bindings/mfd/atmel-smc.txt
> 

My bot found errors running 'make dt_binding_check' on your patch:

yamllint warnings/errors:

dtschema/dtc warnings/errors:
Documentation/devicetree/bindings/mfd/atmel,at91sam9260-smc.example.dtb: /example-0/smc@ffffc000/ecc-engine@ffffc070: failed to match any schema with compatible: ['atmel,at91sam9g45-pmecc']

doc reference errors (make refcheckdocs):

See https://patchwork.kernel.org/project/devicetree/patch/20261204213115.366227-1-shaunakkdatar@gmail.com

The base for the series is generally the latest rc1. A different dependency
should be noted in *this* patch.

If you already ran 'make dt_binding_check' and didn't see the above
error(s), then make sure 'yamllint' is installed and dt-schema is up to
date:

pip3 install dtschema --upgrade

Please check and re-submit after running the above command yourself. Note
that DT_SCHEMA_FILES can be set to your schema file to speed up checking
your schema. However, it must be unset to test all examples with your schema.

