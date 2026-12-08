Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742148;
	b=yStth425DTZFJWfB5Pxq0yK96s1Ai4GCECUxnp91p9MwvQ0lrG73rksElzn+wymR2bPX
	 klgwQjcP5KCgbNyudWW9Z9knlbIXpNbyMq/3X9EuI4tHj9V2MEhMgCwj5xcmNVjFOHGoA
	 /nPOvMx80M/crxA7LYN9bsnETjwEvAojUqB1TIsq1nusqRw/rK0zzQopcsOGrkX3VxQ7t
	 K33L8B6we08+zHhtef++qj/5UgFokFazaREBBExLx2UAuq/1a2liYfp4Usnsy4EnHzwhI
	 xXAJtXIJ4lymNg0blcX6jzYsEcurlFT5SKAdrG+0HJAidjFfxHodYnTIj9ckYJdrN8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742148;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OqQ5LJaIt83O2fHnqlFjd8zjSL3eNgM4XbEux3UM9wg=;
	b=IkRWy4qqc/+UDQfoTbtNNZq+UQQVEdAhbJ0H8uanmZJUm0rval64nCwxWmnUh9xjv2l+
	 k7GMZmSKSJgLQELEBOU4rHlX7JyIPgCCX95dsoYGMxOI/r09i77ZAPD21KTOwp6QKPUo1
	 ZwzfCZvuAKmiQszw2booeTvtrzZFJoUC5wTMcgcjrN4boA5MD+kRYm8G8FiTuYXVJB7G9
	 K+1tEQwU/FCjyEIfTDFNCw2Thdm4pgQ9tD8JTu2NSipPLUPUx3rYadYY0yMMbJ1JJ49IX
	 VYspVn6KbIP5LaslF0umh/ZMk8fVnnYoiZWKDpdLQtQWLUXk9j8HnZxp7cV0lfYjL2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J32a3GLB;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30D4B606A682
	for <mfd@lists.linux.dev>; Tue,  8 Dec 2026 15:02:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30D4B606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J32a3GLB
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e23e2f6fb2so1029678b3a.1
        for <mfd@lists.linux.dev>; Tue, 08 Dec 2026 07:02:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796742147; x=1797346947; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OqQ5LJaIt83O2fHnqlFjd8zjSL3eNgM4XbEux3UM9wg=;
        b=J32a3GLBYXnzwV/9+o3Ml1yQ5Z+6R1unhdz3Eclvk68MjkYUs4JrgkQU5f3ZcEAENu
         wukyQO0WkH/wxdTcV/YXdhMiKe87615IqVSm48rxYZpRJ/G/2Xc5oPuiQkIa0D478ci7
         5WxcbPrZsZ829hnb+bZTZIhLIGiE+T5ashvxUh4qez8FkJK7C6R7UN2UsiHaj8xVAw7/
         U0QthxEgY5o+n9A+rcdd1VaKeGWLVB8XtuvrooxqgCGMtfZ5S4B32xZZcQeAqKG3hbIK
         YJR9LAU5UVe8MShYE8vIAXwVqhv7rWXpsoTjNrTdzvIHT/wVgWz/1RifbfcLqzJOjTdS
         89qA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796742147; x=1797346947;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OqQ5LJaIt83O2fHnqlFjd8zjSL3eNgM4XbEux3UM9wg=;
        b=TJ4QT4L94PRcVpSugNFLnDUFYe/L40M+KMXyV9G5tVrQTlPQsGjC2s8CcOS1Q7gCQl
         viPzUS0eOjEc/mNrVgzEm+ZJNBdQyicKmk1KzSPuuBO9ubDim1yPMCNR29psd/eme97z
         NM/XQATBZlSe5X1prHXPMEQ2/ptrAJsx/39pqCwXZBvNsivgYnTHEs41F9bG3M8T6Mnc
         2IAJvlZ5AD2tqvKD0PGQ79JaZuEY5QLMZEcrpA33k4MzTqvErYKhzw9kOdFI7miroWH2
         Fp8VGbXYbWoopsYHwNAtIS7/0/9hpj3nEOkIaT3eknSlK9AoJDSCEiRiDJYp6eVcoUyv
         GlrA==
X-Gm-Message-State: AB4q+uGhmRhGBiSrFr8UUoCkCd7Ml4DBl0TSeNV0h20WvIfK4Rl7w5Pn
	l7e2Z7maTNa0swnnwCcG8hkDk+SxvrxG3zLT42yoEgAOWnA1TUMATqY1
X-Gm-Gg: AZFdTZdXvV2xorF84j7P/n/jW33QC+Ja82zY8C8NyWhSOxFaJzKT6IleaZ3P6b4zbZF
	flaVEpojBjUGoyclDPIEFkSCo1HCI0HlF0yuvLJYppnqs3djFz0yKgKaZzN8PI8sxZsbtEmhwqZ
	VoEgc4TkhqGEJ03/6fN3SduEQmiCCWnJ5Bju3SBgtd/sCAgb8qYJKh5JfK/piLbkMgzBuTt4WyT
	oTNP9PCsb2DULvfp5M/gxBQD4Nw4k+MptflQZJvKqQdNYJmNda7q3vKHbQvIDcGp8hpJvJhwbBj
	Mx907O216YJesUbopTIsMK3JL5bfnzZ8u2d/bj1VaplS4Lt3tjjTXKpXIG4DuRY3EV2mSPT8MF/
	+WGwV7xG91kQ8CVtkblU7fiWfPVl1b+ZMK61BsRyLYSKsq+HmYZyCFgY8dgdLqObLpdl9lJ2MgC
	LrYY2pGmR3szK1LWCtQzq61UjLOiCKoVkIuAcSAPnPNv/eOffStO4RTnTMm4YYyCtAZGpJTlS17
	CF03pqKd8wnowipiO1dLpfzu/WeG/f9ONMMY/2vnOSsIyzlvVo6EYaEd+eZd/LYZ14g5D1y9mbs
	gLBYY/rPV07VEbwKc+PrmIil0qc6YrAvhcqLijpqgdGuzHH195UDKrnHSbuhfNDJr4qVU2WQn0k
	cT9SzM9AMokjjS7PALQ==
X-Received: by 2002:a17:90b:55c8:b0:3ac:fe93:a731 with SMTP id 98e67ed59e1d1-3b5e064f801mr11234617a91.56.1796742146374;
        Tue, 08 Dec 2026 07:02:26 -0800 (PST)
Received: from arch.localdomain (ec2-18-167-237-78.ap-east-1.compute.amazonaws.com. [18.167.237.78])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de0f10994asm8117784b3a.7.2026.12.08.07.02.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:02:25 -0800 (PST)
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
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH 7/8] power: supply: bq257xx: Add platform device ID table
Date: Tue,  8 Dec 2026 23:01:45 +0800
Message-ID: <20261208150146.591931-8-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208150146.591931-1-jerrysteve1101@gmail.com>
References: <20261208150146.591931-1-jerrysteve1101@gmail.com>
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
 
