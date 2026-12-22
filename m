Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797949945;
	b=1agKxtG3iQcIm+vDXGojmTum9VwuTshPq94g0f1AQUTwvWZxDvB+qiOER208g1SZncOa
	 LqfW0sty3CrLuIVSksfhnyavsi8BO0Id9Wdbq9Wh32JsYTQhPgp5pi8Pw+h+TpI07IYqx
	 KW4ce1J+iVOPcyIbXVNP4YKdwnEb0jKeHY15muSGICAOMKX2unH3jWQgQHDSOxcLEgjbv
	 tE1XFI4y8a9o6xgnk9ZCNy/41tdfV1RdAayRwcfKf5mIaoWxt46+U6mv24tcejGP1XlwQ
	 zY/wcon9shMAZOHzU3fGl+duZ3D6P1srHScPvs5GJYFEJtXjkYtam2mxBfSHFR/gAZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=QK5ExwTnaUXHo8Mqh93q2VqnLtDY4eh+SLodHzFtS5k=;
	b=PVbCulfeGsnQBxJ70nMV0N7rDLIyGfxpuvPsuhIS4XJEZjNT8Tf/dETWSx3SdGNfMDv5
	 nwQzYIWU1uHpXwccQdRPoNOTYr4FNVt3+RrimCZF6B8ZwUDKyTH4jnmm+ONe9eAHp7O5+
	 PnkRYXizHg+3T824Tv2dpGtD7MfPsPcMD6X0WjmdfwL8iR3EqbehIFjBqsubDxRGjinUS
	 4+il/rVVUBjmTdrGbkRy7QQSaLOzq0pMwnXNmHqPxFThiH9RH0U6aosIe1Q1ubLsmMTOb
	 +u3a2Lsy9C5aEr7VUcbu3T7LQ0vRtv1VNeQQqa37wfGq6M40kZ+I6FXjDVOaMtiwPig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=RhWIMHw2;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6F83606A33A
	for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 14:32:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6F83606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=RhWIMHw2
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c559930c761so109767066b.2
        for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 06:32:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797949943; x=1798554743; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QK5ExwTnaUXHo8Mqh93q2VqnLtDY4eh+SLodHzFtS5k=;
        b=RhWIMHw2UJxBS0CCId9W0S4AHudhDJ3NIMZ6O0Q8JweYf3xwo/prSQ1QDhypx1KVTP
         3DavGg7BspXzQ2kvvR8JdpPjlVxet+EqXv9Hi0c33GjnULRSn7SgiA0dMCrXU74fV5Zx
         IfOslQUo0W6rNLpfcYhwGKNjP158bfOoRRYPgyob1W7/6On7xv23F2RaGd+ADECej+9Q
         27MdykzIPQcJOnqFoV2s56KMF0Q8YeP7bG+gwawpOUw6f6mFdQtadrrPvRkd2nwFOnVn
         jtjJPf74x+AFQYMEnlEb21NnNpIwt3PdD364c76GfhHaaQLic6mQOXmSLDuUy6Ja//TA
         EJ1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797949943; x=1798554743;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QK5ExwTnaUXHo8Mqh93q2VqnLtDY4eh+SLodHzFtS5k=;
        b=BqH+icoppV8984VxLExfEeIyvL6jH2H7+9jX57v/NZL6+lePjYLm9QZgfd0MPj0Svi
         Ze3PErEr/P1qe2Cfb4rFEuuUvn7rEPhxjaaVOIjhB7GWngoE1lrhNMscHi2OEv7qn2mg
         x4+NOFuuZrAbQfmmy9xFWCtlIsdmiQ3ieKbDJWQa6h45vVPPjF9GqVpl6FrV6sRUY5uM
         e4ijkmbbawT722Axv6VfoZnp9cvkWbbfolHw1Cb1JKmPPL9fpC+RPVXd74OBQnLeXLMb
         aXKq1/UCjIcodFZVHcELKwAc9zShGFV93urLtGWuQhKGXFcGSd+2HSx3rUXcE8jTSFw7
         LOyQ==
X-Forwarded-Encrypted: i=1; AL+hErFpAht7MH7q4C5CfQk9re74ygiEvXumGTxDw3H95HSGMLCjdkELnE/zDI76lx7LT0fSe8I=@lists.linux.dev
X-Gm-Message-State: AB4q+uEZc9W3CxoPthgMROTx75Nvrnem8fymTjjcncX24hBCheGgJCgr
	rygO00PyifSJb1+TUHJeiok7NYNMT2BMUvPleIoyz7g1R/BaZX2uggigtaiFVIPKgws=
X-Gm-Gg: AZFdTZdSbGCUTLIr7hhvZR/TWfKW/o1LfJSs2zRqmxAQqK/d/OlpW/dkbzmE0S3KO/q
	Wm8L78HqTaoQaCdqK2wiiqBXAtu7GE3RAJFX/ynjXATYIZSwmT/LRIYk8rQWKuc2SJI7gU5u/y+
	Yu6iRh9kmB8dK4nTuufx+PsTbhvcrRdQuFMIsYNWoAv4UWICCVa8fR5BaAR+O7PmUsnPy/bS+0Z
	PsPwFVJRNHTjsc9XnNEYaGh3TlaFqp16R0NdqXD7NnF5NNEtK3hzzdGHYoP3as84qYqCQ7jnHal
	FTrVtH/vh/Kon59SLL1+oDDznb8B21wS6yfk2wzGqRzUu9lWFJorXcv4M8xcj3UI+MrFheo10tr
	HkOvzo/MG6T9+MXgRdK4aDEnf00II2Xzs63vLkDozDDS9+pQFNkxWMItDDnszZA1keJIGqtYNj6
	jcm/g2dW4tezlgw6wmDuk+eyYOjNYHg+q9K5WLI3b1f4D3e/3e0Zf0HZPqgizYmx38GGNQ3EUj1
	26JWNlR3ub9q/V6k0/SuGTkglOyYOQLXZwo+ctBl35zN0sGyh7AqumHe+ODl7i5W+rYm3V1RVlH
	OKF2BnsZ+uketzrAmeKjt/hZaGIGjY8WAl2vRWIKDHzOddsRDd3IZRheG400Bxt5NiNOHE7wgjx
	YcManHtQHFC0Q3fLiBYLAhb50fsix
X-Received: by 2002:a17:907:7b91:b0:c52:58d6:d69d with SMTP id a640c23a62f3a-c59ea937367mr155251466b.39.1797949943429;
        Tue, 22 Dec 2026 06:32:23 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3373sm245855266b.44.2026.12.22.06.32.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:32:23 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Tue, 22 Dec 2026 15:32:16 +0100
Subject: [PATCH v2 1/8] dt-bindings: mfd: qcom,spmi-pmic: Add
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
Message-Id: <20261222-px8618-v2-1-5b8052d07339@fairphone.com>
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
In-Reply-To: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797949941; l=1003;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=eFtROkGJrJ794WR+ES7p5UCq2S8V+n2kTJmxSRUDtoQ=;
 b=mAwadMA5Bn+aSYRwPVK7/VYCObpZssfbz6K3GwhH5pAo/KvnApgg7YRYSTrUu5uQUZTn+8Mb7
 IXXSPtHU9tLDNvdhAHmXbFgWAsr9lCXtkONHU8DMojsPqCiRCYqaBo9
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
2.56.1

