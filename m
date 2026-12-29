Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798527670;
	b=RUmENwKxJ47KHg/XfvgSJPCxdeQUxeFHA8zPQj/JYvuRR4WzJp8TT4+tmURmFd5ZXQC3
	 Bq52EGqAdq+6uSd5yfxLzJcsNLL5LqqlJGAJoLG8WSj2fJU8+/+STuFdcyS93bJ72uDhx
	 dQP1cKKvT3U6PkzHoZDIjHSt9YZx6SVebLuv0MOCoCjZzOyvFRlOqkZOS7Doe09JhA+XG
	 GbsJM1XvqnEI/CmQCyJJGE+VFWE6WtDRCALFYMdz36N8ZHW7AGIQkeSx/CB/C8jg8VZ8b
	 h+4xyYuBCaKVmmpV7BOtuLfjJSWeio7E3FQAyT4dke8mkXfO7BViKUvss/mGdUdQJlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798527670;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cdFutoTF2WYZyT7rj5X5GAG+6x+H9fI6CyIcmwawlLo=;
	b=WFgJBlRjMLYYfw5nSI0hDAXIjbv8pfSVcwZvpZJ4HytfbolNrBrpj1g0U+4uEhxjfMhD
	 VzxL9dqGtoKIKdlEuZQ5VRCsfAbqSuoge8Z1qvCBcG1aDKwwK4DVYL/zzgwoq/yGBaDtv
	 WJUdmnP/uwZM07WulSU3SCO7sFDgAAN3/4ghlKlTgXDeyR8qeI5O4S/fV3dup6fJNppmC
	 nQcmLKtKgAUoUf3XhQq0DwYv0bp/+F4POgDjV3G23qdJNxp2Sbi+djlPZ/YHoGl15oatN
	 ADdW2fGnDdIzqNjL3ap2vvvGex+yUSbZXST6DbIA1/nFArHdGX6g4KuqJUjsrzEn4SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JHQ65ajn;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABA67606A683
	for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 07:01:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABA67606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JHQ65ajn
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38aa42d64daso10065697eec.0
        for <mfd@lists.linux.dev>; Mon, 28 Dec 2026 23:01:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798527669; x=1799132469; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cdFutoTF2WYZyT7rj5X5GAG+6x+H9fI6CyIcmwawlLo=;
        b=JHQ65ajn+U3QfOZiYp4NIMvvUoowezVw2SJ+ttAP6Wlr4+QKmIR6TPOrCPredmbMdp
         CI15KMIqba7CgWB4QOVkVlcOrkyedKClKsshmMkfWrCB1E4+HRM2r4R6Q6RRLwj/UEaB
         fuzBseDLOd74jOzRju7/axSbjlS/mbdPc1W+eWpB+0mYmtmGlYwtJ5MJRnz4zu4fw1Mf
         mW8zbDWXCfgXrF+bGnPqP0q0CPfpr0BuCjCxNm6NAHJuySPxKkKFYkScdkRy1LaCZfQM
         qNcD9NC2qUl1s0pLTIeOjdoEbdZ0c0eRYDX9AuVkPrO0Wz3OhD45c48w7vIScQwdzOGE
         Bg1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798527669; x=1799132469;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cdFutoTF2WYZyT7rj5X5GAG+6x+H9fI6CyIcmwawlLo=;
        b=0to1M6PSEHzeMxGZm+y6fNr8+uT249o+rrYEZG6lu6+nQfIyWBSTNI6omOBGWaCGwO
         IMPNEt85IFImfB31V/l6gtGOnXTh4ke2kZVCdMYvwtrmYwfGXeSOG8RsJS+lpKyq8VJS
         23yoDVubiITtjC1V6FOas/f5KnUl8YJO1pbRcz31XlQUCDaKYgqM1XnngAyCtNFmzWMN
         hMdET9h6jQJFEnQ9dm9EadO6tcWZgOIJxUz7vHw+MslN2W46sS739WI1amB8KcbKDUcs
         SK57G1ScZDmm0PAY/6kIBOczqKGuMdUmFU6IDGDGNPoU+7sHdwoPGpMrM+5OAy8dmVLZ
         Cz9Q==
X-Forwarded-Encrypted: i=1; AL+hErF6ufwWoVNptBQWgjmGWGLZGhFWJr8WeL+/lpPP3Lgtx7+khfcupB2V0WWd5DoP8jIAs1I=@lists.linux.dev
X-Gm-Message-State: AB4q+uEJf/Rx0h5IyfKgpj2aaIx5KIG7loAoaljhdPceUNj8nI8NXZZA
	yPn7ASeD0yiqgGs+ji8iLMRc6V1raqNXAqz2AWYAyqhJBNfq8X2AO4rL
X-Gm-Gg: AZFdTZeDHzg7mKGDhDFGBabw+SS8CV0qCr/B36h3fcyN58mv1tWB+wA8+QrLHhIB68l
	u/xqvsIopD+DO0duimPw/UQRqAEpeFimzoLO7idARbUfE4D/JFqkKfYv+zviCLu40/qTlGsA7Nn
	EFBLNVQzFs8w7U5YPpAbeJaNwRPm8HwFf/uPdHQ5Uw69wjcLc7rhC/F26XIqC8H5VrDzcWEcmjj
	wOKpri1Jnd+CIp0pbZAGGCT2CDeBGIhU5bOhvGoWhWO+PYINEsbHPRbemRhGBbJny/bMavz80v2
	IOzFtWixq88h52+rCVMPZWsFXBpLn6hv7fBSPL4qTERCNGLlBd0R66+VZ2Q5k3902ezKFDnnW16
	RbtgtcMS2txSjTl/8otul5AqKOW+gcXs4BtWCqf2wyin+SbCr5ZRLGbxSKAyON882/+OGmYeUlx
	X1j8O1PdIZXC34JSGCfvDUc+VdD7nMqGaklLpDaj9beVukFKN2kZMKYjP4L+ireqzjBUBqFijmB
	2bQWAEquTwHbrV5H9je8wuxl0e8hwXHzQP1erZEcc22VObnbj39623wh26kUGk0rJOGE/4oo/LR
	lUKHrsxtjmcHwyctc2P/COTtU0KBlYmQOdI/V+fcFxkctKIFW0dVt3N4bZfME3JU3+Q=
X-Received: by 2002:a05:7301:e26:b0:38a:468a:3b4e with SMTP id 5a478bee46e88-38b182ceeb8mr35182230eec.9.1798527668332;
        Mon, 28 Dec 2026 23:01:08 -0800 (PST)
Received: from aaron-m75q ([188.253.120.162])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm95240158c88.10.2026.12.28.23.01.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:01:08 -0800 (PST)
From: Yaozhong Li <yaozhonguwl@gmail.com>
To: Lee Jones <lee@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joseph Chen <chenjh@rock-chips.com>,
	Chris Zhong <zyw@rock-chips.com>,
	Zhang Qing <zhangqing@rock-chips.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Kever Yang <kever.yang@rock-chips.com>
Subject: [PATCH v8 3/3] arm64: dts: rockchip: fix power-off on Firefly-RK3399
Date: Tue, 29 Dec 2026 15:00:25 +0800
Message-ID: <20261229070025.647-4-yaozhonguwl@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.3
In-Reply-To: <20261229070025.647-1-yaozhonguwl@gmail.com>
References: <20261229070025.647-1-yaozhonguwl@gmail.com>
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

The board can restart immediately after a power-off request. The
Firefly-RK3399 rev. 1.0 schematic shows GPIO1_B5 (PWR_HOLD) feeding
the RK808 VDC input through R78 and D3. GPIO1_D0 (CPU_DET) goes to
the board MCU. The MCU also controls VDC through PWR_EN_SYS.

The current device tree assigns GPIO1_B5 to the backlight. This
makes shutdown depend on the backlight driver deasserting the line.
If the driver never binds, firmware can leave the line asserted.

Use GPIO1_A1 (BL_EN) for the backlight and list GPIO1_D0 followed
by GPIO1_B5 in the PMIC node. This follows the vendor kernel's
release order and 200 ms delay before requesting power-off.

Sashiko flagged the unbound backlight case. Claude Code and OpenAI
Codex assisted with the investigation and patch.

Fixes: 171582e00db1 ("arm64: dts: rockchip: add support for firefly-rk3399 board")
Link: https://github.com/armbian/armbian.github.io/blob/main/board-schematics/firefly-rk3399.pdf
Signed-off-by: Yaozhong Li <yaozhonguwl@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3399-firefly.dts | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts b/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts
index 3d22ae64..7932b7c7 100644
--- a/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts
@@ -27,7 +27,7 @@ chosen {
 
 	backlight: backlight {
 		compatible = "pwm-backlight";
-		enable-gpios = <&gpio1 RK_PB5 GPIO_ACTIVE_HIGH>;
+		enable-gpios = <&gpio1 RK_PA1 GPIO_ACTIVE_HIGH>;
 		pwms = <&pwm0 0 25000 0>;
 		brightness-levels = <
 			  0   1   2   3   4   5   6   7
@@ -343,6 +343,9 @@ rk808: pmic@1b {
 		pinctrl-names = "default";
 		pinctrl-0 = <&pmic_int_l>;
 		system-power-controller;
+		power-hold-gpios = <&gpio1 RK_PD0 GPIO_ACTIVE_HIGH>,
+				   <&gpio1 RK_PB5 GPIO_ACTIVE_HIGH>;
+		power-hold-delay-ms = <200>;
 		wakeup-source;
 
 		vcc1-supply = <&vcc_sys>;
