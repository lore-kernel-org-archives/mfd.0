Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349472;
	b=ILlZr0GDD9R6SFNUmSjcSFgFmlASWUAKzjaecoj0OF/Bo2CO+j5aV9d44StwQ47y1SB2
	 eiyIB+B3yVFBbgZ7nUaiwRNn4pP7rxXfph4VwDpKqe203ScN3Il2pyTzKca0j5qnU5YdT
	 HFhVrckhMNusBhjuZ/pLH2FGbINxTz+8YuwqhK5aceYHFh4nM2SURjB3k/sEe6fKlIidr
	 UMMZNo0Uhx49d993z9mnoVXp9mhwRdFUY8tqutwroarsElvWLr0nbmoy3PWawGrmoEeae
	 /yqxUT5CqSNcPwoYzDON3SI2XDvHtFxmRNVkUv/q0cLnozqrcUfzHAVX0ZBKaoFpIrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349472;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=XRc8kFHKBctEPk1GgNLjeW4EyToyEWQ8ZFqNUZ3z2GU=;
	b=OLd4wAnk4y60tURkf9wPlNIyMobtK0SpNMQP7VRjcCRVaO2MZbabZ4IcPePpZ7Z9/wIu
	 kJ7DbBoKWphPeOIpucISRl550APhr93H+Mit1JHZQ+LmWmgVtbSpD1kEMzEiKTR/FLGNA
	 4jXIkJRtyQMS4BUQrc19wyOd7DUQn+liFOyL+z8FNkhXCQigI9TeiexGWTVhIKgYbN7Ae
	 p1uQuHoegDknb09Q6OhWfQ/x9kbEbonxCJmSVDyCppZS9eGP1DdewHb++jROReIZHmVxk
	 MzKP/fOkoSTSeSCgakbxJU6Zz3FL9CXXaO7H1gxFka+peeU0djgP5GUCH9BcU5XPwgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fWokUsYg;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30A2E606A33E
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 15:44:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30A2E606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fWokUsYg
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c55410acdb0so136744266b.1
        for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 07:44:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797349471; x=1797954271; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XRc8kFHKBctEPk1GgNLjeW4EyToyEWQ8ZFqNUZ3z2GU=;
        b=fWokUsYgB4+CxJ3rNiezq4+Vx8nU7yzHqaVLvoabzTyJY7TrRXD4SElQ1/UMNhQDw4
         h9IXk3od8v26JQQIbMHISW18l4QgZtJDV48zfUrimXvGI3SHAPAn5yrSes/T5+gi4mtz
         jSIvuJMWnf3hNBHALT1irXmWxsIsoYTsz+btO0orm1n6qnZegBNlW0hDtNPMnTQehd8H
         o8x/rZdo/lZ1cu05Oqnl4z8R/LI0pEKzuQi8MvYC3ssNhMWyET+bmsH5phhrpVN0+OB0
         W41d6uwZo1CzFPYHUf9pAI55zeusS5llhUJd0GsTJclD3BLOWkzUxdy2VQfEhXw1jQQW
         6X+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349471; x=1797954271;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XRc8kFHKBctEPk1GgNLjeW4EyToyEWQ8ZFqNUZ3z2GU=;
        b=IFUV8vQqDnNFK6SVuDemGEWq0IpXEYERtqvfP6oTssTDsh7Tbj08TqAd2JVl0zSlOS
         0R2O2TjeDQ/Mlja2HP0K0StjJYHKIltXhrgvGFB82yVX7kwb9SbU+fQZIWx9jHTJImk8
         dH26zp+4pACROyMhaXP/QH0OdNrHICHMym05pxxIJtlz9Prs0Q3CFq1N5s7Bb1USB1jB
         /13aIUeosSvb5BGCgogxHQhUbFe+QGyld/0SukXCDUx+Aul1Q2fxeHUz4jx0cWDVXCHD
         BTaaOdEHs9eSB+QzLJvbdM2QvEVk3t+zk1WOIXHnbfXQzJ2s3Q4/EPhTT/m+H1Qtb7wh
         kXQg==
X-Forwarded-Encrypted: i=1; AL+hErFWiMREKHhPQbtsrpqicMXRn946NYyTh5mZmcukPS2HJNlLbGGp0faAae3qqtD6m3ZdiLU=@lists.linux.dev
X-Gm-Message-State: AB4q+uFWJ6FRme5IJBAF9qgeURlfa7WiY4f5Nycradi6rJC82fuohSj/
	VijjmmCuf2EsyTVz9BcWghL6Pe3RjS5LT/ZLFrTtD0O7kC4QeQ5l/HqFuN7VTGxKTms=
X-Gm-Gg: AZFdTZda/3oMNxk3FikY/qiTnFamhYajnANk7E3cmqgK9sgV2rtTEnZ67CzQ5nnHI8G
	K5xGZilrgVskTl9BUEDU9dLYCm4Horv02i9c4Zk4F/6fVeQZZB4W4yPdSGd4YwNb5yMtDO8iMXy
	vYW4ZyoVLeajPp/II6mmM1nBK/Kqq5AqDo49UC8xowIXBG8gDsg2HFNLmkmnB76jeYYZ7Q8ctAj
	Z6Kdj/pLcKT7HzS5dbaMqRLkOXuq4rv3vIxqtrf1nmQFDQwm4NmbwTmEWmdvv/2Ok6vlDZsPc5M
	0V1tj2J69Sxjac5mXP1SUAWosDdEnq1bIv3m11+xggqweMMm/FGf2C+WSa1p9n+kQt/8whI1Gxz
	i5yW/ZRSCTtsGxFe2dY3ZkaK0j39yinJ68ijDdTepe1RxKhIhWiiL5n6hFyhr/fD7fY+dx2rSKH
	DRVYcNHmP95pGF0TLiNCQNJ1a8YneRE/GUHgx7pkDz3sFrW0RcOX6C6obtcEHQkErvzorUSHRt6
	+Wc3CbXTDWS2ASXYH3ZkTjlp8cMu4y1zmPCAZ3AVxi+fiJqv4C1loixHg7Gn06Vi+nM4JooZQ3b
	UOP75l3fEOd2d8UK3P6Rs1egkiS2DgfhcxbNRWI+yNZ9YNhjyGYMg10cvQfOPslkab7H9Q2ab1m
	clZvBs1wd0V8oi4+UEUPpUySCfCRB7ARgqiad2o0=
X-Received: by 2002:a17:907:2d29:b0:c55:9a54:403e with SMTP id a640c23a62f3a-c55f3a7bd67mr747277966b.15.1797349470714;
        Tue, 15 Dec 2026 07:44:30 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783eeccsm74907666b.39.2026.12.15.07.44.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:44:30 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 15:44:20 +0000
Subject: [PATCH 10/11] arm64: dts: exynos: gs101-oriole: add power meter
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
Message-Id: <20261215-s2mpg1x-odpm-v1-10-4e28d6b77caf@linaro.org>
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

Oriole has two board-specific S2MPG10 LDOs (ldo14m as avdd18_tcxo and
ldo31m as nfc) and an additional shunt resistor connected to external
sense input VSEN5 of its S2MPG11 power meter (unconnected on Raven).

Label the two S2MPG10 LDOs, add the VSEN5 channel node
(vsys_pwr_wlan_bt, 10 mOhm) from the downstream DT, and add Oriole's
iio-hwmon-s2mpg11 node exposing vdd_g3d, vdd2h_mem, vddq_mem, vdd_aoc,
vdd2l_mem, vdd_aoc_ret, vsys_pwr_display, and vsys_pwr_wlan_bt.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 arch/arm64/boot/dts/exynos/google/gs101-oriole.dts | 51 ++++++++++++++++++++++
 1 file changed, 51 insertions(+)

diff --git a/arch/arm64/boot/dts/exynos/google/gs101-oriole.dts b/arch/arm64/boot/dts/exynos/google/gs101-oriole.dts
index c5a3958c2320..f3ad7a1f8f49 100644
--- a/arch/arm64/boot/dts/exynos/google/gs101-oriole.dts
+++ b/arch/arm64/boot/dts/exynos/google/gs101-oriole.dts
@@ -14,6 +14,36 @@
 / {
 	model = "Oriole";
 	compatible = "google,gs101-oriole", "google,gs101";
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
+			      <&s2mpg11_meter S2MPG10_METER_VOLTAGE S2MPG10_METER_EXT1>,
+			      /* vsys_pwr_wlan_bt */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_EXT2>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_EXT2>,
+			      <&s2mpg11_meter S2MPG10_METER_VOLTAGE S2MPG10_METER_EXT2>;
+	};
 };
 
 &acpm_ipc {
@@ -51,3 +81,24 @@ &framebuffer0 {
 
 	status = "okay";
 };
+
+&s2mpg10_meter {
+	channel@1e {
+		reg = <S2MPG10_METER_LDO14>;
+		label = "avdd18_tcxo";
+	};
+
+	channel@2f {
+		reg = <S2MPG10_METER_LDO31>;
+		label = "nfc";
+	};
+};
+
+&s2mpg11_meter {
+	/* VSEN_P5 / VSEN_N5 */
+	channel@2 {
+		reg = <S2MPG10_METER_EXT2>;
+		label = "vsys_pwr_wlan_bt";
+		shunt-resistor-micro-ohms = <10000>;
+	};
+};

-- 
2.56.1.987.g2ec0ab4260-goog

