Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679267;
	b=YlywJxmbbyDVlowni5GyclnUxqqI+PzgC4NgxZ84jb3oohHE+msteoCG3CxG90RDIyPc
	 r4OcX+80lqj5R0WC4jf4TNqkZX5JJJ9ALLfT0JBcKr9H+5N8qeUz2zAC9fGRLVhtJjNNM
	 THItvcJVETW+OttZdKPZtfNwK3YMmzgf2VcrAMweUQlzQqepnxGXI5df2cLzVfCw/RyIa
	 dAcO+URxJCrUe43C/BQBwxrvzLSd6GrNghRbpgnwS91BVd2lvgrEgcZHNVdwkUXhM42kV
	 hXyz9j9OnCU7pHgxdiRCdhzYiOhVetfi+XQOD7BFZoqF2I+7y1PbyX8v8GUJ4oMuSfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679267;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=s2j0PKfVwIr0WBKvHtojxBYchBIOw2BRU9wmUv+6Mn8=;
	b=4zFcHdZ0UcschpfgwhZIH13VZWBoAB5gsNOGQsUghf69ItRjr39RAoj4sZXM1UqsTmrH
	 TcU5lwnK39HyQE2lShxhvYtlhwYlOVvMV4HD4fXbQvAUe1wp5xh//Oj5qZrbDa60OTCXC
	 EnuMcljY8DguAVMMFq6qXLGnmK1CdrvoGl7/FKPanCooF4i2hpKChGix8/MufLfTmzxx0
	 7M6I8qaSP3DQBDoM41u8BiWyudClGehBFIG82P08zYw+xSsEVdiKbK8FijrJqtFK4auJr
	 WWWDiMOHgsJJ+6si7FCVm449ic5BUPD3pi4Vd7Xtu+yd6m6kAZLEpZnghHnqCPLRrmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W+Q6WCaj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84E05606A32F;
	Sat, 19 Dec 2026 11:21:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W+Q6WCaj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C723B1F000D9;
	Sat, 19 Dec 2026 11:21:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797679267;
	bh=s2j0PKfVwIr0WBKvHtojxBYchBIOw2BRU9wmUv+6Mn8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W+Q6WCajkBpVdZh5AL1hwh3RRiNZpDfZ7xLZNw0iFqr/xT3R9k/7RINjwJdnnfOh2
	 /b/3+bzeTgNpv7eD9DKw/cmihcGOyNMI+mq6zbcg5Wu8tposjmrLW3V1ykXsbSAhYN
	 18qDwLrKp8HID6s574fZw0YaJmUbsuEC7AUACwUpx4Z8OJ65twhMTone+kHZRNpCkz
	 F67IDMoC1ilLB2PODbxJZnmvuFt3JWuAPL6PqL4ReFIfMZI92mv5f8eT+NOEvryI+5
	 XAj2hSN0fIYrosjX2rZPfZU8iQhK4eNHmNa5j1j6lRCWTEH8JSzJRgR4nNueDbXONb
	 P3r8xxCOaaOGA==
Message-ID: <sashiko-outbox-279387@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 6/6] arm64: dts: qcom: sm8150-hdk: add display card
 overlay
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261219-sm8150-display-card-v4-6-693ea967f968@oss.qualcomm.com>
References: <20261219-sm8150-display-card-v4-0-693ea967f968@oss.qualcomm.com>
 <20261219-sm8150-display-card-v4-6-693ea967f968@oss.qualcomm.com>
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
Date: Sat, 19 Dec 2026 11:21:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: unused irq.h include in
  sm8150-hdk-display-card.dtso
--

commit 919a79706a7d5aecbc258e0740772d128bd46e59
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

arm64: dts: qcom: sm8150-hdk: add display card overlay

This commit adds a devicetree overlay for the SM8150 HDK display card
carrying a Truly NT36850 dual-DSI panel, configuring the PM8150L WLED and
LCDB rails and disabling the on-board LT9611 HDMI bridge.

> diff --git a/arch/arm64/boot/dts/qcom/sm8150-hdk-display-card.dtso b/arch=
/arm64/boot/dts/qcom/sm8150-hdk-display-card.dtso
> new file mode 100644
> index 0000000000000..bd57459f9c869
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/sm8150-hdk-display-card.dtso
> @@ -0,0 +1,113 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + */
> +
> +/*
> + * Display Card kit overlay.
> + */
> +
> +#include <dt-bindings/gpio/gpio.h>
> +#include <dt-bindings/interrupt-controller/irq.h>

[Severity: Low]
Can this include be dropped? Nothing in this overlay uses any macros or
definitions from dt-bindings/interrupt-controller/irq.h.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-sm8150-dis=
play-card-v4-0-693ea967f968@oss.qualcomm.com?part=3D6
