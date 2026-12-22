Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797950618;
	b=0X0rl8Ew6A7KvXIr+WpFH8Dp7DyhS+RXL5IpBqh8BmAuDzdM7sUsO/lB5z1+MKysxfTa
	 RJ82eceQCYVBvcubtUdTO+owEyBpA4cJBTNgEeIAGiOvZumXVZ1ktdEfVEaCe6y664y2P
	 Hx2H9w7RrlG+G8sBMFXUCnyL2hyOzB7hoxQAGoXmmXPvwE6P0ehbukafeQadMuPUectLj
	 aFK90v3vKLN8cUXq9zaDM9VaM9EYfUTmIateLFhk6pXGattrORTcMjhFlHZ3LCynccTkB
	 58eXEL1oUtLotNeSudlrOwApyjXh7jFkkH/krVqBYKwGVmvMDv3EXxaW7KLZDDH4RrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950618;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KjL++3t6XG1cJn4+nN9aVRFQ/2nLmADIkv6780OKp+s=;
	b=lgni3N09FuxkXOC3uX/+9RppMhOPu8Nh/pntLVJIXrAkGugWi1BlRKskgwIQMkcEO2Oq
	 IrOGONrNoMxWoQ9NhMKOuPAlbZRjbj1jDHvRy2+kJ8XqjXveC4DGhpJKPRw5lCGzBsIf1
	 BO6wWiWAOLhGPEa/fUJ5X1uLVk/tpHn0Be4LlMJFelZjdtfUBisHwNXtkpJuJhssOFUBO
	 vZSCBfR/S5ja5pghuRHbRZeDkP4yURfxkwDuMs9TG8zAXDCdY8xiPlb/qcd8GEtHKZsRk
	 s3URQPG2Tguof2ei9Znh+KdxVAXJwnbgQRe3r7pZP5U6VAhsV43zWX1HCiU1i+xyUVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ux2c8AKZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4506F606A6A1;
	Tue, 22 Dec 2026 14:43:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ux2c8AKZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AC0C1F008B4;
	Tue, 22 Dec 2026 14:43:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797950617;
	bh=KjL++3t6XG1cJn4+nN9aVRFQ/2nLmADIkv6780OKp+s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ux2c8AKZVnKKhqnNp3yz7FiHNE7f166cJRX110ii/R3JZsJ4AM1JyqvE8K5JBf4bp
	 1/oSW56lFopEK0xAbeYJM1EIPrVUFMzJk9OkPVPJuu7bNajfwk1WMX++Zza9lKpqix
	 vE5rFuleDXWhQapQTL+vb76zVYZWAyDPVV89XOE8SyM+9tOGaYRrrk8bMqWGpI4pir
	 fQDNjotm1js5GNKtQoDPgssh/UnR3qrVN4AMBnw/Mb1oh/hcqNV8zaNMe7NVB3IwU6
	 UDOohLisTG1pPBve5js1ISHfPnFAgFcqnHXFK/U4myt5d4MdmK/4W2Xg02VkvrP45y
	 oQtTg/uQGj09g==
Message-ID: <sashiko-outbox-284479@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 6/8] arm64: dts: qcom: sm7225-fairphone-fp4: Add
 Pixelworks PX8618 bridge
Reply-To: sashiko-reviews@lists.linux.dev
To: "Luca Weiss" <luca.weiss@fairphone.com>
Cc: linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261222-px8618-v2-6-5b8052d07339@fairphone.com>
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
 <20261222-px8618-v2-6-5b8052d07339@fairphone.com>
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
Date: Tue, 22 Dec 2026 14:43:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: fp4: missing input-disable in
  px8618_xin_default
--

commit 0060f9f3258f9f2a987b8f47432c36a7f190ecb7
Author: Luca Weiss <luca.weiss@fairphone.com>

arm64: dts: qcom: sm7225-fairphone-fp4: Add Pixelworks PX8618 bridge

This commit adds the Pixelworks PX8618 display bridge, its 1.8V fixed
regulator, and the PMK8350 clkdiv clock configuration to the Fairphone 4
device tree, and hooks the bridge up between the DSI host and the panel.

> diff --git a/arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts b/arch/arm=
64/boot/dts/qcom/sm7225-fairphone-fp4.dts
> index 601ea23bd0f8a..c62406a1d18f8 100644
> --- a/arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts
> +++ b/arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts

[ ... ]

> @@ -1091,6 +1147,25 @@ xo-therm@0 {

[ ... ]

> +&pmk8350_gpios {
> +	px8618_xin_default: px8618-xin-default-state {
> +		pins =3D "gpio1";
> +		function =3D PMIC_GPIO_FUNC_FUNC1;
> +		power-source =3D <0>;
> +		drive-push-pull;
> +		bias-disable;
> +		output-low;
> +		qcom,drive-strength =3D <PMIC_GPIO_STRENGTH_HIGH>;
> +	};
> +};

[Severity: Low]
Should px8618_xin_default include input-disable?

In drivers/pinctrl/qcom/pinctrl-spmi-gpio.c, pmic_gpio_populate() initializ=
es
pad->input_enabled from the existing hardware mode at probe time, and
pmic_gpio_config_set() handles output-low without clearing pad->input_enabl=
ed.

If firmware left gpio1 with its input buffer enabled, applying this state
programs PMIC_GPIO_MODE_DIGITAL_INPUT_OUTPUT instead of
PMIC_GPIO_MODE_DIGITAL_OUTPUT, leaving the input buffer active on the 19.2 =
MHz
clock output pin.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-px8618-v2-=
0-5b8052d07339@fairphone.com?part=3D6
