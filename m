Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343992;
	b=AA1BUdpCT1f8lrbWS4Plqlm1mxsByHktt0K0ZffbVgJr+eh0fWaEzxGtHj2JS19PDEMX
	 A6NvgO6tj1m8k6/+Tg7pi8VD3xfDlGSHsJwsG+7Tzu0UzkQ6dYxy9+oGXkmfF9gAOMeHR
	 yWI3Cd0JcKmEsoWTtkqsRUEnm4NoGlF73lAqOfY44qDbh1XogIejYvSXTidS+6oh+6p1e
	 wh3fRibmWAaddPvr6t69nIfqGBj0OEh2lIv+H8UhmP9Aj9ShWGTlOXweyCuSzfVjY2OEH
	 OKHkO3U2ln032lTOHXwgViQanBZCx/G8m1fWxw6sYzbaOtcBNMzN7dNL5yt6KFUuHdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343992;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jdxb0cKVn4FKy7EiamIbOzHtf5mcxdISdCKzmho17DE=;
	b=CNJzLPBxTC6de0jOMLDxNdcygdy9nthxUm04MP8vq/aAmOAXp8TrrsWGHB9jDYjfMpr6
	 MJ2eVUSGyPvA1KOY+fHUkuMLXrZ5hfGv8e5X9bRqSgOXImJsgp/NdT2yzX1yaTSEZjRXi
	 OFIMAng7NPu42AGslOHp1R3jSDktqLh2TCSJ+UolJ2CESFUNZxK4HwjQjdLUGaM2VS6/b
	 AmGgvC1cgDEZrS3cLFH3uX5/8NjOmXBlwbW3wpOeMX7WqzbIHEPH0xstUf3r/epUtuKK5
	 JwIjncEKwMTjhw+Ia7Y7ENzE7Ls/Bu1Dxt4IGLohAEjyTjsU3GjGlqG5yQf61UzBE+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g3Chk7YT;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4910606A33F
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 14:13:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4910606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g3Chk7YT
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so399269a91.1
        for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 06:13:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343991; x=1797948791; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jdxb0cKVn4FKy7EiamIbOzHtf5mcxdISdCKzmho17DE=;
        b=g3Chk7YTrqy7LJ7hXkaObtJaz/P6U60rhCyacnKEF6QIVdl1sshNYHfVHFMMQDSaJE
         hkOXdtlO6NRS845U8yZOWW1mL6bWFZU/tavuecKnb5/PQEValHJk1WI+1bDvvh0xxesp
         JRFwyLk/sQE//ykjsN+qhd03sk3nDFvknN2xbKRhIElvOCBJavNZGlCiuynSStfLk0ae
         G/0tiYF+3wsX5i08m9D9M/wI0N9pnZ2NNc3fj80zC+HmaaFSX3brADpIVT/uPZieJUK3
         9XaLVXOxCIXhso//1R58e1lNSNoTmQVqqBNCShKQzkUyiZoONGTmCy8hMEaf1F0FiF8j
         OzoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343991; x=1797948791;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jdxb0cKVn4FKy7EiamIbOzHtf5mcxdISdCKzmho17DE=;
        b=tIwne6iFcUHY1M1aZyFS8RnEY1jaKyj/pZm2Mj4+/l5gp8l5UulWdpkey67O+tyjFm
         ncwvL99Ga8BzfEifGdw2Zrm1EzOEJDFmou22ev468VIrtiMfQwVrTe+M0bLxMpRcaGCg
         egoCy0B5wYO1c1N5dJQ5k3qSiviEmqXTpjdK4bOusJSiN+hgraKX2z0QTyRnBO3os3hs
         fEKakdUX4MeZk4LxCrSQQfT0FeyE0T8U2vlqXF5CCFJcqYwDHFlUCKFdGsj/UIjt9TQu
         tRKE+4xWWkfG9oBLu6m/6ByDwaGcYDoeVNvdoK+9VpxikKxMQSZ/UfCHoJS4+hz9EnC8
         Xe+Q==
X-Forwarded-Encrypted: i=1; AL+hErGwrxhExaBmHwh0Nqw9P+MfyRzVzLwveNNUv+zOGuk9zR8AgDi2gR6drBtYvBcpByvTB7A=@lists.linux.dev
X-Gm-Message-State: AB4q+uGNXV0C0jg1kd41RRWXs+gYVnpx3FxKCsoAw4Iyy12vcflKcOcx
	U1ym8kwKuwJVOyUB7Sxl14In532Ct3DUlewi2lZg+MeoM8rjfiiJppSE
X-Gm-Gg: AZFdTZefo1Za2znC9gMdt241Y1Vz91siepMLXVa5eS7hhGgSOsm8VBpXc+FUT3BGBj3
	gU4XqAbAz0kgFBWN6bOqhmOQK3HL9sTCnWqIxTVvLcngSjo628Tr7DsWraT+hc5pS+rj3R4MrLg
	BOw8uWOSHtAVXmvmGqINzHwrw4gN4Q1zrg7B8iIdw+bYUpjPZATCHImyO/K5+NUKLKiC59OofXt
	jE/paReaqEp2RDP7hOekGi6QTPccXTr3yE9IJGJbPKHuomMRT5e22LnXjxUcqGEyTovACDQluD7
	PCxNRL5QH0JmGyFfEBzAFFjHNw2PJ+CthPbS2ZeSXFa8dOImqMuGmTc4D86lx2WIe36GuWQpv8a
	EPQGVpAhRDkS8j7XnxqBibdGf6fWOP619ZPU5myHUen3szXNsjxOQx3EH8pHnInr9XMXfxmwdhx
	GdkxooEFKAk+r0aqCczWYTwqbEVLerIykWvZvieV/e/7rDiO4VBcwzqCTxNc1Fke1gPf3GOX15w
	K4PjpWP3HWYF/9Vk0X+B162c2I95fkZNID8yvieE5pYigMZgus441x/RV4nQaB6nF8y72ME6PiC
	lUTt43jqjQIZHa4Ysq5tVjhUrD4vcaB9W8m9UBoQ2S9DGNPPp6v8vjkQCUyRrg01Amki9aDQU4/
	A6Q==
X-Received: by 2002:a17:90b:1c12:b0:3b4:c66c:ba01 with SMTP id 98e67ed59e1d1-3b8ea01a38fmr8525893a91.50.1797343991039;
        Tue, 15 Dec 2026 06:13:11 -0800 (PST)
Received: from arch.localdomain ([107.175.82.149])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e35153sm4522258a91.1.2026.12.15.06.13.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:13:10 -0800 (PST)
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
Subject: [PATCH v3 8/8] regulator: bq257xx: Add platform device ID table
Date: Tue, 15 Dec 2026 22:12:09 +0800
Message-ID: <20261215141210.617139-9-jerrysteve1101@gmail.com>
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

The bq257xx MFD core registers the regulator sub-device as a platform
device using MFD_CELL_NAME(), so udev reports a "platform:<name>"
modalias. Add a platform_device_id table with MODULE_DEVICE_TABLE() so
the driver is auto-loaded when the parent MFD device probes.

Fixes: 981dd162b635 ("regulator: bq257xx: Add bq257xx boost regulator driver")
Cc: stable@vger.kernel.org
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/regulator/bq257xx-regulator.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/regulator/bq257xx-regulator.c b/drivers/regulator/bq257xx-regulator.c
index f45c14970332..8a0477244789 100644
--- a/drivers/regulator/bq257xx-regulator.c
+++ b/drivers/regulator/bq257xx-regulator.c
@@ -372,11 +372,18 @@ static int bq257xx_regulator_probe(struct platform_device *pdev)
 	return 0;
 }
 
+static const struct platform_device_id bq257xx_reg_id[] = {
+	{ .name = "bq257xx-regulator" },
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, bq257xx_reg_id);
+
 static struct platform_driver bq257xx_reg_driver = {
 	.driver = {
 		.name = "bq257xx-regulator",
 	},
 	.probe = bq257xx_regulator_probe,
+	.id_table = bq257xx_reg_id,
 };
 
 module_platform_driver(bq257xx_reg_driver);
