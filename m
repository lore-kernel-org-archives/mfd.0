Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797176360;
	b=llbK0/06x3AgM8U88ly53fGtSekqlkJ1vszvCAFQqwleGc1Fkh0+n/ZCV0j3PSvbyCI5
	 PSav9pNzwTtgNpBqszjTFysHM6gkB+iZuKKooPIqf5Pnm4mqA2HsGhpdVRzjLCHndR9lZ
	 97R9GmxvtjAnmFZQsT/vFNS+RIK2BijLpoK/f3tVrZH1SqzlN2HhGIEpINtrzlQKTQGap
	 HnsXm7NBw3R5q3xxXXogTjydXudEIGuOgdusb2CP+H6+VoEm5V1PnFaFOamMOe4rQClGL
	 hQozAZPYrKlg4BotXypv5OInSjeaRmkz5nbsT3DEKQQP5er0mO39Mw2WntAjOk6eEyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797176360;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=et0TubGMGIIicVglZ1NAlHBIEFMum7F1vrEnkR3pLss=;
	b=Sm1r5VSGkwrHHOyT0HenCH9QO/MUdQ/zD6wIMPvAwGP+PEAyDX0dfd2XXCPRaQwDGBQx
	 JuJJiJttmiWox334craKFTHHsdG/m4YjYpi1ugGiD9LwRbUoLF+pC1gdsTGpCxiMtaZnr
	 APwF8cJRO2ONHxe+WkuCMD62BCW99AYFbTI5UcnHNW9okMXXtL2N86h0PXHQVks73plQF
	 piASK8AbfflkUslAsqXi0B/Gg4/833eFO5PVfPH1DVtWlSuOmpA3RAU/eN4m1DFGFyAlt
	 Os9MycvSnZwBCGu/XwAdhRhh+4jW/kVRqNCEnNvcSxVbXXFPZRviSVup0M0Kp044wEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PsDJmXaM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78A88606A31D;
	Sun, 13 Dec 2026 15:39:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PsDJmXaM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 169371F00936;
	Sun, 13 Dec 2026 15:39:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797176360;
	bh=et0TubGMGIIicVglZ1NAlHBIEFMum7F1vrEnkR3pLss=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PsDJmXaM9BzUoQU7OAx5lDuSgSmXmbOwLPw25KduuDU//DbrgdiSXbiuxLEyu2smC
	 wVuo8NWqy98c0OO/CVss/Je6we/yyOBXAyOv9babRk/MTTJ6StceN1G10DPlywdW23
	 0fCQuE3GbcCSWdup8ZwaHppH2ZNhw1jQ56UhLp6KM9ujQdGHeoQFel8P5IOmbY6TTW
	 3oewbNYHRBfEyuqAI3BofzFTlf6/LGgUimWjLhjNT5OkWp8Gjzz6TfUFT5bSWFkJGd
	 ODIgheB5aMsBzeXj2yN9zBPtM32uoS1yO2SAmXczjYMhXZRVAc4X1AoOi1AIMlKIbB
	 JYj4dcGmuS6og==
Message-ID: <sashiko-outbox-266902@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/5] arm64: dts: mediatek: mt6797: Switch to the new
 power domain binding
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ben Grisdale" <bengris32@protonmail.ch>
Cc: devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261213-mt6797-power-domains-v1-5-2bb5854f6ed2@protonmail.ch>
References: <20261213-mt6797-power-domains-v1-0-2bb5854f6ed2@protonmail.ch>
 <20261213-mt6797-power-domains-v1-5-2bb5854f6ed2@protonmail.ch>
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
Date: Sun, 13 Dec 2026 15:39:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: mediatek: legacy mtk-scpsys binds and fails in
  init_scp()
--

commit e7105841aa2f3233de10bb0c899f0bbed26284dc
Author: Ben Grisdale <bengris32@protonmail.ch>

arm64: dts: mediatek: mt6797: Switch to the new power domain binding

This commit converts the MT6797 SCPSYS node to a syscon/simple-mfd with
a child SPM power-controller node for the mtk-pm-domains driver.

> diff --git a/arch/arm64/boot/dts/mediatek/mt6797.dtsi b/arch/arm64/boot/d=
ts/mediatek/mt6797.dtsi
> index 28fbd4654a804..142c520d955ab 100644
> --- a/arch/arm64/boot/dts/mediatek/mt6797.dtsi
> +++ b/arch/arm64/boot/dts/mediatek/mt6797.dtsi

[ ... ]

> @@ -206,15 +207,97 @@ pins-bus {
>  		};
>  	};
> =20
> -	scpsys: power-controller@10006000 {
> -		compatible =3D "mediatek,mt6797-scpsys";
> -		#power-domain-cells =3D <1>;
> +	scpsys: syscon@10006000 {
> +		compatible =3D "mediatek,mt6797-scpsys", "syscon", "simple-mfd";
>  		reg =3D <0 0x10006000 0 0x1000>;
> -		clocks =3D <&topckgen CLK_TOP_MUX_MFG>,
> -			 <&topckgen CLK_TOP_MUX_MM>,
> -			 <&topckgen CLK_TOP_MUX_VDEC>;
> -		clock-names =3D "mfg", "mm", "vdec";
> -		infracfg =3D <&infrasys>;

[Severity: Low]
Will keeping "mediatek,mt6797-scpsys" on the scpsys node cause the legacy
mtk-scpsys driver to bind and log an error on every boot?

Both CONFIG_MTK_SCPSYS and CONFIG_MTK_SCPSYS_PM_DOMAINS are built in on
arm64 defconfig, and of_scpsys_match_tbl in mtk-scpsys.c still matches
"mediatek,mt6797-scpsys".  On every boot, scpsys_probe() -> init_scp()
fails to find infracfg and logs "Cannot find infracfg controller: -19".

To keep compatibility with legacy DTBs without logging a boot error on
the new binding, drivers/pmdomain/mediatek/mtk-scpsys.c could return
-ENODEV silently before init_scp() when the node is a simple-mfd with a
child power-controller.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-mt6797-pow=
er-domains-v1-0-2bb5854f6ed2@protonmail.ch?part=3D5
