Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546863;
	b=nqFuT4I8d+/Tcvd4W1lIcONWA4oOGWTZSNz7eW0YkM77mt43Zyo2o+wPzBoDyhLhleeL
	 ff3vzmsFK0J3O3sWxQ8FeITC5GlSqvFwFkLsBr72BN9rCsLFgwi2Mk0OkldiS5WLUTP1T
	 9W97Akyh2njwIHRWcFqT5ajAlvDtm67/ZiDu81z+rwS2U2XJSdOzLUj4W+TOuNbpkt74c
	 8WXJU/fDM9hfi0RGK64ks+e+QDkLB3aPld+fAzmd9UuQyMyuE80ezaqXSEMdFot97IU99
	 dX0Ws/2s0EN7+El1ZA/3pvxo9tJ4yQ8qHLEchR0fdj7rNld35YXwO6d/YdwDdOk9ZWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=GCJ5Hd1a86x8QmZbTdB5pIKu+x1+PwLQbFcXYz4s5mM=;
	b=QD+y7MgVBWbFKtVgLfIAftxXsNe05NF6dm5CD8o0ngiO1QF1TorQ00ol0TQxjklNaRzB
	 mzQ8RK+oMOwu9veQ2HTkaZvrgLRmPS7YgRzUZlcmEphwFBBNTEpt+ZUyFwQxK7qC18Hon
	 PabRScg9+8hDGODmWLX5UzmrfEkZLoz2zph8X7N5vKAPDE4NIQFD4H8/K5JiVaEzWK1Dr
	 KLuihNZIZLVdjNJQprh2YMXnl9l2kKiRdXUvw2V0wC/YQaa7W5Ecn319Hn3KpAUfBH7f9
	 HhLFQX54fT4rLQBk+zz3qEc5IbZfjqoNMpbddm992cpHIZnS/5TClaPgHZzoTn9P0gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OxwY4Fx8;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 886FD606A698
	for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 22:34:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 886FD606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OxwY4Fx8
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c526cd606f0so206999566b.3
        for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 14:34:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546862; x=1798151662; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GCJ5Hd1a86x8QmZbTdB5pIKu+x1+PwLQbFcXYz4s5mM=;
        b=OxwY4Fx8/PkzZqROkDUoX65Dri6WJXjD1aRZhwDUzCuzLoXN/X3MEwtHjmfzq4f4xJ
         AHq/H9bqhvR4fNFF1OxgtSqn0eqzvObONC5ZjI3/s9IedEB9k1repVTZEDM6y3J5UvVW
         HlM/dymzx8/xLB1jV8HlThHsNdIc34QLy6vbOm7Zof6/ZGGTASKCmdIXEdQAYfHPDHgf
         6SpML/0BJWa13k8mAqssjFDDjj8sX6HcYP758mgzom94U1mb8Itj/PKqLtTKD3v9BkQW
         L5X+PJADQba7UM4x26hgKH0Cwnq7QmishdNCADtbgOAuZ4iRqLkmQnO7rwXG73Rvvgrj
         TyHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546862; x=1798151662;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GCJ5Hd1a86x8QmZbTdB5pIKu+x1+PwLQbFcXYz4s5mM=;
        b=g5V6OS3slS9nWSywsFrQ4vW/cTR+J6r7uPz1eQcZuUt1EimX9yk3ctXLh8n5j/RpOn
         /0/T3G4JB9GmeSXzrAeykB/yZ/ADfje9KcP0IHnoDxlgtqawvOAjpNpxtenTwoixq1yN
         EafzB9G2toJ/AtCP+7Pc4XUSIeH+oSmoL981llG96Tz5WegT1n5OGdaTOLP2A14+srJN
         m25EPZ0N6HFQHgF+7cC8PfgdDcXial1+UhNiJjouw0zqNhw5in2BwP3l1rTWvhTIt8dR
         059IaqG/CroxPyZaPuiqSnA3yIECPe6MWTTNf5URyp5q6apspXammh/+zL4KpauExhlF
         HQSw==
X-Forwarded-Encrypted: i=1; AL+hErF6tUpJ2JOfYhji+29GrZ1tbdrjt7pzrPCGc36dMuxkRn2HhaJlGT94S9EENYGqrPYNCPY=@lists.linux.dev
X-Gm-Message-State: AB4q+uFr75V3pLRbXsU7JhwkXzVFUhw4Q/CpSTCwmMliDZVcbrGjldIM
	51xg0sLmMF1e7CG2RKRjg7VdKEUm20E9J88aitLZBbBIYhyz4UwdQ/n5Yd1grBq422A=
X-Gm-Gg: AZFdTZfWC5munH0Q8ZkJgnxziU2ACFRkM/9AzShkuHO2o9Rky+JnVX/Ab7BO3GDJ+dI
	zdPekTO+mw2dirDXeuQgVKAMN+j4OQSur3Sev79ouTpRyvc6tCwWfwgi6VWqdxXsYGjMSlWfgQK
	DslIJ5AYm039A7NFg/VT8EqDzwTdIVzsUK8qkB5me8+EmfgQMpGgEJLWKdRXEPs7GpU+JptpBrA
	/ZR+AQdpR64/IQVTgPV/02KNtxbhbbeGKC/Qkom3DKu9KciJsM7jVWq8YcNVCOTvIFs7ziCqZFd
	bKhXa4QRdM5mqs0VBPUwehN8RXahP2Xn/03iW1YlSELMyyFoxLr7p/rck3dvmf8G6a0T1zfNvNt
	o+bjPLZ4YfzDrP76lQgyxdEl7IBpPlzm0NtbkdWPH1Nh7/as3pY1AKssz2XbMVPuOiQM/LsLJSN
	RBEUGvbjqcR1CMTJAHxqcPJF829DnwSRh3W7ed01h9QG14ZS24iq1SLuNo9kaA9rv+56LKlVauK
	6/hVrBrcI86eNFKIX7OoQvlVbhRQ8JePtBtZomgk8fHwRJ//KS89e4J3VeeO7iBxuPQWxYD1QHM
	d0paZL5GOnARGjFx52n3KYKmRU00gHi9GBUc9CToCxe0krIUX+Tl3lh7sx1gF8PmF4dc4xe9J9A
	ATvueBSKqXCIFNrkmTJ809it+n+tYlSWmB7AoR0M=
X-Received: by 2002:a17:907:2d91:b0:c55:8652:d13b with SMTP id a640c23a62f3a-c56a3525c02mr233077766b.16.1797546862113;
        Thu, 17 Dec 2026 14:34:22 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:21 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 22:34:18 +0000
Subject: [PATCH v2 17/18] arm64: dts: exynos: gs101-oriole: add power meter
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
Message-Id: <20261217-s2mpg1x-odpm-v2-17-662d53412758@linaro.org>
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
2.98.0.rc1.299.g237ac43ce3-goog

