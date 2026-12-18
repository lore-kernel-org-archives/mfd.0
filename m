Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607282;
	b=lrKp+YmmErV3GChH13qbUrSCZFYoyd7qh2lPWFG68KjRnMm8jqHJsCPDrtY5UVprZM+K
	 HDiDZRv2Sxnu5ElIJLuPPNIgMFVl0eIurX0gRMfoztHtTI1INvLIQrdr1mmm/9FYA2A5d
	 NPKjcNR4ZKDSMf1AVBmGiI1Vd8AgEHsvMxvsSCjGd/h5xhf0LVLDGv/CJbbrmZ+KXxFil
	 5iQp+y+zDL6xPe2wOJh1IMIOXrMINFdilyAJH7ZJojQldAFB+OY788Bn+SIgR9MXXr6Vi
	 k3QtVI21p1jEFDovVJxMVNwT0JHIA59bGcb6qFdeQOH4pR7SMuRk0NpmSUNJebacQeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607282;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=quizqJbpZIEFB9n0NYjD9zsayOe6ZnKTY8oAYmGCpgQ=;
	b=ixFkC+btSJkeEeV4WLREcIWNnXACFTOJ/dguX4pjyS+nWuIrWeImVgLQwiD7x0S1KLno
	 y3N9/EDHV73l1i+6XZ0j5tKcmt2T+nMRvXdzRTl4nJVUucAKfYg/8QQrRvPC5WWdmucXj
	 BDilqYpcb/NJcULwSHgXXBGmMft+j1ml4oFUctKwmebmcNSu86RlwA4xkXisqLTgwQhG3
	 lA917S31ChEj2LFijfdENRN+hY9PYn4xEPviGNplEoganYBiR2OljOXsSQJW69MUDu3H3
	 j2huI8DDBL9WBN7qTGiv+mwckaesucfFfQw6FD7AyNMeEs/k0UNxDLf8xjaq79OSm3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0TFrkhs3;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C70A7606A6A3
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 15:21:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C70A7606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0TFrkhs3
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f533bc59c2so13955275ad.0
        for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 07:21:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797607274; x=1798212074; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=quizqJbpZIEFB9n0NYjD9zsayOe6ZnKTY8oAYmGCpgQ=;
        b=0TFrkhs3jAaacqHEF9T5fHCu2Lnbv3FeZS9GXDlBa9SiXcQNT8LAf2Oe/nsZXb1MC8
         tcOkMw2d1H3jbb//4udL8O5vYuo46AceqL3bOWjmRQw9jPRFPI3Ut3RQAH13CW14vb4A
         hu6XBujgHGd2hZeDFm9fHztitmOKR3GmsEfte92UMCNfLbyWgrJEqp5KEk27yLPFj57V
         ADKeortSbOVQvJE76Y85UZOaIJD0mtv2ilRXk2D88+qorzLzqX/DUNWxDpgJg2R25IWl
         VfFhcFYTKhqvdI/Ali12+vnweHroxZq24ms+uKmdUlRDdlFQvE/UCYZzt8W0qWjcQAuE
         g77A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607274; x=1798212074;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=quizqJbpZIEFB9n0NYjD9zsayOe6ZnKTY8oAYmGCpgQ=;
        b=qqC8wRkhee3y9Gqsf4+fcqg22Ovk/kfZeCeTXX6WP1zs2ghMzqEoCR8VWZmwrRne0T
         MBUxlRwqygSIE4FvpfLQQYmsUkVwRtHQAFulnNTmOJqKbjfvOvhGdssYdObG/zuumN1v
         nv6zO5PTFN/2aKGl6DfiJbgmzGAE72FDAYNRh/Tr6swFwqPCrjNZ4ftVHTAoXXsaEO35
         0uffyMK+OdnV06HBQU/NI8HGNYhh2KoWM6smJOAd+bZe6/Fjp08960khRv7LZO9+CibZ
         CERuPIMrRVAARB5OgxuiH/czbsDeoi0/qEOtS8ZbGq3oHn6nqMS/te/EV6gljza2ZWft
         2bnA==
X-Forwarded-Encrypted: i=1; AL+hErGjRgwca9NaUhuD/BYT6zy8ojHdK7fY9j5xbyu5x2d8PLH339HiiUP1xSZEWaAnfC0G/zI=@lists.linux.dev
X-Gm-Message-State: AB4q+uGbDTzweP8mpX3dcx7OHRnR0dqSJHNdtO3vfvyCGQ8KgCXuA9vM
	8/rWkt+S++xH/hspgK3ag2yRbGD/VYQ2l0nWzK5V8kbz2eBSUMncV8C4
X-Gm-Gg: AZFdTZcSJVmy2GXAmjFvyYgdkUjW5X2QWsNXYOsovmwN5yfAlOthAlmj0LVJqolY+rA
	lduVxxmQregENMaS8C/h6JUyqaWz0cYxXPjNj15GvDkcN7vrm06IWCP2aEpqiZuC5v1MosmxvMc
	ZafzIyGfM4fpkKqycTdO6pwJv7DL2n5i45IvE/MKy4wt3KnOA+KuFn1daXju4801VOXbIgQwauP
	WMi2yKSkez7c7Czt+DWEuuoHRFd90DIyh3U377huodroA9QIgO1nc1es9SiU98cCezFIXIvit6m
	wIXwOZvUn4PBV62lcVRTihvUrueLZ7SZnuF3nRnLsOR+6CGnJBqfXwco6jr9cC32V7BTvXPEN02
	xdet2hckt9w4ePhhLEbVRUmNOwfQBB3Bcv1VE8v9iKTG2tJXCiEm/C8qz/Dq7YzucMU335CiDF0
	17WE3EcdSm6Jcp99fu/594Z8ve+Q+9lNhtfAllguL2Ti09aFFTxJm4zHdOXpcZjVBHpLwd7a8Vn
	uCS4b0uC34XywK4mL7b4446kxL0digfNMUfeNqb/kkq3VobFpQxuOsSMGfl/9QD3qKQRyMf2h0I
	c5Qo4M6Jj71dGOHhDllyKyUx9m/kXvaHcDqzdlgJ9pvpWN0G9XARbdtzyIfkFlSuHsUm2SYsLsM
	KhOFkJS5pFCNm0Mevobqlj6a+DrxDmw1KSzBrr7Qszk9+NAKBD4AMEW2zrz4xqG0AV1ZP2epi/B
	0=
X-Received: by 2002:a17:903:1a0c:b0:2f5:6772:bd8b with SMTP id d9443c01a7336-2f56b683e07mr23473225ad.43.1797607274165;
        Fri, 18 Dec 2026 07:21:14 -0800 (PST)
Received: from arch.localdomain (ec2-44-229-123-55.us-west-2.compute.amazonaws.com. [44.229.123.55])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm99931605ad.39.2026.12.18.07.21.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:21:13 -0800 (PST)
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
Subject: [PATCH v4 7/8] power: supply: bq257xx: Add platform device ID table
Date: Fri, 18 Dec 2026 23:20:21 +0800
Message-ID: <20261218152022.13561-8-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218152022.13561-1-jerrysteve1101@gmail.com>
References: <20261218152022.13561-1-jerrysteve1101@gmail.com>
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
Tested-by: Weihong Guan <weihong.guan@gmail.com> # SC8886, RK3588 laptop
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
 
