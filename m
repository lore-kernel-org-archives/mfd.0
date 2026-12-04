Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397064;
	b=xgXxPLHZdMK7Tth8xqiGNmgEBlcEilmSUAfUTOZoDQmEU5QjvSBx9//lPxNDVC+ShDTw
	 WpOuhyBcMcAndw5wppdKTDEuZVTKPCK8646NSby8VloTRmAxZwPc94ZzKGRy8Ll8fqkuu
	 P/2mTx4bYLHEehPyzZq2x1F42/lDs2T3XLI2YZp4RRRWeYYIuI24652kgl7tHtH8bARSh
	 I3xZACJgVTOxp/6XuiHI7gxMcwvn8QiiCyOxhOXrPVQdei0yd7gaQ2QGsurpiz41TEPWv
	 3AFpWuBaWsQrumhG3Wy+uc3oV4jIO9bmP8bOH31183Yi4IwsKk+jIcaAgUGqgSNb/yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AP/WaXh0pYqAPOjIx+ad/b7Df03n/K8EQBSnip/9eb8=;
	b=moT1CjBTyhbztpHbhkA1X263DJGa9XCBLA2l7FB+gl3zQPe7Kh8CHNHaMCBrBYoJKMQd
	 2rZQPUAGou4Nufmtwjq6yl7C/GFprAZuUf2jfQ0YMSVtyfvCPdRVAdtFt1lLKDyeNDu5B
	 f8aLwsn4mafbq5S7wEfmpD0xHKhMXSU8bTPGZ7x+68OHsgYRulk58GvrorStuRsjDgf63
	 KOE6Ld+ozVqE6LdEXfDGgJfLvN1oSa+5vzFbdTLEszHHQQSj9vEfJDOkYiODxpC+QC+lW
	 WnMzmat08F17K93kKCmKncQxD2SBoJzxNwioYHSjtdUdvyLJZWaO+7QC1X5Zffz/5bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DS073hmd;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D4E5606A692
	for <mfd@lists.linux.dev>; Fri,  4 Dec 2026 15:11:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D4E5606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DS073hmd
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6bc48670261so3365128a12.1
        for <mfd@lists.linux.dev>; Fri, 04 Dec 2026 07:11:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796397063; x=1797001863; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AP/WaXh0pYqAPOjIx+ad/b7Df03n/K8EQBSnip/9eb8=;
        b=DS073hmdh2H1TirIxDzCLVZnDfraazyr4f1okZliLvwaGXTN6KMKcUGL/YtlAbiauV
         UIR3S4f46p+ZNdfO4rtiZ9aNwLUveCsVWE/pby1vWDYdV7+YRHyCfSTKw2u4t6jklRyV
         qftGNXmZMae4Tw78cj9+ZHM8yI/uUOevVCmDUmA5hcDpKWFtzPQTmiDIzTPjPZCpfqy/
         98gKRSyCaUSfnmp/tlKVtX1WyHPQZyd9elaDTezKOwXclpJjEaMt7x9WcM7l+fH2OAyU
         KxMUMWftuYslMONN0ebyR/MsUdJ2SOelur1EOdeUpqq9vSZhkDEE4CAxbxOIxfstE4YW
         JgCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796397063; x=1797001863;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AP/WaXh0pYqAPOjIx+ad/b7Df03n/K8EQBSnip/9eb8=;
        b=kumWTT6CjTgX0i67lm+Di1nfQdB1XtQW0GaPkBvOF1ndm0Mu3+zEoQ9z3BA43uoXPQ
         K12bzZnRfatYADIVBVLC0QUjnqHuXYI/lsWGb22Ifuo44c+SUJ2/jKfZw9vqEh/gUV/8
         8AXcIzKT9hZ809m0mEhamtXPqnmMMnKShswUG4yw1BKeGMmQ5DQq3wmYBDWyzlFkbkxM
         uc2iPlzkniJuVLRtP/KbSIlNW7YuIJeaNmrxaZZOAoOu6UseoSOsC88eDH8YdSg5uLEC
         uq/l9K55vxpPi9Giv7NCi8i6fVV4kC1C982OtvYuGc1OjF8RL5C96L5E+bmssvzQSnpC
         9fdQ==
X-Forwarded-Encrypted: i=1; AL+hErHdmYXW5uWIfKyR1UvF8unjhJU3OVH8HSsPHktsXB1OumNvoZ0o5Z8qdd7o2x8AGtQXw0s=@lists.linux.dev
X-Gm-Message-State: APuU4Z+tks1/2VdaF7n+4iRey5HuqYD9pQItHYwkAnZzll5rShthgawD
	e6zFohbA3X1Y2abmDeOEvlagNTuIgwiRf0ceBGtPEsCDTUDRnPt+EiIe
X-Gm-Gg: AZFdTZcClgUxrfDuvI4Zi4CUFc70GWXNAxDZOlSCiZcrtMxwsVvVuwMI7v+oNjcFiEq
	jKrmzv8AvsOfF1bAVqMSchOqrixvnANzQGyDpOb0HuGNfl8wFqmAcGF/AfcLNUDU/V/Fkfgf4+w
	rqjE6MBw4aeOW3w7Zlx4QwNDV33hNMyFi/9EZqPEr3/6ldYbx0TWyVriSbzE/S2boIlA/LBfGO9
	A2/H4kz6qxrZI3nFRIpwWq6yMg8ewi90iZN/z3RaKip/sw4N4zAAH7Ia3a9eMqL5xKXNOpiVNNs
	imj6NMTpKGLgPTtdHB8A5gze3qfd+IEtrTDXEDTD8xB/ah/DuSv2xQ7YTJFv0Xt0SgtTi5EOQM/
	OQ+tLrr+Jp6+dVG+LZzmAiO53RZwTbij8Bk6mhnfSyx1+25tkd5GwmUgNQZCLBZ27p5WG033uB8
	Nz6c9Gx7gOtJci80vs4l91PYz05/XadrH0y3oQc+ECMuoLUvCyN5ztUESXDhnSYNRsTAKWXU7Nj
	cW3L4SIejxMZd+wh0dyntFsYqTz2qeVWLiZmJB2DWU0fLapwLASfZIDO3aOh4Xx4VbuQi1+ScK/
	dnHsoBCpmiooAAxeQ9WzTL6QnLM/+iJTKdE6me+7piTlXw0l
X-Received: by 2002:a17:907:1b21:b0:c51:b2d:acf4 with SMTP id a640c23a62f3a-c5262242d7cmr179529266b.14.1796397062627;
        Fri, 04 Dec 2026 07:11:02 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:f785:7f17:f988:40ad])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b7568sm129047866b.2.2026.12.04.07.11.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:11:02 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: Rob Herring <robh@kernel.org>,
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
Subject: [RFC PATCH 4/6] ARM: dts: broadcom: bcm47622: Add TWD, reboot, MDIO and SYSTEMPORT0
Date: Fri,  4 Dec 2026 16:10:50 +0100
Message-ID: <20261204151052.393800-5-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204151052.393800-1-wafgo01@gmail.com>
References: <20261204151052.393800-1-wafgo01@gmail.com>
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

Add timer/watchdog block, reboot via its soft reset bit, the MDIO
controller and the first SYSTEMPORT (WAN).

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 arch/arm/boot/dts/broadcom/bcm47622.dtsi | 37 ++++++++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/arch/arm/boot/dts/broadcom/bcm47622.dtsi b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
index 485863f9c..e1d20799b 100644
--- a/arch/arm/boot/dts/broadcom/bcm47622.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
@@ -152,6 +152,19 @@ nandcs: nand@0 {
 			};
 		};
 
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
 		uart0: serial@12000 {
 			compatible = "arm,pl011", "arm,primecell";
 			reg = <0x12000 0x1000>;
@@ -161,4 +174,28 @@ uart0: serial@12000 {
 			status = "disabled";
 		};
 	};
+
+	reboot {
+		compatible = "syscon-reboot";
+		regmap = <&twd>;
+		offset = <0x8c>;
+		mask = <0x1>;
+	};
+
+	sysport0: ethernet@80400000 {
+		compatible = "brcm,bcm47622-systemport";
+		reg = <0x80400000 0x10000>;
+		interrupts = <GIC_SPI 96 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 97 IRQ_TYPE_LEVEL_HIGH>;
+		interrupt-names = "rx", "tx";
+		status = "disabled";
+	};
+
+	mdio: mdio@80411300 {
+		compatible = "brcm,unimac-mdio";
+		reg = <0x80411300 0x10>;
+		#address-cells = <1>;
+		#size-cells = <0>;
+		status = "disabled";
+	};
 };
-- 
2.56.1

