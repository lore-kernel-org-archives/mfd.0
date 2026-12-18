Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611998;
	b=0vHfCl8Op9qgf0tnGY8l5QBPhxKQDeqAtKvHcGY1HJAiR5jCMnYn9+IaImvaT9gTcv1M
	 OMswGyjBxp7o0s5sO8drc8m7Vti+g1cEG4XtC8AfMjqR6HaHmTWMBUN6eDjgl4ZP83qEU
	 D6aIIDEPTdNY8eOdVFZT37V32L1bgJgQG6GjIqMhYQv2VCrS9hTE4kBHXN2FOTNozJS/8
	 ANp1lbS+sGeSSc2eh7dcE+hshpR7WTqHnJDSjWrZdZj7bGGRvTuwNlQWoXREGyeARDxLC
	 opWxH6pxT31UlZ0+w5jVsv15ZR2cmU6Hk8eLSZ707rc6kV5dV7tZGl0kvGNRqBy3hIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611998;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=M6zyLc3Xje7ebKfMV6anvBT+ki9m5G2PdVwckgwgV10=;
	b=X2P0SyxPd7QWvfFhUkd87ATJAAw+K/1EEy2O1KoVB7sS1nHoneTydcCy8ylTLwm9yfJd
	 zinwNNQfSi9MGZHd3YAMzbyZJjLzpu8OeVmH2+kFCZnH6tme3TIDBxsuGJI5BxES5fuQU
	 xpUJIMrX5E1AkMSL5lPCZd+oyqTMeXi5Lcqd3oOaScijwc2/nPA3awuChGFpXzpalNoBy
	 6v/cvzxzavLSI5GHe29fE3ZJ+qlvPp+Ds+nJzSllsPbuWHo72nKGWDVnqru/ml+AeUp2O
	 jwrsqzKA+VrGOXYAYWkSUQ8p3ViWOOqaTca5IXNE8eSkmXltcDGuesAO1xgAFxXIQVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=bEfXZKcm;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F3FE60A2615
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 16:39:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F3FE60A2615
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=bEfXZKcm
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c598afac7ebso66636366b.1
        for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 08:39:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797611996; x=1798216796; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M6zyLc3Xje7ebKfMV6anvBT+ki9m5G2PdVwckgwgV10=;
        b=bEfXZKcm4Gu9YSpgCTPJUuISZ0XOhpkXzNQRE8iDDOpR6h5lshNHaD1Bmp8akCkXwZ
         B9mq/BQ4LlpSwrmTgsEuMpH7Rk9OMVektS2Jk6Ze9t1qVlDdx32+LzgQEfq25OeWHus6
         BInJDfPb5CJ7HY4coZNLXM6wPCj3k9YUTfDm9V4Z235MbEyQcvxrObhl3t6V3+ZECJUS
         Nu9uERkSMMj2EItHs8bZCncWNjSkJWbLvuVCMvtRDisAvzCKHK3JrzU16zXCFTEJJQ8j
         OvKxwa+8qh3uP/c3O0+numJhV5ei6zKjljQeU/mMTAoSQ8hynaWrEi6+6okba7H6pDTp
         zr7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611996; x=1798216796;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M6zyLc3Xje7ebKfMV6anvBT+ki9m5G2PdVwckgwgV10=;
        b=PYv5m+T6HZ7gK+4nBa0nV0khT7SbVuSwpqJ006nqj+26A2QiLeO2fjWh759oH2tEj9
         htFcK62wdH0ZxmkkulNEMExouv1a0ed0rrRE9+uhheSyogRd0cUmt/nnko8z/TO5hF3O
         tlaxwV4diFbCCe6H+uyft01drDeb8A879a2YfSd2B5mj01G9oHzZgX4NuotrhJx+955N
         /5P5/oEyaUFbXrTlIkKe7fckE+RvgAl7BvSFVekoBXDJaPJeHDXyfQxMfSn1MdajYT86
         nQDx1asiwUJF2wnC2hpa8oBvee37+TevIIv5vUVgyNt6qshzdCkfAkvcp0Acnq7dFklp
         Cq8Q==
X-Forwarded-Encrypted: i=1; AL+hErGsxduiRs73RvGA9WhHDkPG8DQ9EwIWrCf6imOH78pjXOUv20Z6wvD3Mz6mHOzwdPLaTB8=@lists.linux.dev
X-Gm-Message-State: AB4q+uFBSyZWcaXuNJq4fHZ4kAFyHQbz0kXTRrNbcgQqc9E15k5XtJxP
	BhMejCoyxdTUXGbrdfyztIVexv2n/sYUaNVLj6elxy0E0Ig9arGdt8+mSysbTZLdI3M=
X-Gm-Gg: AZFdTZcGjgQaoyoaffol/Fd+tlukE97KUEE62n5SfrGMq9n+ccIEIFJsre6poelNRkc
	eQdiXh3RSfKXuXWUgoXTbn1Ar8TGyH5UJ+I9VtZw8zBzubRZ6VB5j5hksNjU8NJiKM5b5gaD4cp
	vWNEi+TJDtr/JdWzxgmBbjKNemIDCuqylSsAp6nSjke1PkIAAuG/1cCnYoUEZgey/jIm/sypmzd
	0f6PnNxzVKdlFJLpBXn6TjdFR2yJ9BxTrZkMQZAq9UhgDLc96oSZvIMfThZd7In8VVuL5NvoaQj
	nlSlLEkpHEAo+thmfikFIRbnjIiDS9Ftk0cq83r0mi2kAR1PtncOVJ1BI7YJ8+BQjS3TSkShbGb
	ZSFujtzq6VAe+6Bw8L9PVuGrJERqTt68RCgqIYMSvpY7q0nMUH5Rd6wlASUh7uHY4CwfVpPS99a
	tRD4b0+8OelxL1FRaUazsuj3yhQOBQzn5xq3NIYBPGxjSj+95jdG/o2PQr/5qABGZVhc8BYURRh
	uyQcxD6ctIvZcTXTYElaiY0AsUvNDxhZtRXQfY/TvZ7LNngcmQjGW9eoDsCHM6ma5/8sDdX7FnT
	iLKiX67/glwmcRvbi+obCrHdzwXotCwO95lXNT+YjoUXrvO3eCSEQkNTOa1lWxHTc+Nc/iZisMp
	rSVzEpniHgUT4ufKuZPAxdVo7peIv
X-Received: by 2002:a17:906:9c8d:b0:c54:a70a:a718 with SMTP id a640c23a62f3a-c56a3788fc0mr415661266b.46.1797611996037;
        Fri, 18 Dec 2026 08:39:56 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f122e1sm273991466b.83.2026.12.18.08.39.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:39:55 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Fri, 18 Dec 2026 17:39:44 +0100
Subject: [PATCH 6/8] arm64: dts: qcom: sm7225-fairphone-fp4: Add Pixelworks
 PX8618 bridge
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
Message-Id: <20261218-px8618-v1-6-ec6569ea3b1c@fairphone.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797611989; l=3653;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=QUX62MN2Ge9d+vTHuKrTh1f6C6vYaGB34rRyNqRyeHo=;
 b=NdcP1lxwy8c6HTD0XYUQGbXYG5neifplwipIEtJlbjf3f6pXj3qa19MJZAl9xNMM+vL3fXbMi
 Rj9EgFyVAIWBBxlxceUAUR6Ff4pnS1nlLw5K3zM70WB2Q4tkrQXTzp7
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add the required regulator-fixed node, enable the PMK8350 clkdiv clock
and hook up the Pixelworks PX8618 bridge, which sits between the SoC
and the display panel.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts | 102 +++++++++++++++++++++-
 1 file changed, 99 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts b/arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts
index 49b67f6ab889..c5484a806295 100644
--- a/arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts
+++ b/arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts
@@ -81,6 +81,23 @@ lcdb_dummy: regulator-lcdb-dummy {
 		regulator-max-microvolt = <5500000>;
 	};
 
+	vreg_px8618_1p8: regulator-px8618-1p8 {
+		compatible = "regulator-fixed";
+		regulator-name = "VDD_PX8618_1P8";
+		regulator-min-microvolt = <1800000>;
+		regulator-max-microvolt = <1800000>;
+
+		gpio = <&tlmm 10 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+
+		vin-supply = <&vreg_bob>;
+
+		regulator-boot-on;
+
+		pinctrl-0 = <&px8618_1p8_en_default>;
+		pinctrl-names = "default";
+	};
+
 	vph_pwr: regulator-vph-pwr {
 		compatible = "regulator-fixed";
 
@@ -816,7 +833,45 @@ vreg_l7p: ldo7 {
 		};
 	};
 
-	/* PX8618 @ 26 */
+	bridge@26 {
+		compatible = "pixelworks,px8618";
+		reg = <0x26>;
+
+		clocks = <&pmk8350_clkdiv1 1>;
+		assigned-clocks = <&pmk8350_clkdiv1 1>;
+		assigned-clock-rates = <19200000>;
+
+		reset-gpios = <&tlmm 28 GPIO_ACTIVE_LOW>;
+		wakeup-gpios = <&tlmm 49 GPIO_ACTIVE_HIGH>;
+		ready-gpios = <&tlmm 8 GPIO_ACTIVE_HIGH>;
+
+		vdd-supply = <&vreg_px8618_1p8>;
+
+		pinctrl-0 = <&px8618_default>, <&px8618_xin_default>;
+		pinctrl-names = "default";
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+
+				px8618_bridge_in: endpoint {
+					remote-endpoint = <&mdss_dsi0_out>;
+				};
+			};
+
+			port@1 {
+				reg = <1>;
+
+				px8618_bridge_out: endpoint {
+					remote-endpoint = <&panel_in>;
+				};
+			};
+		};
+	};
+
 	/* SMB1395 PMIC @ 34 */
 	/* awinic,aw8695 @ 5a */
 };
@@ -848,7 +903,7 @@ panel@0 {
 
 		port {
 			panel_in: endpoint {
-				remote-endpoint = <&mdss_dsi0_out>;
+				remote-endpoint = <&px8618_bridge_out>;
 			};
 		};
 	};
@@ -856,7 +911,7 @@ panel_in: endpoint {
 
 &mdss_dsi0_out {
 	data-lanes = <0 1 2 3>;
-	remote-endpoint = <&panel_in>;
+	remote-endpoint = <&px8618_bridge_in>;
 };
 
 &mdss_dsi0_phy {
@@ -1103,6 +1158,24 @@ xo-therm@0 {
 	};
 };
 
+&pmk8350_clkdiv1 {
+	clocks = <&rpmhcc RPMH_CXO_CLK>;
+
+	status = "okay";
+};
+
+&pmk8350_gpios {
+	px8618_xin_default: px8618-xin-default-state {
+		pins = "gpio1";
+		function = PMIC_GPIO_FUNC_FUNC1;
+		power-source = <0>;
+		drive-push-pull;
+		bias-disable;
+		output-low;
+		qcom,drive-strength = <PMIC_GPIO_STRENGTH_HIGH>;
+	};
+};
+
 &pmk8350_pon {
 	status = "disabled";
 };
@@ -1231,6 +1304,29 @@ platform {
 &tlmm {
 	gpio-reserved-ranges = <13 4>, <56 2>;
 
+	px8618_default: px8618-default-state {
+		ready-wakeup-pins {
+			pins = "gpio8", "gpio49";
+			function = "gpio";
+			drive-strength = <2>;
+			bias-pull-down;
+		};
+
+		reset-pins {
+			pins = "gpio28";
+			function = "gpio";
+			drive-strength = <8>;
+			bias-disable;
+		};
+	};
+
+	px8618_1p8_en_default: px8618-1p8-en-default-state {
+		pins = "gpio10";
+		function = "gpio";
+		drive-strength = <8>;
+		bias-disable;
+	};
+
 	qup_uart1_sleep_cts: qup-uart1-sleep-cts-state {
 		pins = "gpio61";
 		function = "gpio";

-- 
2.56.1

