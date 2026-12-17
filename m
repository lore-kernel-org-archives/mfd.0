Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546850;
	b=UJECTR2QWikECtJNDC3/Yxf6SNwKSHy+c6mDybmQcZTr422brxpSNojA/ZVFOe+wX0o1
	 2j4qwaXR9CqZHf7tDK/71YOHF85UEIla5U9mHilLQ1k/VvzGLR8tyLTOwqqSXDfr9zLeZ
	 /IvNGDeYtkZshjQwm6VrcouCEL2WmyexGXDA9KFgiSuIcH8/31NrZ1nPbx9XnElcreMVI
	 Qn9tagoIT2+KymxTxqN3JzrI+LV1T+7hqgwL1sgNqrHaLcIHQTJAKE6Zzdz6F6lA1KIV1
	 phBJTA98UW9dP0Nh492BrdbB65ctflSVK3JbVnCmqZ+oVBpIO0znZR9S0+PdwPGLmrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=iJFMhT6EX/6Fu7yf8X6MiAu8cuov6/RPU/9Q3Jhu9Jw=;
	b=CfxAJxolzBqbQOF1RDeYPvXt8VY8ZyqSeCAajvGF69SZlOb75xoRO5WEFii5uyJV5aLP
	 /NhcLvd9jIi5IhXXZR+isneHypk/Gm+G9fMQzhlyt9UwbaXvqwx5Fp0tFnG6VPNfzpZrn
	 1f1/samk0ko4NpPuRt6u4NTC2fgEOUyNqgTgCJzcaX1TE+5pIzzvHILmd2RfT1k6O5wef
	 SPqr/UjuILjYw/t2aceIcpWC6EqVICflH3tnwWebIpHhR2lsoX+7kKHM+o2SvbZh1494p
	 Wwawjrw4oNz9Y0eD9cvRW04CRCit1jnMe922MaBm81vYB7roMyjvVDJh2qcdSE+ZfzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JajhIu8I;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF649606A688
	for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 22:34:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF649606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JajhIu8I
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c526cd606f0so206966466b.3
        for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 14:34:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546848; x=1798151648; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iJFMhT6EX/6Fu7yf8X6MiAu8cuov6/RPU/9Q3Jhu9Jw=;
        b=JajhIu8IXJLUO0I2fJYZdO2eQc4fG14lfJ5OZ3aZ7Jk5CT7EHe7mBL9Jd/8/1SZ6tc
         8jJkYqPWcz5Q6+rhSPLFYCCzEbczlXOD3TCCeOZwpEzuqKC94drCAP/ED6jKCoS+ebBO
         ZarxakWCuaj1a+4PHKl3ZmUu/Kb1c/9z/wC5R3AVRRQbCnHlp442JP8goLcSygLqodI4
         fDBh3o5byD3bU2o2cHOF999KFc5/xS/Kit3l95pu0o9VaSrVZkQikSKdcPrznLWL/39+
         c2sDX6eOY1gh4yR+X8pcVZPMPzJwxLVEPke8zhGXlf5wi3tKxJfwjrBo72Cl5xYr+a/B
         vypQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546848; x=1798151648;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iJFMhT6EX/6Fu7yf8X6MiAu8cuov6/RPU/9Q3Jhu9Jw=;
        b=Bx12migvgiB5Qb3qyH7yFVAjyAt4D9glqU/+FE9tMw6fZ709QTob64UPxyrpYbcuHy
         5NdflXxweXN6HBrJU4fn02eifmAauBFP+DTM9j5tgGRspwufbgs+bZKaBau/WptUnYcZ
         OD+smr3ELQhhSENGAOtm2f0bBrSVAgOxcm471zHLyGwprSUfEt/sb2rzZw+Kg7Uj09tZ
         wjAd1aebavRdIEU3Do/XSrKzafNrUJbQjIZJsKw61F2r2VCMFQ39D6Ms4dkEpXuchLWD
         QoSIeyOQL05IO/5hAQruX+3H2hmlSigephmJx2n5B82c9L0PEMcQl+YCpj0d8RpNA+6O
         geIA==
X-Forwarded-Encrypted: i=1; AL+hErFon+o/+Jy5kU8gwKndUoje8ykxunPRHyndJ2nYOL1E0Pe8WQvPmiLxS7vBrQ1IBvVRMH4=@lists.linux.dev
X-Gm-Message-State: AB4q+uHrzC/Pan3NhKUjFULKXDwB82BbGjosvMxTeW1O/JcJfgRCZsqh
	sXspDIpqt9wik8Z5jXd+t/CBqAUHX+btPH2YYsYuYtcHtH5twL1fuDc+xvCr4GgUY8c=
X-Gm-Gg: AZFdTZfctS0g06iiY61YksS3264Kb/+0qrfDlzC7uurYiW5D4WadPjLOv8typKnLKLh
	+SLUgng6kK1npKCWLvhkcqaCE+6HJU+poW4NxbxTSNB0Ff/9zHT5eHH4solqeR4KjxRYHMRj1Iz
	NBerogiRvCdVk/3knpEOrfm9ihzcU8+3xbrBJx6C6kNF50ue88LVeDDCPJF8ILb8RRK6opJupYu
	Q83wGivQeWvsQxAN6GWlb+OBI5Lth7aykHb7zPdFAH9jG/dJHJ3WwK29UTljEuazw94jdX/8ZcF
	uUxFFgywz28X4kQRn8sKmxB7p5bo06H0gxzjFkOVejxFztDSe98FQ8fsggB5VyVp8SCNqiln6qU
	bY0kthY0Kltn+2f/H8Eg2mEETJ3cNVFZqMouDYBjqwHuCyiZsngTFskHqIHCpboKH+QibnDL8lN
	l0R/6GxAnPq+W2GeqltOIte/EBWmO9LYPWFrdeVzTVp5eqBQLRND/Y8sF2GT0UFSi8nIONK1xNi
	M+4n2UI7R5FAYFmKFpddUjoSbHTDIMhyshv5qMaDHqFjWk5xwmtU4aE2A1ex/ZL5Q4Ub6lfsiMc
	O58vK4u5XDbBKooTna8sn/M60qAfEKAXsL/IL2t91Pt+M8i+2d6EM7l8PJ1DufvCGin2CCGuJFa
	7Ex360lJa4t2PDwRZVxVAX8edsMK/u56n3VFBwB8=
X-Received: by 2002:a17:907:9344:b0:c55:8b4f:6245 with SMTP id a640c23a62f3a-c56a3789da0mr227986066b.49.1797546848454;
        Thu, 17 Dec 2026 14:34:08 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:08 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 22:34:04 +0000
Subject: [PATCH v2 03/18] dt-bindings: mfd: samsung,s2mpg11-pmic: Add meter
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
Message-Id: <20261217-s2mpg1x-odpm-v2-3-662d53412758@linaro.org>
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

The Samsung S2MPG11 PMIC includes a power meter, covered by the
samsung,s2mpg10-meter binding.

Add the power-monitor child node and extend the example.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 .../bindings/mfd/samsung,s2mpg11-pmic.yaml         | 29 ++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/Documentation/devicetree/bindings/mfd/samsung,s2mpg11-pmic.yaml b/Documentation/devicetree/bindings/mfd/samsung,s2mpg11-pmic.yaml
index 62cedbbd9d8c..625b01ceaa9f 100644
--- a/Documentation/devicetree/bindings/mfd/samsung,s2mpg11-pmic.yaml
+++ b/Documentation/devicetree/bindings/mfd/samsung,s2mpg11-pmic.yaml
@@ -25,6 +25,16 @@ properties:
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
+        const: samsung,s2mpg11-meter
+
   regulators:
     type: object
     $ref: /schemas/regulator/samsung,s2mpg11-regulator.yaml
@@ -64,6 +74,7 @@ additionalProperties: false
 examples:
   - |
     #include <dt-bindings/gpio/gpio.h>
+    #include <dt-bindings/iio/adc/samsung,s2mpg10-meter.h>
     #include <dt-bindings/interrupt-controller/irq.h>
     #include <dt-bindings/regulator/samsung,s2mpg10-regulator.h>
 
@@ -77,6 +88,24 @@ examples:
         vinl1s-supply = <&buck8m>;
         vinl2s-supply = <&buck6s>;
 
+        power-monitor {
+            compatible = "samsung,s2mpg11-meter";
+            #address-cells = <1>;
+            #size-cells = <0>;
+            #io-channel-cells = <2>;
+
+            channel@1 {
+                reg = <S2MPG10_METER_EXT1>;
+                label = "vsys_pwr_display";
+                shunt-resistor-micro-ohms = <10000>;
+            };
+
+            channel@10 {
+                reg = <S2MPG10_METER_BUCKBOOST>;
+                label = "buckboost";
+            };
+        };
+
         regulators {
             buckd {
                 regulator-name = "vcc_ufs";

-- 
2.98.0.rc1.299.g237ac43ce3-goog

