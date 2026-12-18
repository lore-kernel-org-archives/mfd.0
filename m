Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607262;
	b=hNuhG4/XfH1GRtmpuePscCwNbwErKTO+fge48Nbmg42B1t9u7I4bOF+U8j7QXD4YZyrQ
	 GxHtuxhnPRW55dSsZ3a/ukvZHJvYR+2KXtSzZdEUEXVoqbOG0r+v/cPkif3+lW520oMFE
	 fcsMpUdudQTn/SSj8tC4nTpr1vJXrEzeDc6O1oX/U03ih0moXn81YHMB9kk9mJvJDaGIV
	 KOhh6GFsZL1IdTPjTjfaVq2GCDBWnFyDx9l8BeRsQ3KfI9Nn4E1wve8cbPtzkpPC6M23H
	 lpKAB0/I0eCsaOqCXHf7l1LPd2VlKq0KGCk2hZ51F4RhSH0ikiXOXQ2CzXSf8WEDyIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607262;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X8bwmSuk+nAEODK0KtpML16rvnocoZ0ZBjGxD8bys9E=;
	b=MyeHdp8HPEBWQBFm/+7dzskhcq6EcZUoABJKtMBYpRuXfREk+2xWMzs5g9gN7CH1yoUr
	 1qYLCdzLjGxUAd8KRRnrbH9J3E5g/JDN+vunQd9bQMTI0+ZwNQRD5QHvl0muMPggkjOOw
	 d1LFWuMci8ec94yXcW55JEF2L4PV0sZckK2DhQjn2lPjrCZOPDGvCFFZrjhkIXKqoMY5N
	 z5+qaj3plI6HqpEQQ9rlQF+D+PzLs6J3cuOK7GZp5ESRQW6tVkSgvNTVdPL7Dl8J3OLt1
	 kL3pxr8Ejcs1AH5IkErxa+SXU7YehGZTdrmmBuOJEAk9Ju4Z2JsXFmlsgwlfQ6ROtyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ljcSjKXr;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8733E606A69C
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 15:20:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8733E606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ljcSjKXr
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f47a86637fso11770985ad.1
        for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 07:20:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797607249; x=1798212049; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X8bwmSuk+nAEODK0KtpML16rvnocoZ0ZBjGxD8bys9E=;
        b=ljcSjKXrqpaQiUAJbS53uvBnqY/2BCHdz1xxy4ZkwDUVwcqxbQU8GXrYtKEhXGfqzo
         axmQzgI9KHDSJM7nDqQiF6hwEhp2F18b7mB+5C7+d+Hokk8vUH1SwtOytDNMXCmIeL/S
         BffE94WpyyiAFF97eYFyPvQA0IXeK1v5N3LHIjd4h1MX24AX6t2Gh0nFnxgKKBEKw6bo
         FX+gIJch6GPatAFB13KekLcAPLp3b1GfURFRUY1RMXvjUC+coYhtsTbt9kT3dJst/xnx
         f1F+sZm8rVxut4e1ymJTvlsW1FLi1sobh5Lzw/2ZqOojU7mqEuEmOyzpg6cyRqdi8Mgv
         gbEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607249; x=1798212049;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X8bwmSuk+nAEODK0KtpML16rvnocoZ0ZBjGxD8bys9E=;
        b=NN1kCVKg9SWgmA4prpZvuj7BcQBcZYW2P9VcP1gupb2Gy2Iw0+l5KxgEi0UU8VEKnQ
         M6Br1mUGw6lRnPwSEGS8VIlSYHKMOO3APM5Yum0+JHO00KIdfOEzWrRy7Ho9ZARkpuZ/
         zYadbVXWbLOqNSU9v0G5mxam1SVQPf4aEGdD+fgRiU1FacMSQQ6PyCwqnU/MYfpFc1QU
         W1COLcGkQRgMdoLxNFIyVlJBBRZPhVh3FyITdWyf398/wexTgAZBJHUdtuJonmU+Oqqt
         wTt+r2ciRi+/jXVu5BKxpcHJ1ugQl4DsrCRwajyhSA1z6ouN46ze2pH6uPGVD9od8CuA
         mWTA==
X-Forwarded-Encrypted: i=1; AL+hErFvbC3Tu4dddeJKRJZ/T4Oi0TqkC4v50bFhI4dmuVExLlZitFTC/u9U2sd0oFrF2+lJ22I=@lists.linux.dev
X-Gm-Message-State: AB4q+uFb6tMDq0fAni94caXooVVssy12lKBhHheuyK7pxQE7S02+4ckw
	L9rmEodeaTiKblDywEk9Fkm3l5123KTxah3Nvu+2AZGPR/IpZGEaZZGL
X-Gm-Gg: AZFdTZd3x3JX75rlT2WRighRlW3ar3plTCIBOnwuS2sIeZcV3xGsEkn7U4wmhg0Dly6
	n5zIQwlMY9wOND3Hm4CNJgLfSxnbauRzmXbVzpE2wIEfgtM+Phchg53kHfWfdnylR3UMV1TOpEe
	1Q4PpjjF2R3Vt759YF8bhSXIwZ6avQnLzt4YXYFvRWNsvfFu8ULv9373fQUBMYKaCce4oLeMd1X
	niGCtzofWtzA0f7nMadXpaHlRJch5aT6N88PKqfxZmCW5KWnC9OuX2BQ4H+zUrMq0F3eUstBE5W
	b/PjJcUY9KfqabmCEPfmf1fBHfdVmhezcXgwohE7jnePExmkDreD40TrDdT0SjBUPD1O4VdLRCz
	Rw+OvKQG10I/VzACI4/V36Yb4UnSMIEEfhf8l87LJ5FABg2lZfPWf/gojyzVUhgR2ZBNjAFJyFY
	/73tXWCXRz47bpSTwECSd2kWy+w822DZ1IqKffiSW2JGCXhQrO6F81336oqwsos2K7f2B6vLZRT
	w562dM1Y+v1r8pTsuolHAVAxePStL2/wpvcN1CAGL2FcGcN5XcCHwoym+Wcu8QNrOa/MsD0Ir82
	/SoQf25oanDKlMoaFR1u7B5O4MDJHur1GwE0bkL3YYC+xpLVL1rC77T37RlhC7tIyM4yZk9JCEj
	w8t0VZAzVH2ZR98erVh9RZ6HsT0LTBBCICdihXF8MAoYJYvVnWry3cwYOGXfN3JUNWVhDQ/1FQ5
	c=
X-Received: by 2002:a17:903:3805:b0:2e9:6b5b:3db6 with SMTP id d9443c01a7336-2f548a2ed46mr52526315ad.30.1797607248837;
        Fri, 18 Dec 2026 07:20:48 -0800 (PST)
Received: from arch.localdomain (ec2-44-229-123-55.us-west-2.compute.amazonaws.com. [44.229.123.55])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm99931605ad.39.2026.12.18.07.20.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:20:48 -0800 (PST)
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
	Jun Yan <jerrysteve1101@gmail.com>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v4 2/8] dt-bindings: mfd: bq25703a: Add Southchip SC8886/SC8886S
Date: Fri, 18 Dec 2026 23:20:16 +0800
Message-ID: <20261218152022.13561-3-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218152022.13561-1-jerrysteve1101@gmail.com>
References: <20261218152022.13561-1-jerrysteve1101@gmail.com>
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
Acked-by: Conor Dooley <conor.dooley@microchip.com>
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
