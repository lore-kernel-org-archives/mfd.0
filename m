Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427875;
	b=XWW73C/3Yp9rTtEBwB8NHBKLoQeBYx9QnRLX7v80EKEnMKKz3fInksRyQZMFaNOJwV80
	 BW5i4eDwtWZHUns+G6FyWdxZSw/y7v0xDX58jcOk/Z63ebKdeJxQh6ARyPS2PFolC/PQx
	 4Ooulr9UQ2seNO48r3p4rjHDJN+/Le0D5zN92r3K5coIHp6/ZgAGwl8OxgRlwSzkx6FQI
	 QVfpqa4K3zQgNTTHcrdcfj3KpMoH2FsRVNGsYo7JfkKXPK11fRe2dGnnMdfJTEZkd6yvq
	 /A7nCZolddflP4LdpUnyw/i40h6AyiavSAfa92xs+68gczHzKl9P+E1cn/oHqY0lxlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427875;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=TOiEvm7sd8xfyL6c8FNDdj+My1/tglkIShqD37ykzdA=;
	b=QjaoCzDkc7dljs+EEVeRec2n9kMIbbC5NlHKjnXeFLZh3aAI4AVKTCCnafXjJJWQaV/0
	 XDj2U/isw1u+7xz/DyU/dxl2NRlUygVBEtpA+19LOLGO3OG4hZGe+R6nz9ALiI/UsdeCU
	 SZnsymWbZGEikJyKnfwGBdXJwsC4suh6DJMzY71QxI+TapJFrg+ldFAcjHPm4u025gM7L
	 UL9rVWl5xG7nrsgZnl5uYW3ZvveRsHlZRMgFSnTT3PaFqMWk0ohhAvdOw7lEfxUIu3vl2
	 8b5c+LcJXV/WhpiND3KaT/N0H8opSJm3o2K7E5xhUm8KyCyshv1A0IJWBdqZg3iWWyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eJqo61iX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC0CF606A322;
	Wed, 16 Dec 2026 13:31:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eJqo61iX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A9131F00936;
	Wed, 16 Dec 2026 13:31:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797427875;
	bh=TOiEvm7sd8xfyL6c8FNDdj+My1/tglkIShqD37ykzdA=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=eJqo61iXQVmoG5kgRtdNYIOX/mFdYLUcGKQTy+KXJB2vbb2ZFt4x9UrevJgNwYvfe
	 w7o4w3L3DAk8ZdVvjS3lg16N4xJjtblEoIhZYYG5w6gY1qD83445QvyDxXAEShOD//
	 7te7L3Kkd8i2eqWDopxECGfI9EPeK3tvJ3e6cjnaOsIF96/gz90GqGiUVSv4q33mz4
	 dgwZIStaMA2busOo/GtpNL5B8FhXUeVZDyy2b/PRq+bCiMcvfn0e8no4g7g/am5bkd
	 a8D+F0FMbIJgZ5eUl1S8ml5coCuQiVAiDKyFBcAzuLmi/5Gto1i9jr/kcf1fEKM3kb
	 j3zN+eDnxi+IQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org, robh@kernel.org, krzk+dt@kernel.org, 
 conor+dt@kernel.org, Shaunak Datar <shaunakkdatar@gmail.com>
Cc: nicolas.ferre@microchip.com, alexandre.belloni@bootlin.com, 
 claudiu.beznea@tuxon.dev, devicetree@vger.kernel.org, mfd@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org
In-Reply-To: <20261207213950.415419-1-shaunakkdatar@gmail.com>
References: <20261207213950.415419-1-shaunakkdatar@gmail.com>
Subject: Re: (subset) [PATCH v2] dt-bindings: mfd: atmel,at91sam9260-smc:
 Convert to DT schema
Message-Id: <179742787135.67555.15637481420362601977.b4-ty@b4>
Date: Wed, 16 Dec 2026 13:31:11 +0000
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.17-dev-80538

On Tue, 08 Dec 2026 03:09:50 +0530, Shaunak Datar wrote:
> Convert the Atmel SMC binding to DT schema format.
> 
> Changes during conversion:
> - Add the "atmel,at91sam9260-smc" fallback for sam9x60, as used in DTS
> - Add "simple-mfd", interrupts, clocks, #address-cells, #size-cells,
>   ranges and the ecc-engine child node, as used on sama5 SoCs
> 
> [...]

Applied, thanks!

[1/1] dt-bindings: mfd: atmel,at91sam9260-smc: Convert to DT schema
      https://git.kernel.org/lee/mfd/c/5b9af5ae80dd

--
Lee Jones [李琼斯]

