Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797949949;
	b=jc1JF0ieFk+V0NihCRQon5v6ETcZgsQIfnLXZMsmU2ji/m1cBCoF7AMlTSvrUTS8lycI
	 7F/ud41NtcyTxlcAo6VRgzc8bqMJOIntmgLka+ZUWGIWufGfhdpUH7RjS/bc8eVNCAlP2
	 3p3nba2poq5jiQfeDGSnC+SlSt6zlvFHZN6Wm/mikYAsYfdRAck7UA3Wj7zXPVc7RHLwh
	 VUSb4lRjXZr7pvFbPKS2PI6D3VVLawI/Mp3Z/TT5zsTe7wK4s9Unx+nproJNKSmWTkn8W
	 eBB8ehO9cYovjjywGbzcYGerhCrQDJiKZXDzfORQdjUXaHRDP5eVImrhQWWhVX0R8KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=TkQ+LmM/KtXPnm+uiy8Y/p1G01YqIRGvRQGoUD2ehhE=;
	b=fbfKbh8CtogN09m7rM0jjglhARbtC3R/+dISJlHURjey6Q18OmV55VZTHAmozLpOCBUh
	 5oo/tsQFxrp2p05mxYIF2eFWfI7CNVGo6TiP0Ay4/p/en0Cbt0bICbB+mPOFCW4c6Fc/v
	 KB1krmOE/Mnbm9OCXov3t7oCPgzXRy2G8i3NALLMfZ2m/rjv3oWrJO/9MecUe4boBBWbm
	 0Er48gOwfpwjybS1NHfOkdKJI8daDprKl5qZ6kquZhKAwtg32GTqM6d2HK4kr323TneV4
	 jl0FIxy800UsWuz9gCb1ixMXs5/NFzSRghZNQeB82Nj0WgCRsOHOf4aKuVFAjmeO8zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=iNlT54G5;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 971AB60A2615
	for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 14:32:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 971AB60A2615
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=iNlT54G5
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c59a1620ef2so147476066b.1
        for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 06:32:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797949947; x=1798554747; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TkQ+LmM/KtXPnm+uiy8Y/p1G01YqIRGvRQGoUD2ehhE=;
        b=iNlT54G5GEy/HTtun8jAt3MfWCstxt2Ns9MggjJnsP5fZa3ZiLsoKP7pac78ybOJl3
         e1RCH9szaqk8QAIfD6WwHnbUWWwpcz2CkrAq/pnnVrvmc4OGorw01w9wqCDbZ4zevUpz
         NlG0B4ua9vf6/AMZjqXFKygpv7KEACwpMfsJ6hZV55X0r0CxEtNYEB8ltcSZj1yGCl3U
         EGE0yDEiNaeK8c+lI77aMc8L3u9l83k/sgPqB7SYS6RefCwXbevU1Y2dLu8SdG2/Me/l
         8BPYsZU4cUTcfhenIPdl/iWxBNZ0OhL6kEJv5cjzpq6JPBNvnd8CMGyT/bdUQgy8Jnp0
         znEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797949947; x=1798554747;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TkQ+LmM/KtXPnm+uiy8Y/p1G01YqIRGvRQGoUD2ehhE=;
        b=AcD/fG3qH7ei1fbGNK5N6Iu84i/6JtYntp0E652WXFofDcHg1vj+bvxtH8RMCG2OU6
         j3OLQBvfUpk2/0AvTJgUXm59jPXv1vzJXDSo9bbi8xLdVCjO80ovFRvUcUHzXSFJzrLI
         p61x8VFQsVfcix6RAvpjiwK4JMPVt6Aicl7z2z6N8g59KOXUXUQngOMOr7JmA6GrDUso
         dWObO7O4m+p7ex7islXgkiVs4RnN6/gBHiD9Q7DLTSSlBJ/UnBpYROxlngKa6gRx3LsP
         +wxYoloMH+fDTaR1s2Jw8w3nua6v6iD0vX19VMW0VTly3rcFEo4Bbf0TCh1CgznQU1ch
         m0sQ==
X-Forwarded-Encrypted: i=1; AL+hErHzA1RorLdr1Dh3mpukMeMtkO8umweiUauBAd00B0XXOehMLf2eY3I6CIoMgq5k4tr1rqY=@lists.linux.dev
X-Gm-Message-State: AB4q+uHUd+CAati3KbaYSntBUQjEPQL1qtW+s1A9cWryDSoVLuK7uAuS
	/1BF6XQlKzArr6ILRwQn5D67Om42gMSJedARLfTVATpy2xmppeL7I+clkPMo/L9hg1U=
X-Gm-Gg: AZFdTZd8PIb2hpQIQjeGAOvMOetMwN4mt8D/0rh9VqP/2uNhxelmexrQVfAzlWNhWDr
	/H1QHJbMPa/85/Gn1mjTe2RAkrcZ8s8aJDGagBhS6n/AlwLOqQOUKMpg0UXIEO09Rbk4sF8OuxA
	+jAfI3rcTYAcweTVGoI6df2wPaqSzzggsj/SpeZ5JxkkLKgK0UL6MF+4QrrgdHYVuEtFT+Vu4LF
	jOnTD7EzbSkmiZcVzJ5wKiv1D1/wBHGegLPiIHM00LdAeU32UUERNQo8S1M5zh09Nn1eTXi+HoQ
	WfvBfoM4v0v8OZ2+4Eh3SpdOSdnH9+vKnVu7CGU/212gZwvDGvZySa/UuGwphHeS31hueQMBZ/p
	wy81snRw6DuOrBYggj+t9d8Hx6aBNVEL17e2XTVwsj8+F4+1s5bfftYC4auBtWqBB1klqAfX7Gc
	Oc9Hsyi7w5a10cuFP38TQW91B/TbW8jZVAmQahRx3fFmHI2sYC9kx8XVUBeWLOgXowaBKgUF/J7
	QySUIEzkKRsjvG7cFb0NkF1VULiYvqBhl5Io7aD6jTuvdO9QiHLlmx864WS80g/D/WSdVsWKmre
	Yu2D/PJX42aI/KjvNi5jCHDyaMUzlrCgqycZTnQScJhLq5waI2O4B6/ys4Enir0zfs7SVW5Ow80
	WFEJF6qHBgp5098gBsW4b+CyGPVFRhKthiFfYjlIlHQYv4qjMBA==
X-Received: by 2002:a17:907:928b:b0:c56:2fb7:7d50 with SMTP id a640c23a62f3a-c59ea82731amr157733266b.45.1797949947164;
        Tue, 22 Dec 2026 06:32:27 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3373sm245855266b.44.2026.12.22.06.32.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:32:26 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Tue, 22 Dec 2026 15:32:21 +0100
Subject: [PATCH v2 6/8] arm64: dts: qcom: sm7225-fairphone-fp4: Add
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
Message-Id: <20261222-px8618-v2-6-5b8052d07339@fairphone.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797949941; l=3866;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=+ihtO74UK3F3Fako2M/aiSvPIWsv0aBl9uiQOpPgC1c=;
 b=AWubHsV45GSOxawMWImhGx4rGXu7Nm0GWBaAatNaurfnyfhA9/tOJ9N/dOAUGQh2Vlv7HPO6n
 +iGhLrfswtTCv62EyaCkNxSfEPBMQhZfeF15cpMqlnD98oKywd7vVqt
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add the required regulator-fixed node, enable the PMK8350 clkdiv clock
and hook up the Pixelworks PX8618 bridge, which sits between the SoC
and the display panel.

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
2.56.1

