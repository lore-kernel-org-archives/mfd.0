Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704849;
	b=zlftMjbrHv7YjL4eLUCgfdoWPlQY2UTBj9RN5kSpQO85Ux1KryIp6gc53lHULHClM6yJ
	 +Juu/fAn7XSU0f7EJVbi0VJRDYa3XKDj9Wuctk7oqe3sIO3uKIv3P4q1Amt6+S4eL0Cbl
	 G+T6FFRMWWLXJ5fTXaqa15y1hK4kJ0iumE9Bora6cuLnDladopSF0IibFvJOkEIxFOvFJ
	 cWDO8v2B3hiWTuNnETRZNOZCTX0qWQI6tLBD0r2FA/aFOxI1Js9Ngw/hDoCT2IaHEdGNv
	 juEvhOjvmm/xyMvte7hbH57QGl90vDF0EswO3ujT8lFpmBxwh1QUnsCzrJGWudG2G8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704849;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=X1tRbfXf+I13YJ4/UjnJu65KDROTqEts6levmeSJuLY=;
	b=PIhzEDISm52eohGWnMW5cspbK1lS5wLjtEjXshbosZPVYtatea1XYkL79NxlAFD8IKoO
	 CblISC05pIevdapXjJY4U+s/PhWeeO4SFFIGaR/dsYQj+RqEvrimSblo9dXI5eTRacbge
	 tjbp4d0IvPa7o30CpmfbDEmuBbb+11MTgq0XP+P0ujfeBB8lunpy2QCwCECx9ytyhTfsT
	 /c06YU23yPETq8XIyBTd9Ij89u/+yhud18HT52q6MiXjgW5oQGu2RwhbFB+ANpuyEHx/4
	 Ygi15SEv7SL/rIbsL1e+knRTdNzqTu6N5ZYCIBKjkyDTZPCmFLZvKplaP/3w13tZlTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=oDznBrFN;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36C36606A691
	for <mfd@lists.linux.dev>; Thu, 31 Dec 2026 08:14:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36C36606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=oDznBrFN
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6c30ea07359so11082364a12.2
        for <mfd@lists.linux.dev>; Thu, 31 Dec 2026 00:14:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1798704847; x=1799309647; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X1tRbfXf+I13YJ4/UjnJu65KDROTqEts6levmeSJuLY=;
        b=oDznBrFNnBTseI2c0jtGSr/WL4a5pLp+BaeSP+TdFe/IeGcbtLgUgHWJeOd9NMrzV9
         4scveQj0G26i2OKodxP9lBqqJbCsQeA3vm5fLnSivAVWEqdsynYzz6lqWBI+CtD8v0qn
         jKIVNlE+v3NX111NkPCe2lcgKhABBY04DyDZL3g783LYIJRIudDa1fJdCQDouiLEw4Z3
         qzf5wktzdLT10X+jPlrUhrYh3hKZbt6L4k2yonuTysdkVgj3zFyZwQO+xzHcTUjGDwuI
         cS36/o/mW4GUD+so7q+Ya7LVI6QQQH+Sy9xwbtrxBFUIQTBxzzw3U05VjQpHwPqqu49d
         sGsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798704847; x=1799309647;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X1tRbfXf+I13YJ4/UjnJu65KDROTqEts6levmeSJuLY=;
        b=kNnnyD0oUrsjjhcXr5Gi8X/eGHFlLmQ0v4xVdYSkbPAlZOqgDV2PCBlbAc8hGBJOF8
         FZf1yXJ3H0wYvwtwTonf+sDUzDPWJhPQhtAZHJ+HCKGC1RTm7AbXtESizVgSROTNpwbf
         z7ZvXaq9/BNeyDihmDjzqMvQuLhCE5H+znjdpyqiBxstwU8meuWoQ03x9eA1ELliQj+H
         IVK30FrZcklQwmqKd0Z2C4b3MSawZGsmmrxp/cDEbbXrJ+tqbAEqPdb0ZemYPNNPbmcb
         /AfwpjtcGFQsTz1gnkhLVIqhhR5YMyxwN79rPpQw4byTeycVjlqDcwYBjXG49jLjyT/p
         AT3A==
X-Forwarded-Encrypted: i=1; AL+hErFDomn+mIIPPRHH2cqW/JvreL9hGzKCqoVh5H9sLdjLnpa7xdQewjbfNISRfj1iPSnELko=@lists.linux.dev
X-Gm-Message-State: AB4q+uFFmot1zr6wEMrk+AizZ4IUVUbXga+tQG6TjZEmUB2ljlLkcSI/
	A7od/568EKbpQ5jdURQ8lsYJHDfMhoGI/r2l/sMBG6U4wCxMSWCy43jhUdwvx1wI/ho=
X-Gm-Gg: AZFdTZfSXftGSiSgfeO/gleWu2zYIBjuczzVvVIITC3ZGfiwc3k1pBV8JfZIekms9gw
	o71sfQdZMjRXQzkAuZreEfQbz0NutoVO+yoJTddWRcHhSxV8mV89jGMvB8dfZfL/DOJLZfdl+cU
	M1NwXcpQEs+GA4fuuX9MvDWZIklIAlvnY5G53QFpmPTyqpHiKtxVR10X1tnBl8IClCoBMdOkB2D
	lsI8kt8xbouzfbE/6AG0ij5cMWhdPcKKSeXzX1KxP+m8ADgesJ72DTi1Z/8qvesu4Ij37tH9KtR
	HT80MVqd1Qm0iFJd29Ej6uPyJ7sk1NjfCuHhjKPlFyy3bvHKYBZrXl0XvoPLFAdm0HnSs3ei9D7
	sI4euwrRgG829CUpngG0k41nxPpSx4gibvWTnXQ9dRq24MMK5XHZf4swRNI90O18Yu5dtACCR/P
	2KPmU1tdb6fC0Oe4IJPAYu0N7EuZVwcqXPu2rUe21m5YvFFct0i1FjuZricKIwaNBvZFcMt8uUi
	vM2Tej3OEtvPuchkeaGBkFJDFbhjiReyz2Q8/b9ATokemHvGYmhCHlPEX1NXXTtSrZh3cFPKSgP
	Cxd23hhA84ilmdmgv4gcTNm2nC3yEPq6CSpcvNbSTpD8RczGNt3djHmFRRoge+r6glsDVXwJX17
	pf+OwQsWGRREsLD51oHSH1Ge8Irhj4lItMDaiFFQx1bveqIfeR9x0d0oUy4GQaEyj8H948Gg=
X-Received: by 2002:a05:6402:3991:b0:6bb:6ef:49e with SMTP id 4fb4d7f45d1cf-6d2ffda3506mr12934778a12.39.1798704847622;
        Thu, 31 Dec 2026 00:14:07 -0800 (PST)
Received: from [192.168.178.182] (2001-1c00-e691-6100-6de1-3f75-7d2d-c7a9.cable.dynamic.v6.ziggo.nl. [2001:1c00:e691:6100:6de1:3f75:7d2d:c7a9])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm7944469a12.22.2026.12.31.00.14.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:14:07 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Thu, 31 Dec 2026 09:13:59 +0100
Subject: [PATCH v3 1/8] dt-bindings: mfd: qcom,spmi-pmic: Add
 clock-controller to SPMI device types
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-px8618-v3-1-6d62359c07c0@fairphone.com>
References: <20261231-px8618-v3-0-6d62359c07c0@fairphone.com>
In-Reply-To: <20261231-px8618-v3-0-6d62359c07c0@fairphone.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, 
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798704844; l=1003;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=rCTHwOlMD2x7VRKTRLBmQS5jfqxBPJKUzU3nbqseqCQ=;
 b=gVl0+cQ1PY+QcwUGCfIUNai93FdqtsdHWl3O9GAJnYRavw+CLSFsUEIDq7kYOkhOb+gmphL0T
 e0voCJJY7A0CEcy1AxsoVCBCu/MmQwHBPcBUXWfWOl9g9t6yQB4T/fB
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add the clock-controller name for spmi-clkdiv to the allowed subnodes.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml b/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
index 7a889d888383..05fe2b7f44f4 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
@@ -165,6 +165,10 @@ patternProperties:
       - $ref: /schemas/power/supply/qcom,pm8941-coincell.yaml#
       - $ref: /schemas/power/supply/qcom,pmi8998-charger.yaml#
 
+  "^clock-controller@[0-9a-f]+$":
+    type: object
+    $ref: /schemas/clock/qcom,spmi-clkdiv.yaml#
+
   "gpio@[0-9a-f]+$":
     type: object
     $ref: /schemas/pinctrl/qcom,pmic-gpio.yaml#

-- 
2.98.0

