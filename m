Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156290;
	b=GQcT6KhwCbhCXNyopEkqTXDONbEYALABPXXiYkzNXGa/MxHCT4AE2K96d++SF8Pto2Pd
	 qoSAqpDoPwdfbjElIMHN4yHNxJEDhrcf2v98e6IfV4W3mgSUQ3b/+eyucUJqNikBuObMe
	 hIH8mhYU/1lLRqwD427Wy4qe+FET/s/kfRsuf0GeAIQmbobjfsY8XZL+jJV7t9imx0SFh
	 iM9pdFbGs3Ai9bqVLllCsFrQ8TSK/Tkfrkj1PbkgjmopfJn77wWNgKrCCaoPme8u6NlLv
	 Mmd6RrlncrBnARnYPhQizb0zXp+V6vAbJulAviI7zHnf+NT1aZTBv6jwcJq9AY+2aaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156290;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=n27E12vnKtOepGhvFZOLf9QmjE0TPp2ddT/hxgjdDsI=;
	b=JohLd0ZVx6WO4oK8/qbHt2niI82AJ1VD+X0b75NEVAdAi3hm0ignNnNmVFluac4h+TTj
	 r9cWoKqQ8WrhV2/4qKSrJGbK/bFGRpZsPQN4+5Z15lOTYswGvIOgB2werqO0lR70ByakS
	 w6LQvWhSyhwGVnRO8nrIlb8SALk5rF1aEP9U6pEDMAiCIH+SqGhGD89+HZ2MI64xBzrQh
	 mNVNa3691hYrCcl69gYi4tLaFpkSywBBCdBGh3ntPbPWDPyg8vysn8gTL/iXKjxTQQxpM
	 16tfXTF3gdhjp/HCWSbFTM0LKhDeTcLuzPrQwzG2RhTVW5gdwiHVmYB7DGJeuYV+pNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A512D606BF01
	for <mfd@lists.linux.dev>; Sun, 13 Dec 2026 10:04:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A512D606BF01
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd813865a0so783605e9.2
        for <mfd@lists.linux.dev>; Sun, 13 Dec 2026 02:04:50 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156289; x=1797761089;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n27E12vnKtOepGhvFZOLf9QmjE0TPp2ddT/hxgjdDsI=;
        b=T0o1Bb/relXKzu5C2phcN1X8lskExEG68k0ZoO+LMKMwljwHvVJ8esFS7aU7CWv+9v
         de6jcNHflLPhUiUVkp6OjFsKIaW1rWw92nufgSolcG77Iw21vnCpV00ARdYEzALXW7vK
         TB1GEaiaWZKH88IF09vDqMBgkKc7LmVQiUXCW2Vh5NfGOt7an/jCe+pu6kS/dg4MkWlA
         o5s8EIM1+HhDZ3zEJAyLkjp9hMeFRCyn81q/ewVnvxYpKpe+m9PF5cOaBQkHTbJcEnhb
         K2Yi4oIhiOSBjsBK4Xd3SDO7wZS18sEF3d2wDCHcoUtgjx7B2+rBvJ3NHAPhBUbCECgT
         Wp0Q==
X-Forwarded-Encrypted: i=1; AL+hErGDEUg3wqdpQkXKwHZAq+OKVBwbRkZtDdDL8bGzKv7EhQm3DjvewoZN5C9oFEsW/TGyTXE=@lists.linux.dev
X-Gm-Message-State: APuU4Z/yxmqcgcxRSumye0R9t2RzDQ/6Zuxxc08q0+iLtb+K5PGxLIX1
	zsAPiqkHe9koMPnxug8oyV2eIqyv/H9SDt+gEOqfxOwxAP3yFS6uAcZV
X-Gm-Gg: AZFdTZey64vgn/9En21i7W4JUf1Hhkq8LXjpCnBrv/JLYtcLk3/PcHcdn4OjDjhpx+i
	S6bp7UXwIDH/d+T3XqqxzT8XQeK7u+pVdAXSA134vOauKnCpKz69QJkTXPuPU5OgLn8LDqxFo3b
	apXzcK0ogYBLHKMJedpiK16S0naU7alkgahk/NgYvStQzBdL2C0kDf+dUJUTjsFgS8mpdUOadY+
	NTtNBJF1eK/EHu6vPuLtPQ7KWrasBwJ6cTeGEnTSjpIITTyY+We8UvuPJEg7n6BwnUplpXgZvTd
	uA8652AoWBkpc3ifjda10OjCku2TiTTrYdsav9eeEN3ABXiXTrySXrybeFOnO63PJaRqkwd8JMn
	/d6k6Xz4nC9ffRwkSkjVLpnL6p/p6lXSmCiBlixa4Rc+gftV1hau4VkncA9JttGKAK/3Pft2yMM
	EVwwXQpYxicuIeNCFzheiaTdgnTQUDj16y1FltxH68sTYNGI7mGwDod/HSkVNTTsI0ZFjKC20yd
	EH5jJ3ls4YdF72SVSbVf9yEefHZQB25GkNsqQlGiclz4OGkJTgwMdcMhaRme2QItVZVqLS+Kpuk
	MRtK+qcHXoUyE4XS3Yue+UHM0GJIHzQc8GHDswVrfw2HqNe2Gp5PBUyLTpF8jU0NqCnX0sfebRs
	kS5fjReGQQ5hGYHuc88goSo4LVYx1jk8oCmq7aNAZnbHkaw==
X-Received: by 2002:a05:600c:470d:b0:4bc:2b82:cf2c with SMTP id 5b1f17b1804b1-4bc368c8ddcmr55293805e9.28.1797156289052;
        Sun, 13 Dec 2026 02:04:49 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:48 -0800 (PST)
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
Subject: [RFC PATCH 22/22] arm64: dts: amlogic: t7: khadas-vim4: enable the GPU
Date: Sun, 13 Dec 2026 10:04:21 +0000
Message-ID: <20261213100421.907799-23-tanure@linux.com>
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

Enable the Mali GPU and give it its supply.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
index 7409f3b51d89..f69a3158c4d6 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
@@ -299,6 +299,11 @@ map {
 	};
 };
 
+&mali {
+	mali-supply = <&vdd_gpu>;
+	status = "okay";
+};
+
 &gpu_thermal {
 	trips {
 		gpu_active: gpu-active {
-- 
2.56.1

