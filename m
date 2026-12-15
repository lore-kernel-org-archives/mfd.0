Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349470;
	b=LVL3PKVS3SWGnAXwUGD8zh5Of3GRvXOuLcFVXggtXOdMnsI5qodv5QgahINXgo6hH5Ki
	 vp1PRcxo41METr8VJhSJHvyKrdHs4MK+Zobgm0np9p0YkXf5AAfcX0SJCsiCtRTSGBJpM
	 gxuiPF1VIcJ6t7hpFUjIMU5g0TE+9P94vdMWROY+CKRi3kQq1ANmng52FJeaDYvc01MYI
	 FulTdIgI+cXAD+GC0nyFN/d/ykurR1FHupqAMXCNti2qL4CbfKBkxghEO9JfbXYf0CgBc
	 Ku3DapwRHYyGpzZdrfrBHAZ8jmwIKorqpVxJIy4vnt3LRsARvA5tE6sEoUS89ruizMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=fRLbgZS2uoeK+fkl3z6lII15qrhTmC7ovw6Cnf+hp7E=;
	b=Qci9IrKgSoqKN46EVWREjBwvpu4JZbs4Ffja4chCKDePONMF4sDxWtBQS6zBsEMx4I8a
	 in2jzQBb7AP5oOzTLg5RQERSgStu890qATS95uNtnObsngsr3kU8hBunfNt66gDI6YGkR
	 98BYRKoZ0du9LXy1BQO+KwQtpOcoQBQzHPc1TN0YJCWu5cUjvcS7EnKOfu2GhLGr+Npri
	 lNnP4W4djnaDOWn7eg0mNgAYxB+3N21Ew1ONooCkJk1ZgvX/ziUWkzTWit9jdxDcu3qFA
	 dEmE+WvpwJBYdNWiM37uzL5yPBIv2hp69claKPMf5Q9NO7cmiCZUI5UbHUh2HaEQdqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ao8d5BXv;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E933B606A68A
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 15:44:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E933B606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ao8d5BXv
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c52640e8b95so158675866b.1
        for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 07:44:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797349467; x=1797954267; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fRLbgZS2uoeK+fkl3z6lII15qrhTmC7ovw6Cnf+hp7E=;
        b=ao8d5BXvoTkc8cAb7pZ1XTmnAfNQ3XJP2VxUT+AMtafX3WpJRIWQLM/wgzvQ0wexUA
         l9GLyYT4oX0yEZPYtcbEDfq+JI9FJZRLwOKeQeBDeWcERAxWRje/BbdbidABbCoUqHMl
         rVXpGcYuzdTBbsemt3kxmTeb04w0QrxT3ofm1bVUmMsQZRSHINqksRL5LtGX+55bTb9Q
         ZNziZiQpKUvt9blwQ78TUVZPCnWmPa1qxXX2n14ZGlH5nGHb9j4zWPZsYCgZhBcZi0Qu
         5Z7Zej/lAuP5IDmS/YjFxQ8Z3umcwTnnihC7Yyi7k0q549iGhU00QNUj7qyysfurz8lh
         h+Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349467; x=1797954267;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fRLbgZS2uoeK+fkl3z6lII15qrhTmC7ovw6Cnf+hp7E=;
        b=OAZ4HluewH+ISNIL7aKVPLd6128yFD9aqTnGEEZTtU8MSXfAEBuM6vyWwLmT1PlDYj
         9Aqme/h5aezR6LDhEJk9ZD53jFYkGkEymmNvtoD2E7ZymiJ8inutcukOITDgZv3bdUB5
         FBbk0OKsCkIAHMSVYH7YZaNcdawaCJQbuyM/txpxLBk8PVxawH0iGGHgGk5Xj6PrLENG
         Uvhnm651hgKoZ0xzAyl7+DxGs6rDNZHytme5wUtz+jcaBKludy+z7/KYu0LocXodxS+/
         /UU6CSeqRBQuGZaDWo6HuCzus+tROWY9HrwB2uOqduPkyHwyUe2oUuqLJx245Ba+EHvR
         OwsA==
X-Forwarded-Encrypted: i=1; AL+hErFh6wjp0S/1MrC+bRLLgufK/PdT3lVL0AAfmeyf4UsF+yD1GixHUWYLYJC00etajM7JqIg=@lists.linux.dev
X-Gm-Message-State: AB4q+uE9wbVfHjD0NMtgUiO0HqDiiutuMEPV8BEs32Hv39KSifhQ4LCW
	dGReV5SG7xhRy5YnYZxpkrdr26qTVFY0wl1COZYaiDHeguzUFAbYpME/wL/I9p5mUjI=
X-Gm-Gg: AZFdTZd6OtTux83hQPGlFtaDS8qbZJz0pMG+Ww925I70BlmuIPqgcRyGAVklPiWIlib
	xz1tMpXHy1BfHAn9HaOkZca9MFu0W/dVkwowpSrFCpZzO72Y9bSEtx+YrSKrAdW0wfO16N2nch/
	rOyVFICMsyLnp0+jYny8V4pQdX+GOZZghfQbrn2B/m7MMlUftQoi2io5xUnFxGCX5kePoJ0beZc
	OWPlT7EwB1HLCCwCmFFudg3D6h+ebKdAil//XFhfTZXZz2T927oMdmyg4BGOw9MgGB5Qh5Z1RS0
	4aASQ9WlncpNC7TUN9wh5wVcQIh6QNaevxnPUjpZuK7MVkIsANFlM04LLtVKnZKygnMQ6tk4Ehs
	1uk5h9Mz9Oeel9q2hCPe/0IDn48ejAyByLHZHbk5+nRhPR6pqWAS62FWPZgltN4zqPNBv9mfe0b
	4+A3q012dAnextx4LnKlcHuHkVPxKmCmuHUeCcZq1SwCogdeT23E7WtwzBFN2HGCiQst+GPZs7l
	Xue3UVwbzuqIUwosB8xeahvf35idvGUQl4MLVtmyVENj4i8PRCVLb4qcJRKKzRS0COeqvZVvXXi
	U/uLoRZAJjadyKetL56MlJcgcQHzSO8XXOOZJN/UUIPppy/ywMeAIbGGTLWnOGqCr4ekstX6GkJ
	MAAye+tfMKhx5BdWEfBXoa9XQig+ojQOGak//HmSf
X-Received: by 2002:a17:907:3f18:b0:c51:5589:355f with SMTP id a640c23a62f3a-c55f363fa8amr693691966b.5.1797349467393;
        Tue, 15 Dec 2026 07:44:27 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783eeccsm74907666b.39.2026.12.15.07.44.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:44:27 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 15:44:14 +0000
Subject: [PATCH 04/11] dt-bindings: mfd: samsung,s2mpg11-pmic: Add meter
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
Message-Id: <20261215-s2mpg1x-odpm-v1-4-4e28d6b77caf@linaro.org>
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

The Samsung S2MPG11 PMIC includes a power meter, covered by the
samsung,s2mpg10-meter binding.

Add the power-monitor child node and extend the example.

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
2.56.1.987.g2ec0ab4260-goog

