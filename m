Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349473;
	b=rzF/mEw4PnIrc+Zsr35cb/UmO0gatvyZzEBveGOzq1oZwmRFgIHEkbgblZQegI/PN3OF
	 /w+1SwRu3CBHzbB7seStBccPkDpp1Fw+MjYdgz0/btGbwhPwZG5mXO+5Bg3JPMAy0Ao3o
	 rWRoxRB9qt6Z6dPbrTZsWzdbURgK4QiZblzXjB3vdZLUpLFRfPe3QaTkv2akllyiGA+6b
	 cdl9Ohc9yoshWs3vl6IuGxvxkQNuyA+NooqXy5pJrNUxXmt2jLnStniWntI51E9OrdUdC
	 u+Hv1e6x1Bmk33PZIm2MLyjWh/N1QIiVreckTvLVN6n9lPisI8D+rJiWjYcV9x9cO+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=7QR4uxRdLOMu+QHIaYntREjWFu8OGBMPIWmZaM078Ok=;
	b=H6u2gBuKgpkbxPNP5Ht2VFlVhelJTaW/cOBozsSfi/k0fTHJShbFcU6u9xf8rX0Svjht
	 6DQHhpzs6C1xS7De9VALTYmkp/uGB6qC+bBCqVqJETzN/jlM63blcB13ViiiTtiKm38/x
	 0bzOlOg6HAYNyetfr4P6tlRk3PWuBxENHGfzTyGiHBw5IzFSZLV1sGGc9/w3enydEVFqS
	 fwKkMjzxcOnkJM1vIAKvSw2HPYQ820cYRxqB05wOWrCkRnJoxSjq3SN/bBcgb78/MVuGI
	 a3+kngLA/FzB2huwhLYJAXW78ESIjx0azDbx/wKThr4zW6oLixTKLJJYj1otQ/BADJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="x/zqiq7S";
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29AC860A3816
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 15:44:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29AC860A3816
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=x/zqiq7S
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c5336a723adso144701366b.2
        for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 07:44:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797349471; x=1797954271; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7QR4uxRdLOMu+QHIaYntREjWFu8OGBMPIWmZaM078Ok=;
        b=x/zqiq7SiKBIGtMgEEKyhuKJiNeT78Lxd46+oMAdPTgOzTWsa2XeUofgLONQ+HLxqG
         YGBDEBh82D5l7vWXs77NBc0JP8ozm2+0/SuLacZhTfUuh5zByBLbXEn1HWbi5nnse4sp
         iB+DHnYTJs1eQUnOijul2PCM9OLMmSYH8XFE4pTo9F1Xn7gWlmFJCEcH3asEcug3o1sL
         w0vPH1Ocm+JjWo93SUbmaRP4h66VpfPnNIRotpFpLDQP/nAOB8f29PY3/tV6SO3E3MRx
         QUyCdfa4gIc5ZwJ4ZlqMrXjooNOwLS09MOTo01oEGlI4FN2KRB3J9K/3tZFnrOqbZhDK
         WzTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349471; x=1797954271;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7QR4uxRdLOMu+QHIaYntREjWFu8OGBMPIWmZaM078Ok=;
        b=oI5ySjzUGF+CsNLHa77uGKAXVb4uSPQ9UWdluJCeOnqaYhai+tZPEvapW2GJj6ZDeI
         HDSVSUMwelu2O6uKPviKaVGgxguE7W5sNzWSz/jinsuD8089AXHNY3IbB3+BFSi4Nfk0
         fV0O8MtFBtX8MY5JwfR9EBEomQsgcMsEKWlLLqRAjqYfVPRH/etXXAChhM6YIJlptKpp
         zaonVd0+pjl8EXC6C1u5dwoFmIb5Bk0KmMoxfyY0njexCDC+zYvcS/5M3uo6r35xw83g
         ii+Psei5ZessAIU6QcbwIuaGvnGAMSFEe6oRL5Cwv2vknmyCOQhDZ74mwkkwNXqRlHfn
         o3CQ==
X-Forwarded-Encrypted: i=1; AL+hErHFsMtWUgTVMORSB1zss1EE4jtz71Gu1XcW3388wwCyd4FamCf59L841JlrDtKnldBT+G8=@lists.linux.dev
X-Gm-Message-State: AB4q+uH1dID/RvFKCgszXSgSGdHJB4q/4SryYRLeTCibInMllVGnexXx
	ORYI2wO0TblERNOA9RNNKG/sqCvWAWB5NbLDmBYo6nLPcYOHxZaen12cg0S19aJHqeg=
X-Gm-Gg: AZFdTZeKf+zV7uaEm4I9GKWo3rM24p4/9YK4fqexnoWyoFQZOMPYVJ9gbcVYlwxXK7a
	MCr1ojU932qjTyQLUYXyXCz6KzZR7eef3zDhCfU9SaTJeClAIecHMFVU07JzMMTbNv9rfshMipd
	iorcVmgNjNp5mXxUagKVMFt+z3NMRM3hhuNGIZfEGAd/YPHXUOG+pHPxQff9D0TsAafQf3wBHj7
	DntbanJ+SlO80hHH5hvp3M6ag+fO/JXu67uS5Rj2G8tK1zhP39OtQJF+XcfhsF5SvyQ1JeJZxit
	JMX8yAomKhTT2qaAZK3hKuWKSWRyKyKjzEW1oJzRxf8m812GPM8IZQqCXts5BktLR7MJNGrfG0/
	yNsLnMVRVbMuR87xgUAwCB7KY1TXNdFKn++ocxI7HnrOSkLgaLriKVSXCExrlEujPq9kr1b9hh8
	h2W564qR7MS6ixqNxIRkGOo7JHw/lJvJGDFrEPqLAzfTMxn3ww9S2wnGrwdSqXm6NLLOkTsVh4t
	NRw7BYYWTRTNkpP9ELG9Z+gzjHK1zHTsMeBTydLdxPhDl4LhkNqzICG1lpWB6j1B3haGE9+GIq9
	4f9EBtFflqF/WjSHhWM2yDk1GLDDul3egot2aTAjawPriefFuwH2ToI07NG9uqepsY5Dqdu88s/
	BcKkF3MKui3m5PEqo4yNZY6H73K2F3rTRnbLOAGQA
X-Received: by 2002:a17:906:4796:b0:c52:1b7a:5e5a with SMTP id a640c23a62f3a-c564afe44c2mr236104966b.5.1797349471551;
        Tue, 15 Dec 2026 07:44:31 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783eeccsm74907666b.39.2026.12.15.07.44.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:44:31 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 15:44:21 +0000
Subject: [PATCH 11/11] arm64: dts: exynos: gs101-raven: add power meter and
 hwmon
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
Message-Id: <20261215-s2mpg1x-odpm-v1-11-4e28d6b77caf@linaro.org>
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
2.56.1.987.g2ec0ab4260-goog

