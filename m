Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704858;
	b=E6eBInJKSCvOB2YabBAAF8rExyd9P08PkfoNXWzEROXJKSGp4vid3Kk8kVPkTaH+4/91
	 w0xlmHxoXGN15bMDxdYDKCyclz2EsPSKNpDB4TbkpU93efzk1MdqVc+Vcw2i2W3N3k1Hn
	 DpxwhJZitcbNNG5wgWXHWHsLUZK2JefYd4W3ux9T0b2l/iJOfDgox1cYU5i85X3pb96yj
	 BaphzAGSlMpbL3i4Vq4Pod5voi9aI8Z+4nCuBU68LqFLbjemqFuRlRgnpnEyl/o/633Mp
	 lNz8Vc/1GMZya2+MiYzfHw8+7gtIV3ru217o/w/+nNcfXPSGAh9cI9EaqsZVH/5weqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704858;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=0EN9a/HE9vYH8NH8t3nklZOOyKMntHJ8TWuTghcisVs=;
	b=hTHNYO4OyI3BKX3q91KKznqOxatM7rMAUR5lJCPyHU3NR3nJPha2z/VAo7W43FIyNlzk
	 fYpWRH7C5gvxbiKpnUzu5nz1O4FY5wXvYvTTSsAhavEQDnPTreRIXafTLQeQUalKcMWrY
	 E8vBiRCOWXOHNDMe9q7viuroX8Rd6EOg38hMIbEIZR/GxXmO/DKgCpLAn2qX5aqeReD0I
	 MrWAB+rUUB7taNNwf7b/V41AO0nyv+QFtGbrZ7HG9v6gmO+/GIn5p3sWR1bkhFMg2ZB7G
	 DfBcDEeN3iD3aQ5k4fNQ5Sp0PWnmVl8YPAcfqBa/nh+eGlpc+CX1XdaQ8VK3AuDwMwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=4yn5FnWm;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C90B606A68C
	for <mfd@lists.linux.dev>; Thu, 31 Dec 2026 08:14:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C90B606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=4yn5FnWm
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6de557d8bbcso4225507a12.2
        for <mfd@lists.linux.dev>; Thu, 31 Dec 2026 00:14:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1798704856; x=1799309656; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0EN9a/HE9vYH8NH8t3nklZOOyKMntHJ8TWuTghcisVs=;
        b=4yn5FnWmSM2z3VMjJDCR20qNQxuOhmV8CluDEd5H9lHdW+IQW0sUf4SDA2ZRM5mz1J
         YPsNmI07wBlePoqEvhfnyZsVmmYMF/JYC02+wTBp4inrXB0tED2nHIwNt/E9ct6XAe1t
         SU430dlf6IVO2mPBgnVo22VdKq+WRCxvyqgOasEGMZeDR78/HfD5iECfFvsZCJwdCpPy
         yaSaS/OtUszaJ1QTEmgEfU2Q8iU2XcBVPDNdH1bOMAIQ0+8rPk1RVuvyBWeNwpl8CmQr
         piB0eePqstRodMaZqi1hj5y3yyw6nH26SB/yL1VAwtD/Lx32oMVBgZJEjM/HsZZQimtI
         DR+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798704856; x=1799309656;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0EN9a/HE9vYH8NH8t3nklZOOyKMntHJ8TWuTghcisVs=;
        b=Fgwn3CqIwyHOp6s8jzUg2PqCVZDaGizqd9YYy57BGAN0l2mVK9kFFRbny7EFgkomw4
         Q47gewjaXp0EYYK5Plef7TDfg+tZu/5bRV6MxJg/efI+dI2zsoke61kvPxjItpcRH5hX
         6Cvx0oBl7QNr4CugAvNB3pWNZn1andFFfKWK5j7aHjYpC3rzr9stZQdC/08wQ3hJZpu3
         OvljPXcxIbhW9lViaMGoz/C4mKJkp6XvWQfmr6NonlXkyKJfxci7HsPiTeY835VoS8Eu
         Wzf1HUhvKbHhreRXJO/IomdBHyV8eTtbEMm/xiFA80W5lWKA7QrIosWSM7oO93heNgRO
         uVVQ==
X-Forwarded-Encrypted: i=1; AL+hErEHw6WHTrlmr54YQ3JcTyPYalPaHB0UDtNMhNjjcLnFqOOtfL4jEjZytuMC9B4VkACifR8=@lists.linux.dev
X-Gm-Message-State: AB4q+uHMlqemeviptKw9KRnY4EK5MbpFfmh6RsLA7YJ9wQmmzxS6qVrb
	s4n+IesrnKzzJLhoZdYngedPqzgV3hMVwIR/AzgFEwSmoZP88yyZz03nrI52ZQDLuyM=
X-Gm-Gg: AZFdTZeLW6QCdVbUbotoffRunLafC+VjIDg4lhGnJ0nnS9LkbeDv2avd5veCoKksKqN
	VgXj54oemlJ0thRQCvR0KbyrW5VMRDreAp6QS52hU6hhq0+kMylcH14WAaU84CvcmxsL6XbWiEl
	Ajj+wtYC2LQAfCptRSB4b4p4TEWmWDxInaz/i96HMN9WALGPArj1aHZrXGUppPUY5DjN5s/Qgnd
	M/UXdcWvstGhdO1m5XGU5AhC4KDtWpNpxTXKp+d+mb1ZNfdV+AG4sQSlhReC4qZBwPF2Zg7qcRQ
	Bre9H38xPhN479+7aQyKwbSpgCg4PVLFe27Yf1nhr+IKKG0Zh9IGF3cypFbw4xFXDl524lYt2ea
	C1E0xKqPIkBsq7wO8ldDOIqU5wM6wscuLiCUcI79AdHQ1A/Ap3FJ42yOKsF5UZnbDtDH7+XaJz+
	nHYNRudmgiXtEcU9KUuYMDCjOOVQ99Ri+s352jtMpnezs8RqEcObdBx7AcGIe76x0+Ks18Q8lXX
	cjTawiOS4UWwx9TwYB2JIh+7emvCmnD3UOYCjYQ41KwtVt4hf0fi/+ToZBUnHtY7AJSiBv412vW
	lkEDR6UvJ8FMRHZkfXsrldNEPXIb4NO51oZg5aCPhfSBSAtYUAm+FZaADWZpIoc+YW4US4TfOGg
	tJFaAtaef+R+5yV7Tgw0Ql+NRskBQFmAHoFIE3rObB1oiUg2XT3rKm9N7lWSenXN/O3lAoCQ=
X-Received: by 2002:a05:6402:1952:b0:6bc:a904:b397 with SMTP id 4fb4d7f45d1cf-6d2fce4bc05mr14898305a12.1.1798704856578;
        Thu, 31 Dec 2026 00:14:16 -0800 (PST)
Received: from [192.168.178.182] (2001-1c00-e691-6100-6de1-3f75-7d2d-c7a9.cable.dynamic.v6.ziggo.nl. [2001:1c00:e691:6100:6de1:3f75:7d2d:c7a9])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm7944469a12.22.2026.12.31.00.14.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:14:16 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Thu, 31 Dec 2026 09:14:05 +0100
Subject: [PATCH v3 7/8] arm64: dts: qcom: qcm6490-fairphone-fp5: Add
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
Message-Id: <20261231-px8618-v3-7-6d62359c07c0@fairphone.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798704844; l=4079;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=deygcbgXuGIwKu4TcnGXEg4MULjxmuBhsDvF+nEaAZc=;
 b=zxTkgctcmka1Pu9UYhHQp3mp6mmiyIoD8I+u/1wweU5islF2bTy8V+nsdMEk/VpnGd6CgGWd/
 nOiVbg74H25D69x94xgxIDNNlVkrdEkcvcYm2eqAres6XiH6W7U0imd
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add the required regulator-fixed node, enable the PMK8350 clkdiv clock
and hook up the Pixelworks PX8618 bridge, which sits between the SoC
and the display panel.

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts | 103 ++++++++++++++++++++-
 1 file changed, 100 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts b/arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts
index 2758f1f57ac0..dfc6081cf0b9 100644
--- a/arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts
+++ b/arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts
@@ -51,6 +51,7 @@ framebuffer {
 			clocks = <&gcc GCC_DISP_HF_AXI_CLK>;
 			vci-supply = <&vreg_oled_vci>;
 			dvdd-supply = <&vreg_oled_dvdd>;
+			bridge-supply = <&vreg_px8618_1p8>;
 		};
 	};
 
@@ -180,6 +181,23 @@ vreg_oled_vci: regulator-oled-vci {
 		regulator-boot-on;
 	};
 
+	vreg_px8618_1p8: regulator-px8618-1p8 {
+		compatible = "regulator-fixed";
+		regulator-name = "VDD_PX8618_1P8";
+		regulator-min-microvolt = <1800000>;
+		regulator-max-microvolt = <1800000>;
+
+		gpio = <&tlmm 42 GPIO_ACTIVE_HIGH>;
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
 	vreg_usb_redrive_1v8: regulator-usb-redrive-1v8 {
 		compatible = "regulator-fixed";
 		regulator-name = "USB_REDRIVE_1V8";
@@ -885,7 +903,44 @@ vreg_l7p: ldo7 {
 		};
 	};
 
-	/* Pixelworks @ 26 */
+	bridge@26 {
+		compatible = "pixelworks,px8618";
+		reg = <0x26>;
+
+		clocks = <&pmk8350_clkdiv1 1>;
+		assigned-clocks = <&pmk8350_clkdiv1 1>;
+		assigned-clock-rates = <19200000>;
+
+		reset-gpios = <&tlmm 40 GPIO_ACTIVE_LOW>;
+		wakeup-gpios = <&tlmm 43 GPIO_ACTIVE_HIGH>;
+		ready-gpios = <&tlmm 47 GPIO_ACTIVE_HIGH>;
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
 
 	typec-mux@42 {
 		compatible = "ocs,ocp96011", "fcs,fsa4480";
@@ -1035,7 +1090,7 @@ panel@0 {
 
 		port {
 			panel_in: endpoint {
-				remote-endpoint = <&mdss_dsi0_out>;
+				remote-endpoint = <&px8618_bridge_out>;
 			};
 		};
 	};
@@ -1043,7 +1098,7 @@ panel_in: endpoint {
 
 &mdss_dsi0_out {
 	data-lanes = <0 1 2 3>;
-	remote-endpoint = <&panel_in>;
+	remote-endpoint = <&px8618_bridge_in>;
 };
 
 &mdss_dsi_phy {
@@ -1175,6 +1230,25 @@ wide-rfc-therm@4 {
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
+		pins = "gpio3";
+		function = PMIC_GPIO_FUNC_FUNC2;
+		power-source = <0>;
+		drive-push-pull;
+		bias-pull-down;
+		output-low;
+		qcom,drive-strength = <PMIC_GPIO_STRENGTH_HIGH>;
+	};
+};
+
 &pm8350c_gpios {
 	pm8008_reset_n_default: pm8008-reset-n-default-state {
 		pins = "gpio3";
@@ -1462,6 +1536,29 @@ qup_uart7_sleep_rx: qup-uart7-sleep-rx-state {
 		bias-pull-up;
 	};
 
+	px8618_default: px8618-default-state {
+		reset-pins {
+			pins = "gpio40";
+			function = "gpio";
+			drive-strength = <2>;
+			bias-disable;
+		};
+
+		wakeup-ready-pins {
+			pins = "gpio43", "gpio47";
+			function = "gpio";
+			drive-strength = <2>;
+			bias-pull-down;
+		};
+	};
+
+	px8618_1p8_en_default: px8618-1p8-en-default-state {
+		pins = "gpio42";
+		function = "gpio";
+		drive-strength = <8>;
+		bias-disable;
+	};
+
 	disp_reset_n_active: disp-reset-n-active-state {
 		pins = "gpio44";
 		function = "gpio";

-- 
2.98.0

