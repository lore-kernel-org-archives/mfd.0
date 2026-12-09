Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796779597;
	b=rP5EN6VAMTC3WtiZC6fN61UWWDyHJFWId2A1nvj3WpFB6JdCTLiwqiv1uzQZq6X+5bMi
	 epkHPp5mino8ykNgbj8sX5Gc6asW8fVOMdVrIInOyGe0wJYd7EPn0e9pxOBvbSSDEkqWz
	 Tra0K7/QapmU2CgDUWzF1xwaWx/JtoobNqd+SOXJXFUSM3zA0xWbSAkR6tU8LzIo6Ky27
	 mtuJ7Y/cCfUETDbDs9Yv3mfsiEm3DYy+1RbebXS+/rO5IJuSzUOGbGjNqRlkvNX2TrY0R
	 ELBtaAPNrjfdfzyRvt2Twp0BoA0otcNSMOXDrUvxJFj/XNMF13TYDBw14FhIEmn9xbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796779597;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HCFbcPYegLr9zNxwaiElvP9PdlsXE5t1KM1mzu/ju2I=;
	b=kH5rRNe6LIxcNYHLqMhEIrYo93jIjlgIzymYEN1Hr8Qej8oZRVQjlUzD/4VH4TR7CcTr
	 GHXJTEe9YWCHh0qO34wpbqS8dlA5ag4tcK0omXHEdvQLJKmtLr5eSugt7Ql71oFfUgPuQ
	 N1v1k/lHuU+hZNwAVf9JdxyT69l0n31jA/Z6x+pbvETMgmPV6vjLfIqLFRZ5cTngPFObI
	 cYhwJnDDue0V7jc2HapqP1GamIXI0WvFvkT6HruA2DWeYEDhZFXWV/izFgOgo0PcTcv5+
	 9a4CuSo0PvBxb5LJ2cxV/tbWDdCqjYsoygwz8oN6KnuyvAq1b8KJBSNCqaE8uD3CTrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WnIV1x+M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AE68606A31D;
	Wed,  9 Dec 2026 01:26:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WnIV1x+M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BF861F0092B;
	Wed,  9 Dec 2026 01:26:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796779596;
	bh=HCFbcPYegLr9zNxwaiElvP9PdlsXE5t1KM1mzu/ju2I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WnIV1x+Ma4ucOZTVsRqE/J64GEgUC+raEy4xI88JE1oUVtfMDBr7pyqB2YGrrz+s/
	 JBLvKZoOEHdVAqYMMGMuMNvoCttmX62bjpUhkcVwPAJjxLQT5weHFw2gADrlTcut1W
	 Whi0YbJEDyosK5Lg30kZ2Z0FtWLYXrWImy8lGftPxjnl8MYTaXpD8PB+j+BhSreM9D
	 krI/omClGzEd2BjBWs875Gh1jKcgUwxFq/P17KfKOlZyuBHADLNHQDYmuZB2JUxDD5
	 dDo6FtCMCNpLp66Pa/0T48f+geMq/wwopDOVylF9tgul0Rhyy0ZzIodLEGDuTmi6Xs
	 oPHAlFuvKmX+A==
Message-ID: <sashiko-outbox-257802@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 05/10] arm64: dts: qcom: pm660: Add fuel gauge node
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Heidelberg" <david@ixit.cz>
Cc: devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261209-qcom-ported-fuel-gauge-v1-5-44e9c345ec53@ixit.cz>
References: <20261209-qcom-ported-fuel-gauge-v1-0-44e9c345ec53@ixit.cz>
 <20261209-qcom-ported-fuel-gauge-v1-5-44e9c345ec53@ixit.cz>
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
Date: Wed, 09 Dec 2026 01:26:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: pm660: inconsistent dma-grant
  IRQ_TYPE_EDGE_BOTH trigger
--

commit 4b08098aecd808e9e871e37a06ffe0e7feafb25b
Author: David Heidelberg <david@ixit.cz>

arm64: dts: qcom: pm660: Add fuel gauge node

This commit adds the Gen3 fuel gauge node (fuel-gauge@4000) to the PM660
devicetree, including its BATT_SOC, BATT_INFO, and MEM_IF register regions,
16 interrupts, and RRADC IIO channels.

> diff --git a/arch/arm64/boot/dts/qcom/pm660.dtsi b/arch/arm64/boot/dts/qc=
om/pm660.dtsi
> index ef448a87fb26b..e132c2be367da 100644
> --- a/arch/arm64/boot/dts/qcom/pm660.dtsi
> +++ b/arch/arm64/boot/dts/qcom/pm660.dtsi
> @@ -209,6 +209,43 @@ channel@85 {
>  			};
>  		};
> =20
> +		pm660_fg: fuel-gauge@4000 {
> +			compatible =3D "qcom,pm660-fg";

[ ... ]

> +				     <0x0 0x44 0x0 IRQ_TYPE_EDGE_BOTH>,
> +				     <0x0 0x44 0x1 IRQ_TYPE_EDGE_BOTH>,
> +				     <0x0 0x44 0x2 IRQ_TYPE_EDGE_BOTH>;

[Severity: Low]
Should the dma-grant interrupt (0x44 0x2) use IRQ_TYPE_EDGE_RISING instead
of IRQ_TYPE_EDGE_BOTH?

Both pmi8998_fg in arch/arm64/boot/dts/qcom/pmi8998.dtsi and the binding
example in Documentation/devicetree/bindings/power/supply/qcom,pmi8998-fg.y=
aml
use IRQ_TYPE_EDGE_RISING for this Gen3 MEM_IF interrupt, while the other
15 interrupts match identically.

Although qcom_fg_gen3 does not currently request dma-grant,
IRQ_TYPE_EDGE_BOTH would fire spuriously on falling-edge grant deassertion
if a consumer later uses it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-qcom-porte=
d-fuel-gauge-v1-0-44e9c345ec53@ixit.cz?part=3D5
