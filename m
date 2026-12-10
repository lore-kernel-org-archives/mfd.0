Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914855;
	b=WsFPs4Bx1WbpC/IJXW4HWqOwV6UEUfIkKfuTJFZ45eAVhZXKqrJ2ZX4W/sqz0OdOa3nL
	 Dxsua/xjN/cy/mKvk7jgm5yKtLePvPpLUlH67aR6z8w/kWGk2s1AsUncSR7U04zt9F/bZ
	 AX3L66QXlOH5YCYDvrSLPyAFkTAZzeNQylwDPbGebNxTrkWg3AMKu3s/YLOvg0Yqkh2VY
	 4AVtlLzDp2Nv4WBFJ4fE1bUz5zVrcH/TsdMcFOqPOxWXZA5CUI5uqJrFlMghAMveMYE6j
	 J+quQ/UJqHoGjrQh3l30pH6SFxWKPMnt5DHj7eHyNtu0ywsC8kwwZx73c0nsbHVg0iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+MwXk1p2TT9eZxwoUPni7+I7KmSrAtW/wT4CzsGuFao=;
	b=K4fv+jpNZw2r+nus2kebUpP0+XDLNJ5nA+odQZz+4TwfzhRx6HnSDU5RiI+xPA69ZXHD
	 YMHo58phLOFtPUJSOX/XoVosoqMYKnlWX+phKDAz3fT5ZFf5zbWOqkbVoqYZyTXQVdGHS
	 fM3xrYbJCCpalO5A8esNuBejCjzlXUSmlzQMrUPJ2wNwIN07l/dgLhyEUX50hgHObFSYg
	 Nin/MN2xNN8pitgWckauWBHVVD5tpPsIakF+jf8Ert29vw5Bi/LhjSntEpeyWIVYClXoR
	 FTjmB4X3YsGmpKZe9vZ5HuanuEoqssNQlLtxqNxLtFcYzxJPxfLn2LDXCqZB3v0aJYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d+n0oPdf;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2789606A6AF
	for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 15:00:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2789606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d+n0oPdf
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so1145804b3a.0
        for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 07:00:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914854; x=1797519654; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+MwXk1p2TT9eZxwoUPni7+I7KmSrAtW/wT4CzsGuFao=;
        b=d+n0oPdfsAzR2L0P0lsWwK0MU1Ad5edkQ1xqLn/0GvcdWqaW4Ct/WlGv2ZeHtHHL1t
         68iSavNaKJx5MBNESVQrK//365dCp84cXRlpY4x1vasaZStrUKIi1CcypnqE2W0WVCbV
         8EtegBlpLkQQBVWmHWVZwqXF/TFAvbe4FwF2uL+llCCKcyaiS33C2R/xathDiAY/8mSy
         KlZDhUDRMiGYsXMPgTwQKLHvL/iIVpIsEVft0Sy/x4qxIHzsMSxt71EZOzbHwztDqgOD
         J97ziGrkG1x0SxJBIflp9GACAXHLnQqTsz8s3Ngd06G3RZdO0QmtnZqR7Lfgdg321jzu
         9pmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914854; x=1797519654;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+MwXk1p2TT9eZxwoUPni7+I7KmSrAtW/wT4CzsGuFao=;
        b=2XwEbEbS2d/p6poGGkEEXQ782CeuYKaDt2LKjug3XLSpa5DhT81zQe9uSjAHl/331v
         TAg6zugzLp2dkqwrPTrLuASm6fm//bw0VUsBeuuRuwcvv2m7a4TFSASXJVFuoUyZKVMv
         hr/Ys7Bo5kzGGi3jhK0GxBT0ESF3pMB7TwBwYuMKkHNkaA4gn6d70RBm+fhpYaNP+hpR
         eC28FOWAUHvYDlm0Yxo2qNZ8Hba6AM3n2riiFEdqgiJIqS2XVkEVJHCkqMTKlXDmuGDT
         R3+QnQEJtms+s2K5RcsY40WGwgeWNfhpTxKh2SjR/joH5gEGP/sKQVLXBD6WGALLuuAv
         Yklg==
X-Gm-Message-State: AB4q+uGy0tr0fMQ0xyVo73BXUv8xf47PemrbHNPaTZ2mnwhprtYWiILa
	KesNlQB0u2X35RX4CVSXIcUAcBYUkwhSswsrLS9wWM0fgmqAlmoPCuMt
X-Gm-Gg: AZFdTZclM904oiBW5eQsN3hE8ZSVKVbh1/NIUwneXengjptihR2k0EX4znwNiXuReuK
	XFVdeYkrOAiLOQU3fH0/5OF2EWEg8lqGFybFDpnvJvWCpWmEN5lcdY1CQAm5jp/KDEP44DsGswq
	NAdsvyDOPrY8puAQglO+TLpFMxiTikL82JLmwbwGKV0njAgGWtSaBmseZCqn8RJpJgxrqf72Cxg
	L7/TuFOL5mq4w3s24gQSJZpl4W9rlx1n/HuCG2y+4YPmdR/0LmuDs/NfeTIQHjS7EbG3u/E2QKm
	K5mv7Q35J+kWLKfatcP/y16pMtQ93f0Op/iLcP4ol2yIRDRDTLP5IwIrrWIncVeprVtRjPjJ+U8
	QqLugzUDPZ4L9+fFbBlPFawBTGbc+LjmFYq6E5X0NCBJslvXRj9q55Xpf7TrSXrCBZc8XObcWv2
	WfVT1HiqmZF6KAHh777L+rn2cHyzw4FJYwSRV828dwQjaBjyo7oOI81Vmql/ZftbmbDp9m6bspq
	dNAnRk5IXh86CBRieT/RhWS8zmF9lUOO/Tt42zYNJPcj6PRC9fEstXZeEXvpHbd+9fAVru+YwQc
	2K5BH+jypFCiZUXP8WaeQARJCh0BN7dCjVJxiXRFecyTz4HhaSDKHoAPJOk8Tyh4p3RofpR+Kar
	vHaZkQlB0+VAacbYJj1cDtx11TEE6xhgY9XOaY3gl
X-Received: by 2002:a17:90b:2b4b:b0:3ad:8a14:bc73 with SMTP id 98e67ed59e1d1-3b86f7331d9mr6587815a91.50.1796914854118;
        Thu, 10 Dec 2026 07:00:54 -0800 (PST)
Received: from arch.localdomain (ec2-18-162-110-22.ap-east-1.compute.amazonaws.com. [18.162.110.22])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a05273b4sm3782502a91.6.2026.12.10.07.00.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:00:53 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 7/8] power: supply: bq257xx: Add platform device ID table
Date: Thu, 10 Dec 2026 23:00:02 +0800
Message-ID: <20261210150003.853955-8-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210150003.853955-1-jerrysteve1101@gmail.com>
References: <20261210150003.853955-1-jerrysteve1101@gmail.com>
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
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/power/supply/bq257xx_charger.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/power/supply/bq257xx_charger.c b/drivers/power/supply/bq257xx_charger.c
index 373e1c8dccb1..81448b565a1b 100644
--- a/drivers/power/supply/bq257xx_charger.c
+++ b/drivers/power/supply/bq257xx_charger.c
@@ -1351,12 +1351,19 @@ static void bq257xx_charger_shutdown(struct platform_device *pdev)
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
 
