Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613298;
	b=OPyPTkx2bZbJWo4rI3unDc1u91Z0l3+xkx9WWikq80EBAFHc+LSxtZa8a9D9cpKN43kv
	 D71xmzxZ8sZL/YWX8VRO5dLYibuegUzS02maZmj5hAMq+oEucuuqK5HL3aV4e5NJPhdxq
	 ZqQP/KfYKg6UrVmYrvVHcVfwcsNZpIvmJe7jt5vuN9hEpceBlNFHbgL/ItLhKop9EoPxT
	 LY1BviysUtFB1amk+wulklSFGWo/B37awGq6Dbo0iMDWivElxXBvPRo082wmr6TyBKPoa
	 JioNiposF5CeknBtGJlBEC0RUYn9r56dnbRW/VY4URTaqm1OHlG1WtnOvMs/+JbdMsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613298;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Cz2uBXc4oyTNeIs54QXgbXg7hC0OqQvsj2gwlNK7Wws=;
	b=L6xQiRw01uCQyidZI+JXpoToG0M9akunzuMm12TSvm2wE1LSiE0o9vhzWGlfRO8KOJvy
	 rB9PxABBFHm9Mb3cBKNzBe9aK6SkCjmLqAjFjXNQ6VQJaQ3Qa08Mc/A4h412g889QWXF8
	 lgvdEP3yfXk0m90ZeNlcTPjQYJpbK0z8+7cx+pH4kdGqVD47WohF5U5v7agWW2Xu1Leu9
	 IeZKfd7Qnr6jFZId0fJhwYPd+GpJ3AWOiGmE5bjL5lMu/zlLwg/FMCH1f7b2i7GfAFFq1
	 RMRA3oD3c9QBt2yv/QaU4Rfn3EIy3rRb605Id3wh324v7gzUgYevy0/sJgSO8YPE/+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TM6qcEK7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2010606A32D;
	Fri, 18 Dec 2026 17:01:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TM6qcEK7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A3551F000DB;
	Fri, 18 Dec 2026 17:01:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797613297;
	bh=Cz2uBXc4oyTNeIs54QXgbXg7hC0OqQvsj2gwlNK7Wws=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TM6qcEK76/GhPUqknYqEL1rEXjLZYVADUIkNYSe5zCDtqAUxRkyZzYVdS/+4T4+Gp
	 Xhg8TJ8icJEe9u73PUD6ldT0SKrtT/jR7kjRJeMDBQxuz78UdHJA0X6NvSAlCEiekG
	 nyijkZcILDK3+tWU0AWgQpQI8lYyCmiK7u/s4uHaF/MlIYLAsuh3U1nmRML6pSt07R
	 gTIFtTXaffIp1uopoT2HX0SbvqVfLugtDUGzuR4mYyj6gIXUyPju5oh1SU6xgidB9t
	 P2Toiiu7XVB456i3hEQaOYpP52A1WypKS2wW50yVq7+BeLwfBVJxwIugAQHomq/DAl
	 8eBFnFlpbcwlg==
Message-ID: <sashiko-outbox-278244@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/8] arm64: dts: qcom: pmk8350: Add clkdiv node
Reply-To: sashiko-reviews@lists.linux.dev
To: "Luca Weiss" <luca.weiss@fairphone.com>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261218-px8618-v1-2-ec6569ea3b1c@fairphone.com>
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
 <20261218-px8618-v1-2-ec6569ea3b1c@fairphone.com>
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
Date: Fri, 18 Dec 2026 17:01:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: pmk8350_clkdiv1 sets clock-names without
  clocks
--

commit 00138ecc6eeee65c3aba94111c0cfe2172fcc86c
Author: Luca Weiss <luca.weiss@fairphone.com>

arm64: dts: qcom: pmk8350: Add clkdiv node

This commit adds the pmk8350_clkdiv1 clock-controller node for the
DIV_CLK1 block in pmk8350.dtsi.

> diff --git a/arch/arm64/boot/dts/qcom/pmk8350.dtsi b/arch/arm64/boot/dts/=
qcom/pmk8350.dtsi
> index 565752af22041..b846af3f5ec35 100644
> --- a/arch/arm64/boot/dts/qcom/pmk8350.dtsi
> +++ b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
> @@ -68,6 +68,16 @@ pmk8350_adc_tm: adc-tm@3400 {
>  			status =3D "disabled";
>  		};
> =20
> +		pmk8350_clkdiv1: clock-controller@5e00 {
> +			compatible =3D "qcom,spmi-clkdiv";
> +			reg =3D <0x5e00>;
> +			#clock-cells =3D <1>;
> +			/* 'clocks' need to be set to XO (rpmcc/rpmhcc) in the consumer */
> +			clock-names =3D "xo";
> +			qcom,num-clkdivs =3D <1>;
> +			status =3D "disabled";
> +		};

[Severity: Low]
Will setting clock-names without clocks trigger dtbs_check warnings on
boards that do not override pmk8350_clkdiv1?

Per Documentation/devicetree/bindings/resource-names.txt, -names
properties must be paired with their resource property, and the core
clock schema enforces clocks as a dependency of clock-names.  Most boards
including pmk8350.dtsi leave pmk8350_clkdiv1 disabled without adding a
clocks property.

Moving clock-names =3D "xo" to the board devicetree overrides alongside
clocks would avoid leaving an orphaned clock-names property on those
boards.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-px8618-v1-=
0-ec6569ea3b1c@fairphone.com?part=3D2
