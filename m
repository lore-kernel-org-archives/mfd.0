Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797949950;
	b=G8B8+y9Wxqnt+Cs0FP4xgzAVT7QmYA5ZxPlEdv9swrP12ovomczy6iiq/1UWv75zC/6O
	 MYD++hSIG3JB6M3vGiBVjiNmgRAbOvF1kw8ZQftnlvKydIRjpvIDIwtjYGZRNx1jNB4Xs
	 EOBz8frD5dNgkaefxZU28VegSqwmN2ug77HqaVeoMfEOaEvJJ9VwTwVrM/V5N1xEJzDFI
	 jVO5FzVdWh0lbQJxz5J+3CiXihc/uLQM+nbVouLMFPB3ANDH0k8NARM7FuIRoWm03QA3B
	 vVAEQPxwzPdoH1nhw/0oS5Q+g0dhHEqYDoxZNMwmCq6zYEfgF22nQUMP5BJeROBqSJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=O28QsflKMCTfTaCeCZn3bGqxJbeIJEvRcMugVjQZD8A=;
	b=j4TFh9Lz5mRHG3JmfybkCxcouNPHMFT9DZGuSKnAO1RVWoKPDUwsZ8ZhqadnaonL0svD
	 S9RKhUsGFh4Y/Sddrss1BzDMh5NcRfMo58URTXTd6JY68aw5EXiZTLIFAS25gJswe8RFN
	 s74wvYoNC1195Gt7zGCPlnMOJxeH0iy8e8IXk61CrgI7412P3sKu9XNB9pZ9ZwG8gPUBK
	 ajWG2LOZ5aJC3LTs9Yt+3uXzq8TR3Nmo1ellc73sSVO6iBb6p2HmSBczuzaniI3Pqh/TP
	 Sj1UHuyloSEGF5T2Glawgo6NImJ2GKkCusZYdMcvsrTAAeBAZkKPFHrKQwOzQImIh3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=WzUVsyzC;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B121F60A2630
	for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 14:32:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B121F60A2630
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=WzUVsyzC
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c559930c761so109781666b.2
        for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 06:32:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797949948; x=1798554748; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O28QsflKMCTfTaCeCZn3bGqxJbeIJEvRcMugVjQZD8A=;
        b=WzUVsyzCEPEV1iivJDke7sRVXQpg/BVhzQhRMI1fJI+alv0CYYWfu/Q9wuLHhTZVER
         rFVd4oWUE11RG7FdqF2d8Iy5YLxOdcgjWJLZ0eXn9QTFt/41gO6Ku/ix6N5GUGLeU8Bo
         xfYAJsAg6iEHn7DM+5ulJoLDhay9aHOuNex9ScKrCQOuZ2xlbcAwcjpAhEBrkRNwEvdJ
         rMJ7F8opzL488xKhNKvLGP+sZbLVBHrSe0vEEZEVxHgPStpOQVqLivY/H7srWjNztqqR
         j/gm3o0LySw3uwSv7OMSOL87O5vms5HsXcl7tXlwlZvOIFIZFrFZRto9W8Vif0P+xanZ
         MIXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797949948; x=1798554748;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O28QsflKMCTfTaCeCZn3bGqxJbeIJEvRcMugVjQZD8A=;
        b=J5/7L4IL9/Q9Vs6YH87SxNy9BPidI0hkOPQs6GxAXypMpSVMulvn3qkHMNn34+fcua
         pgP0+X6vHmpw7oT79J1+9NOeS/H3pbgZtnGnu/tPvm71AjMHC7q4PJzDLBiLlCuVSdwq
         be3rRwMrV8/degnwIs3PU3ZpTWIGSYSLuV0Xsv3VzjeFiAY9c2bRKDvjV5U5utrykS80
         iO1PDnrDDZBszcCqYEVidkIgmt1puWfcDe1Ts1C9R+jUV36uwCiwRUWcGIEncATZuqjF
         ZxLcTGMt5TXTtLlB1NJjRiNkcUlEyrBee9M63TxpMFFl7s5hrnna+kjY3OwgxMWiUZ+6
         mMqw==
X-Forwarded-Encrypted: i=1; AL+hErHY09FM02SsvpDnIvKd1P9B9AZrZRjor3kfweFxl4G4HaS0CG4GIPg2kdieS8nU0pwpSn8=@lists.linux.dev
X-Gm-Message-State: AB4q+uGIRMVUSD0eWQ47ptmeNMynnUxeLq9r3m3Y0bknCorNl8k+OAkb
	q0VtfFPLD3/j7Iqg4WN5ycU6SWpnpstPUoMM8Wjxug65W7frFljJAqxG+FnHGd+F/NI=
X-Gm-Gg: AZFdTZdkKtHVOWJo5gshJMtmOl5vGbY+WG/RvF9XqZNNepAhS0kHCnMyNXtXzETWnvX
	WaaCFboQbIq01a78M1EFfobRnhn88urRa/oOw1y5IS1VsMUe6IUujwR9w38MvR3Vtkuy65kgfgc
	7H8zxQR2o5cD2dbxYCjfcEZP1KC+IvbtARL8fYQDVPguq+q2OHekjw/6RZ2bMLU9ZrfRqVOHQ10
	YEBycnsMR0ayRzpbO6f45TrHcH+95bq7vbAsRHTPU6c45qWsF44HbLND3W9HWMBT4puApFcmOjc
	Z43oCkKlPHuDOz84XNGCVUM2cY5BS9R7ReyPM8gNH5HcKBnVaCUyM+asRosMdMLFjnSe8kffbrV
	uyB4sxrG7aVkHhLyTjBefcmEfWdLMcHWet2gXoizlIU2JsB/mEVICJYqs5Hr1bHEpHZPU/z5n3t
	qqhkbR8eNeLjUrwOlUgZbkNs5cVhuxRBy5GoBT7OqkRbjlxOlhMFlkj7PDtnO/y2BZ37/JkhMUw
	iPUnPyWYbFG0n/K1uanAVp3NMbFhl3tz16olt/obhxP6oyXZP9+MzV+C/7fVnX+7O7sWQzJAkNd
	SF6hNVElO7ClYrSkOmWsx3j8KQdh/CWMaFhVbtRg6wHQi2SpN1yqxWO4GCwZofOfmIwvMfUXpYb
	qOrKuqfS1VBBnUA06Q7jIJ23skQnW
X-Received: by 2002:a17:907:3ea3:b0:c59:dcc9:e7f6 with SMTP id a640c23a62f3a-c59ea93b7eemr177275166b.41.1797949948094;
        Tue, 22 Dec 2026 06:32:28 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3373sm245855266b.44.2026.12.22.06.32.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:32:27 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Tue, 22 Dec 2026 15:32:22 +0100
Subject: [PATCH v2 7/8] arm64: dts: qcom: qcm6490-fairphone-fp5: Add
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
Message-Id: <20261222-px8618-v2-7-5b8052d07339@fairphone.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797949941; l=4012;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=z2Yis1YRqCUpzXos4e+tSO8JPprmty58VtGhMBSeCxA=;
 b=BLVM2LLuBcv4u/oifd2OY1CM6xmA/xbVJz1fazQjDFfhdmVYV6Q5cF1H0DC5dKS/XqFoq0yte
 46GLFZvNAEwAvAfRXT+KleIqk/++/5ATclUat54SgWGrviaobFZtzu6
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add the required regulator-fixed node, enable the PMK8350 clkdiv clock
and hook up the Pixelworks PX8618 bridge, which sits between the SoC
and the display panel.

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
2.56.1

