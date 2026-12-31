Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704857;
	b=zrHP/byojmi0duPvzAaXGsG0fu2JL2t/4U/agVj88KTiHxarEu9RkbS/mABWxDlG3VoG
	 AiBdF2N9Z9MSjU6fL/+z8SvgyogvBLLH+rKwNey4120DfskvXUItgn4/MTZ3YlaCxtHTB
	 doD3N9jcmiqeECrlHV60hHTHHyE8kN6u6l6Nd9P46ua3rBEhX0jsWQFexRLX8Z6r4ZozL
	 BXn4sipVQuyxEQm6ZXhWcbUKQeweIxan5tUvjRoXAhUUDRsg69Y4dxf7JtXieKRpuUU+q
	 ujBgNq263i5pwzl5/nz5Olv20y9g4PIFWw/Ej3fovYHIEDkxLr5g8c7tlIYpnEvJ9Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=hzz+z+IrQsqIkCSppz+GHyEqeEzRMDGbHPCkDuqYVVM=;
	b=RYp+l6b1eyVJO1GNJv1lL1PbmGztyrcGF1oT+ihjXQw1BdaeX8YkmFbCmULHJnN5HdtM
	 YZtVaLgTdxxJacleLTZX+Axyyao6FVpHQJWZ7yJV8DAC60TrSn+WCrnqV1N+iWjp4x1Dh
	 BHrN6XKsSdF80jsW9CDyOcTlo6LXehPEWxgkqm+9ReQeJDj66y3sud9/+PI3Y1Q8/dJzY
	 0yhP284uyxOQySt+gGK7dyfEli3o8sU+LiQgzcf9SbhWx0HWiPW4kG51pgqCphH4p5lR9
	 Iqpu62usS+b3lulKvcDgK1UKc0UiGfVZ0cyNgKGc1wVCO8j5G9jElOBojV0yneZeO7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b="Jq2sW7/r";
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 975CB606A69E
	for <mfd@lists.linux.dev>; Thu, 31 Dec 2026 08:14:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 975CB606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=Jq2sW7/r
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b87a92c17eso8512788a12.3
        for <mfd@lists.linux.dev>; Thu, 31 Dec 2026 00:14:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1798704855; x=1799309655; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hzz+z+IrQsqIkCSppz+GHyEqeEzRMDGbHPCkDuqYVVM=;
        b=Jq2sW7/rKWvmiWYZglPFWnFi44r01o8v0f7IcbrwnwTghkLcqnOATYEhtd3FRPLD/z
         mPOSjnCQL0S7kAfm/4fyyZnKGBsf5nBdovDVytH7SVuuV2CHY9t5SSqlZpYi+6fEg9qK
         en4yPfpg17WlwuAdbUtN6Pvb7crAqC0+rpPQ9HRLDi9/ZvvySl74SXOmyGOUIt4x0e00
         RdzPh/j68ik7Mn+UdkuYOkuqcSJZKbpihTnwF92PQul67uKH7qUB8je1sahr+kk5cCtZ
         U5iszBQ5qOsjLTNAuqZt+IqZsRGguyfKb9V4IU4blZxhlu4SYjfHD9/1tKImLulX/CLi
         4PMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798704855; x=1799309655;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hzz+z+IrQsqIkCSppz+GHyEqeEzRMDGbHPCkDuqYVVM=;
        b=nfQyDMaiKUATWRq4S4gLzDtyXQPhfAQrrJ5CdNFcZNo5qq+1HwjB4NlDlwKW+CMKNk
         1DfBi/+How+aqto5vdos80WAEMT0ql0BK4oDb69DROi/vulZaNvbHZijHLX/r10oxHy5
         zf8h4Sspb/gNRqebM/9GvYh9rR4rTvFeY6Q9nW8KIAeh3qipTwzZBmvEzMfG7GMbJd8V
         ACTmL2qeQ3Gn6f6DPz6ditlaQX4i+F0b3sS9vMf/0lr1Mnv62GqY7ebL7feUq9wZFmz0
         I0RA/sgLjbT8zu2hlGWDfGK6qGu1Ds35FKgwExEhb0kgzQ+cvKJdn/XtnhyVDHe8MACB
         ZX8g==
X-Forwarded-Encrypted: i=1; AL+hErFcBP+IqH3ESGH5iwJJkdfZDyhAlqiQUlyV9yd3kTRTz5DR/R2/RTTfagCTrWOqTYE9G0Q=@lists.linux.dev
X-Gm-Message-State: AB4q+uG8ejxX9M3tVJyG9R+l5iK8eomnlpuUykuB8J+Ugyz/+SOX2hKP
	5uCpo3XlzxT3u/RbwUWH55kA6/4UcDgaMSOGvkwyUVL8arX1ct+9gFB2WYtuXqPXUZU=
X-Gm-Gg: AZFdTZeGvWiY91drDx1kjD1WxRjRCeLmiADzfJxKXgQMaiCalSgp0TWexzCQtFSqncZ
	qCIbzA44sz1kpAQFM7gXbJKR4Qubm/jGyyE23ag/l9Yb4pHbKLiTnrmSg/F89IpwbowzOaVvPUs
	WvajZcnA1V9USoRBjh3+mSGzCAb23qpgRZegfTyXiY7aoANIBN1eLGkJZTe9sxZKfDLOIT5hr0s
	M1LsyUwgyNUHpjjOjc/bpTasHkNa9EeBhUA8AIBolmhhfP2QWOsxhYm/Br1GDRXj+xtf6QdM/Np
	f4m+eDJ9YgZhfuZ9ES0i8X7zADSmuCQCrTs7KD+kHt7MW89fSB9gC9uLmsRnsI3p64TkPHPOHni
	MoQJmq/O1RcU4LgDB/ozMO3bv7Lg1G261W8PJhRADIGs7nBsSADlQdlloJSJ2oceVAjKybxloeG
	NRegKq2EvkV2CgrmguLGTKCf7YPu+8oOMKI3yMESDfn2ofUju6Pc99abyiy93tVKaIcJM7ZKptV
	2y8VAOErgkFB57yviPfnJoICuJYTvIkqkJCaRfTcDW6kniiRto0GWpIbjEwFrnky2cW/ItTxdFa
	ve0ScvUd6cWAFPOHnJQSlTWVNt8O0Dtsa+v7ZSLFZ1lHVjZKx4tIg285JPt35z8pF6IODdtJ3PV
	u6yQJiKye8nSOsazXeMwlZNGYIVM67U6QCE/aajHDRXTLDoAytg5AL6w4N5hNVl6TALJ32L6edg
	wdPn3lwFSaZJ5luY27
X-Received: by 2002:a05:6402:4513:b0:6ca:743e:f29b with SMTP id 4fb4d7f45d1cf-6d30083af83mr15501425a12.36.1798704855044;
        Thu, 31 Dec 2026 00:14:15 -0800 (PST)
Received: from [192.168.178.182] (2001-1c00-e691-6100-6de1-3f75-7d2d-c7a9.cable.dynamic.v6.ziggo.nl. [2001:1c00:e691:6100:6de1:3f75:7d2d:c7a9])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm7944469a12.22.2026.12.31.00.14.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:14:14 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Thu, 31 Dec 2026 09:14:04 +0100
Subject: [PATCH v3 6/8] arm64: dts: qcom: sm7225-fairphone-fp4: Add
 Pixelworks PX8618 bridge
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
Message-Id: <20261231-px8618-v3-6-6d62359c07c0@fairphone.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798704844; l=3933;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=C3Kie5wWhm3m6SRQ13kLrASzwBHuBTX58cRK9dQ2bdA=;
 b=Je3GWUjHno0+fYLBKUgaaRVRNFfFI+fsnW9XwuObBAOCyvB8WbHkH0H1DQILTX8Z1xljxioAF
 26bzL33+RdQCgkwQbdi9vD+L22qZYjXoWKytlRCrEDbNEFU+8h58A7X
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add the required regulator-fixed node, enable the PMK8350 clkdiv clock
and hook up the Pixelworks PX8618 bridge, which sits between the SoC
and the display panel.

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts | 104 +++++++++++++++++++++-
 1 file changed, 101 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts b/arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts
index 49b67f6ab889..96312586379a 100644
--- a/arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts
+++ b/arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts
@@ -58,6 +58,7 @@ framebuffer0: framebuffer@a0000000 {
 			height = <2340>;
 			stride = <(1080 * 4)>;
 			format = "a8r8g8b8";
+			bridge-supply = <&vreg_px8618_1p8>;
 		};
 	};
 
@@ -81,6 +82,23 @@ lcdb_dummy: regulator-lcdb-dummy {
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
 
@@ -816,7 +834,45 @@ vreg_l7p: ldo7 {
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
@@ -848,7 +904,7 @@ panel@0 {
 
 		port {
 			panel_in: endpoint {
-				remote-endpoint = <&mdss_dsi0_out>;
+				remote-endpoint = <&px8618_bridge_out>;
 			};
 		};
 	};
@@ -856,7 +912,7 @@ panel_in: endpoint {
 
 &mdss_dsi0_out {
 	data-lanes = <0 1 2 3>;
-	remote-endpoint = <&panel_in>;
+	remote-endpoint = <&px8618_bridge_in>;
 };
 
 &mdss_dsi0_phy {
@@ -1103,6 +1159,25 @@ xo-therm@0 {
 	};
 };
 
+&pmk8350_clkdiv1 {
+	clocks = <&rpmhcc RPMH_CXO_CLK>;
+	clock-names = "xo";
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
@@ -1231,6 +1306,29 @@ platform {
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
2.98.0

