Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343986;
	b=TnLmbTpofuYIb8P17gQn7F4dqzzaoZfzAb4titXFs/6OZlTMmLcWz4ljTgELwh5C4/uV
	 LTwBiQUXp9IszbQUBJ9Qgp54ARmKBXvIj8Xg/BabQewZEexHIoEzxV226qoWyt5U1byKG
	 fA82V6Xx9qLwOcsxpFRbFRrCJRtUoLIYvE1eoIpPOOcvDBwXzWkVO++R8ESbyd3zB8jEZ
	 9gGO2Qd/1nK8ZI11R5ZGUF+kYoVq0bR7ELonbtcHY6SlDrNKna1zR797uIDa17rTk3AdX
	 5kn9kZciZTwj8989+lITwWNQ/VFNqtJTp5dA4ALIxohbpWb50Ukmiw+ICQ4LFjvD9ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ycdgk9turqo2dk2xhUpCAiLsZsFcrWWYBt2FE/noNZ4=;
	b=WYY7Wf7LClD+O0JScbmE6GXuXtYk+0Az5/0TTMTj8X/4KCtyHcMY2pF9pXMtJ+VoynKP
	 zjeLyZmupGS5aZkT/pI0ywnx0DskhAeEc2CwKqQUptir2DBdxeSZa2kBikFuuawIjHN8t
	 58mq/uyGMaTW5wOOgw1pnDgEvdKQ8mHcpFGVhLAzwI0+wk7YOE4fluErUuI8ka4vNxUgA
	 2gA3t5STgtIshLmasxuJBRBYXj4J9Y4a5ueR5QGVcMnO5E2/p1dKWCRwUZvqnND1o4LUG
	 O/rdFkhav1tOF4aIum2DjjuinS/mQf/w4Gy3Uv69Sla0a1RMJ5VC0zgQuscm/x2Fy8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ySrV1a7f;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6F50606A68C
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 14:13:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6F50606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ySrV1a7f
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so818399a91.1
        for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 06:13:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343985; x=1797948785; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ycdgk9turqo2dk2xhUpCAiLsZsFcrWWYBt2FE/noNZ4=;
        b=ySrV1a7fTE0NYXdMGttgiCWEG8Z87exTMmN3HLoAFPLdWMBKFKdnEZU9dleGWnHzEH
         WwaBfs4rrjAqypbrMOOIuHvRXnoMZHG2rqcUn5DKQc+yHHV5mLHnvpWnPM3uIOVlTwBg
         CDwIJg1agSN1kKEptzgRx6z1dkIoAZUffaWVYgpS0iIlh0zjszgpogWl16C2KjX1P7Z1
         MKJNtDOo8pb2h8BA2Vl4ZGzfOOlvkrHYhptr32Xt4C4TYYvjYlgeidN3l8cL+TsjQmZx
         IGNFZD2vQdtB6t2O0IUTiZYKHJ1VQ3KvNpCc1yc0xcu50Nr8D9e/BFiV2WCHS9i32uxQ
         UA5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343985; x=1797948785;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ycdgk9turqo2dk2xhUpCAiLsZsFcrWWYBt2FE/noNZ4=;
        b=NwBkuTd57YSAkrX0s5Jw3Eo2j/3T8XnKSV3i856O8uP2A2a0GOydaELdR5HUNmqFsx
         WcYGBhXYkxV560xikQ/SKJx4ayRq8zsyzE0l/jsl73meZ752+YnC3tqU2YX/0BMso7+t
         u2pQzeCXXtPLKzg4OQhPb94KyaLOYzGxt6tYoVTeSyq1UvFhjaSAzLQGiCpwf8wFTvFk
         D2fNL1UhF4yHNrH2lSMrTWIJGQG9G/ppWKFBDqVSUyqLIbI+aLsw7kF69hU7xCMuSCUc
         Uzr7/hcL7KceHa8+KkcTuEPQYyH0yIENUBoPxd84QRthHoHIavf0lBkCD5cXA3wRdw9h
         yMzg==
X-Forwarded-Encrypted: i=1; AL+hErEi+M3qT1kT69p1ttWLImbSNeDT7k/5jIVEepJqh61Y7QG7CepQO8w7lRrAswryJovC1q0=@lists.linux.dev
X-Gm-Message-State: AB4q+uGA7Lnrzrr+IEeL/PmrQgzMcDRb4JcANfkX2ISBSPiXp3YQ5lnk
	ZrunRoh/JSi57yAWPvGlcsP5e6CT9BqhNXvrZNUSQmgvraMmLJd8Yj+j
X-Gm-Gg: AZFdTZcynlIjuMOB1eHfKFHBDMWALB7hB8skVyxaduR2cxkUBynHJsG+QCfd2FYNtI0
	uZWZfQ7O7RIATWMJIxOxbXkTgkbHZ8dpGEiB+L5TOyBYO5cvi3sKs7j4j9WTzdaZF/hKMpBmxut
	9mo4tuiv3lUdqAp1XxhVbcwmKXfIIK5t5o9n7731m/7DLJ5IRDcenmugPHG/neiaMaKpPIBD29Y
	0+kSGJ5VNxjxSfAUtdtF3L6cBZVQ2eo6nWURoIpKGze2FSf32zgui6218TmMT92MphJxorbRSGg
	F0I5uI4UDQpWF35rwB3OP7zXod6NHfPDAnsrUkR79uZhbtkDYiNW9XKm072VsAFM1OFkXzVC1mT
	nLEd/l8doPx0oWpyJAWvI4vJD3Ne4NhrTj5/ctOMmtYNgFm+2odHLH0nn1xZXMOxOf5Y98kyaXO
	Kyj1RwH3ij4ME8QQU5X5HbjO3ArYnVGFB4Y+OOHydlsy8DjTxe3ToxK0H2TaPG6VAWiV3uq+L0B
	kbB/q0Ij7inGJF0zps8clJ2i9UCoeIjeby1+S/IuFoVaxcLe9cH9UkHDMMHMC0KmMtc
X-Received: by 2002:a17:90b:570b:b0:3ae:3e9b:5265 with SMTP id 98e67ed59e1d1-3b931cfdff5mr1367490a91.26.1797343985226;
        Tue, 15 Dec 2026 06:13:05 -0800 (PST)
Received: from arch.localdomain ([107.175.82.149])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e35153sm4522258a91.1.2026.12.15.06.12.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:13:04 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 7/8] power: supply: bq257xx: Add platform device ID table
Date: Tue, 15 Dec 2026 22:12:08 +0800
Message-ID: <20261215141210.617139-8-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215141210.617139-1-jerrysteve1101@gmail.com>
References: <20261215141210.617139-1-jerrysteve1101@gmail.com>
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

The bq257xx MFD core registers the charger sub-device as a platform
device using MFD_CELL_NAME(), so udev reports a "platform:<name>"
modalias. Add a platform_device_id table with MODULE_DEVICE_TABLE() so
the driver is auto-loaded when the parent MFD device probes.

Fixes: 1cc017b7f9c7 ("power: supply: bq257xx: Add support for BQ257XX charger")
Cc: stable@vger.kernel.org
Tested-by: Weihong Guan <weihong.guan@gmail.com>
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/power/supply/bq257xx_charger.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/power/supply/bq257xx_charger.c b/drivers/power/supply/bq257xx_charger.c
index 0876886a0b10..1fc44802b488 100644
--- a/drivers/power/supply/bq257xx_charger.c
+++ b/drivers/power/supply/bq257xx_charger.c
@@ -1352,12 +1352,19 @@ static void bq257xx_charger_shutdown(struct platform_device *pdev)
 	pdata->chip->bq257xx_hw_shutdown(pdata);
 }
 
+static const struct platform_device_id bq257xx_chg_id[] = {
+	{ .name = "bq257xx-charger" },
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, bq257xx_chg_id);
+
 static struct platform_driver bq257xx_chg_driver = {
 	.driver = {
 		.name = "bq257xx-charger",
 	},
 	.probe = bq257xx_charger_probe,
 	.shutdown = bq257xx_charger_shutdown,
+	.id_table = bq257xx_chg_id,
 };
 module_platform_driver(bq257xx_chg_driver);
 
