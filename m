Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611994;
	b=xVBWwRRjjleY46oTCQs6r3SbXmJkPiA5g8Cu19CgPAnGL+6inlC8Gag3H6t0F/pHGq/w
	 4lFQc+bQ/AmONUR8BlWUAjXHYGozBqIquGVla6Bt9CML1HfuqsciiYICu3GrEfVbzpTsl
	 D5HAFse3FZTyhnq8+Ss4jOGz9QnP4E9KDJboz/K05mxrgbDWjyURuxcF9h3ndKAwYpM/N
	 yCcc3KMCZPg6fg/UfeT9trDpt8pwnsTGABORTKF9dmPYUr3vhI0dawtPX4nLbKOJZsGcD
	 eLvLRR4gX7wwKJwnyPt6Aux6Spqmpl421piK95A5JJBqDm/6jDZNX9QXfjmToRW+0iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=a14rZR1qXkOOq2dk2gKkwau5Xfyew0o9fUSrDe1UlUk=;
	b=bcdJ3QifmJ5Aolihp1E3ZkdIQYjepartHlTWFXrdtPUiXe8TslppXkXBxpC/igDzLqQ2
	 AEKpCag2YfNeiS3KYvgBVse8GV0Sj7SPmsxhbjruRfaNIldyvldce+I1y5hxXqMMBe3qc
	 azDGlXS21kgCyoZApmofG4Np9w8N9MmzaBdctYC5lHKNnDHTnVY6TmWvhIMgkiUsnA3XB
	 U03T2ivOVERcefFmu3iooZh8y8nmltBOHOcCheFYxwPg/w2FQ6SRxO2gXLc7yc0TRXUMJ
	 mQv0Y6fWu4tbyHpYklOCmAj/Qk3USFAoffOSoKG+GJp/FAFFToZY0+XAmBudYsuyLKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=JlO4C6cU;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98B4B606A680
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 16:39:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98B4B606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=JlO4C6cU
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c4d28f75d62so324085166b.0
        for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 08:39:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797611992; x=1798216792; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a14rZR1qXkOOq2dk2gKkwau5Xfyew0o9fUSrDe1UlUk=;
        b=JlO4C6cU3/Azujkea5LXDAWiwSJtjN431cMiz9rA9RXYcShcTQ3m3gamStxj9eJPG9
         wGSed+bytlf6HlPcS+9sx8N3z4P5971d4loEYgpRyL/nvPLnFxM7gBDgLNdXotAWY8Hv
         vsgeSEvxs+v+5lmNSMYHpiHMFPv7AjKsF8taGRvwwe3acCw8MCmMx0IkjhoyhMZdqX6N
         nQFHm9fsZKRr4vgIuhYeJvawg71AhDNEm0v3UOX9PTGi2F1+T6ryy/lThrit2mo/EhNz
         0VzO8ZD1v8WxoGpuyVE/yir01Mj/vnGsYEJtbxBmP5foy4BZ5q3BfEIbGdnEf2HkhLra
         3f+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611992; x=1798216792;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a14rZR1qXkOOq2dk2gKkwau5Xfyew0o9fUSrDe1UlUk=;
        b=eimR4O0F35rXgCJ2MZ7Cl2eO93uP7Dl4d7nERYNCQEbWTCdZWFpn5dFJ/Myl/fPKJX
         5D2RRIXjSaT+yHAVYOpb0E8BU61bfGPTyK9caL3gq0A31o22CL39D9s0NyITZRxDBg+d
         5pYZ0oQsvwD04job8cd4mFxjF7tpMYGcLMUPz0HYXKtBuFTku9lPxDBhUDhsGaS1IDh1
         AFA4u8jXkUgLYti8ysImouqLbb1my0PacpNJALcRnuC8kFXiSz/dEy2Oum9Qflghr/vy
         u0ukEkVIw3pP+6MAV9ots1utxHUdflXZ+kaXXY0T6qQKzVr41dyx5+D8xJYDMKdmpVj1
         WuKg==
X-Forwarded-Encrypted: i=1; AL+hErEc1Fab7QhEEk51nQrrf4kauL3ap5jr++O5o1SZ8V4YeiY4zZVeYDIfmIu/UYJXzzd4Mds=@lists.linux.dev
X-Gm-Message-State: AB4q+uG1Jn2+KJhdNbVa6F7EIK5bJmmp+TZ0hO4yxAgsPIpGCXKnODpt
	Kxqd9zYRjBCO4Q9ZPPHNHeXtHfAXlrKmnxpUT/dXTEmh4/CZgPopb+8Q95pdR9Odi40=
X-Gm-Gg: AZFdTZdc/kNr+oh4H58GE8fKN6mgTmyZabrh0+MJnm6k7/3hLhqnSD4/zwcnzfSa+mD
	524QCl/PZ+OZBOTSCULDWAm0RN/s9MNFyMLLst10Cjd4QzE/umdQa1udFn4Hmkb/FuXK1w5KEHu
	5c4btdW8/Jc7XNT1N5VEYDaOSk5/O0ExzDR19ilKSDkTJQFOv8ijXesFoYhb9oRoTzx00pI+Nr6
	/1y1NCvOYW/9t0HgPYGzlcGsH6akI+Ow7zSe+eIFHiz+bQaUnJznTL4E6VTrtTmqd8U/FIEfBJt
	rf46OysOaIGe/KrvtpEZjB0ih4AD/W99ZMUHjoeCHnxHsmp0fn8K5V/oHeHJayIEBRSr+y5OBFE
	vs45IZlFpidqgGY4r8ECN/iOz8P4hw3eE3V1JkRvId01om5P1L2Mnn8bVAKkIEUMrgLZ4nrz2xD
	wX3w/uEgV+93PD8ZmhFTLnjax9quI9bWxXxyt+s7XKZ1DAwqYrpcgZ45oz4zTuzJ+u9qDFbrtK3
	uZgAykGakYWIeEyqw5d/dV9Bz4MErDJsOmUlNBBqeBZNgFSX+JKhhxoBeJoTdi2tANNtFCC0lza
	oZK8cOdFRbFTzvb6jJ3jELSLgLJxNfnUgNhZ8VGKcU+2xAWNQ0ZZjkg0/fd3/TYTAhhsLwmGlf8
	+d2tXu4JWIPW5tJFp6B7MMyLLtxm4
X-Received: by 2002:a17:907:2d26:b0:c33:ca5e:8ddb with SMTP id a640c23a62f3a-c56a35bfe27mr433025966b.28.1797611991996;
        Fri, 18 Dec 2026 08:39:51 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f122e1sm273991466b.83.2026.12.18.08.39.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:39:51 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Fri, 18 Dec 2026 17:39:40 +0100
Subject: [PATCH 2/8] arm64: dts: qcom: pmk8350: Add clkdiv node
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
Message-Id: <20261218-px8618-v1-2-ec6569ea3b1c@fairphone.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797611989; l=1021;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=OHIEN6dGdrq60E+yQElIjU75pcOY3kq1OLACBGPV4ok=;
 b=zrcxvVU2LPo6ajnM2ir67LfveYIEN6hjfVIXsjILgJN6W2RxBHz7TkM/EffDDScCqM4DFLoDI
 K1T7OjZw1KIAg7TdxDgACi74bQRv1+VSWK8Y1QTDJAQvMdhDXqKu9w/
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add a node for the DIV_CLK1 block found on the PMK8350. This clock
output can be muxed on GPIO_01 (special function 1) or GPIO_03 (special
function 2).

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 arch/arm64/boot/dts/qcom/pmk8350.dtsi | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/pmk8350.dtsi b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
index 565752af2204..b846af3f5ec3 100644
--- a/arch/arm64/boot/dts/qcom/pmk8350.dtsi
+++ b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
@@ -68,6 +68,16 @@ pmk8350_adc_tm: adc-tm@3400 {
 			status = "disabled";
 		};
 
+		pmk8350_clkdiv1: clock-controller@5e00 {
+			compatible = "qcom,spmi-clkdiv";
+			reg = <0x5e00>;
+			#clock-cells = <1>;
+			/* 'clocks' need to be set to XO (rpmcc/rpmhcc) in the consumer */
+			clock-names = "xo";
+			qcom,num-clkdivs = <1>;
+			status = "disabled";
+		};
+
 		pmk8350_rtc: rtc@6100 {
 			compatible = "qcom,pmk8350-rtc";
 			reg = <0x6100>, <0x6200>;

-- 
2.56.1

