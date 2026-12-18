Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611993;
	b=Zkr46XZBKj5rr5aPDRLW12boLgFVY54tXHPlSdgt6zQBJY6JrrsIRiIs9wBcYsfOaoeo
	 YN2d/ByLM6gPvH1yfCwXucsXrR6WYp07itov944ToMhdWytDCzOUAx51vNyRXjfuKWPfk
	 6YNMHQU2q40MxS25easlGACMwtKZ8w4mcyodqxvujT/YJ7e73keR2VoaFn55dOIPyE9dd
	 SDkeLNlK/xyp/nV2VIEHGNkMV7BL0tq2SVmnhrFtVPHX2XAbaTp3wgQrOWQYT3HXvJ97X
	 NCBLrscJXGBDBeeYD6acQbnEwVbiPkb38oIgKfKjzlJuqPI0hkKpeEyjxwhTgSLKMQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=ZjPXWzu8vyReVZzLoNQ6XM/fWVhUYrtT8KhO1YUGF/M=;
	b=5JJnek+1WcdbqC3vMXu04+SJ89N0xUlje3di8XrO3MCTOtEf5NyM20BvO0pvPdxwy4Ml
	 vuLAgFDHm37AAl4Qo2Uh2YEVqeydt11LE6+2aJ9I+cTWYE/fjYC3TON7ox/YhrLof4j+x
	 lNiHtdCWPDh59CKPVLfmH5PQBhw+v/3nxTfmO8EzlOtJrMu3n2XhwxQWRhAi02eQbmYUS
	 rTh7RlqBqjlxjF7uxPylFyJ+Im/D1xmq3CRKVrRe6hII/LYSf6aaxkbxYgtJHhOhKW8bw
	 GkL2hsCMFQrleKMWw5TfpTygac/3bMmv/U1v0aS5tzsHq4xLZOBBmLwvZC25yVbLNAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=219lEqI6;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C33EA606A337
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 16:39:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C33EA606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=219lEqI6
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5990c7b0cdso28414766b.3
        for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 08:39:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797611991; x=1798216791; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZjPXWzu8vyReVZzLoNQ6XM/fWVhUYrtT8KhO1YUGF/M=;
        b=219lEqI6smBd2fwU+Ng0FGWV5DD/iphw/0mCEZbB1bSK00wrYRT1Mnq8NIwC8oa8tW
         3ppFPWqy4gGozGnTzLMFs6QHpIsuRDTX7w/cpL/6Q+4utDnzeLnvAfriTuH67NJsPZ5D
         NlJ8Z3Pum/o5DHW8CvrUa40UatuyFhp9ZS/pqJpEX0SyCPicu7Sx1Pg+LzB1wVTWzRfD
         dDM5GTEPi0BGbK7ZfgZeO3Qm3BZO6sH+sBpMMWfVYRkLPaeQC0eeNFVOWi4lUcDxbCJK
         /96lluuaNMs49zrRuH2EDET5j+9HueUbkmu//l9CLOEjX9Vicic2iVvR/tldWG/fa90e
         R2nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611991; x=1798216791;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZjPXWzu8vyReVZzLoNQ6XM/fWVhUYrtT8KhO1YUGF/M=;
        b=tLCoEtFBMZVARVg4rRtSFf/U47r8yp2DHH8x61sOUK1KOnivsPlYbgOtVkiV8EiY1W
         FkuE/uSxY/qqSOYmdguCcji2xLgqgPYZRba7ky437F5vgB1TrrCvku0p58qV9wqc0kQz
         8jz9aSy7MFQmYPgIAIdMDrFqoOg1qQthiM+G8jfrQtn10EynHLdYco7dqlMuWhqlO7my
         KytMi1rFmc8OtagZ4dDPwL4MAPqI9Sv43RszbLYkMGW/UCKsM5KpmbjrkDqUcslqK8Mn
         I68d1SgoFSmrG98SVNj++kyCiloxiXpl7d6BwPp+OLvXGcpLiqHYP3+z4PdsjVR68k1Y
         DLXA==
X-Forwarded-Encrypted: i=1; AL+hErG+0mA6oL+uITRSqih69Z1y3uvr+Nxl8IbESnEXgEO4TuH9duHyNDBqymjQ7hf2BnB05KE=@lists.linux.dev
X-Gm-Message-State: AB4q+uG6Ytmz12ekjC5oV729A9iYnjZjBcQfqakNjgBwPZDfEXbqGhGg
	7L2Qf8PueJfTJYwsyaj43KQVeQMeoFTj0LGzJty5a576S3zKRuZaLJnCmK/N9P1upjA=
X-Gm-Gg: AZFdTZdNsJW7ddlrIPEn4dbzLG+T7nsWKqt1iHu26uExU0F64ria6ZTPInkXmjI4OGu
	ax5D78LAifflIp5IwvPu4Nn7yuOQELCmuU73F+AUgMl17r5gmT4B+3Z6Wyg9dte4L9Z6Vni1CtZ
	R+OG2AR6DUb4FOzGbz3QstETvppH0aSfp5o8GctyWDiHLKeLy3p15LMbqCtn+c1hKsFKw4Ek+SV
	BWD3n041Vpcz+0ll2W4ghErMTCP7MoDWlZcgFPLOPUSkZVxsYiBg9zg9C6BHKLhzHiSvDKKtx6u
	C+Ff6468VCRD6sB9xbsVEHjSZ0Xh6Gjk12zM++KgcPjEj+QTRBqRkrK/3z9oooPIRDqi4jyih5q
	dzNKpTn0zqJXl09JD4JX4Cg8Wnoby/UVkgFvg6egh5SUA3rICYb/ts3HCkWhTWpEAQpb6v1o1t6
	QGa7FYAcrX9X2wYyN6vly80Rwr7nXYEzT2u4SB1Sh6oWC0HLXHilqtw5ir2SebJ0iUjfTXLLgBt
	K5xEwy3d5SnbCspMu9p2Yvap+ZQcl9jyaSuKBj9LjrLguZHvrlUnwbLOvOKCS6eHOjbTaMBtGzG
	+8VZcVCYyXSFNKKTP3y7h95oUYUx3ynRIHr1qlQLQ+dpGNXNZjWZ3EKJSpGJy4VAfLR6+M8+Cj6
	U/DLc/DejBSB7BMJvBQpXtwWJYtMw
X-Received: by 2002:a17:907:3c8f:b0:c55:92a2:9136 with SMTP id a640c23a62f3a-c56a37589a8mr451362666b.37.1797611991245;
        Fri, 18 Dec 2026 08:39:51 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f122e1sm273991466b.83.2026.12.18.08.39.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:39:51 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Fri, 18 Dec 2026 17:39:39 +0100
Subject: [PATCH 1/8] dt-bindings: mfd: qcom,spmi-pmic: Add clock-controller
 to SPMI device types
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
Message-Id: <20261218-px8618-v1-1-ec6569ea3b1c@fairphone.com>
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
In-Reply-To: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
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
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797611989; l=930;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=ZuvFJ5rE2dsYcoRfIZO+6ep+Vr9H7Q8d6P0f/pKM0yE=;
 b=Y/H6G9mvAHq1MFLcmCSodl5O17zDU2OVi2je2e7bY2Hy5Pjaxocb6dMyOUGYPYZoRM150V6Pv
 Qc42S790btlDO7/MiDurnFU02lfVJE6NaqT8RZlcJWe4FzWv/CtCNxZ
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add the clock-controller name for spmi-clkdiv to the allowed subnodes.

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
2.56.1

