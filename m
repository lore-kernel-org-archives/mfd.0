Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546865;
	b=yYwiRk1nvi3kR1rz/Vwz2yz2/cL+lcm1ZDmOzJTxbzeodhlOpepCoR31tUB+IWYSonXY
	 +7/zrqSV65/RYniYPhKcR9BX7Dui/YUndfHJky/E39Eyt5ZOMluOxmvfbidoiVrfVLKNf
	 P05++n5OMIi+CXT80VZFFw2upBX8dEuLjQSNclmRI+11+lBCAjAd7tScJti8Zz18mOt8b
	 FgIS8mxxiyNMj/Aq/WxIRQMu1Cx0HpHIsgCKytMqqjOFW9Wpptc3ca9Sc6ebBydCg8QVA
	 NkagiCALm8UvnkmMkQF78ItEOX5E3m2jcjEMOYWPU5SeplZzIHu6FZenai2aVivFkiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=jNnk75Hm7Wcaz+ZNvre7Ps6y3m5TcE9RcR28XGig0/8=;
	b=aJh2piY54N9QigDrgqNregQrDwzOS6mfQidpkaDnG0GGdMfdgvVEBEUh7nuiN4Calaib
	 6IVOwHDJIom8WUBe++fLkxENSnBL7NphOQ7Xq+Kc0BFsadY/R2RaasnrnB/HBSsiaiYz8
	 uTFCRwHbi1XBz4S1U8Z255jZUgfDEUxvTuZhL4Oc0XHbvwlmvrrbiO5Q0uwvEl73hwCJe
	 PvApnkVqsHYuwbwyQNGabWHTtp2B2BOaNeLRQ2KpA74Vb9/hw+LsI2o7qWt5onJ7mvdX4
	 6SypgAq9HLjH7kZyYvDxqvifnAwWGmg/ewpkgR4+JcPqrpu3MZRd1rxXfQiubomTj8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GN5PALor;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBAAE60A5BD0
	for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 22:34:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBAAE60A5BD0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GN5PALor
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c566b9e2899so243827866b.0
        for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 14:34:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546863; x=1798151663; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jNnk75Hm7Wcaz+ZNvre7Ps6y3m5TcE9RcR28XGig0/8=;
        b=GN5PALorjNhTeSzQfEo+DwE5AwaRnwc65oAUV3oxrZzy1/kBVPwMwGJ8JqlCnLjMqp
         yAq8l7JVFC5TWzUhWtGehpn7Ttbfp5z5Gp9nJmJtlLNuxwEJugSCMMjeIvhZChdGpQD+
         gPd7V1d7I/+B2zqqMzqvp5dijUVO741jlkoVK5pFYBJOzGkP6tb+rilIQ/bPYfYlpdkB
         mP1/h90337yPJJSfaZ7AL0PbADEobOtyD2FlBcEKxJwYFgA3bTTkX4wBt2E9XELmp5vN
         wihY5zUdIMGSRRft2UgdjuM9iacGc03vF8pzBe0cWSF6HhjQdiu9PQAIkUBo5wF3wv9Y
         UWKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546863; x=1798151663;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jNnk75Hm7Wcaz+ZNvre7Ps6y3m5TcE9RcR28XGig0/8=;
        b=veMS9Atp1cfEpSVeNciTkNTU+ZA98HwC8GXqCsiWpSOkxIwNRk+Hc3Ks3o30C467VR
         BY01eGKUBdtOTzVEnGoo0HwFl78VF4VW5wu4MlwPMMSHOtZZlVZwYl9/7B30U2GCQjNY
         CoUSCvpdVKAaxn2/WxXpIoB29IV23pPLOsK11F5F09Mbv9sOW4+LfyawttFgfI7Nu6IH
         xsLgXtaDVI6OJ6Yvwe59vvUN4E5bmMk6gg7DGdGC9MSQ9iZWZ9wNhMVzfWIGis/t/v4x
         EMcX4jYpjNKykhaie9s//8jv+BK0EUkYDS72J5eBDq76W7pkqLePiNedNBXTUDNstLSl
         rshQ==
X-Forwarded-Encrypted: i=1; AL+hErFKZJ+efBaNeEtC2MjGjp/EoRX4Wg8nZAthe5KAEtgNEzis24QemLqLxX2xH3pCl376yIk=@lists.linux.dev
X-Gm-Message-State: AB4q+uFvDEfNPNrUF4guLarR/eoAJxHGb7hiPOe+7v0yTs+xKk/58wSH
	spcix7l5CZNcLXlB28uPIKgB6y2StTB7Ib0YxzHwuWBNo+bDitJ/BjCA5mNhG4W4MCg=
X-Gm-Gg: AZFdTZdiJd4TkPe6lYhLkXImkFdpa5VNB79RKAVIrHVjT5SCy32jtoAwTf9tHqQ2iUe
	GT2nj33JmCF/CGO0x4TQ+rLqq9qGH/czezP7JR3D1oJrlY/Jq6PWiin302MA7uBvzFFJnhUDiHK
	H0Q1vpEytgGMPunRCI5Nt1trsWyJyhLkQbdEbAjQlN0k79x2nMnYXhGA/yzyTos8HyrRl3Dq/vA
	2Twx8WgJ+NOPDIHNWn+HZd7e49G9EN0f5tmKyxzzCNP1EAr9ulb1Gm7B9J/0XgRYBf8YhHxqhMk
	zZD6uUTRx+QpbPQTz7cxqBNpZARZrtQLRcFASWIuTXI7fm6F1GshFimV1nia5UAeY7RIrprh0Zy
	cq1z58iFdLmuo5zi4It7bjQwoCxVuaAeShkxuv61sX/bqqF+6ZiNNjoTIhj3Wf35TfsLo4/1sFI
	BOLHD7F6T3w8TObi63sfhRU06gT8cByzQk+drhIRM5a9lNOF0k7uZfU1xLR+nHEJf83iu1a0GGz
	LpsrtlnHGW/LRq+L9+xjTpTUMNovHKkXkHdtRbPeqzf/vO+vVhn9liT9qf+NL5FMi01bYBgMNSW
	Ok24ViU27+SsT6BDZNAzyvj4K8Fj5AqiUaHTYDee30b5L9xO97VCK1o7LQIraF69BTsv8gAyJeY
	51CXjpx7M+m+iqAI+ZmEw3twu6HKQbTjX/Ozir44=
X-Received: by 2002:a17:907:c13:b0:c4d:4e5f:b138 with SMTP id a640c23a62f3a-c56a35c7923mr230381766b.20.1797546863372;
        Thu, 17 Dec 2026 14:34:23 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:23 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 22:34:19 +0000
Subject: [PATCH v2 18/18] arm64: dts: exynos: gs101-raven: add power meter
 and hwmon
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
Message-Id: <20261217-s2mpg1x-odpm-v2-18-662d53412758@linaro.org>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
In-Reply-To: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Joshua Crofts <crofts@kernel.org>, Juan Yescas <jyescas@google.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2

Raven uses two board-specific S2MPG11 LDOs for UWB (ldo4s as vdd2_uwb
and ldo14s as vdd3_uwb) and leaves external sense input VSEN5
unconnected.

Label the two UWB LDOs in the S2MPG11 power-monitor node and add
Raven's iio-hwmon-s2mpg11 node exposing vdd_g3d, vdd2h_mem, vddq_mem,
vdd_aoc, vdd2l_mem, vdd_aoc_ret, and vsys_pwr_display.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 arch/arm64/boot/dts/exynos/google/gs101-raven.dts | 38 +++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/arch/arm64/boot/dts/exynos/google/gs101-raven.dts b/arch/arm64/boot/dts/exynos/google/gs101-raven.dts
index 7c4273796a22..d2ecaeac3e52 100644
--- a/arch/arm64/boot/dts/exynos/google/gs101-raven.dts
+++ b/arch/arm64/boot/dts/exynos/google/gs101-raven.dts
@@ -13,6 +13,32 @@
 / {
 	model = "Raven";
 	compatible = "google,gs101-raven", "google,gs101";
+
+	iio-hwmon-s2mpg11 {
+		compatible = "iio-hwmon";
+		io-channels = /* vdd_g3d */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK2>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK2>,
+			      /* vdd2h_mem */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK4>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK4>,
+			      /* vddq_mem */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK5>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK5>,
+			      /* vdd_aoc */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK9>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK9>,
+			      /* vdd2l_mem */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK10>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK10>,
+			      /* vdd_aoc_ret */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_LDO2>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_LDO2>,
+			      /* vsys_pwr_display */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_EXT1>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_EXT1>,
+			      <&s2mpg11_meter S2MPG10_METER_VOLTAGE S2MPG10_METER_EXT1>;
+	};
 };
 
 &acpm_ipc {
@@ -47,3 +73,15 @@ &framebuffer0 {
 
 	status = "okay";
 };
+
+&s2mpg11_meter {
+	channel@14 {
+		reg = <S2MPG10_METER_LDO4>;
+		label = "vdd2_uwb";
+	};
+
+	channel@1e {
+		reg = <S2MPG10_METER_LDO14>;
+		label = "vdd3_uwb";
+	};
+};

-- 
2.98.0.rc1.299.g237ac43ce3-goog

