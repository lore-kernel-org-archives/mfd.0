Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816890;
	b=1EbCzN9Go5KVYtZy+bTtF9FMuZ48l8VjYNGA+xz7UqDSkE0D8bphQcvZtbA3VILjdM0Q
	 5midQrBo/35ADIYStFviRfZgu6KajHh+VvmNXg8XPDI6wrFv8n6fiPugOPQ7Yd9SNcLSz
	 P35hvIJJl8jTTSj1hETsV+5OoXb6IP4Z4dx4k6pTyFVdc6YdsivMjdvVwKveqfVRtpXuc
	 tcF159dFxbLsqRqDlXtWIAvKI2tyltPO3heAxSh4RgbaswVzu/aXPl+RHG6ZoxSBfQvsz
	 7g3huHaOhKwHPun340Juv9CciZKcp0ZcSPJmCZnlGp038FGpJYnDWit3xuPTxlaO4eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PtU182Ag5Y7dUvDBWornWS5LTowd3+Ohdeog63poUOw=;
	b=yRjxWLJiMI+X4XnPPaD8GvBrvZDyg6Wa+b6PYqDU7eNNB5MpYyvi06/wMVYuctundjYy
	 ZGkrB3fnq9MmBIh9l4v97fWAbkiF+fhIHbcuzV6WKOdX9my2A1Y4qrelUMV0/LjPxiA3k
	 h2aQUNRuxStOCMO8K8mWGjqDPy9csRZwDNgiuHxULb2byvl596ZycLVRIcbwWCrUwymjW
	 ZCfqIVY2G5hwR4tTV8uhSyuL/HScrSMVmzz8FTw08A+My39OfTTVc9Ykrl4YYpqO/1L+Q
	 PMtTzbKHbCGB5C8Ew5Qj/qic2xGUXqiDtDdZdmmIN58wKhxEdR67xUHkB5xKH6Zq+5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pCc4rHw7;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0985C606A31D
	for <mfd@lists.linux.dev>; Wed,  9 Dec 2026 11:48:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0985C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pCc4rHw7
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8b68e59ab33so646821b3a.2
        for <mfd@lists.linux.dev>; Wed, 09 Dec 2026 03:48:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796816888; x=1797421688; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PtU182Ag5Y7dUvDBWornWS5LTowd3+Ohdeog63poUOw=;
        b=pCc4rHw7qZu/etEgLoQAnLco8ulqx+GX9OaYKTauwJUEfqlsM33PO2nb9Wvsw5nBuo
         p1k0YvXzygBSavwD/WuP7/V8VqywBgH1DCxwCVotxMKCuso1O1uiCBfjYaHmV/DtHVDX
         U37uGtClOHRJFCVMu9fUX8bUC8pT7FOKviaTdG0GBFWAsnp2mha6Hmwflr/l0hn8idwE
         0wozAVlfKz+mNzqujk8LF2xsH+MqCOPNZggdpgtUcslOJyTssxoI6yesWONwv95zh3cP
         j61SbUDO6ahFnD4nIZ+khw8Yzb4auY87ZcV0c0FbaXJX3H8PzKNoPYYA0cbbBkDTo9z2
         a9HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816888; x=1797421688;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PtU182Ag5Y7dUvDBWornWS5LTowd3+Ohdeog63poUOw=;
        b=1/lH8dV7Uu52vWSwoz7XZin5HXMMvW3AqAEEgedDJGdp848g0XGluq/zwIopLQJ+F3
         /WaEVuBmAO2F49J0WQf81fzi/zSG23+XQ7DctBklxbinblt5D7TeZYHmlc1Ws0LVzBbL
         7Y3AsVrGee5IFCD4vYetr5Vk00Xg6t4W9k+K3zI53d0FfGpbhCveP6UZW6CjKASBcbaE
         oDbXx4Ub9QIADuf9Vpv/eF4sA+nkQUFmytRcWqZpqo3h/mygaGiFwoaNHpd+i0+KsBCP
         lC7XFeeq3a4E06bXNjO2KklD91AkwH7I0ACN3af/WpVvxSHwgQs5HRnM9GBvF53kW/SG
         U0ow==
X-Forwarded-Encrypted: i=1; AL+hErHkEzwArooAOEMz2Ym5IUARNvY4VFUjTQadPEVMLnNjCTMKn+gcdrLbWlSmEYsSr/0UIZI=@lists.linux.dev
X-Gm-Message-State: AB4q+uHZTWcCmcIVnAVIKu0VoLGHepPBb6WTDjZWBb/M/uEVz3+YVeXb
	p/9bS78Owk/Zlbbn1hBMln8p3Zyj52S1MH67ZoO9O8BL547tHLKRliQl
X-Gm-Gg: AZFdTZc6jpIKRwSiIYzARE7Dadb1zKFsbXaSBWn1AqKJBoei9DfkI8xIDZp9qEiN96y
	tHydq+wEoZJQhYIyNqlTkIiOy8vGax8CufobdlduhN1/MMfhd3HJQF6tKF+mrqPkOT+fyqSqT3n
	P2TzmELgohO0rKYdHBPAtqpD51mfyBbVE9IMzlb/ZiOXQkamrlLhZBg1SuGs80G0hmB7keYX9pp
	J2lauiwl9fW0Ges4CQK4Xl/aIHD5pytMeWynUVc2TVz13boRracqPHicds3VbOthk9NDoAjSCfw
	tHidMJh/GI99r+EabzCnKmeBvGYEsWhM05NnT2rKhLK1OB+VLP9FjgU8pE1crjl14UaxJtbthps
	rNWWpsCQz+3PWcW32YomCLzYecHZ4TuS0X5PjkopjSQBhycGHgIM6gsxb1g2boDPvpaV7o5OdfJ
	63i6LV0EDkSPa11FGxYYLZw3Vh5fbnfNbdnfpswj/+uDMMsxUW5zD/6T6Ly+xJttirLphc2PXuG
	/007tIomhXtyWWoncgqSDRVYOJ+e1inNawS8GybsgxjTrxYT2FoId9zEzKN64ExNA+D/Usr1u7o
	g87wL/oouzM86qS/MWrZiOXLbaPodpjVE26v9OQQzlcOUgdeYFz4eAK79ZD2
X-Received: by 2002:a05:6a00:1414:b0:8e0:b06a:bf2e with SMTP id d2e1a72fcca58-8e50059d0b8mr2991642b3a.52.1796816888192;
        Wed, 09 Dec 2026 03:48:08 -0800 (PST)
Received: from shan-YTG-XXX.. ([64.118.131.36])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc95fe64sm1565520b3a.51.2026.12.09.03.47.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:48:07 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Lee Jones <lee@kernel.org>,
	mfd@lists.linux.dev
Cc: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Denis Carikli <denis@eukrea.com>,
	Markus Schneider-Pargmann <msp@baylibre.com>,
	Juergen Borleis <jbe@pengutronix.de>,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH] mfd: fsl-imx25-tsadc: use raw spinlock for regmap
Date: Wed,  9 Dec 2026 19:47:50 +0800
Message-ID: <20261209114750.283399-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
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

mx25_tsadc_irq_handler() is installed as a chained interrupt handler
with irq_set_chained_handler_and_data(). Chained handlers run in
hardirq context. The handler reads interrupt status through regmap.

The driver uses MMIO regmap, whose bus is marked fast_io. Regmap
implements fast_io with spinlock_t by default. On PREEMPT_RT,
spinlock_t is sleeping, so regmap_read() can sleep in this atomic
context.

Set .use_raw_spinlock so regmap uses a raw spinlock. The protected
accesses are MMIO register reads and are atomic-safe. Behavior is
unchanged without PREEMPT_RT.

Fixes: e2fccf5c1515 ("mfd: fsl-imx25-tsadc: Register touchscreen ADC driver")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/mfd/fsl-imx25-tsadc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/mfd/fsl-imx25-tsadc.c b/drivers/mfd/fsl-imx25-tsadc.c
index f2c204cc24fa..8ed17b5cc408 100644
--- a/drivers/mfd/fsl-imx25-tsadc.c
+++ b/drivers/mfd/fsl-imx25-tsadc.c
@@ -18,6 +18,7 @@
 
 static const struct regmap_config mx25_tsadc_regmap_config = {
 	.max_register = 8,
+	.use_raw_spinlock = true,
 	.reg_bits = 32,
 	.val_bits = 32,
 	.reg_stride = 4,
-- 
2.43.0

