Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704851;
	b=hs/FxEsw2U7M9gOD0mqD/D2LCHW7I5R5amoKvcAcnARtDd15+sIyAWQLkEcCHNgnoR2T
	 E9u3btbGAQNPpJ5D8fQwH5MYl8WYzGxdz3yHDwM11KRbP+7MTjHimTbWVAzDSaZtFSYAr
	 oRyzD3TePh6R4zLh0TMcprCDJaPOmThgBLrwYuu3D7NAzB8LkijvE4zs8MLkbLObCRR0P
	 yftpvRlhdKZGkLKWy73PojX+Rb+BTQ0GNbjjaJpvdyp6FfsH/4pnKIp+N4j+yo695tj16
	 ZBlo/lV5neZYvAk0IK/QV10RBMxzY5nKd6zcmXL+SH4EqsIaLgLtept2zh34+iPO6Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=4eRirMNYoFFidy/m3YWmY40spTukvseoN/fgFM7BEo8=;
	b=XLSXr997W5omgTvVuPPV3cKKq8YqfM973bpyncqj8ZFYjdcOyBrCOEz8AKJTxIsO7cXg
	 Ws+V7sMLxcdHsEJsenhx/gtik+IrBo51q7Dn5cEaqrhuBZMNFusSwmkA71xgIFDk2Z6f3
	 rx2/VF9Cz9XOlizXlvQ+/rOdBJEVrK6yBYEJjExBDLgMtts0hbd8K/PqbIcOwLsCjc1Ts
	 rQoV4V7hbbfgqL9aP2uq+4ksfULjHlfdcLYzC/J5DMJ4TJmvS4M1C9BCkVMyuW+PCiC9Q
	 J9cfeNKwHNKcpEngotjhQLIGuGMCi0k4Iwv+uFDlKNe5LHzz5PFXyd21IFkhMHJBtwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b="vR/ff/3P";
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 302B1606A69B
	for <mfd@lists.linux.dev>; Thu, 31 Dec 2026 08:14:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 302B1606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=vR/ff/3P
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6c9883dbd62so8806523a12.0
        for <mfd@lists.linux.dev>; Thu, 31 Dec 2026 00:14:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1798704850; x=1799309650; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4eRirMNYoFFidy/m3YWmY40spTukvseoN/fgFM7BEo8=;
        b=vR/ff/3P9hmlCDtHmrJJOHN0gD4rY2IoztD/JAjul9mlamzpkp8OpUk/unTRBinKQb
         5R5L/5VCxvv2tWJYVJFRcdqNscsjNXP2ObrRu2Aa9V5ZOY0iMPs3eQ2wfKSBPUIUvAYQ
         F6W6d7bVu3WGP9yc4YPZETNA90eVAoKU/JAejDTAAf+VQ6TLM/e6MPahVjbl/vxZHn7o
         SBc0ZywFRygm0KSj8abQII1HA8cDiydttB0wM8s2AYsNxNeY0zuAUFlz8eAXSxEw0LJl
         3/VEP7DPbCAbLknReN9LNA7Dg2HF2A49midLUdwuJn4Emte5h82mXDVsYsGMHTu46j/I
         ELEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798704850; x=1799309650;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4eRirMNYoFFidy/m3YWmY40spTukvseoN/fgFM7BEo8=;
        b=Obf7VB15hOEZTZib89v1F5V0LpDXikc8k5ztuTaxo/IxyzzxFBLq3HUVlzWP+G/ryt
         /wIWtYQAsWAc9aZ/EDPmIM3Kb9iXLDp/aP2bE3I/AcfjuNrzrWEGJyLXx5f5JbWCXwO9
         oyoRl7srjiacfoL1xNhB7b8z9veS3tldkYbHoMhmFGEE3wlVeqeAyvIdehuKbiaRGE8o
         kYZQYMM+Pv/DUR7NvWNYI9i7l5k4PLAlAIt4n1EtHBebwXc2qkBzJ/unc9Cws5feT69G
         RG6HDX0YpnG9Tf1bDWvTUaoebvpuSPIgYh0xEhxnGPcIfSwxFvmZafJ1BxN8aDZQL6yf
         2txQ==
X-Forwarded-Encrypted: i=1; AL+hErFRXNpGWl4AhVKicZr8Fw8f4fHwJkzs9jI1ISp5x7XV2qSwiGdhtBF1YlcKASdne8YawIk=@lists.linux.dev
X-Gm-Message-State: AB4q+uEQ6RV244MIa0Dbx18OShJyb6p2ZWjHAIy4GjtUnEWBJok3RYCH
	8fZuP49U9ES2Q0uf5O62qaD3uZgw9DocfTTkK8l42q4D6x9Lw2F5yvYNPEcZUhYQYgs=
X-Gm-Gg: AZFdTZczZXeI2qAvNXwBcfRUY3nU5Tv3WD/xj7ArxyVgSevCQJMhOLcIQi3SlAxgOS5
	+97V/g0TpGp8HN/WSq0ftcYOxKTgNWwt7fuJ7KhB8VHNTsXh/+hvzU9GBqKUwzwMS9HbQOn7l4V
	gZOE8YRFjxyPFLPwAfoT0YxZajzTSKHYbn2kAAKYGROhj2VAnSMuuTwlwIYJzKamMY2jP5TR752
	msklkxTAiHIXcYbkCX5jI6UJf9CNWKCmKhmwR90+qH20rpjy5lLEs2RxE+on0LI7DufpDom0TwU
	Q3nKImtsVb+a6dV0TnlC7ZodL/uMKhyjaE8LSqx1eP8+AGbNp+BW/99LIG0l9o07oA0qwV3EqXg
	ddq08KLwgIQdK7fu74PA/aqmFYPn4zxsk9iRTO0ADhbTgzx3QyI+X3DYsPu4yYdKN/sLYqE0Vur
	Oi5sze2H/9z4qXUPZqzUlU7Jn2EgRsXviQIRMSz1UgNBmdIVuamX7RDCh+L3Rvp88WqyTS+kqc9
	wYDybh3yCzdEgLtqMD8OMEUmCDYH5mTdxPuJUGhHrG6q2t6haMWrWWXnKL9GaIeS0q7XSkQOD8n
	3+oRFOM6zk9U2tjqi0bLQXkOOy3oxZ/cFLpNVea8Zaf7gW+yQe3quYnsFIwHG6UfwneGTUvYXmU
	aDGDXm95ybGyiwlFczoMTnFpmhIVu+4vcviInln+G+rwoVHU0KYoAKst5+zYF3LqSHwyerS0=
X-Received: by 2002:a05:6402:4596:b0:6d1:f290:a8f6 with SMTP id 4fb4d7f45d1cf-6d2ff8cab69mr14485428a12.20.1798704849365;
        Thu, 31 Dec 2026 00:14:09 -0800 (PST)
Received: from [192.168.178.182] (2001-1c00-e691-6100-6de1-3f75-7d2d-c7a9.cable.dynamic.v6.ziggo.nl. [2001:1c00:e691:6100:6de1:3f75:7d2d:c7a9])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm7944469a12.22.2026.12.31.00.14.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:14:08 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Thu, 31 Dec 2026 09:14:00 +0100
Subject: [PATCH v3 2/8] arm64: dts: qcom: pmk8350: Add clkdiv node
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
Message-Id: <20261231-px8618-v3-2-6d62359c07c0@fairphone.com>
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
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798704844; l=1106;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=TX7immCEvbwRovhLq8JdGFH9KVesF8Uz0Uq3jT5mXe4=;
 b=rQQmzgE1m6OaNwp02AUAddAmOebKZ55kL/CmsQAtUTh/yGVnL7YE9IrBd9lE9epfi4Fzt0r4o
 FrdoukQuoSKAb6eGvfrJy742cPGVJDuRkjD0gC15a+4VBe99GS5iGNw
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add a node for the DIV_CLK1 block found on the PMK8350. This clock
output can be muxed on GPIO_01 (special function 1) or GPIO_03 (special
function 2).

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 arch/arm64/boot/dts/qcom/pmk8350.dtsi | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/pmk8350.dtsi b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
index 565752af2204..2baaaf05e016 100644
--- a/arch/arm64/boot/dts/qcom/pmk8350.dtsi
+++ b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
@@ -68,6 +68,18 @@ pmk8350_adc_tm: adc-tm@3400 {
 			status = "disabled";
 		};
 
+		pmk8350_clkdiv1: clock-controller@5e00 {
+			compatible = "qcom,spmi-clkdiv";
+			reg = <0x5e00>;
+			#clock-cells = <1>;
+			/*
+			 * 'clocks' and 'clock-names' need to be set to XO
+			 * (rpmcc/rpmhcc) in the consumer.
+			 */
+			qcom,num-clkdivs = <1>;
+			status = "disabled";
+		};
+
 		pmk8350_rtc: rtc@6100 {
 			compatible = "qcom,pmk8350-rtc";
 			reg = <0x6100>, <0x6200>;

-- 
2.98.0

