Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797480900;
	b=t6Nga8VgOMFO3W8SyP+jlFhLDxw2toMDl765BAcSrb+7y8DWpt7b07jdonuf9VLY5CHE
	 YUIdUI6eAxfsUAd2RP/b1ixW2hm3SN8kQYjVLhGLqX+B4grO9JV6ireCGRMZfGvpaiiBc
	 Bdd6W5GAS7EvEZaDO5yHR5e76WuwBl1zhMxmjEX5Fn7luNh1VfCEj7J/oaEYyOxmH5D8+
	 QDFTTvqwPxFzhZTglwSFJHMMaUQ9TWajizMzA23O/uVBvc0GE3ICEoDdsoJxb8Cxlvuz2
	 EgXnOo2AwOmJ49vEv98TO+neD8FJiQKUwn8yZpGglVd/IWueM2Lm1bugTump92X6Y1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797480900;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kzwQ42nMGB0k1uBsZDkRF5jjue2xYSMtgvCOQe8hdU4=;
	b=1XtHmscw0nzJ+t32d6/C6U2EC1I3QLEkd0L97JDJkTWG/X/R/rsXVcbD5MqkB/bY02YF
	 I4R0TNH18vyfL1m7h/N8847CKmEWSUJhgbdcclepr3WfINbROFNZ9H4LS4BLuvE57kvYA
	 cMqk5+TnM68jTMUIoNFN66GieD7m9F6UHVP4f24wZhmtmAJNIXk9Q7Y+fK3xrWqZZ7lBR
	 51Ax3ijytcXAHM5ANbU32zxzfduYmah3IAF8VGlaGxkpWE8Rj/CzbLphV9fhy4cgYl4ut
	 447i4dqGNXwEB1phU+TwicM9G7pRTp2h9MWVXGp3o9y33tJyFK29FwqnJRR02qIN1nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kIZ39+lO;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7F7F606A31D
	for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 04:14:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7F7F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kIZ39+lO
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38431138772so323003eec.1
        for <mfd@lists.linux.dev>; Wed, 16 Dec 2026 20:14:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797480899; x=1798085699; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kzwQ42nMGB0k1uBsZDkRF5jjue2xYSMtgvCOQe8hdU4=;
        b=kIZ39+lOVmnJB8fBznoHIfnuW2rql5LNUr/FzWW6apUKb3QZdjKtmPAlmFLTv9FiFI
         1yXIDllZ0vE7+QRqbLL4hW3GgZk1OXZuwXT/9QBgt9ApTBRbHcO6jVVvu7TelzGTfKH1
         gVMzGoHFFt9PDt+2JWS+tuoP6XIjCtd5NsK4pV/CN+WY+ySKbLrQXdln/84Uuy7vGG3a
         QCXy5gI0tz1LUZqoqQeB7C+/ystybVWOlYL3ma2kFjTGVaWk+VRL9qv+YdcUlrjWBfSL
         clLaQMJghqgQn6rNmimPCO5dDhvS1n7zZpuM+s8CXTCUiXxA03Jz0Cvayq5c0lBJO1qp
         1ZuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797480899; x=1798085699;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kzwQ42nMGB0k1uBsZDkRF5jjue2xYSMtgvCOQe8hdU4=;
        b=MsYLKfULAIMJLcoZIHolsGo8GT9UuRF2XKtW7GtE+64uDA5W8pW5Qh8iCyT4rNHSJ2
         S4TRp1h7387oK5r1SW45afPKrET7Vrsmafa0v6IpOa46E1M6Wz8SWDMAn91AqhOuDKoG
         Zb6IocQAsW2nbLu6MckluqtgIy29/xsvvogiH+PDKfe1nK16QxvdLnozusbUunV+spgF
         ooz+Q9I1JBhcL/t1mSUiUv7IqVDmX+txVvU+9VEAWLkMEukfWCANZNDjiHqP1Fuq+UJg
         PHff+Y5hBgMT3U2CUZ6RUC/ceaiH7UJpp+mblqPJUm/4QMANzf9HMkqbxQBIyC0R4Tdq
         7oTg==
X-Forwarded-Encrypted: i=1; AL+hErFx1zuUQouP2uwlqwr8pBrgRYabqSebH0D+PF9He1ei95C7fiYPFwaUrFedarE2Sb2bZrQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uF8hD65E936ix+DfBQ71JJArmMkONkJrZHSHk3eBToJwbxQyElu
	FuDGatcQ+pfF0VREuEkpNwlBHolDLDeoQZXtLecdFcrU40G/MYDMKngC
X-Gm-Gg: AZFdTZdLP2TfgGHsnyv/B2AYZgT0QCP5bjQKCd9HmTRSkd/UjI5fekWDAZgzc/HDWZm
	m9LVQ3CMqGEw/rykm7YD1wkvUmJNByqNN2u9+eBEsBGP0gznJ9EKyrbPBrecaKu+FDYhpDwrNJ2
	/uOadOqKv52Hi5ydMXhJVGhh5UoV8i/t+jjmSgVIhYEISgaU9P72AkvPCcw2ICldV/Bu/HbshwN
	nHUVNjA9vJq0M/IJKEzsUSqhnuDecVlj5f58tm49wc/V7lXKYPYuCi+MCQorhZce404pz3rXAsh
	qh3NNqLoX3B98usxnn3V8QJJFkMo3mtbWmDXorgSQsbWNY6xlE0sRMeznsCZjm1Y6hBSF+4zwcD
	zVGpUKfeNIUK598CnQpx0xrTftykTxQ6mDAxeD/04WY4AqYwApAkrVyEHykxf6llb0KHqcTyiyW
	fH3Q+HwVpo9plCI5+Ct8anrWzdgWSgZJc/PQ2C9XvxQJdWSUyHSmf2crooAWheMdDhrzKrGDwAL
	oTifEvrzENXYz4OstTHE6tkllgjm0n9n4ZamWIImlbAaNA7keOz6cZaWkC/n2PPZ5PvAzclYcs+
	eXDCnR9Yk7Y2NxsoUzEWFE2wmehvJNdk1c133mPnQej2ExOP5Q5wzFAKcYF/8roOY3YwlN++NqS
	TZTmB1owNS4q7zw==
X-Received: by 2002:a05:7300:2306:b0:38a:654:a30d with SMTP id 5a478bee46e88-38a725a51bamr545473eec.6.1797480898848;
        Wed, 16 Dec 2026 20:14:58 -0800 (PST)
Received: from aaron-m75q ([188.253.120.162])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a682d0sm18143399eec.27.2026.12.16.20.14.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:14:58 -0800 (PST)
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
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 3/3] arm64: dts: rockchip: fix power-off on Firefly-RK3399
Date: Thu, 17 Dec 2026 12:14:26 +0800
Message-ID: <20261217041427.926-4-yaozhonguwl@gmail.com>
In-Reply-To: <20261217041427.926-1-yaozhonguwl@gmail.com>
References: <20261217041427.926-1-yaozhonguwl@gmail.com>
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

poweroff on this board drops the rails and immediately brings them back
up, so it reboots instead of staying off and U-Boot reports a power-on
reset.

Firefly's BSP drives GPIO1_D0 high while the system runs and low during
shutdown, before writing the RK808's shutdown bit. Mainline does not
describe GPIO1_D0 at all, so nothing drives it and the shutdown does not
stick. Describe it in the PMIC node, with the settle time the vendor
uses.

The BSP releases GPIO1_B5 in the same sequence, and in testing the board
came back up when that pin was still high as the shutdown bit was
written. Mainline describes GPIO1_B5 as the backlight enable GPIO.
pwm-backlight drives its enable GPIO low whenever it turns the backlight
off, including from its shutdown callback in device_shutdown(), which
runs before the PMIC's power-off prepare handler. When pwm-backlight is
not bound, nothing claims the pin; on this board it is then an input
reading low, which also lets the shutdown stick, although that is not
guaranteed on every board. The pin is therefore left to the backlight.

Claude Code and OpenAI Codex assisted with this patch.

Fixes: 171582e00db1 ("arm64: dts: rockchip: add support for firefly-rk3399 board")
Signed-off-by: Yaozhong Li <yaozhonguwl@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3399-firefly.dts | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts b/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts
index 3d22ae64..4de9adad 100644
--- a/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts
@@ -343,6 +343,8 @@ rk808: pmic@1b {
 		pinctrl-names = "default";
 		pinctrl-0 = <&pmic_int_l>;
 		system-power-controller;
+		power-hold-gpios = <&gpio1 RK_PD0 GPIO_ACTIVE_HIGH>;
+		power-hold-delay-ms = <200>;
 		wakeup-source;
 
 		vcc1-supply = <&vcc_sys>;
