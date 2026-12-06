Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796585737;
	b=myUsIFSQOFCC6FANm62wvgdx6u/+kYzkl7MmmRJcACWok+tD5LW0AhbidjuEQcCELZpl
	 HHvxUZJ76j40QJGR+Wki4kvekeUdrs8C84YF1JfmZd7947xuyTouozmSUk8gQFW33shVj
	 zxGQNdWK4jAeF1L2KyGxcIDv7wpT51jWAtRqYHLiHDs7opNCDrk3eVZFEXatJeraom+KD
	 VgctiB86Nk+zBHjZB7ioaCtDLeeeiyqEU+nd0Nrkw2qGDbt9MHcrqWliqaST9T5tV6dV0
	 M3cH66F0IuTwfWWGCrOzat4RFZSJuC5eURfVh5MTKDLxbsJ9nWnqXb+9cb6ZLUIU58Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i3Sw3xYvPwsa8TT/aksj+dolgqgrEHIy4y4rkaC/qpI=;
	b=zBBii5WGaZabyB46BzJ0i9f3MkpMLn12W5LCz8H0G9N+GYwePwicfnAsZ7cYNW92OeGT
	 NA0/Wke8l9qx/1m51ubIoL0BRHlJLiUHEUpeZkJqPrIW+TN+kfkIKj0vh2d884VsEWDMX
	 8hdIpUWUHnstGEEfpYOjt3p0KQb85dVCgNoB1jxj8p7o1LBBhnitBbAPAmY2s8IWZnsJj
	 CYER6KgWO+kzvh1TUUqYjVAo2rYGLeMxrAVai73WjmrwmZPZj5TTYwP6JlLC6T9jPHyrU
	 3drgEWuJDJF0LCaVs4NwErgolFhLHfaEEe4tcOGLgoUqQHK4OKN+xOWpydYgzoYZTOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yYol+Vr6;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D300606A335
	for <mfd@lists.linux.dev>; Sun,  6 Dec 2026 19:35:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D300606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yYol+Vr6
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a358881793so1461489f8f.0
        for <mfd@lists.linux.dev>; Sun, 06 Dec 2026 11:35:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796585735; x=1797190535; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i3Sw3xYvPwsa8TT/aksj+dolgqgrEHIy4y4rkaC/qpI=;
        b=yYol+Vr6FxDHDk2M3pIFAuGO1xm8tn6xeD/LoBhAhK0XFwUR0A8AKImRIPt/QKX5Ql
         ivBXd5mtDCQUzznIZO6BmPPSj8SNUYHcDldqW6YfumIPOXezvjmhavmOfU230C7s0vvx
         F7j8jV+mNMnCDXyoxyqUQIxNjvoOuBgJ6LzzmJ2xXc9eUgBwBiuJvlAkCLHLxHB1IPFM
         o++p98eO/PKLMGE+Ua65TkWIdnoq3rixL7XZKlwATmVHTHQdbsGjLwmlrndyTy5a/b2M
         lA7cP9Q8BpR/5QjoYDw+ekAxxMLX7K52BrUi7h53vx3HFRzeL5Jd1TGJIQQAMKIEjj9n
         BT1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796585735; x=1797190535;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i3Sw3xYvPwsa8TT/aksj+dolgqgrEHIy4y4rkaC/qpI=;
        b=wuhLRCNM5UtdXA6pTm6M0Ocp40mQ6BHQV+n2e8hVSeYiKfotIRVjHAC0/oWgCd/9MV
         Nc1Z7ofbYpgt20ewEGPWKSOxSvhniJsQDiPnleXZh66zhUmiU/fq5qaqF2uDEPcUKj9K
         BrrIMUgO4DUX6jmoudEJ9q7dcuzBrs6u1MhyvleVfxy6WVEZusAKH2Q3/IC0UDvDmUt7
         2qavvbfNy4NcQvS5d2BZBoO5bUp2dI0JvGy1ajLUcU0ZvEnRhrKCkfF3fCxsGTeGkk89
         xmwIeQSiNA5jOUyyD8I51H+6Cqk+iAylG9zAe7Ep7HmkixLXOfV+OLv6U+44FQjuKCdg
         Al4w==
X-Forwarded-Encrypted: i=1; AL+hErHw68YOog+i2wut1ClkfGuJJMFRVWOm+nDmV+tsyQL6LsCvhAMVt5WcKFq5al4ZdklehRk=@lists.linux.dev
X-Gm-Message-State: AB4q+uFShjscATrFyXJ+AtuY+YdNC+ReiAYveNBavQN0d6BXrEi07kXo
	MwjxbJP9dR+BjSvqhO0BbYSOWWl/gcQ3WsNBwBhlWOcDpjgjGvgV8Dbc
X-Gm-Gg: AZFdTZfxCwCANPKeFrZHrcD+4SMS8xVMnko+z6bdVHq8qc2F/EbfryEigU4Ha9+lx41
	AdutyiPtvOcO/EN2jrh1u0S8fl21LYQfV1VVrjWyd8Rr6NXl2ecGBWgu45TTn53BSkN0bOZSMVv
	fAPXFKcsycPN9R6vpsZnZYLZRhtkceoOmjjizjsYttJw3+GCJ8fsbT/G61CPv2MyTr6ulqVm0jp
	Vx0ayMPwm3MMS03JPOcISJ7M0V2pqtjfiCexNiCvxMee2UWWqpOgThGfO0L+p1cvWSzWs0tUcFn
	PXyCRfqd8lwQK+ZEvDH6CGPLG4I+kTzol+EQs/g3P7jFNEThbOaEVuCnZLZMt/yi+36tKG7UMeD
	Ilu1K+b1er1ew0WieyNC/vcerMEvAl2jLUfLucfXHA+JGlR1Y18I/G5Egs107VV+89SEdJg3Lqi
	eGjY+vxBib963hO8cl9SvWJzOUhIY0NGnM2+Z1Yw/LeEG15vFjZSmo1NZjnxocUkrGaBVqJAuV7
	xacv4keSpSmEIuVWLGgyKrEuOIBSMCZsHlz0Uqf9i3J7fsAvTYFTxLjooFoIEFIv6h59BJsro3r
	xKGBGdq2/nFK+rv+rOj4YqHfiPJsEqwlEbQPlMyIDI0hHJg=
X-Received: by 2002:adf:e19a:0:b0:4bc:9b4e:62a0 with SMTP id ffacd0b85a97d-4d1ea4b2cbemr16296059f8f.32.1796585735510;
        Sun, 06 Dec 2026 11:35:35 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb63sm19731292f8f.37.2026.12.06.11.35.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 11:35:35 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: Linus Walleij <linusw@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH v2 2/4] ARM: dts: broadcom: bcm47622: Add TWD, reboot and MDIO
Date: Sun,  6 Dec 2026 20:35:26 +0100
Message-ID: <20261206193528.136838-3-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206193528.136838-1-wafgo01@gmail.com>
References: <20261206193528.136838-1-wafgo01@gmail.com>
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

Add timer/watchdog block, reboot via its soft reset bit and the MDIO
controller.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 arch/arm/boot/dts/broadcom/bcm47622.dtsi | 29 ++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/arch/arm/boot/dts/broadcom/bcm47622.dtsi b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
index 485863f9c420..df341bc7595b 100644
--- a/arch/arm/boot/dts/broadcom/bcm47622.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
@@ -102,6 +102,14 @@ psci {
 		method = "smc";
 	};
 
+	mdio: mdio@80411300 {
+		compatible = "brcm,unimac-mdio";
+		reg = <0x80411300 0x10>;
+		#address-cells = <1>;
+		#size-cells = <0>;
+		status = "disabled";
+	};
+
 	axi@81000000 {
 		compatible = "simple-bus";
 		#address-cells = <1>;
@@ -126,6 +134,27 @@ bus@ff800000 {
 		#size-cells = <1>;
 		ranges = <0 0xff800000 0x800000>;
 
+		twd: timer-mfd@400 {
+			compatible = "brcm,bcm47622-twd", "simple-mfd", "syscon";
+			reg = <0x400 0x100>;
+			ranges = <0x0 0x400 0x100>;
+			#address-cells = <1>;
+			#size-cells = <1>;
+
+			watchdog@80 {
+				compatible = "brcm,bcm6345-wdt";
+				reg = <0x80 0xc>;
+			};
+
+			reboot {
+				compatible = "syscon-reboot";
+				offset = <0x8c>;
+				mask = <0x1>;
+				value = <0x1>;
+				priority = <128>;
+			};
+		};
+
 		hsspi: spi@1000 {
 			#address-cells = <1>;
 			#size-cells = <0>;
-- 
2.56.1

