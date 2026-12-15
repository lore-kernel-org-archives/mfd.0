Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349468;
	b=mjNaHBVEwE0cdugwfoOadPQqkWhO7/rxKWRel4GVRH6r70HAvZWfiZ6rGmdPz7FUnxKL
	 zikppoAQ0HFSzHaP/zNpebvQQv7pj3DyeJxV1EWCskTmDpi2AwiMRAIsGf8iGNZgM91xu
	 vNF2/ZCON8z6Cv3YpdEWUmGXMHgQW4HYayE5SlPPSLLbQujBz5Q8vn1W15iATIYECzFu5
	 GVo/VfsqTLIOfVY6xaVtMbX+9y/w1YeDmsRgJxdyR/zhLcikbxonGgmHzZkuQdZa8wFk9
	 H+SvkpwxaZAvgLGX0Q1DMx/0hVIXbbiWkKnRJkagOPAIY1qwr2ekumgqbbGfctveBoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349468;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=/86KGqokVkEGRJAuuu5IiW3937vHIjXg3saVH/lG5tk=;
	b=Jh42hLDzkIHYl/bgx4j6RhRi7OILCTvUBMff9zWSC86NkIA/Mjf0vAkwFiG5Jf2s3+oF
	 +Gl7wTODHkOIqrKR+ILcl8pUUN5NqgODyaZn53BPUVZ2SSwLGDA+CgUhHTBTbFG7pfWaz
	 DQ1V8S10rfDsBfsLggkxJppHGqbnDS2AZFC+JE96c2EUP+Qv/EXvy9U1C40a4LOOtTGpd
	 vLK3e5bBawZRQsL5bU8/HPi6hlddBgNDrYgJfxyhKKZMTVVF3b/tAUIMFhVId82N8n68q
	 mLAFoMWUTmnwh01a2gmkVsw6UwngIJOCv03nD+5eYVEFqvUENyNbwaa1RiImeUeYWWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Y55ugf4y;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B186606A688
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 15:44:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B186606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Y55ugf4y
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c55995a9ca3so121672566b.1
        for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 07:44:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797349467; x=1797954267; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/86KGqokVkEGRJAuuu5IiW3937vHIjXg3saVH/lG5tk=;
        b=Y55ugf4yYVXM98GJgmSmWNw5PFlRaYPGMSSP3LZ1WNviiGQ9wynSM2VIc61rjbQTDX
         jObF87U8ctcXpu4F96ue+tOKNGGAj3DndZbWO3GyNVoj0DSe6RormNFZexAxt8cQisut
         MqmL19ZgQsLeD2ccLYEqVWNJIMd5JBo3M6lc4I1zToBdNMTRgLsnwHDBaX8u5xZJ3Yyf
         Y03VvOvGxRkRgjyjHCo2Ip706rSFhl/xd92x0AKMoYHZM2jVi5qlfuhzq3hZ2rMKpoVO
         xHAtvHfL6j+C/LK0+qfq2j91t0Ew0jkS+RuslTDsWPxA5dCwiMeQk1UO1L2g2ZilhE0L
         OsxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349467; x=1797954267;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/86KGqokVkEGRJAuuu5IiW3937vHIjXg3saVH/lG5tk=;
        b=JEvQESCOFYUHGolhNFMbVGaUrdehitRHpnMbbeYVWOT2Le0S5StMaqj/220sOMf2YU
         dQeQH+JCWsYI4ydnqc2bRwZnaCu4J5ivICvUApF8vsnlOVyIsBHULB4N6f/aggQNAXme
         VyFfoTwM1qRpo0e5OsK7EzwOZrOwDrQduDjRxEKBnLAsnX7MU36xN1JtlI+6XpDUejqU
         /jP+xW/RWwEtB3MZ0jjtQxKp1n+Jtil5wlghbIBt54MMbuSbPOn3V8bTv3/sePHo8oqY
         ATxA234m6AeER6GAysvc/Bm+nKOMZX6UontcHDuf6L8sVVEJNmVMB1MWSMzdI608Vd5b
         U7kQ==
X-Forwarded-Encrypted: i=1; AL+hErHTrYN/Lgv5TcFNcYAYkdHbNlf+SsEzcsBenJw+S8znGCQTe57Z7e5oDgz320HqlQf2J3M=@lists.linux.dev
X-Gm-Message-State: AB4q+uEqYJIzhNuuavBhC8YO8qRcXNbHhXPVyg7amGyokoH1y+OFDZfl
	0OCYyFPe0Za9FZMWP0GlfBze2Kj/ma99I0d84BY+xCk+R0dZLuNQDL6OIZI01CmbZBo=
X-Gm-Gg: AZFdTZeWhD+MYRfdfvO0/O4A43Q07IbSnga2WqcI5XU9E3Mu9yoGcI40O/evF090sis
	/JRb3T0CMHMbvf+ThlrywHceoQY8Q5fq37V6zsAtxuqdUzBk6Aj4A6IOQOnS8Ar4wwb844y9Eeo
	nbO2UWgA8NIMC36DvfgNi7wvVSz7pQu1kXQ9oby4bNzgWmuzNlMvS0zveBTFSNlyqAnE4FEwBJu
	A1BLYogomi09mp1/VHOE01eQ9mQnXtaCgNlgDMaTJ5E9aAyAaHIAlngpmzpAmaeFvndZ6ZERqOy
	bznbneOzM1nP6WpgduPekqSEauKYQVHOWMS5LhUfIGDjgCDA/XUktwvXfoNZE5edKUA7GiDZ9eo
	WRS6V4ZF6mIi1/souCX4r1hp75+DqM4h2cQ6+UYEMn0ySJLJvRs1oZyLuFkJuNNxscHy2njrOo5
	ckIE28b5U4tjvk1izif47rNIy1dvAJ/Q6Zy4leqfTyKZSLICL1+JlzSqSJZTSfzgjbwvffJuN7D
	UrImHlybI07jFfta8Ht/Syg53xfEQHT6KPyW1yGJaYkpCGlThe9RP1+FnfP7uUxBHISly8t6pPU
	Y2qqmfr3swdSe3iZ87UBHq5hLsNtoHHOPjuh7bkZ8j72pAL7+ijaY8DRRdZP74d0pLV+/gTxbk+
	avNNoANSjZLfXov93K0tpfja2odtTTb7RwmR41YE=
X-Received: by 2002:a17:907:2d29:b0:c2e:317e:d711 with SMTP id a640c23a62f3a-c55f3971ba4mr768620966b.27.1797349466858;
        Tue, 15 Dec 2026 07:44:26 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783eeccsm74907666b.39.2026.12.15.07.44.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:44:26 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 15:44:13 +0000
Subject: [PATCH 03/11] dt-bindings: mfd: samsung,s2mpg10-pmic: Add meter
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
Message-Id: <20261215-s2mpg1x-odpm-v1-3-4e28d6b77caf@linaro.org>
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

The Samsung S2MPG10 PMIC includes a power meter, covered by the
samsung,s2mpg10-meter binding.

Add the power-monitor child node and extend the example.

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
2.56.1.987.g2ec0ab4260-goog

