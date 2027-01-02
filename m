Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798883623;
	b=P/IdOC2THiqBEtXA1TkpXLQQKkvtDiGGBts/XYU4lEQASo4P3V0ocOg7BBcFoppxPJhV
	 zWI2bS7DnVyKN7JC5vwuPn+NQlwdh2LTxny76KfnP1UgHq61cU98xeLejriIUH4FssA4x
	 hfhDplwufv7HqpmgedQle2p5CWWunBfvhzNYOtP/0k7lN/HHZBTIgmyoda/40UYEKa2gD
	 dEYFmNLqdH8zGsSqffs6R70ry2dIt9i+mzA47opzrxvnvYxbkT644hGLj/Bm4l7KehUnf
	 vGY1L2itJXgvViKkd2j8kafA6L+0V/CDTnSs/nqrOnUlizlcgWMZwhwRzsoM7ku7jhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798883623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Nk5BdolngGMVQi0ofNoAQB2Fu3Eax6M/P+8hB+TjPvE=;
	b=ff47ng5FCeT1XMBwqB8cALJE8uPbOeFM/sEuBjFiNjsvnPmEfhjF7HdinRPeBF98965a
	 lh2LEWr+W6LBdxAiheosnXXGhDhPwIUF+bZdbHtryNkaINZA4H/iK3V7Lk2LnNedDdpRs
	 ZAl1vCCUeDHIWsCtfPA8Fk8SWkpe2fYa/Ya10GPYWQitrczxxPui7qmbLIC35X+l+AXGl
	 Z6sQaREcPeVgqzq/hPJOWAJdco9OoAyWN2dt99NpCBpI9jvtktYGimR05KQWa6igpQJPG
	 jMOy0X/0gCFAc0S3jcMMwQHwfyyeJxxMjnntukaBa1K8u1/Mw7Oims2xawGb/hT3KGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bs3rf4Cn;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE9DF606A688
	for <mfd@lists.linux.dev>; Sat,  2 Jan 2027 09:53:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE9DF606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bs3rf4Cn
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4f10ba7c8e8so6020440f8f.0
        for <mfd@lists.linux.dev>; Sat, 02 Jan 2027 01:53:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798883621; x=1799488421; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nk5BdolngGMVQi0ofNoAQB2Fu3Eax6M/P+8hB+TjPvE=;
        b=bs3rf4Cn+obAQVNu+BlNnje3jCY9vd8rOMrHmPjbuMgex9924za24ALyohWZ7cpeOM
         B83K9jVmlJ/Amx0ThgRDokptSc2sbmdtpSQ/z9xJ/te83/NCbdq5a61YLwG/wp5Mu2Ni
         hkphH+vaawqyw8k5j2rcb/ZpnRN/UayHM9/oiGgYSCRewhFNiAwCkpOGfPo5innzvhwm
         4BnDHKlVInlqOl++0Mh1J9BXo+F16IMH+sD4UgdoniMvoiiD027cjr4mnTWoBsoS36L9
         a6Nq8xbIu+0Y57ExAILUTiNhzR0BVsulXqhjn7yujCkUGcPqa1iDSWnSeeuMl5wqa1qh
         fR8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798883621; x=1799488421;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nk5BdolngGMVQi0ofNoAQB2Fu3Eax6M/P+8hB+TjPvE=;
        b=POD+arPHOGalT4fKcGreUgRBoxFlShe2zbP8ge6jcQfthiDl4P71EwJz2yAVb0VF+N
         2lUTjS93NqEtBDcpeQFyDac1g1ZSxppONkKcBTaqgE4WT7eNU1+rjMMTk1dgsaaoLukb
         PtbSQU9ZxLI3T03YgsZ0DaYIAQBKkVe2lZ7rlAFKx5hGVUVOfeisrwgD9/Gt+NRpVgu6
         CwNlDNPpjI+heHcZOKjDCGEeEkjC84OXb0RB1IiWjpDPFV4RO0anxUNft6v+0wnH98cu
         G4pX9AWRcduJsgZufmikOEZGOLrU9qWkkXTdJRu1/q4yW2cPL00gYG3A+ubUOQAAJ7d+
         JjHg==
X-Forwarded-Encrypted: i=1; AL+hErFlJatsri29z3kbqqnWeRZ1pRM6jS+VgV5qY60mn8OrJx5auM8QETwODM+rvtbQ8FAC4tc=@lists.linux.dev
X-Gm-Message-State: AB4q+uGjxcmCX4h6pINzwSOs4wV+e/mp607DU5lZ7lXKvOCfNHtrtRv8
	G1d/g1k+6eed6t4z9HHgU/jEHqQHK2CtB4Mg/hmZVNVVc24Hglbp/n7H
X-Gm-Gg: AZFdTZeLWtr0SJtQNK7BAnZQNLE4VAY+P5DkfI4o5ycpJWIu5OblqEbOQdG5RngtH3o
	i6sL3Y7F5r7Tn/3y24eKhslLYcjpn7/7LAM39bW+THMDSfk5S0QCwJEw9PzDRJWlbMwnZdpwxeJ
	JiBquadYW+Iev76GtZ4ai23Xd/zX7L6Ds1cpRNZaUxEmxzObYuVjG1woKSaEFz/PyYwIWatCETl
	6we9zvEbEs8hLhOIjhLoT+QNVPB/nPvrH4oBMJ0EH/5QSkIsy1pmsbeXZLC46dSrgfdv8n/B6m7
	Oc33eQ7fpN+vOYI+dQrQdKPv4okMmmaD6LO16aObVfTNFaA2q9KWobQjj7CZDYFLJE8UNvaSSvi
	n5IpLvxifX0ZUiIdIUqzDEi9l7TmAmC2e65/wWOfMzY0J1qvz5KziHOOuWWisZ5R4IdAxAGY1Ko
	4AnKE/AwnmQVf5WVzphZ6QvU3F20EjTsbGrBGCvmsOPMjfH01lLpEogRyvyTTxtIXpMlB6nIzW2
	bzSwMAOIFJtf18JAcE96JSFADHuwQQqPeJXgZ+o51o4PWlRGo2lUrFuv2+YpGH+aeodYYUcK61C
	ziDB46oTlR8Qg+4JdEzlTIWq3uhe2eb3kkaR0oLV+nUiBQTecy8yYThH40Vc
X-Received: by 2002:a05:6000:2502:b0:4ef:debc:4051 with SMTP id ffacd0b85a97d-4f00dbfcfe1mr55369862f8f.25.1798883621226;
        Sat, 02 Jan 2027 01:53:41 -0800 (PST)
Received: from [192.168.0.2] ([197.250.82.197])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm84163133f8f.58.2027.01.02.01.53.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 01:53:39 -0800 (PST)
From: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>
Date: Sat, 02 Jan 2027 12:51:31 +0300
Subject: [PATCH v3 5/6] ARM: dts: zte: Declare nodes to enable the board's
 dwc2 controller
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
Content-Transfer-Encoding: 8bit
Message-Id: <20270102-zx29usb-v3-5-2faf7ef5fd8f@gmail.com>
References: <20270102-zx29usb-v3-0-2faf7ef5fd8f@gmail.com>
In-Reply-To: <20270102-zx29usb-v3-0-2faf7ef5fd8f@gmail.com>
To: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>, 
 Navid Ghahremani <ghahramani.navid@gmail.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev, linux-pm@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-usb@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3053;
 i=stefandoesinger@gmail.com; h=from:subject:message-id;
 bh=LK6lQreQEUcrJfKobXWcTnDq4XEKDQ9mVp/i/hW5zBY=;
 b=owEBiQJ2/ZANAwAIAT0TvMhUTxoiAcsmYgBrOMi1X2iT8Cfk5lkN8h2FMmyxQjg4KSzvvbZqK
 jUp9uVkMfiJAk8EAAEIADkWIQRDFvS2qgVbJ5UyXWw9E7zIVE8aIgUCazjItRsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQPRO8yFRPGiILqg//QXV+zeOwd4mchF8l7p0kzP8SlXV+wKc
 MdbGoxhwKWfkvetfcV8nJ0/non2HpqPIcaRitJzWSNJgpgZgEeGuTbIvOzSvHgIpuEtma4YI+gy
 YcC1xClQsGJnAetgZH4LhySzfZdr9YpcCNoggott9P2BS84stiYkSNgJosfME7Md8W4Ty6e/RvK
 5cNNo5C1rP0BX4w8WKpMmEVxdr/QUAfRSroHZ5akYyNq9k0hcEod3D0R5Qm4vPJyvFC6Yp65S89
 8U8cwPLsuFtgJlqj1DrgTEkWg5c0H+KHqoM+tFNSrjauGnKT8pmD4TrhlsdK5LvgSd85kpyvp1c
 isgIsJjd7H1c9XTd+o3Kdmo/4yaHYZ+mlDtrea20GHCQ5XWsIbn3p3PEuLAPLQ2ssMjqEtw+67x
 980PgnagtUa99Mi20230DiLuBals0cS8tFWU7tioZpkryguJSfBgbx8f6t8jDaqnTtcIqm/mxO0
 /QYbzP1uiHBktyIDBltLPGTUPhz0+LwqXGwfZnBeNd7Lk71pQ9bSfqCBhebGCb+i/K25PQksAP1
 xoJz2pGkTymvuhCwl9THmPFyU6v4xuZ43iSaqI3ARgGqHQqhCeKPp4gyhR1LysOM9XROGKC+IxT
 4UuiFnsfmeqjY3TLZvK9KoanGJPg78c+AK3fMWUlUzbbeoP3PrVo=
X-Developer-Key: i=stefandoesinger@gmail.com; a=openpgp;
 fpr=4F9C2C8728019633893EBBB98CB81F9A72BBA155

This adds the socsys syscon that provides the power control for the
controller and the dwc2 controller itself.

On all boards I have seen so far the USB connector can only operate in
peripheral mode - including one device that actually has a USB A
connector. DWC2 and the PHY can be programmed into host mode, but there
is no VBUS power supply.

Signed-off-by: Stefan Dösinger <stefandoesinger@gmail.com>

---

Changes v3 (All Sashiko):

* Add a zte,zx297520v3-usb .compatible for possible future quirks in
line with the writing bindings guidelines. Since no quirks are known at
this time no driver changes are needed, the fallback .compatible will
match and work properly.

* Enable USB per board. This is on the account of better understanding
of HSIC's role (see next patch). I haven't seen it in actual hardware,
but it is possible that there are versions of this board that are
attached to a larger board and use HSIC instead of normal USB2.
---
 arch/arm/boot/dts/zte/zx297520v3-dlink-dwr932m.dts |  4 ++++
 arch/arm/boot/dts/zte/zx297520v3.dtsi              | 25 ++++++++++++++++++++++
 2 files changed, 29 insertions(+)

diff --git a/arch/arm/boot/dts/zte/zx297520v3-dlink-dwr932m.dts b/arch/arm/boot/dts/zte/zx297520v3-dlink-dwr932m.dts
index 1700f46aba86..5e9516ad3d0b 100644
--- a/arch/arm/boot/dts/zte/zx297520v3-dlink-dwr932m.dts
+++ b/arch/arm/boot/dts/zte/zx297520v3-dlink-dwr932m.dts
@@ -20,3 +20,7 @@ memory@20000000 {
 &uart1 {
 	status = "okay";
 };
+
+&usb {
+	status = "okay";
+};
diff --git a/arch/arm/boot/dts/zte/zx297520v3.dtsi b/arch/arm/boot/dts/zte/zx297520v3.dtsi
index ebac3cd137df..16c6e0dfb062 100644
--- a/arch/arm/boot/dts/zte/zx297520v3.dtsi
+++ b/arch/arm/boot/dts/zte/zx297520v3.dtsi
@@ -5,6 +5,8 @@
 
 #include <dt-bindings/clock/zte,zx297520v3-clk.h>
 #include <dt-bindings/interrupt-controller/arm-gic.h>
+#include <dt-bindings/phy/zte,zx297520v3-topcrm.h>
+#include <dt-bindings/power/zte,zx297520v3-socsys.h>
 #include <dt-bindings/reset/zte,zx297520v3-reset.h>
 
 / {
@@ -111,6 +113,13 @@ reboot {
 			};
 		};
 
+		socsys: syscon@140000 {
+			compatible = "zte,zx297520v3-socsys", "syscon";
+			reg = <0x00140000 0x400>;
+			#power-domain-cells = <1>;
+			#reset-cells = <1>;
+		};
+
 		matrixcrm: clock-controller@1306000 {
 			compatible = "zte,zx297520v3-matrixcrm";
 			reg = <0x01306000 0x400>;
@@ -176,5 +185,21 @@ uart2: serial@140d000 {
 
 			status = "disabled";
 		};
+
+		usb: usb@1500000 {
+			compatible = "zte,zx297520v3-usb", "snps,dwc2";
+			reg = <0x01500000 0x40000>;
+			interrupts = <GIC_SPI 41 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&topcrm ZX297520V3_USB_WCLK>, <&topcrm ZX297520V3_USB_PCLK>;
+			clock-names = "otg", "utmi";
+			dr_mode = "peripheral";
+			resets = <&topcrm ZX297520V3_USB_RESET>;
+			reset-names = "dwc2";
+			power-domains = <&socsys ZX297520V3_PD_USB>;
+			phys = <&topcrm ZX297520V3_USB_PHY>;
+			phy-names = "usb2-phy";
+
+			status = "disabled";
+		};
 	};
 };

-- 
2.56.1

