Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364835;
	b=SPYLgIb8sCVQTwlCtEevsIls+p0n2twEMl9xtFGTUdXS9aREaXTrfO4dMhw3nypb9xjs
	 BbEpVyXj3dh1AslC6s6nlyCgyJJIrG3TdQcEdMEzmWkq/lbc4Pk13xR81xOhRoWyPNev1
	 Int9mnorEBhrUYPIM1Yn1DmXZ1wVbaOkFLRUytG7T0lcjimnJjokax4ZTl2af+vWJVsRS
	 PnDqX9wW7fXapKyx058nWfHnRjGSnneEWaBq83AO4rJzvUdvtHr02na+2XcEY64ceXnIS
	 +i3VFly6hyXlZrdh/bm7M91rPxS12ETYW/wgFowppGmF4hrIXVYH62LdSPJ6m7Hx4UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364835;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=9RaYT7c+eawdX77waf0qZLyGqkZMTJvbKtVWe1RgLck=;
	b=WfRPHKWof8mHMYNnkTyMMeh1n6ysOcfz0bujL6cgvKPa7lFIpVHHu/P3QctCfHFjYgEe
	 fGrsRVLQOm1LiPWjVaRlH6WyZTm4036bb8uwX8qu+qCJA+VH7fKE3/w5h9aZOtRnP6VJC
	 op823CmV+hTwUNgBKm32hzMANp8zgdfv0ufLwBM/DfJRPf1XEPctoKQE053eegztEd49x
	 FSeo31B/Ec2W4O+YA9fAf4+yFcJgyvsaD0HY3iv/uhmcy5DPts62d4ntyJEkEN7ISyZId
	 mnzwTXEZBvrcQV+DS6CZOnClQshq/TODaqTvgdcS04b34iPmM4P7dUKxznOfWEXVr4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ODMN2ly1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DEF5606A322;
	Fri,  4 Dec 2026 06:13:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ODMN2ly1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92D6C1F000C2;
	Fri,  4 Dec 2026 06:13:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796364834;
	bh=9RaYT7c+eawdX77waf0qZLyGqkZMTJvbKtVWe1RgLck=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ODMN2ly1imVNpB4RU/yPJnhvKh6rwMCrWuKIVr40KB98Fy5m+EbQoC5PLUiKbbXJn
	 qLr3nEaeuFL1i9ob1FWOKNCIXUM90VOxCK/Y2nva6RLk5SD5E/XzZb/FnEtz5cJmBa
	 /rcmOIJL4+8NscwNnYs16BAg8W35LjwHXMw1WOOk83q7L7qW5x45ALu9ylA867/NvR
	 pd1sG/lu8jtATQ2NqspQRuElUhr3LUqgRrBPdBCAqY+5sMxwoPPidVGaRIq6Iei31T
	 GN4qrnuhm6dDO7caFRxwswUpmEYz8c2NEjFq6RAC2sSsJqaZ1fk5wcGoHLiiFC7BkH
	 VIZItB0b8UdQw==
Message-ID: <sashiko-outbox-249192@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 7/8] dt-bindings: mfd: pm8008: Make interrupts
 optional
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jishnu Prakash" <jishnu.prakash@oss.qualcomm.com>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261204-pm8010_i2c_support-v6-7-55c4146e1bd4@oss.qualcomm.com>
References: <20261204-pm8010_i2c_support-v6-0-55c4146e1bd4@oss.qualcomm.com>
 <20261204-pm8010_i2c_support-v6-7-55c4146e1bd4@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 06:13:54 +0000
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
- [Medium] dt-bindings: mfd: qcom,pm8008: dependencies breaks
  interrupts-extended
--

commit 18e8ed005cfaa09e57c54e749030db8655921b61
Author: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

dt-bindings: mfd: pm8008: Make interrupts optional

This commit removes interrupts, interrupt-controller, and #interrupt-cells
from the required list in the qcom,pm8008 binding and adds a dependencies
rule tying interrupt-controller to interrupts and #interrupt-cells.

> diff --git a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml b/Doc=
umentation/devicetree/bindings/mfd/qcom,pm8008.yaml
> index 64d4e26d16fa7..e6f2f1a9614a5 100644
> --- a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
> +++ b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
> @@ -121,7 +121,6 @@ allOf:
>  required:
>    - compatible
>    - reg
> -  - interrupts
>    - vdd-l1-l2-supply
>    - vdd-l3-l4-supply
>    - vdd-l5-supply
> @@ -130,10 +129,11 @@ required:
>    - gpio-controller
>    - "#gpio-cells"
>    - gpio-ranges
> -  - interrupt-controller
> -  - "#interrupt-cells"
>    - "#thermal-sensor-cells"
> =20
> +dependencies:
> +  interrupt-controller: [ interrupts, "#interrupt-cells" ]

[Severity: Medium]
Does this dependencies rule break dtbs_check for nodes that use
interrupts-extended instead of interrupts?

Previously, dtschema rewrote interrupts in the top-level required list to
accept either interrupts or interrupts-extended.  List-valued entries under
dependencies are not rewritten the same way, so any node declaring
interrupt-controller now literally requires interrupts.

All seven in-tree qcom,pm8008 nodes (such as in
arch/arm64/boot/dts/qcom/sc8280xp-lenovo-thinkpad-x13s.dts) pair
interrupt-controller with interrupts-extended and will fail dtbs_check.
The schema example uses interrupts, so dt_binding_check misses this.

A schema-valued dependency (or allOf if/then) requiring #interrupt-cells
along with a oneOf over interrupts and interrupts-extended, as in
Documentation/devicetree/bindings/sound/qcom,wcd934x.yaml, would preserve
support for interrupts-extended.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-pm8010_i2c=
_support-v6-0-55c4146e1bd4@oss.qualcomm.com?part=3D7
