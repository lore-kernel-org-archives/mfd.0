Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156286;
	b=LNh8yMKNjiGXaUMS9YGUkNopHu23Vbj46qhTkLNCZEXB+4MLW+VnYSOknuP6zT0dj8AZ
	 sdjTFAxeNjzXQ/6zy3q5BmpbtqFyBH+qInnuFI3zx7SI5yndi+Zw0MtnbdIoTlLbdz/tw
	 0ZafwvH5AL8+cFKQIkXCgrTE+2II7O36UZndb61jqsMF9qK8X65grwmtfPeaH69Yd67Rd
	 9a7RM+j3RgJeTlfaa9r1dmgg6FPt5jCajiFpauYTvWG1F0nIuV1WVCVIbzNENWmdQCtja
	 ifr64fB06/T03qwkx2un/sbcBzG/ddNwzuTMzJOnqo4dtn0Dn6pToF2hLzf0Rl+jopQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156286;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=v+kR2qnNxLT1aoW0eongongq3PsthQbYu/MNujujT48=;
	b=Owq/910QyHlT3Ty/2nLDov8zzYTR5AeNRHOBxz1eH7Z6EfDgDk8vAjGIKxT8gE0Jolnh
	 ez5iv9ys0G7uwM8QdWhIhlcY9BU8is3uzMdG7Uc+SvAoAaRu4jMOphmZF1pnKyOvcprtf
	 xZL2jkA29I06WcQyGhyebiYn9veyG4JdNaNfFo3wJ3tS8i1d5eBLS6sPXlv3CgknHfHk4
	 MGRMDCFABWIkX1pW3PUwuT9mtRmsXygyuSoBT7UvP4iPnMeA7lVM7KYH+fLhHtrkT/Q/v
	 hiel5xvcNaALMQwAZsVC16VbZEbxhqIxOkqWcS3rCFl6awxcWUbpYNvaYajESuaxU6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FEDD6086925
	for <mfd@lists.linux.dev>; Sun, 13 Dec 2026 10:04:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FEDD6086925
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd813865a0so783295e9.2
        for <mfd@lists.linux.dev>; Sun, 13 Dec 2026 02:04:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156285; x=1797761085;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v+kR2qnNxLT1aoW0eongongq3PsthQbYu/MNujujT48=;
        b=I3Rm1VCz6lBw2ED+CDhn8bW8wu30WMMhwe6Ra78gGoaBLIjR8qih1z/066kzeLhlER
         FoEOGkXScByFaMQlxFHOZXZM6lmC0IqkUb1Lv1uCoWPUl8wIgAvtBgtTjiXd5NPA58wW
         /dov/x8yY3gJZTCnKpCNCeZTXM8OyQ7VQ7OvrCWd0Kb5eOScP8EZ/5lBGDdNIeALHm8Y
         dy5mDTqFIsWfgzDhBIPcV3oQpHsfzpUw9wi43aBko9wKMxg/Vob4kZr9OtOHTNO3Xu10
         F209Jtal6SA30plV8KQsHwZ3k2AI4TC3mYJEZ/MLmz+oUmlwwOnACFCA24yy+2wJBP1z
         S/dg==
X-Forwarded-Encrypted: i=1; AL+hErHp/K3XFMU9UKpJo+KByKdWh8gVfdYawB+z42sgKfnsZ9ZT1PGOWPp4iO4lPlc7PA581p4=@lists.linux.dev
X-Gm-Message-State: APuU4Z/CiE1+6dwQQOWzmyKFbydJiqdOQcXQWV09zP3gZ/5ZPZFVQj5G
	7Ub5noTUSSS2WLoNH5KTB6wU9MFVjh6IVFx+DKBd4uAqQ8eKuE05n4ht
X-Gm-Gg: AZFdTZd25c8HUUjkgv0xDYJApbT+x8TA1Jxu/BGTAZrNyi2+nQgZuxkkq+BwQvW0CgF
	C5+Gv67rTHV9G/j3I9NSRjOesqaOoDeo+VnvrpFbt1HWTgdHKOacMCzbKJmRYtGXJhpefIeoqB7
	cA/LBSSXXtaTMKSuiLDRFfk/MQtNhw5+KdHXruKJIPKJWGCIrnJpZs5hGzxokeqy/oslvbl16fv
	DoVMaEA8KH04yogoG97fA69QUraAxLr40GZiJuFpn9nm7ML9oBJhVu/FzENS3Aazvo6uv0OA3aE
	f+PRAMMUzGit4b3/eLSC1S6pFuGaukGekxMyE6rlEZb/fYBTDoUwBXr2WR3ZOJh1nzb879KqCyw
	Uyipzp6ucKuNiP2W4faEagdZIDxJtm/hQAUbCNLuvMAVKIcomNDimjTDeTwjfHkzJ8DL4QR6/qd
	R7bok/Nbw+T4nNk0i5G4lc9FcmzRb9gjg8tWBuMGbd4bJfjgdufj92jejejbYr5Gq8IfGYC+OcK
	uCB9komm3LzAv6Pz8roPftGID6hTlUF/pB/7dZrRvk73l4uQbCyBgUiQDkuVyopL+ijfAFDRHlG
	gJO1wPPQdKTuv4yOqW2W/Dujj62XKKH9GQ/nCR8HZ7wy98pJufAYZEmnDk7zIAqd97mzPSM1y7x
	V2DT2VzDZCugxtamAnBzf8AUs
X-Received: by 2002:a05:600c:3b09:b0:4a6:eca1:7d5c with SMTP id 5b1f17b1804b1-4bc368d1299mr57301385e9.32.1797156284932;
        Sun, 13 Dec 2026 02:04:44 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:44 -0800 (PST)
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
Subject: [RFC PATCH 18/22] arm64: dts: amlogic: t7: khadas-vim4: enable HDMI
Date: Sun, 13 Dec 2026 10:04:17 +0000
Message-ID: <20261213100421.907799-19-tanure@linux.com>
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

Enable the HDMI output. The display allocates its buffers from CMA,
and the default 32 MB is not enough for a desktop, so reserve 256 MB.
Keep the pool below 4 GB, where the default CMA area also is, so that
devices with 32-bit DMA masks can still use it.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts   | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
index 91f81f7949bf..7409f3b51d89 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
@@ -43,6 +43,15 @@ secmon_reserved_bl32: secmon@5300000 {
 			reg = <0x0 0x05300000 0x0 0x2000000>;
 			no-map;
 		};
+
+		linux,cma {
+			compatible = "shared-dma-pool";
+			reusable;
+			size = <0x0 0x10000000>;
+			alignment = <0x0 0x400000>;
+			alloc-ranges = <0x0 0x0 0x0 0xe0000000>;
+			linux,cma-default;
+		};
 	};
 
 	dc_in: regulator-dc-in {
@@ -475,6 +484,10 @@ &uart_a {
 	clock-names = "xtal", "pclk", "baud";
 };
 
+&vpu_hdmi {
+	status = "okay";
+};
+
 &vpu_thermal {
 	trips {
 		vpu_active: vpu-active {
-- 
2.56.1

