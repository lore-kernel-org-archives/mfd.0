Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797176361;
	b=xaBDSNe+hpCqF/ruypOIxSCtpL0mTjZ+o3CG5WZQsfQZ2Kq2GkNijFX6lmLa6alex6sw
	 1om1sBmGY8/6YoDgV5V41zxtASa7q9CaAkkJ28vvmwZqmBevP4d6YWCnYEsTwxUhQCImO
	 J+560QBVxFqO34BA/YVbJUMPmPYHmusZAWbofuChHvwcEDj6+kcQ0RLN2pXWPVZqwlUa0
	 qpAHRY7m+6ygu5FSbW/VrIcaKdc0KBQjOaHV8fwurbOIzTbXi3plppDGlgmAjc9Fqg+nH
	 ZmOOgLaWqkQEHdbNlhhpr48aY/In+EjbgjTRH9FB3y+lCsoiAPEt7Zt1cVECQ1svDVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797176361;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QoNHT7gyFIS9gFXkV3MrDvwVolQqIPTgsUopxoe6eFU=;
	b=fm95V2IOowTLXsypm51qAv2EXiL19riJT9NkVZTrZt8cTqLD1vJQoOMAcLZW4Xv5pMJ9
	 c8JTkTBlVq4IxmUYoVvXHdFmD1K3U4xrHgHZFMFOrIMaeIW5yqDp4LWKDvuNEprT9lB01
	 80kuKzcq0YxkFA8SwtDkhwPf3hzfeJjbbbecJJEwXx4dvSn6Ry2hwqImoGwZcmIFl8SOE
	 5Qwo4H8HgrinHoj8CTFxjLXMpeIgbHR7auYp1VdkBpVq66CStw4CYM5CXItPxem7Ej4Zp
	 EmR+7bouzKHOkF4HLHuHNiz4VNKA0KfBIYfXj+44yqpKjmh0Q+DdfhHfW4I4RFnt/tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZcfaTnFk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CEBF606A31D;
	Sun, 13 Dec 2026 15:39:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZcfaTnFk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C68FD1F00936;
	Sun, 13 Dec 2026 15:39:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797176361;
	bh=QoNHT7gyFIS9gFXkV3MrDvwVolQqIPTgsUopxoe6eFU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZcfaTnFkS9IdRFrUJaP+s2fDZK6kLE3ZKAlGT+lnPaVFx5AzUpLyxMU07NPRHlcEw
	 XMf2xIfApYwbaivG6Q7ODu5HsQLSllc86j3wWAaOfdgdFRgkxWLy8xZBJ62q6KFK9s
	 XeJnuNd7ARia/0ZTdHm6yOplZA3Oqp6WgzniNMJAvnjFReiiR+zudqNqePhJJEykRw
	 AsCtAE4ptLN5Ub81hhuErdmPbPXr6Z2q/fh0r9KDApdwl2ZBzbk88MhV9MM4lI77te
	 +ebkkcrBOxneRnbdlaSNeIubohuOlsW1M0XhT2UcuuTqBOxMCZuzKYCNrCQSKc1fJz
	 yJyMg38Ie2/3g==
Message-ID: <sashiko-outbox-266903@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/5] dt-bindings: mfd: mediatek,mt8195-scpsys: Add
 mediatek,mt6797-scpsys
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ben Grisdale" <bengris32@protonmail.ch>
Cc: devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261213-mt6797-power-domains-v1-2-2bb5854f6ed2@protonmail.ch>
References: <20261213-mt6797-power-domains-v1-0-2bb5854f6ed2@protonmail.ch>
 <20261213-mt6797-power-domains-v1-2-2bb5854f6ed2@protonmail.ch>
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
Date: Sun, 13 Dec 2026 15:39:20 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dt-bindings: mediatek: reusing mt6797-scpsys breaks DT ABI
  and mtk-scpsys
- [Low] dt-bindings: power: orphaned mfg_async-supply in
  mediatek,mt2701-scpsys.yaml
--

commit 080b72cb76d52c29048e17a9489b5b034744a910
Author: Ben Grisdale <bengris32@protonmail.ch>

dt-bindings: mfd: mediatek,mt8195-scpsys: Add mediatek,mt6797-scpsys

This commit moves the mediatek,mt6797-scpsys compatible from the legacy
mediatek,mt2701-scpsys power domain binding to the mediatek,mt8195-scpsys
syscon/simple-mfd binding.

> diff --git a/Documentation/devicetree/bindings/mfd/mediatek,mt8195-scpsys=
.yaml b/Documentation/devicetree/bindings/mfd/mediatek,mt8195-scpsys.yaml
> index 9f073d0c28ef9..8febeafe7d6fa 100644
> --- a/Documentation/devicetree/bindings/mfd/mediatek,mt8195-scpsys.yaml
> +++ b/Documentation/devicetree/bindings/mfd/mediatek,mt8195-scpsys.yaml
> @@ -20,6 +20,7 @@ properties:
>      items:
>        - enum:
>            - mediatek,mt6795-scpsys
> +          - mediatek,mt6797-scpsys
>            - mediatek,mt6893-scpsys
>            - mediatek,mt8167-scpsys
>            - mediatek,mt8173-scpsys

[Severity: Medium]
Does reusing mediatek,mt6797-scpsys here break DT ABI backwards compatibili=
ty
and cause mtk-scpsys probe failures?

mediatek,mt6797-scpsys already describes a standalone power-controller node
with #power-domain-cells, clocks, clock-names, and infracfg.  Moving it to
mediatek,mt8195-scpsys.yaml requires syscon and simple-mfd fallbacks with
additionalProperties: false, so existing MT6797 DTBs no longer validate.

In addition, drivers/pmdomain/mediatek/mtk-scpsys.c still matches
mediatek,mt6797-scpsys in of_scpsys_match_tbl and is untouched by this
series.  Without infracfg on the parent node, scpsys_probe() -> init_scp()
fails with -ENOENT on every boot when CONFIG_MTK_SCPSYS is enabled.

This commit also breaks make dtbs_check on
arch/arm64/boot/dts/mediatek/mt6797.dtsi until commit "arm64: dts: mediatek:
mt6797: Switch to the new power domain binding" updates it later in the
series.

> diff --git a/Documentation/devicetree/bindings/power/mediatek,mt2701-scps=
ys.yaml b/Documentation/devicetree/bindings/power/mediatek,mt2701-scpsys.ya=
ml
> index 75c84abc865f8..1d9ffc92b5542 100644
> --- a/Documentation/devicetree/bindings/power/mediatek,mt2701-scpsys.yaml
> +++ b/Documentation/devicetree/bindings/power/mediatek,mt2701-scpsys.yaml

[ ... ]

> @@ -29,7 +28,6 @@ properties:
>      oneOf:
>        - enum:
>            - mediatek,mt7623a-scpsys
> -          - mediatek,mt6797-scpsys
>        - items:
>            - enum:
>                - mediatek,mt2701-scpsys

[Severity: Low]
Should mfg_async-supply also be dropped from mediatek,mt2701-scpsys.yaml?

MT6797 was the last compatible in this schema with an mfg_async power domain
in drivers/pmdomain/mediatek/mtk-scpsys.c, and no remaining in-tree DTS uses
mfg_async-supply.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-mt6797-pow=
er-domains-v1-0-2bb5854f6ed2@protonmail.ch?part=3D2
