Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349472;
	b=V5ZEbu1zAwpaQb8ZXfwpN/SIWSMVefYPydYtW0MSmxyHUxwtqa5s2GIons5QxzSrmUSN
	 9KQ12KCCWPtRA6P8fudYWTT8F0enqkCQn7JKxVku8ptLHMVQ1BQ636QR03MaugM32dfPM
	 pj2TeKc3DzbJrv9SSZV+RgmBqFKgkTqQg/pVuAPeTi6VdLecLx8Wyd/vQOJcqlZC6dQk1
	 jJ94x6taMZGLTcuapo8pSeNk6AZ/4UnGTGZVgFwtVyOPkzlBvouWa72XPHH/EAGk4EuP4
	 aeMQvvI9sXKGu6h65yy3SoRljrWx0vQOhHEw1/gCx1PyKt31EM+UETbQJDO+xLCjk2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349472;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=UNL2W+lDwX7y1vN/H/bGLacEg7GF5Vqm9aeRNRUyzZ8=;
	b=l/uARpXlT7lbk4JAEg0BhctL1ufNdqCDUf624HqBzV517Op+Y8nfPZHjEFC8wVp8IY6S
	 7opwHOweBE8wHTrun46j0MdPpePjMkIpSdH8eCqBE6fIQ3o3jD7ohNHpC0KTZRYH/lJee
	 jf5yzgqQzLt3hVuhDTC/354RtCr0qDl5qDgh+cEWfJQtqX3lk0ozpw5/yOzH5WuCAKqPF
	 RYYzdyKa7siFWumrO2mw49f90F2PMczYBZjfsIsFZ8ECViWTB7hm0YI59HiIe0mI7jYFs
	 SKig+fiosB6FCuOFcUw1wYxWFi+LTyzt/FVgB0bXNB9FA058l5jsJdrPk8t2QaPQ63Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OvgF081K;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BB6C606A695
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 15:44:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BB6C606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OvgF081K
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c55e81a5ecbso172067866b.3
        for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 07:44:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797349470; x=1797954270; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UNL2W+lDwX7y1vN/H/bGLacEg7GF5Vqm9aeRNRUyzZ8=;
        b=OvgF081K8dOoiThktiz0x2ZluOd7o4G+xQESXk1m17tVASa9JT3hpJfjq2l46P+fSK
         zF62GblxmPF6b3zq5WqUgQE9Q5PJ+3WIKHUOos7YvQF++V6ztUMYHw8lIlwNpM/Gi+ve
         NvMEq9GRUiZKiaZ/BBk0XGsXPxm9BtTkq7YS2AUtrKVpGVxOSnAmY9DXTqOkZXv4VkLh
         KDTRgNpNBHfqM0GTfQ0DF+GsveHCJ3PJ3hPtRRqR51CVoOnQv9RNhBFofoEpczE05cAN
         VHD9qte57H5gs9ynhH6BBCBOBjXMXRxLaMoFME44xosQYfgmupZjx9PCW/peaWiW19Q+
         wApA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349470; x=1797954270;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UNL2W+lDwX7y1vN/H/bGLacEg7GF5Vqm9aeRNRUyzZ8=;
        b=b5TCWPc+0mwHzjK+Vw3ZyqJdYWyabOZ1iGrNtrlKcUZ3F/1GbMHjjfCg/DQhfss5iJ
         RFEKN2163uoNydGeDG9jVS5VD0hJ/Jj1is+IABhB5ZUTFsGQ9nDTfgCD+OzPOCEaJVkJ
         MdCnptYkR+G/WcGK28/qzzbTdkNbQD3N+YIARzJae4ZQw7xx6iGkCTqTcfaDVF7Marur
         G9EjYY/RVF8H5oWXU9fETnopUCT9WYLRlDB3EWB0R4DxJ9f6YqEv7uBAlfJYwYSrpE6c
         K2kxMrV5DgETfDtzHNIkHMOFutxLc4D7l9vo8NDJKH0t+vxbJ3YIB4AYa++HsQCcrDBH
         lQYg==
X-Forwarded-Encrypted: i=1; AL+hErFTqS0gkLaChDzZ5NTkF5rsXH3GzFwp1CpwgHH9bKDLQ7pPnXlvLE+3GQo1v7PkEtsmBpM=@lists.linux.dev
X-Gm-Message-State: AB4q+uHlzriWHpmSO7pCGXKGG8BztF8MmXiMlY+DcXJBUAimacsjf2Qf
	hS67WoBgpKftjLAv32BPnf/okAjJJyuAuYH2O8uVP0JeqRD5hUnJy6clJ1dtIyo0MLw=
X-Gm-Gg: AZFdTZfiE2GT+DY5RbR4wMYgN02UtgcQXHn7rQyfSi7RMAecivVX7XF04LUI3CiCapi
	QY+LYb0pHFe06ya7KL9KnvlZnlzpDTz6i6G2fCTlBgNOGxZA8J1zf8Bo6QeUT7AqD3AhMlS4EtT
	/V49b5FqxW+RWGNxK2nn/ICOrxA1TaiIgcPYFMHnDB/xnbgBJ8Hs6wwEL/7Ud6/y6ON7N581w3O
	sHRT1DB2DOywINXmbqYapxTyj5ULU5Mtw+E/w1DkrMk/4WHk1Tq2P97ZXF6NW/4QpO1gSmznP6r
	uuwf+jPuzxRr+NuWnV+CebkEGDf/Ag4T8IAq250GaqfYk9y1U11TRe4wpizElgX1gF3zc3O1W/h
	TRg6uNxtuUNkUH2k6YVoZlxefElopwoOdH+zDh65Jgc/XXqH9dSuE0JDiuYWV7wagWCJ8dCzHe0
	CyQW+jm2oY/0qeO7868iMlWaudORF3hFn/33Y7R1kABcMeL9941Q+uhkLN5dBonn6iyOE4IzVCi
	qHfv02HXQaLMMKLpwJmXfoOByFrt86yA5NprgHYSoeMWp9V4cCHL9doF/cGFst8p3Tn2yM0gl5R
	8lNMV1FukkMur77dqvqwvPCrgEjhPZHd9eXv6tNpbqN+JgDn47l4yA5x4/lL3eQdj6e8brDuLI6
	demwpKLja0ppBK/g+6qJDmzS20g7dc9FsTbmgNgM=
X-Received: by 2002:a17:907:72cb:b0:c50:4b7a:de71 with SMTP id a640c23a62f3a-c55f39a414fmr725601766b.28.1797349470223;
        Tue, 15 Dec 2026 07:44:30 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783eeccsm74907666b.39.2026.12.15.07.44.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:44:29 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 15:44:19 +0000
Subject: [PATCH 09/11] arm64: dts: exynos: gs101-pixel-common: add s2mpg10
 power hwmon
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
Message-Id: <20261215-s2mpg1x-odpm-v1-9-4e28d6b77caf@linaro.org>
References: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
In-Reply-To: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3

Expose the primary subsystem and external power meter rails of the
S2MPG10 through hwmon so standard tools like lm-sensors can read them:
vdd_mif, vdd_cpucl2, vdd_cpucl1, vdd_cpucl0, vdd_int, vdd_tpu,
vsys_pwr_modem, and vsys_pwr_rffe.

Add an iio-hwmon node referencing the power and current channels of
those rails and the voltage channels of the external rails; the fuel
gauge already exposes battery voltage through hwmon. The power, current
and voltage of a rail carry the rail's label; lm-sensors shows them with
their units.

The S2MPG11 external sense rails differ between Oriole and Raven, so
each board defines its own iio-hwmon-s2mpg11 node.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 .../boot/dts/exynos/google/gs101-pixel-common.dtsi | 30 ++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/arch/arm64/boot/dts/exynos/google/gs101-pixel-common.dtsi b/arch/arm64/boot/dts/exynos/google/gs101-pixel-common.dtsi
index e6d6e0c90bb6..775158855fec 100644
--- a/arch/arm64/boot/dts/exynos/google/gs101-pixel-common.dtsi
+++ b/arch/arm64/boot/dts/exynos/google/gs101-pixel-common.dtsi
@@ -65,6 +65,36 @@ button-vol-up {
 		};
 	};
 
+	iio-hwmon-s2mpg10 {
+		compatible = "iio-hwmon";
+		io-channels = /* vdd_mif */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK1>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK1>,
+			      /* vdd_cpucl2 */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK2>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK2>,
+			      /* vdd_cpucl1 */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK3>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK3>,
+			      /* vdd_cpucl0 */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK4>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK4>,
+			      /* vdd_int */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK5>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK5>,
+			      /* vdd_tpu */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK10>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK10>,
+			      /* vsys_pwr_modem */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_EXT2>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_EXT2>,
+			      <&s2mpg10_meter S2MPG10_METER_VOLTAGE S2MPG10_METER_EXT2>,
+			      /* vsys_pwr_rffe */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_EXT3>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_EXT3>,
+			      <&s2mpg10_meter S2MPG10_METER_VOLTAGE S2MPG10_METER_EXT3>;
+	};
+
 	reboot-mode {
 		compatible = "nvmem-reboot-mode";
 		nvmem-cells = <&nvmem_reboot_mode>;

-- 
2.56.1.987.g2ec0ab4260-goog

