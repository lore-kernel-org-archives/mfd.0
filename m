Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742124;
	b=gjJFmI9mgmKXLBCN4ZZCcHF8f7eLoWRs7Ok7+HEsGSIFZmqx4zWePSyV5pgWv06m5BPa
	 pYnA6Gbde7Y2iHseF93+KJU8G7sBFlzcKcvH4iZheczAFv6dAxCnFQzd1wM2nxdQwDZ8T
	 Tcg//x6TBdXEscpIJVvRt7P0SiVbLLHCmlQggZ7qliyOXMFhVDv1RdQ96ElKoKiwu4T6P
	 qKrMTkybTV8n0WgcVrJIIAIWF19ncZJJy3gguuygrxdmN9IHskE/N7BqSS9VxFfiPXG1o
	 itoz6FRUuwMpHdSLtWVnwWK7VMooZUhGB+mCfsfPVRZKuwwnOokubrAV69++B6oFZuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742124;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HhvsUqNaMIHQCyqdXTIjdMBdVvxVZ1AVYtpiV1/OJoE=;
	b=0+RtSJfxw17oY5Kj6tw4kMdgW1zFX9b0VxMPWTndH06WeuAZex85VAEDpaQesS5Stm2d
	 //2HYHhRI3rFnvZ/6fFlnDnqkEDRBr52jXgzIrYUi67fWiTr6Axvic4rmO7/A+APODjGO
	 j/cnfe2xD8Bg9tIywuapJ7svHOWHAvuO7NBwhOpg+gGF2PeipwgHXbFhp0pSY3Ij78lF+
	 DySpm0gpfE/JMv0D4YhBHHmSSbwgiVdPOBR6Lmu5YAzqU7ThSooYr0s+gVOvL6huRekum
	 9uG2bFlWLafO7ByKYJnxfDQhX3CU2KzKoeIVfCvvlBjcyZJfWa+Zl6vVBUR610PC6sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iP8oInq5;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3D63606A68F
	for <mfd@lists.linux.dev>; Tue,  8 Dec 2026 15:02:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3D63606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iP8oInq5
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8b4c8b51b58so2980474b3a.1
        for <mfd@lists.linux.dev>; Tue, 08 Dec 2026 07:02:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796742123; x=1797346923; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HhvsUqNaMIHQCyqdXTIjdMBdVvxVZ1AVYtpiV1/OJoE=;
        b=iP8oInq5q+HOLm70kezty7aF1aIuojway40uPDHv+boxZ34bXYD0m6+1v8KQMcxSvK
         Uo4QPB3mXAR9r5w+YlUaq5IbTCxCnCv4hQQaPHP/3Uh4FlefH/MMt+KaCGOedgrazoaE
         JDuq2SH13zDM2hH5tJ2bc4/L55joQz5ni4cQlvOZXYJ8m+vA2iwmJYvKq4AOc61Y9j2R
         SbHuS2vwu5GxwHNsTU2DU8/I0gdgu3BDUFYg3lsSIhdWcAdtVBxo8xNBkleSYKQlguQ+
         Q9Y+eDWbgRIOMoDqDs6mQtUK6UOUkSBomywvK0TJd6mCwPrmznwC1t0+2Jh2H0AMvDwg
         jO1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796742123; x=1797346923;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HhvsUqNaMIHQCyqdXTIjdMBdVvxVZ1AVYtpiV1/OJoE=;
        b=D/5UKG8c6Cgi+xhleHjNVTWRO0RcLZdqg+xey6ruLXKyDy8ujG3aVq+rUftg3mv2zK
         iH5YCPBOf3Wx+VMJSdka0HVC0lF3X4xKdONvcmrYWMUdAzmCqz5hw6Kt0bJrSlnMw3q4
         WgON6vYdW9A09vYeBIR2RiY6MUwFFddyBA9zfrtV8ka/6+LO2bJQjGy1PeQ4DEtTNfB/
         Y2Ge9suYTyJNfjg8q2h937YTE1yC+8iEgGYgc0tqwrvG3zWf/rquRw1Vb5jW5fz9LeQn
         19ivAFTxxmdReq4GAoH0AXmbZVeuWpOIvKvGvAqzGKdjb1KDWSn8ant1dw/8PqWAoxC/
         g5sg==
X-Gm-Message-State: APuU4Z90GzGs0QmWWcfivrdzJAQyx4H6B2dsb5rzimY+YUdtv0+Puhp0
	57Md12bCkwxZ9d4n7LdBepclKeCi9D50PXWbEObJfKAxp408cz9SBXh44dTS89nrNnk=
X-Gm-Gg: AZFdTZcOEgb3zXh38Wz2t4QuPFVUjfipjLHxu0Xw6emErBEGHP9W9epFjV+bv7RPK2O
	CfZQmHCHgeDgbhhq6q4cmA+f72W1AhrUGNSPZKMX/TNUSjVeVub5wWZNOSiu+Q5U7oeYSgZydkm
	pMR5e6OU/os+Al+jiXKEB4jK09xDqvdYBDSyyXt+KE+jF1Md6fa8utGVFQ80dDgY0prSXaDG6Dk
	5Ps31lD3RTMFtHFBW+WWsOdJ2ocdiUDVZoxOacLoWg7sH75nuw+Gcy5G+4NC3fP/bUSnAXQB3Nu
	QLRapz3s54FBK4MvEHuS61J5qJfjWK05AdxXPfABaUtlYcDrn0ODhgOeqDEL6KTLx9tfAVmoZFO
	dY0HcBkIP4gCt1WdJURoGoS5ZG5j7H+IQ0MvnpUrOlJq4Gvaeo5GSaKjqL7Kym9OuNrCmvgCDuC
	XTlgswX2JbseQNtwZf9ZRl4HTtl5yeHM5O/gTU7/Fg5oxI6IOOpHLRnWcnMxlV8veQjY6qfnWLf
	R6oqgrcXQ7R4vhU/KloGV1EkYW2QkNs9uDZLgQMQFpYORXRuXR15iSZ+7XO6bAnnE603KA7ReBN
	PdzYSkgnB6E8f0e/M+Xebzok0Edtrri+YdG7SE1lVOSp+AZhKhkNdufbefnWcvjgROd0al66AV+
	3e8fH0l3rbKZN5Hl2yRQ/J8wu8tbVQmcOZtN1PGE=
X-Received: by 2002:a05:6a00:44ce:b0:8bb:b7c1:aaf6 with SMTP id d2e1a72fcca58-8de2cb4c036mr14161382b3a.12.1796742122933;
        Tue, 08 Dec 2026 07:02:02 -0800 (PST)
Received: from arch.localdomain (ec2-18-167-237-78.ap-east-1.compute.amazonaws.com. [18.167.237.78])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de0f10994asm8117784b3a.7.2026.12.08.07.01.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:02:02 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH 2/8] dt-bindings: mfd: bq25703a: Add Southchip SC8886S
Date: Tue,  8 Dec 2026 23:01:40 +0800
Message-ID: <20261208150146.591931-3-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208150146.591931-1-jerrysteve1101@gmail.com>
References: <20261208150146.591931-1-jerrysteve1101@gmail.com>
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

The SC8886S shares the TI BQ25703A register map. Add its
southchip,sc8886s compatible and document its 3.00-24.00 V OTG voltage
range, which is wider than the BQ25703A's, with a separate const
condition so each part constrains its own properties.

Link: https://www.southchip.com/next/tool-file/0b4d6e2e-4867-4dde-bba7-4eb980a4929f?filename=SC8886S_datasheet_v1.2.0_en.pdf
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 .../devicetree/bindings/mfd/ti,bq25703a.yaml  | 31 +++++++++++++++++--
 1 file changed, 29 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/mfd/ti,bq25703a.yaml b/Documentation/devicetree/bindings/mfd/ti,bq25703a.yaml
index 607873e270b4..2324cbe81040 100644
--- a/Documentation/devicetree/bindings/mfd/ti,bq25703a.yaml
+++ b/Documentation/devicetree/bindings/mfd/ti,bq25703a.yaml
@@ -13,6 +13,7 @@ properties:
   compatible:
     oneOf:
       - enum:
+          - southchip,sc8886s
           - ti,bq25703a
           - ti,bq25792
       - items:
@@ -61,10 +62,10 @@ properties:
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
@@ -79,6 +80,32 @@ properties:
 
 allOf:
   - $ref: /schemas/power/supply/power-supply.yaml#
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
