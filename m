Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611999;
	b=rjmjYcT2d6Oj28eN9bsSEA//TQYUHINMEMBqJ7aTKc/fgOIcTZYIh1ebozGYdKK8xxTb
	 w0caSHw1xesfhSK/CJvY8pFASiSSm5eoXZzaFUmjZX6NMBvEgNSwkO6rtsyt6sxxRBBa5
	 13eDRtdqZXz64Fhtj0DQbpJNUHJncwuyzsIq1EB6SwkC1B2OWoaqK5vawqflv0dEvQHDp
	 9p8h2LPa1GuV+WeChguuDwW8LyElG/rK5P2E14HR3V9bZEFrQC+qZxzvDs2WNYBWobyZn
	 Sy9il5/6Znrev36b+kcK9Lpj10zszf6pfOeO6x6lfoTm0uxpIw90NyqhqbYvgh8XHPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611999;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=zq9XMu+5qYd/JPchDM27bhhIDr+ElJUKcOQsLJjR4Ho=;
	b=kzBlGKbTuaKkjtZGa0UUWlkRLRffNi8njeA7omshQg+iVXQ0TfhtR1d3v56+OHqeuaT1
	 Sr3fKYENvIWkA7OGFVt8n7Dffp4aDl7i+m4r7JAeDhRqaZc2mC1C4kkbF2m97QlnVfbbg
	 77cs268cVAhD0AO/ABpvRtBl1ewksPU3+OP65eCLCA/ksigUkiqQNrLxB8lBRlG7h5bLf
	 RaRMkxYRCzuXUcemX/y37O22eXyUEjuc2l6LL/8HOjrgEhJpSfkkE7/hR2+31vPDN468f
	 7EV+WnVO8GskQtW31+37QC0dm1d5ydXha/Um4X5g6gWlqVQch57uRh5SKpaCGZv2aOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=cyjXz2ZH;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0CDC60A262A
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 16:39:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0CDC60A262A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=cyjXz2ZH
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c55ca0025c1so375126466b.0
        for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 08:39:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797611997; x=1798216797; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zq9XMu+5qYd/JPchDM27bhhIDr+ElJUKcOQsLJjR4Ho=;
        b=cyjXz2ZHv9KRdx2LweSxhEBBg3zwcV8yKD3aUku/2cFxxCRZrDKsP7jAqB69yNxNKn
         Rh5htL8N4QWJB+OiVhrEkFlK+7mu4+CnjOrVWoAJ9gx3XfvwmDvzpdxui0T+1QY+EWkG
         7mKRbEUC1DTtb9wib42ktse3B1EJ0xE0gz4T3tmbwRh8YDefoSyltifa2Qna0jypgHd0
         BF6Yu2W3Q7mrzvrQN9Eb/E2U7tnDhRUVRkqg3nE9XjH1LVweSopWZiSHLaexAP7ntsbg
         bEkeoIacC0ZRr3ld7Dsb3hJkRP6SNOsRQe+Z22oL5BztwmWhm9YLP080NO3CxJVVjWh1
         dmWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611997; x=1798216797;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zq9XMu+5qYd/JPchDM27bhhIDr+ElJUKcOQsLJjR4Ho=;
        b=nGIl5ppKQ0+lp3KCJlWne7kJs2Nev1e/TF07oI0dDVua8S4opXawIG0OtduTZO+8JJ
         PSlIv2CeLgSVOCGdhMO6lqF2myzWx5d4ElBYfpwHegtY1BvMbMShuXjlO2qGzv6faaLE
         hWxSQUdoilDVe0rf3722uLuVbEWEOq6G3cpilrAiTnWBaGf9jwreAxfhyGPw0g34aWiL
         dTXpsqQfVm1gMjDmK83Ig/inEHB+C+I+//QMrVeLpi5hB+xGOwCbVW4AYm5V0DumdT/U
         /AW+OTNN/ZJup/Qakox4ZsiClLEEPFXn39sS0FMlLLzHSMUaiyWEVWQ4T+8CfN6PrTmq
         rYAA==
X-Forwarded-Encrypted: i=1; AL+hErGGkOyB4uCLf7TssGFrrJzkAwhcNOyNscjlkSZDn8HoqkRxuWbxtDpZRC0zbpPKpZ8FgiM=@lists.linux.dev
X-Gm-Message-State: AB4q+uHmKqcE56P0zAs8ve9hrGgR5eyv8DpT2p9oDy5QnhP/6tFy8IRS
	uQxd2yj88Iw7AUcHE5mWZJhGQfzPQdbBXWXStVtSRYMJ4Hw4NrioNX+euF7hV7Lngl4=
X-Gm-Gg: AZFdTZdFtnwIcmRru08xeqD9rcOjzr9E6s5fQW8X9Lq3xnDzcSqgB7ck6ecE0Z/Tcyc
	bZtxSYc8AWqlIGIftDjjMJEYvip9OwuVFaQehG+SP27AJKTlGk8XEg5WrptU7+fkdJNevtq/LjK
	Y+XkGkDSBoDOFmeRJFNnMLY/S08d+1O8pRn66+vg0MTAFwQ6PIp9/9Dq0QfhEhst9Fl4W0KK6vm
	TV1LG/FGIb+T+eYSB9gOWSSg5wPrrjJW0icx4RdIMENCvndD6QrJPb34ZllJXD08Y7crgSwe0Sy
	SI65eziooJ6oqJFCqf8h0bSwwvnVLhf885o8fuZgnuhnwdqseCxmN6vzF6dPmDVvE92hMOU6BiG
	zCNIMQfEsP7VfE4YFOafXVkboUzKcJkl4Ag644SyJnQ3WWt3lmzVd9kT9TDDywy8YvixZHK8zFd
	Fzpb0rKhQUeSaTkmIOkKQnMOIMYPs4F44Sldq3mf+ygB+Ke0peG8PPZjbCSjCBOp/I7HCPZw7KL
	O2dEDi5IBbaTY8p5OmOTfLD2gp0uCPkPAt9/z+YM0KIUndWjtXuRnzO8dJdkigCjoCq7BemVRL6
	32FlIT5PIS9oQDL8s1BcTzLfd5f/fnpdsOUk2wZkrNMCPoXTQizgAIuV85PNLww7bx+kXfcMymx
	7oeTwBiywiOJ3pddQzpX/SSnS7Oyf
X-Received: by 2002:a17:907:3d9f:b0:c56:397a:cbdd with SMTP id a640c23a62f3a-c56a35bce92mr424008366b.23.1797611997136;
        Fri, 18 Dec 2026 08:39:57 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f122e1sm273991466b.83.2026.12.18.08.39.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:39:56 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Fri, 18 Dec 2026 17:39:45 +0100
Subject: [PATCH 7/8] arm64: dts: qcom: qcm6490-fairphone-fp5: Add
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
Message-Id: <20261218-px8618-v1-7-ec6569ea3b1c@fairphone.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797611989; l=3782;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=WsudWWJ+yNuxWbYLthJQJF4mB1PVLPX3Qvx17OwGHkw=;
 b=KtSNYdyMHlS8eReC9jWx6w+zc4vUDuUkS9UFnECfX6BS/FAv5q+IOMNyREkIev/mJFcCN7yQM
 jWMGzc7RDnxDNlxuvyClRyxj5aC2YuBp7iod9XcO+2lwxHNLdjx92+j
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add the required regulator-fixed node, enable the PMK8350 clkdiv clock
and hook up the Pixelworks PX8618 bridge, which sits between the SoC
and the display panel.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts | 101 ++++++++++++++++++++-
 1 file changed, 98 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts b/arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts
index 2758f1f57ac0..e2ac546cf26b 100644
--- a/arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts
+++ b/arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts
@@ -180,6 +180,23 @@ vreg_oled_vci: regulator-oled-vci {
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
@@ -885,7 +902,44 @@ vreg_l7p: ldo7 {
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
@@ -1035,7 +1089,7 @@ panel@0 {
 
 		port {
 			panel_in: endpoint {
-				remote-endpoint = <&mdss_dsi0_out>;
+				remote-endpoint = <&px8618_bridge_out>;
 			};
 		};
 	};
@@ -1043,7 +1097,7 @@ panel_in: endpoint {
 
 &mdss_dsi0_out {
 	data-lanes = <0 1 2 3>;
-	remote-endpoint = <&panel_in>;
+	remote-endpoint = <&px8618_bridge_in>;
 };
 
 &mdss_dsi_phy {
@@ -1175,6 +1229,24 @@ wide-rfc-therm@4 {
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
@@ -1462,6 +1534,29 @@ qup_uart7_sleep_rx: qup-uart7-sleep-rx-state {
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

