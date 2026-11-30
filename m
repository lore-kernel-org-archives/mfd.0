Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043355;
	b=V2dT2GPr/+kgvcam3ywucLSc5Zherk7NPh7LrqNlwMVPJPf+oJoIp1Isx6jzHboHQXtP
	 +W1PXMxsGuMjzLIlSU4EgR4hGMA7T26FboT/rg4kBdShukxKVgYr0LRsUu+21GXfmSYMA
	 EIJ1mMUYDBUNLWtn71w9Xst6it9aRFeyV0l7C1g3SGMV9Ki8Ppw+2S/IXmrprXIzqMV6v
	 kHXCC6Y1HFu5uR7gpByGpb9TgOUh8OxAG7zPumq1HN+c9pR+aUX3j+Ks1SXrdZDw4WHZ0
	 KfQM94JTirs02jyCCK0YdAYRrApdJepgyFVsl64SSFW7vQhpIV2+uq7yl6OT1EzZNrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043355;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=YqyqsQWX65n6I+cFdR9LVJTKm8WixviK2pdAzNnmCXs=;
	b=bWkVb9swF5Vp55V/Emes5TP8YY3jD3u4ULS9//A0MncDgOjtv2hISTy6/ohM8xGwkM3a
	 Bv90+HXAjA1uJsviGEA7LuNRjjrz+xjErkT+yE4j82vdL5HWP4D23q7HaSboCjBn/Mrfo
	 UjP4Jf3kScjolL1V+Ha3kOvcpkMD4zBiCqwa6+O6nN1HMFHlHe95YivcFJmiKAhbVg1FD
	 PkwhTbG1vUz8pSYTwwHHe7beNtsh7CzHcj08aw/FuMU99qCPF+oNiHtIzucC0OFKXHbx1
	 MKD6dZ6Hh6OTHcXqBivhydnUgBtNm0rM3TmI5A8BNj2dZMYSF5qclywLtTnfZsihpRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=CukyOtKQ;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77D5A606A31C
	for <mfd@lists.linux.dev>; Mon, 30 Nov 2026 12:55:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77D5A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=CukyOtKQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Yq
	yqsQWX65n6I+cFdR9LVJTKm8WixviK2pdAzNnmCXs=; b=CukyOtKQrH9LE97GXG
	tSA6EkFAGs0NLs/mJOcJrpXi83oIBSnFdn1FWU8NhJbI79msdfXepHO8ISURDWTm
	uP11A3Xw0lA/mkaH4X1XY9swyVsh+Jq7zGyPpymd1IxNFFMo21uW4pz5jX0FcUKW
	aanuk8Tbyjfc5u8K6VnmNsH3k=
Received: from localhost.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgCnbDtKcg1rHyewJA--.46748S2;
	Mon, 30 Nov 2026 20:55:39 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: lee@kernel.org
Cc: luca@lucaceresoli.net,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] mfd: max77714: select REGMAP_IRQ
Date: Mon, 30 Nov 2026 20:55:36 +0800
Message-ID: <20261130125536.76905-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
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
X-CM-TRANSID:PigvCgCnbDtKcg1rHyewJA--.46748S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7XrykKF47Kr18tFyUKr4fuFg_yoWkXFg_uF
	1Fvr9rJF1j9rWqkwna9Fs7ZryFkan8Wr1xAa1qgFy3Xa43ZF4fW3Z09F95Z34xJay8ZFn0
	vrZ7Kw4IkrnrCjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRiznmDUUUUU==
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7gvMlWsNckvUdAAA3D

The MAX77714 probe registers its interrupt controller with
devm_regmap_add_irq_chip(). Selecting REGMAP_I2C enables the
register transport but does not provide the separately configured
IRQ helper. The driver fails to link when REGMAP_IRQ is disabled.

Select REGMAP_IRQ to provide the interrupt-controller support used
by the driver.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 60b050ff3a60 ("mfd: max77714: Add driver for Maxim MAX77714 PMIC")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/mfd/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/mfd/Kconfig b/drivers/mfd/Kconfig
index 87ed55c..54bfbed 100644
--- a/drivers/mfd/Kconfig
+++ b/drivers/mfd/Kconfig
@@ -1036,6 +1036,7 @@ config MFD_MAX77714
 	depends on OF
 	select MFD_CORE
 	select REGMAP_I2C
+	select REGMAP_IRQ
 	help
 	  Say yes here to add support for Maxim Semiconductor MAX77714.
 	  This is a Power Management IC with 4 buck regulators, 9

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

