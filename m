Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803596;
	b=vxUR4ux8X11NlS0P+5Nb2C8jyrD1GIqZNsSmTvT7yEuZeJkRsUlCsmhogAcjQ7fWP13R
	 Xd072HEeUf6fiTQQcCjgFx5K79oU3aeWndkq9XJNN/jwseOXf9zS3bZfPQ8XaR0tAZo/1
	 y3AbT3Bvb+K8xx4qRbNp/GjoIEz6RLs6U+NI7w7+j0Eu1vNI4Pc3QjDS0NuzrPoPLvY41
	 LoXalELYTYwQnvcY6qQ4elT+HGf53cjjf3t2L7Dy/CuPSxePhM7D9tPiSjT8q9Juj18mT
	 Di6vvfsZnPWSLakFw4qIvDAIhrRE32dayxKeUDMVlk86LGML/oY2u2wxqCsFQ9zcQuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=q/VTBh3wFt2yREcrFuIauHRsmwO/27SnWhlMMd5dIxk=;
	b=uPZKaopNjuT7uEN5t69gFlz7bGuWXVyTca3K+nhDms8ozCCb1HwH95RurHkER3E67lSm
	 xUYQgrTnT5Vp6sO/h/0XUx37WqYRg1Mdjq5/V6S4zyYnS7/t8jtawc/G/Mflhm+/PNnXw
	 kEFTGkJm9emPSrKZvGj2hDKrg5UykM5gzFu3x4JC4mlUMsXBBjzJ039Bi4WAzsynl0baK
	 51r1CjfnLz7O7YzXIzWMwAyprz05iubfokE5Exxi7nxv7G+PjFpmnBilY+NVQYOrllmxW
	 uktV2VDqfsbQGYTs1kNKWFgZ/K9MiwVSUwbwYX5aL40UkMhmtc3pD6RVFL5uFTfJfJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eEjW2Xpb;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EC7D606A682
	for <mfd@lists.linux.dev>; Wed,  9 Dec 2026 08:06:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EC7D606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eEjW2Xpb
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5273da69b9so77878566b.0
        for <mfd@lists.linux.dev>; Wed, 09 Dec 2026 00:06:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796803594; x=1797408394; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q/VTBh3wFt2yREcrFuIauHRsmwO/27SnWhlMMd5dIxk=;
        b=eEjW2XpbtstrQBmphpTIxjTcpcvtisqEVW1aLE3Bp/XZQe1kM4RFlzAaWctRuZTWf+
         mj0mLYjwyjc1sU38eLjUei2GCnoc/oP7y0hkPEANNfDvqi/i+VXZWBeWvAFb931tBvP4
         6f+hRWjvBNjdT/MdgZP11w6VLGfqZzuLIBLHiV4HBHLsFogEFD77bweppeVr+zJzN/Lu
         V0ad+c3tfVnEPwQWS430T7gTVGHQw/g5Uapct+hSE3eojjvoTp51qxCkMz6Dk3S+eBey
         ap6fzBwlm6rb1wwG59RH1R90we0b94PCTwKmlnZoJTcjElDPO6gCNroXKQvv2LqzlBkq
         e4mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796803594; x=1797408394;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q/VTBh3wFt2yREcrFuIauHRsmwO/27SnWhlMMd5dIxk=;
        b=YK2j8t7Dk0KMBF5SaS0jQM4+RRu/LhLEMmohnQh6XqYly2JbQd9/AEl0XCQFwIia9N
         aLBhv9l8fISYd5iTeRmUDag4hfQhzNiWoQ3D4qCJzPnfe6IZ1EueTHAfBbx65fD0PtzH
         x9/d0afycFL9hQWzYaGwrwbhK81Nlq3EWG88VMKkJysELzjQE3Fu+qQ9zWPEbNqju40n
         rGgaDW+Wtu981wOT1Re24ch5cezdfeirBxloqNkI0ICeI1mfjmgglX8ZCpX8MOh1tzNO
         UtOZkHS1TAyyXQDlZJPIpBJrhnUgN206uqJrT7tmP00lH71XJu3WAGmBgOit/HdczxMP
         EWMA==
X-Forwarded-Encrypted: i=1; AL+hErHfju2vAOwqCrEmD5ITxdqgOe7CQibDVIfvLVu6j9ov2WOSUuMOqXYhjpDRG52NoGUNGMg=@lists.linux.dev
X-Gm-Message-State: APuU4Z8Vdlmqotbx90X8uUGXqL1j3czfGs3jZ03Czf83yIO4sh6wEoWm
	D26KP0AOMmJbMhzDBjC1SXzn/Lmz9JHdvA1qGPx2Y2JfmzLzW4eD0XAm
X-Gm-Gg: AZFdTZdWhU1TWCr8HuCBY+8Nbdm8DFEqrbX4XyrLjKWjOjyeZPB6lsnFkC8gXSQK+0L
	Qv9m4rZJl7cyDi2FHtJkFp9hrCqsNGvi6sq8nNOVRrHJdsfQbm7W264TFYAeCmatg/MB3U3p5IK
	eVEuFrcH5aTotQP5arJAmwXMbI43oMEedMEljPGu5cZE1z1LhbSg3UsnsowwQuP/GotSdlQIrdx
	JS6jKljCGX72EajUwva15AqalZyWKyJKsbtfIebXH3QQ9PygT0See5mIOqPM4AuA2idgQkv4lu+
	zUo29m67d4UplGdGSCnZIUzNeaHoz8Hfj8c1naq8qAVOln2vDRIIHwX9yojmN3eGxrn3GPErdY9
	aPbaPPMd8Z5Dy+IBO2SRU8Nmk/tBa1vCLdxp+M2JoxstJm9t28pFpNooqDZH7jx9GalJlq2/B/J
	clvTSJYulhw3TmLEJ1skElN63CsKc/2PprDVMCFUIUnpA6PazrJmKyvYLZyCBzqgJTluX5oOcDv
	Rj8Z4PmIsjUqfha7wQAp+6zTvZ9by1C+Tp0cQxE7ZVAgpdjzXWaWAQ6bcPOqqdg79A+VcMM0ZNl
	HCW4TruWlLB+wdHyhQblK2KL3l39RIH7ZEjkzhUXE3Gqk0cP
X-Received: by 2002:a17:906:ee8a:b0:c50:95a4:d2d9 with SMTP id a640c23a62f3a-c5596706b9bmr151076666b.49.1796803593982;
        Wed, 09 Dec 2026 00:06:33 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:bfe9:2afd:b7e0:2df])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc70e0sm56693766b.22.2026.12.09.00.06.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:06:33 -0800 (PST)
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
Subject: [PATCH v3 2/4] ARM: dts: broadcom: bcm47622: Add TWD and MDIO
Date: Wed,  9 Dec 2026 09:06:27 +0100
Message-ID: <20261209080629.24676-3-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209080629.24676-1-wafgo01@gmail.com>
References: <20261209080629.24676-1-wafgo01@gmail.com>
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

Add the timer/watchdog block and the MDIO controller. Reboot is done
by the watchdog.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 arch/arm/boot/dts/broadcom/bcm47622.dtsi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm/boot/dts/broadcom/bcm47622.dtsi b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
index 485863f9c420..4da8466af3de 100644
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
@@ -126,6 +134,19 @@ bus@ff800000 {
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
+		};
+
 		hsspi: spi@1000 {
 			#address-cells = <1>;
 			#size-cells = <0>;
-- 
2.56.1

