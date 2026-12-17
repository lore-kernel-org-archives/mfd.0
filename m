Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546849;
	b=BdHkzOr+nas1QbAft1LPcqLtiBdNJH+hN3CAzEFnF66eeUv/W86la4maC4N4PkZFYCiA
	 fCrTxq+1RJ3paYaEGdd1q40ZqMfRxvUKK7AVYo1Knyjhgj6/DqPpy55PVAOS1gMSXKjbu
	 zANTmtxuPevU+rjH1gVLmQ3ljsO/eNzVkhWKM3Z9yyOUfAZQAvJia4wVBHc88heJUXIOn
	 VLaS80INY7J07/PQ7UZ3h8XvfxGhGfwRJHYVLZ1CHmPQP0cb1BjLrOOvWDIsAkkTxg4HP
	 wBlo8y3YKow6hiijBhnN7ssHQ6SQMuWBceiNz2UyQTGnyNbatA6O9/lDVa+QmJR+N4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546849;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=fI6MBUSalyXrnCV//QOeUI/MW694bt0UxIwlqqPVKQM=;
	b=VUKisCulbKpRc5IJdn62m2wgKTkca3k3ukLGq95NTeVWofNpLfwX8B33g+1hpkupzHV5
	 GFYK50GRSSSwoEIJDYoyMKI/rh9aS/+fSDbsn9KqsDSuCXtEaAgsLWLF9ljcqT8gZyrnQ
	 iIZTR1ByyfWWIysdhpNb9KiHMzpjtqfRO0vdvO+9swD+n7P6Gym/zgonbrxpr3W2c133h
	 EdCSUGjgff5FZ/2wH7bBou1KpmpmLGdle6L3Z+N6zvLMBO9ycnOkniLcGhUcUcmB3fVWR
	 qF3yMTLpJhaOKW3t5rsU9Q5ljeREWPt38Me8bNul4LcDWgNRxmXYDSLOsu+0AgbzZMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BH4WADuj;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51C78606A680
	for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 22:34:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51C78606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BH4WADuj
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c5588e01920so16637466b.0
        for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 14:34:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546848; x=1798151648; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fI6MBUSalyXrnCV//QOeUI/MW694bt0UxIwlqqPVKQM=;
        b=BH4WADujzDT7uIrHBtjHQ22HWmTeK3iMTZ5fUJkgmqD5LF9B1Lb3pUBHfGleXfCXs0
         7CYBruGfET+6K7bIS/CR8TNJ2ljtMcZqUVtwhxQxSePY8CBRv66/q/6RXw2ojWVfylKj
         PfCYv6owIIKu752DIGFtcJ+ZskM8J4/+CA2lC8RWGdDTkPcaIKOsI37AZAls7Ox+iJsZ
         j4Njr3x81I1NEGWyp109kUwBk8AHCT6lCXLRHAg2Q/JeVXZBjeDF1adiy2iZ/pz/B6AC
         w2hmMNXTq0S5Fk1Xi+nnYe5OURMV1y9r26Da933fJnCxAfxHSRq5KwkFS05/GGKk7agH
         rCow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546848; x=1798151648;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fI6MBUSalyXrnCV//QOeUI/MW694bt0UxIwlqqPVKQM=;
        b=TVl82dOXLRF/cFLfwVv7pUVR9X4pCXjsfY4i/cD0RmKovDDFPnZ7jxVm/ShaaAylh9
         XWPsCMAYJ9CYjWhA5/JsOB4R5knY0I2Q3qzo9RRTYp7I/zIqCwcNqluMz5bV2lQKPKev
         r7fQBQnitkoqg3BZ3opUN0fbUR0WolFlXuwEKTM/DZNqM1emCXrSgWSijAjPJnvVXhsu
         UEr+hI9hW5OVsp3yHc+NQwb7Whb0Zptr7kzcuuMoRh2fuuEGwcmtv1D1kxG3F9nEXEaP
         FAJfhbZum9I2SWDADoie1trqcnSgRbFmMCqomdPYz0ch2+eR4Jg/K3yHogBSjpCrHYRU
         2/xQ==
X-Forwarded-Encrypted: i=1; AL+hErHKOcF2mxNIOztXCg4isVPM0zjme+cRsChz6Tcuqi6lCY3CTj+IQeS3ef3z1vp7dRQu7qU=@lists.linux.dev
X-Gm-Message-State: AB4q+uFCncUnljx35uJLMWRGYah5UaTXbjfzUD4t43EU/2FaQkV00QVN
	W82VovUVvnTmyM/TSVAfgicAXMwdwvet7uv0e+8spxB229OQIebCJ8B8tBfh0NUJwms=
X-Gm-Gg: AZFdTZcKp3ImarL2zzj0qYVzUmbgboUZrniUBu1sy2+tzP13OC8Jl99evzSzXfZ67ju
	0ys4YZ74co6bAkD14Wvmi8Sq2MOkj55+uQ8U0i1Jb9GcHd3+aewjRNyswvK192SUQWvOzT/BzQl
	ZYLi+TAY+vDX2mC5ghVfH73usk1kO1Ho/xMNoltThy/GCiac4/Z78BkX9WXu/z/nqn1XGUn7YVa
	3PoVv4oQUD/yHxxdCgYIPJFWtVP0v6ZgU6a8QRnCawODUFRUhZBp3jW36SH1gC50rvsCwqcCWRf
	X7RwDcuMn5KtqOBoWLgo1HwF0U54wq0lGNRB9Rx3DchsAaCnSv4F13oexZTmtqoaTqUaeu/PzqU
	bCIx3oZnDmAmp4k6im+37TNdq0BBtJRYB0267Spzl8jzh1gvIQdD1+uSyQH8zPE+E0rBiF1fgGs
	46sV4AxlU+0ESPZR/l3PM267wkwBd+EJkhrq6aZIpTu9vtLCxlfCMu8bAFnmVguuj1eYCDCkCDv
	TH6jCY44Nl70TO074K4e5h+0wZ60oY2YMDmxlvvLvKNLTvuY3DOCXiGfUA3q+bSVifBtOss2Hj7
	SwIwcoOO3KxK0kLo6jAnQGfs8hLaodjAeD0bCOl64KS6TLYugXB2ohH/ekxlo3ssG3KcretCSnR
	O3fM6aN3yPQ532HfaN5LFrxEehqwzTfls6xpYTiA=
X-Received: by 2002:a17:907:7291:b0:c55:a2bc:f847 with SMTP id a640c23a62f3a-c56a3071b53mr254688666b.0.1797546847989;
        Thu, 17 Dec 2026 14:34:07 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:07 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 22:34:03 +0000
Subject: [PATCH v2 02/18] dt-bindings: mfd: samsung,s2mpg10-pmic: Add meter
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
Message-Id: <20261217-s2mpg1x-odpm-v2-2-662d53412758@linaro.org>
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
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.15.2

The Samsung S2MPG10 PMIC includes a power meter, covered by the
samsung,s2mpg10-meter binding.

Add the power-monitor child node and extend the example.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 .../bindings/mfd/samsung,s2mpg10-pmic.yaml         | 29 ++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/Documentation/devicetree/bindings/mfd/samsung,s2mpg10-pmic.yaml b/Documentation/devicetree/bindings/mfd/samsung,s2mpg10-pmic.yaml
index 0ea1a440b983..7c1815c64063 100644
--- a/Documentation/devicetree/bindings/mfd/samsung,s2mpg10-pmic.yaml
+++ b/Documentation/devicetree/bindings/mfd/samsung,s2mpg10-pmic.yaml
@@ -30,6 +30,16 @@ properties:
   interrupts:
     maxItems: 1
 
+  power-monitor:
+    type: object
+    $ref: /schemas/iio/adc/samsung,s2mpg10-meter.yaml
+    description:
+      Child node describing the power meter.
+
+    properties:
+      compatible:
+        const: samsung,s2mpg10-meter
+
   regulators:
     type: object
     $ref: /schemas/regulator/samsung,s2mpg10-regulator.yaml
@@ -76,6 +86,7 @@ additionalProperties: false
 examples:
   - |
     #include <dt-bindings/gpio/gpio.h>
+    #include <dt-bindings/iio/adc/samsung,s2mpg10-meter.h>
     #include <dt-bindings/interrupt-controller/irq.h>
     #include <dt-bindings/regulator/samsung,s2mpg10-regulator.h>
 
@@ -95,6 +106,24 @@ examples:
             clock-output-names = "rtc32k_ap", "peri32k1", "peri32k2";
         };
 
+        power-monitor {
+            compatible = "samsung,s2mpg10-meter";
+            #address-cells = <1>;
+            #size-cells = <0>;
+            #io-channel-cells = <2>;
+
+            channel@2 {
+                reg = <S2MPG10_METER_EXT2>;
+                label = "vsys_pwr_modem";
+                shunt-resistor-micro-ohms = <5000>;
+            };
+
+            channel@b {
+                reg = <S2MPG10_METER_BUCK8>;
+                label = "vdd_mif";
+            };
+        };
+
         regulators {
             buck8m {
                 regulator-name = "vdd_mif";

-- 
2.98.0.rc1.299.g237ac43ce3-goog

