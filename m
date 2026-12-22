Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797949950;
	b=HQAMdFTh3YYXN7Lpe5KP0T1r5nV63sZL1u/BdqcBsaqlzdEe30dxkL78+wc3GSYM0oAm
	 QQZCnwQjmd4ziY60ZYJKozAPwi2qvfLCnYNfLJjUOCjvrUvzs6pS0qAjydFyKnkizsLZE
	 NhaGE+ftfNrjAOeAW9q19mv4T+Rc321UHKCzWdFUkDid+lOnmnsbmbyKh/bPRe5Ra6z8R
	 bT5kDCyQ4xcBrEiztB9gmD8i8rh4fbdVS8kfqXLTrk4eyUHptXhM11+9Kz7w0CJjibkXt
	 fePCg/SKxO9oFcdaJ+OvHC6igu9Codhb2ZkS/fg68fjH39X15/QfNb0vja1jDwc5M/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=+2SAmAWuybrMtJU22ZbE66ubmu3d7miCHEm56c76iQ4=;
	b=lGGxwZzvkm67Zs3M6zzs048yxqu20nbWkKj9LCTZmr5K2PlqOBzGj6r/ZKuJvHIttzaZ
	 pdXQpMKfS0+XO+RWSOiV8fHWKsUhUM3K3X3RYMsV7qQKh3KdkptPWvG5edn+AgoUJJb3N
	 CcPUVaOyMFBzWHnGAHix1Nf0Qj8EjIcc2bD1uXEPq2TCssKNqzj6XBkSdpOY5Pgb6CJTO
	 v9ZRtHWCJHGMTvI6QgBlRuixZV6C5QWColhFCqDR9Gx+iFVFxlEZLmLQ8ybkISvG5UkjO
	 8ZilkJN/HxIepMGzsY0mI/x0LiUphro5GoJfvIapEKTcINOnJcMX+PrgEHoKKibUXOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=SzCtvdbe;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 989D960A263F
	for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 14:32:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 989D960A263F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=SzCtvdbe
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c516a192844so151014066b.1
        for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 06:32:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797949949; x=1798554749; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+2SAmAWuybrMtJU22ZbE66ubmu3d7miCHEm56c76iQ4=;
        b=SzCtvdbe2dSXcahgguniAstOZx+CTSrNwPfhfPO/HN7YqjtgvMuCj1hw4xeFiHUcGC
         k+QSowS20/vwnklRmvI1YpyQzWwXPCdNcyoiuu4tR1hbXZi69V9lIgzn0b7/qdItgkhM
         74aYbBnD5oVjt+uoE3dLHXZ0yzA6nW1VLYdOuVztWX/gHmw7GUh90prJVB06f5Hm/Js9
         17BchV452Ro5BOu9B5khO4nEvXu2b/bRySVZLVXcB5q0LI+rNCQgl7OOqvYglLiUvtZI
         YP6nhIfn74R/quERKEy758buZiYYRoIFZ0UsjUvHAYB8Sq1DqVVFSV6HxfR+MlzDdrDk
         xLSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797949949; x=1798554749;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+2SAmAWuybrMtJU22ZbE66ubmu3d7miCHEm56c76iQ4=;
        b=hW/sUyRchHVZ9rMT8NKAsc/9+KGKnQw/srnl6wT3wtYW7MJu3ahKqIvylGP7WEoroI
         2//dk2RGURpzFrwOVr8vIdsXCdHo2/O4UuiqRFhecX4BgRd5Z4f1RxWwPkMw2kGkur0I
         a3rE7jzV0rnlKPj97uCVq1eiBKPnaNWC6vUxfDXHyPBnK/DOS+Ew4MfTMZ2HLViufzYI
         +q5u5ArStifTEBxayaV1RaLrqCOwfVVn9HVSo8MTneWobSamHcLppELLeXMMR+31O0Nh
         0ms4SjcXFiff15n4Tn7HzJFjgBjWwq0ZmOxBtwJOcI5OuK81MKNO7pZ/veIc8X/SNXMr
         9zlA==
X-Forwarded-Encrypted: i=1; AL+hErHDGXmu7KHD/OqFnzChZmnDZrYFxjCCx7G63D0Xjo19M8Z2Lz9dR9MbpqU42IP2jo30wQs=@lists.linux.dev
X-Gm-Message-State: AB4q+uEE438+kT2r9GWkZgmdkT/GtuzQ0Z1QUteh6lxOQwZrYF7W7bov
	RMbZEqvofIM83cEG48GMfwg6J3Le7E1Wurjfq28RsveGvOKy+Zm9og8bL1N6hcuvLnA=
X-Gm-Gg: AZFdTZebuYv1UO/5cMQdg4YaSx7WWPBjA8c0Tmsrd4aPFe16Xbk2SA3Dc7ek9NLCTci
	h6ywZyyIUN9lcmJ99alruhYBYP3VUi1GDPV3OtL6G+F4v5Kkfu2VOpiWvYiocfeygksCkzbPOKy
	9JpjKoOpVBnEKHKL84HsJM9nnt2Q3U/b8M1pvfeo18QXO12sG/IIijwo/5adVrzT/yUZW4R2Jsm
	ou0/E/zW6KuXYjkn6Brxfo/Qa1hg1e6CkxfL3+l2pSuuaT1ZCwJmofhWA8/qEZz4hbMn3dEg+jV
	qLAnx34j+u69WuPcQ2UMl/RKfTdHQIiXnPpPmQ0+rR2uXZkgGuOiNUmxpfQZ+hEBz00dM455/5x
	sNr+MkOy5FpS6SE9ETpgfYgI+iFbpbw+Z7f6WRazVRo8/7fhxLtI454imaNlavEpPTNeoIgGmvf
	lSIzmP2xsWqQ42/6YQ+tVsTKsDcvsgj/nkDjII56vkwCQ8TNkMS1eL0eQu3wfNjTwf/fIZ3KQTk
	PyNEO46rzBV2o4YSVfBmuNrXaUM1SsOsiQnC9fybT7XVOZOOGsLL+uGMEsjCN/7Fk1nwXtTsi1d
	MhVa/k9aC3sqmvCDhdV/7tP4kBq3QZvknZYbQ58TWAMddzg2yZfLCD7EsV4yW84WL8KoOxMNyqB
	rVVeAFgKJFc2MdRI5ESUUI3or++iK
X-Received: by 2002:a17:907:e8f:b0:c59:b602:7c94 with SMTP id a640c23a62f3a-c59ea81622dmr155886066b.22.1797949949032;
        Tue, 22 Dec 2026 06:32:29 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3373sm245855266b.44.2026.12.22.06.32.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:32:28 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Tue, 22 Dec 2026 15:32:23 +0100
Subject: [PATCH v2 8/8] arm64: defconfig: Enable Pixelworks PX8618 DRM
 bridge and SPMI CLKDIV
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
Message-Id: <20261222-px8618-v2-8-5b8052d07339@fairphone.com>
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
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797949941; l=1110;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=zdYg8+HfPlgwYB61fls5pY2mgQwkHHYAGGsu06MvQXg=;
 b=w6vX1xwlFE5ar896G8JmHPgCgD+sozSIMCt7t5Yx9HCeA7YzP3rihEbDWTP8AorBR4HrCou8o
 Rav0GzQBj3hBtu9hPYettoUy1+qP3qLV9QQZ/W2La0TFifVWOj59VxD
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

The PX8618 is sitting between the SoC and the panel, like on the
Fairphone 4 and Fairphone 5. Enable the driver so that display pipeline
can probe. On both phones we also need the clkdiv driver which supplies
the input clock to the bridge.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 arch/arm64/configs/defconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index b1d57aa26cff..5d5be8e01110 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -995,6 +995,7 @@ CONFIG_DRM_LONTIUM_LT8713SX=m
 CONFIG_DRM_ITE_IT66121=m
 CONFIG_DRM_NWL_MIPI_DSI=m
 CONFIG_DRM_PARADE_PS8640=m
+CONFIG_DRM_PIXELWORKS_PX8618=m
 CONFIG_DRM_SII902X=m
 CONFIG_DRM_SIMPLE_BRIDGE=m
 CONFIG_DRM_THINE_THC63LVD1024=m
@@ -1506,6 +1507,7 @@ CONFIG_COMMON_CLK_MT8192_SCP_ADSP=y
 CONFIG_COMMON_CLK_MT8192_VDECSYS=y
 CONFIG_COMMON_CLK_MT8192_VENCSYS=y
 CONFIG_COMMON_CLK_QCOM=y
+CONFIG_SPMI_PMIC_CLKDIV=m
 CONFIG_QCOM_HFPLL=y
 CONFIG_CLK_RCAR_USB2_CLOCK_SEL=y
 CONFIG_CLK_RENESAS_VBATTB=m

-- 
2.56.1

