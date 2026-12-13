Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156289;
	b=nZpWepa11DkNrn3kzhJbU8/N75GgvVXLE2VyLdZZEXpqp00hW7MOhRy+pFMI9MPEWQct
	 7BE1K9JllpNCrmG4wZvPNNVIqlO02HuP/EOsog3t1XwMUzlJ84AS2k/g8Knj1akZiwlNp
	 e58UGh/NEaptTCOBFGJLFh6UhhVVkMQpAi8q474r0GUDYumDZgi04A9scgHWM/2/Tdnxg
	 W7NYfMZQcRw6LlW/eyeoxlgAxp4KwDgUIlMxyemPNkVbpnVwV+7ayu/xw3anRCXo+0pty
	 yWkGam4SP59edJJvfJLXNGefnyEKVcVInc7QsZY4fd10yyt68cAOZgCh8Zcp/ytJY9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156289;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=beXxR+TeVVpqhj0mFjzs1hzEovZ+wbnD4xpD7KIAeoE=;
	b=R481/oXYbI+oh2pqaj+cdp4TTy7wC8DiK3PUxj4jOQ/jsSC6ZTFMNkEStZ3w5q48z4JW
	 VfiYoFoRjKgdrfm3OV2/p5EhAjodtsHv5+nQUHeMuTuecMpnvx+f/HU6Z/HSTIKdxWf4a
	 Hk8C0TEk6Gd9++LxNEhR8t1NxIrYl1PO0jEzGtpyeIrDhakTHIhpx7Bax5Clx/qTQCYwF
	 wtBXF0qw57FXFneerSwBGzfcrRK7yJutSIX4k+uwp0svyHY3Bi/Mk8jlX7Q1Y9KsraN9u
	 rxerVA0MTM/OaHIh7v9QrHPDN3wadHpQvbYEHdAKAjQWNhNxkfPGTM93b8tR276eBYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8847A606AD3A
	for <mfd@lists.linux.dev>; Sun, 13 Dec 2026 10:04:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8847A606AD3A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so23298705e9.2
        for <mfd@lists.linux.dev>; Sun, 13 Dec 2026 02:04:49 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156288; x=1797761088;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=beXxR+TeVVpqhj0mFjzs1hzEovZ+wbnD4xpD7KIAeoE=;
        b=SUy3qZcTPXj7OKWpc4fJs9idJVRAiWxqQ18+9la2ALpJHTQOE9hHQ60Bts3B3kq7Fl
         o3QW+mSuDdOay96R1ZRaEVA8X/BfS63u213oc50Fx6AKYWDako1J+cCu1rG6L2HE8Lof
         zg/E3dHXwftZ61ZZCYJjTtiyPUQR8uN/8ZjXJZfhfBy5JRrQkJB/Kkzj0hqlGpkz4ue5
         3hhWv60q9a8MEwcg5nNLhh0nthrTW3u3sn/HSM8JDUbgWS9/Xpf5g7aKPecQY3i38rhc
         Ycfn4VFInRVxsF8zmMZ6WzI5cWrFPe+Jzk1o3CTzVD9SJhY0byus0393hDuFzNUTYM/N
         tbrA==
X-Forwarded-Encrypted: i=1; AL+hErFroueLssHLI4b/uHseZnXWgzwzM7c2fuGX5Q6UIzQPCzAa6lsyoBl4LebFcSVMn3KOzck=@lists.linux.dev
X-Gm-Message-State: APuU4Z/lXD3bDV9s4N0B9LqvYaAxsOVcEk6uovbByIC71PLgJxUNneMa
	Hx9ISeLDXV5LK/Gkms/KKLkcsyLznvOCuDiiI4/OftlqcDCcTGp4Yt1g
X-Gm-Gg: AZFdTZdFzj+aMWxtGVJC8wFSP8sFGWxz+/Bt3ZVwvPe/yAF7OXxLLyPOlKJubegH8n1
	x7Oic+A2r2GvuBwf8CZP0eqhaBvMYF7esc4Y8dFDhy1AI8fsg5Nalze2UuHkCBcmVOoK1ixWrWJ
	U/xyuVINA1WlEZWIhX6OF0qckWOp0PmJGftk0XjCuS2a7cwUz8lFIuRmRru8QbhF4u6Czf8Akcn
	P3UljYp6pK6p7WT4LZIhjMWqKgpqBNIZqRoSBaqoI1FyErpS9mnscZ72+aGn8vUpbADdZ1/IfYO
	H54DczUG3zAziFoauPhHU/MxzAXdAIdH+a9vQrs4nmjOG4UuTAMoIogllE5A4c3VyfZzs3uym5U
	nKplOZvLAMAkrMEN3e4EzT+y9e3b1BwuefLoJq28lNFWW1dAMSnpNCkPsvIK+aOoMMJYtsTQLFw
	Veo2toWqhYZrhRj0r7SUXU33aC0MwCZgtGAs/lJK809MmPhHbKmmVFWC0W0oEjCAwZXGd5fhyo5
	D1gigW+A3j8DYQn/l/PmFB4YunBfzGlYh2k6RKbud+yz3f5jgNxWKokQCrUay0PVTr7lMdSVM9B
	VUe+xnUkjB3JIQa16YeoWBOiFprhAUtwJWBTrgzmfCk+fO+Mo1YhzEyHCIP78ZK8t+kzQbDiUrd
	qbqU6PIubWpH0yE3qsf3NPFKUOsngsEguAB+IU+KiGnYWFw==
X-Received: by 2002:a05:600c:a07:b0:4b6:267a:dd6e with SMTP id 5b1f17b1804b1-4bc368bb958mr58561895e9.28.1797156287958;
        Sun, 13 Dec 2026 02:04:47 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:47 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [RFC PATCH 21/22] arm64: dts: amlogic: t7: add the Mali GPU
Date: Sun, 13 Dec 2026 10:04:20 +0000
Message-ID: <20261213100421.907799-22-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add the Mali-G52 GPU, its OPP table and a GPU cooling map.

As on the G12B, the GPU is cache coherent. Without dma-coherent, it
reads stale data and its jobs fault.

All OPPs keep the 860 mV set by the bootloader, as the vendor kernel
never changes this supply. 285 MHz is left out, because switching to
its fclk_div7 parent caused an SError.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 64 +++++++++++++++++++++
 1 file changed, 64 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
index 43c4a2f5ab94..89561a07616f 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
@@ -242,6 +242,35 @@ scmi_clk: protocol@14 {
 		};
 	};
 
+	gpu_opp_table: opp-table-gpu {
+		compatible = "operating-points-v2";
+
+		opp-249999996 {
+			opp-hz = /bits/ 64 <249999996>;
+			opp-microvolt = <860000>;
+		};
+
+		opp-399999994 {
+			opp-hz = /bits/ 64 <399999994>;
+			opp-microvolt = <860000>;
+		};
+
+		opp-499999992 {
+			opp-hz = /bits/ 64 <499999992>;
+			opp-microvolt = <860000>;
+		};
+
+		opp-666666656 {
+			opp-hz = /bits/ 64 <666666656>;
+			opp-microvolt = <860000>;
+		};
+
+		opp-799999987 {
+			opp-hz = /bits/ 64 <799999987>;
+			opp-microvolt = <860000>;
+		};
+	};
+
 	soc {
 		compatible = "simple-bus";
 		#address-cells = <2>;
@@ -921,6 +950,33 @@ hevc_tsensor: temperature-sensor@9a000 {
 				#thermal-sensor-cells = <0>;
 				amlogic,secure-monitor = <&sm 5>;
 			};
+
+			mali: gpu@400000 {
+				compatible = "amlogic,t7-mali",
+					     "amlogic,meson-g12a-mali",
+					     "arm,mali-bifrost";
+				reg = <0x0 0x400000 0x0 0x40000>;
+				interrupts = <GIC_SPI 146 IRQ_TYPE_LEVEL_HIGH>,
+					     <GIC_SPI 145 IRQ_TYPE_LEVEL_HIGH>,
+					     <GIC_SPI 144 IRQ_TYPE_LEVEL_HIGH>;
+				interrupt-names = "job", "mmu", "gpu";
+				clocks = <&clkc_periphs CLKID_MALI>,
+					 <&clkc_periphs CLKID_SYS_MALI>;
+				clock-names = "gpu", "bus";
+				assigned-clocks = <&clkc_periphs CLKID_MALI_0_SEL>,
+						  <&clkc_periphs CLKID_MALI_0>,
+						  <&clkc_periphs CLKID_MALI>;
+				assigned-clock-parents = <&scmi_clk CLKID_FCLK_DIV2P5>,
+							 <0>,
+							 <&clkc_periphs CLKID_MALI_0>;
+				assigned-clock-rates = <0>, <800000000>, <0>;
+				resets = <&reset RESET_MALI_CAPB3>, <&reset RESET_MALI>;
+				power-domains = <&pwrc PWRC_T7_MALI_TOP_ID>;
+				operating-points-v2 = <&gpu_opp_table>;
+				#cooling-cells = <2>;
+				dma-coherent;
+				status = "disabled";
+			};
 		};
 
 		vpu_hdmi: display@ff000000 {
@@ -1135,6 +1191,14 @@ gpu_critical: gpu-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map-gpu {
+					trip = <&gpu_passive>;
+					cooling-device =
+						<&mali THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		hevc_thermal: hevc-thermal {
-- 
2.56.1

