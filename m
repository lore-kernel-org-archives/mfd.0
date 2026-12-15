Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343956;
	b=qPMe7CFQ4ZGr6Dpd6xr1B7uC+OkQhhIrKN6t3wUAGmPFDs5LHgr3J8LitOlNTKugPHGJ
	 79h0HsEDG+NFWngrML3NC3nkFaRQb4flri3d4I6KWwLAu7vwtP+o4NCYYbPKmN3VU14o5
	 nCaolAz7hncHHozdYePd639JF9P5vPPLLYehbN+uPAwwTBpTzXigR7wi4ihwKfhgt2WJz
	 QcvdEEI7ldlI16TJh1W4H7seocBpjFfMTXH5YjelByOsum0jrODQTyjEn16Bllc08C28g
	 qNBipJnHScPTytwEc5Z5+vTv7zuQgT11EfJ6CvUKHN07xFCKmzpeqXaUUmHx3nWjsPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343956;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vmZ4bCV4LsBE7A0G0zyire8vheOkOXG6JjQXt5QbcAs=;
	b=XL1fPLIPcOOYxByhVLIbZMnBB1jg9Y/S7Wn58I2Nda8wkkNCAJtZUkIB7lyvjyms6T74
	 EgOZDWWGsC9vK6n7ez2E7ilgRw5kCSVZ3ZiY6nHez+lufWN5p+d8xTSsLVXZaUWs3mb4T
	 8GWBo1dNsbJgQ9qAHIqk0G7//k4vuAbNBY90i7ealViSXfVIH7nk0AbQ+Q6OSmBcVWiB7
	 QdQQic2zwo7debNDjaONVRYQ/0OsBXlHCoxK06xXyCnNejmRdrU3+JBD4Ssd/huxoVPB2
	 vBHythn4kkbltZZromHHy9O5CNjkDPD3GP9V0o93ccIAYuLr6Gyz7TuJaNT/BaesMnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bUzSonVj;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C647606A327
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 14:12:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C647606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bUzSonVj
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so595742b3a.0
        for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 06:12:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343955; x=1797948755; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vmZ4bCV4LsBE7A0G0zyire8vheOkOXG6JjQXt5QbcAs=;
        b=bUzSonVjegfGII3/GBTXgz+5eV02AmvE1f+g3vatLi/n/OD0FerC72eXKbALSC6j42
         7UvxLBCNZ2wnQdc5Z7Kx6b78nWtS3M8fbEJ4+iZSrQap/KNNx6YS4GcTGiBtZjB3Zaef
         uwkuv1j3uQDplN4dmRtgnGcjiDy4UJsgebMfQVvIjkowijR9mlyjPjhB5IKSTfOCQZRr
         qx0lItVYDERTiZHScjLgFTfSDjehEM1OKpY7vMcOsLTFXdRmfaNMATLzX6JvlMzgzukz
         Cp8Y77Dc0K5gkMfI57x8vDIcLFoNz7Mwf+7MZ8rRlXdccbmTgCqq7g3g1F6jrzs8RcNq
         1urw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343955; x=1797948755;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vmZ4bCV4LsBE7A0G0zyire8vheOkOXG6JjQXt5QbcAs=;
        b=QhnkNCRlO88gbkhA9KfDEcixF8cDsUH5QqXPle5nM1DP7MarQceNwd6mIL7WmEF6Yd
         LS8kuIcgf6hnAkDxWazURl9D84l6r1RDoPoC0tClaRTw0XAo6Kv2RSxd/79N4mO36dfm
         Z4j3YyZswknj1QdqC8qGe4L9PGYUIK00wchM0Z8st2KK2YDFSP4ifIwCJZb224gbUtub
         y7aEdCFXjpTBNJW+0qYmzkZLWtJmBJuFeehKbACOntmmmXYFHJPN9V3zLhDazKi358uT
         pXVf/AD7sKM2EvzUwhgmyyMWNrCabeoTUYbV4ZKVubdBgNaJpN8HrI81AgBf5TyrRXuE
         6yeg==
X-Forwarded-Encrypted: i=1; AL+hErGQRxO0Pf0lIYhSXr0Uj4LppJ522iOy/Ql1lBstYuTfJ6zav9mMgnn2emd8szoUu7PhqAU=@lists.linux.dev
X-Gm-Message-State: AB4q+uHnoUGRs1nhnh7avA3cxcnSKjc6VhupnycfV8D9H/+aov7F+8uh
	SdUJBMB7FB5Z472kfm7cFrT+GygVAcpvpy4I0Hm3f9+8gJEeJ7xJhPfT
X-Gm-Gg: AZFdTZdqhmKOFXyXVNy7EQB6AMCOoAxwHA5svx2LSAXkaa/LI1RGy5S9AmCwpPJu56H
	6gJhat16g/c1Em8gTNngR+b5kAjPDN7vvLodOgU8pWwuKR2ZDNi1Ss+rYxKw1AGF2lEp9MhkwmK
	KMJEiSS7fRBiae+TMkCi13eocvS7tloEEMZThD9O3QIjiSCjeZyN3PMVZb+I3rOCaQ2Yufb1iTU
	Pyrhj7+MWL29yDj1C6Dmjr06RBAykJxnLvt+D88GgbwuHqPoGxduNo7DMRquRtFcqtuz2gXUwhp
	WbQF41qqGFlE3VPvV2zqJJpz7avy19UyA0J6XVrx3DnXXs3vKFCdiCSyCWAn6Zj2mICyxeYngNf
	xDeCmXmh4MOT3k/pSlIjMw+aSWvsPoYTbL1EQ2yFrMhKdEWObMO+RmJYewZ+5zmBC23hjgZcrbJ
	0ZOgJ5V07zSv5+WCAvDvP9PVTq7CC0Z1NL0Ge/WkN5Nn4ICZ5K0u3G6WgKUQDRYhMnx+H9PP6MH
	QzRLtg3M0pVkJUbYKWB0vTqCZuw9B8exPLcnTdEV/YS2jeIlpu/pv1TW9aHT4oByK/l1oUo9mPf
	gRIzoyyo1pdG2B0pdC0fbMUfp0HKoxgo6YC3unvhxpszKb47hxeDzC3F+W6gkZCJkEzTUi+HauW
	XDw==
X-Received: by 2002:a17:90b:558b:b0:3b4:1b37:ac89 with SMTP id 98e67ed59e1d1-3b8e9fd4f9emr8135917a91.34.1797343954806;
        Tue, 15 Dec 2026 06:12:34 -0800 (PST)
Received: from arch.localdomain ([107.175.82.149])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e35153sm4522258a91.1.2026.12.15.06.12.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:12:34 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH v3 2/8] dt-bindings: mfd: bq25703a: Add Southchip SC8886/SC8886S
Date: Tue, 15 Dec 2026 22:12:03 +0800
Message-ID: <20261215141210.617139-3-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215141210.617139-1-jerrysteve1101@gmail.com>
References: <20261215141210.617139-1-jerrysteve1101@gmail.com>
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The SC8886 and SC8886S share the TI BQ25703A register map. Add their
southchip,sc8886 and southchip,sc8886s compatibles and document their
OTG voltage ranges, 3.00-20.80 V and 3.00-24.00 V respectively, which
are wider than the BQ25703A's, with separate const conditions so each
part constrains its own properties.

The generic maximum is raised to cover the wider SC8886S range. This
does not affect the other devices: every supported compatible defines
its own range explicitly in one of the conditions below.

Link: https://www.southchip.com/next/tool-file/0b4d6e2e-4867-4dde-bba7-4eb980a4929f?filename=SC8886S_datasheet_v1.2.0_en.pdf
Link: https://archive.org/details/sc-8886-s-datasheet-v-1.2.0-en/SC8886/
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 .../devicetree/bindings/mfd/ti,bq25703a.yaml  | 58 ++++++++++++++++++-
 1 file changed, 56 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/mfd/ti,bq25703a.yaml b/Documentation/devicetree/bindings/mfd/ti,bq25703a.yaml
index 607873e270b4..fe24d72b0687 100644
--- a/Documentation/devicetree/bindings/mfd/ti,bq25703a.yaml
+++ b/Documentation/devicetree/bindings/mfd/ti,bq25703a.yaml
@@ -13,6 +13,8 @@ properties:
   compatible:
     oneOf:
       - enum:
+          - southchip,sc8886
+          - southchip,sc8886s
           - ti,bq25703a
           - ti,bq25792
       - items:
@@ -61,10 +63,10 @@ properties:
             maximum: 6350000
           regulator-min-microvolt:
             minimum: 2800000
-            maximum: 22000000
+            maximum: 24000000
           regulator-max-microvolt:
             minimum: 2800000
-            maximum: 22000000
+            maximum: 24000000
           enable-gpios:
             description:
               The BQ25703 may require both a register write and a GPIO
@@ -79,6 +81,58 @@ properties:
 
 allOf:
   - $ref: /schemas/power/supply/power-supply.yaml#
+  - if:
+      properties:
+        compatible:
+          const: southchip,sc8886
+    then:
+      properties:
+        input-current-limit-microamp:
+          minimum: 50000
+          maximum: 6400000
+          default: 3300000
+        regulators:
+          properties:
+            vbus:
+              properties:
+                regulator-min-microamp:
+                  minimum: 0
+                  maximum: 6350000
+                regulator-max-microamp:
+                  minimum: 0
+                  maximum: 6350000
+                regulator-min-microvolt:
+                  minimum: 3000000
+                  maximum: 20800000
+                regulator-max-microvolt:
+                  minimum: 3000000
+                  maximum: 20800000
+  - if:
+      properties:
+        compatible:
+          const: southchip,sc8886s
+    then:
+      properties:
+        input-current-limit-microamp:
+          minimum: 50000
+          maximum: 6400000
+          default: 3300000
+        regulators:
+          properties:
+            vbus:
+              properties:
+                regulator-min-microamp:
+                  minimum: 0
+                  maximum: 6350000
+                regulator-max-microamp:
+                  minimum: 0
+                  maximum: 6350000
+                regulator-min-microvolt:
+                  minimum: 3000000
+                  maximum: 24000000
+                regulator-max-microvolt:
+                  minimum: 3000000
+                  maximum: 24000000
   - if:
       properties:
         compatible:
