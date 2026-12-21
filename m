Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797889899;
	b=thwxbzFH/iupayBLaEp1ir8oHmxICB3V7V33g48xAvvy1UWvWV4ELZSLkZkUAUthc7DW
	 mpUBQ0gTtYNpWQQPaGL1w5+JRnKatl8PViaWaq1ZLcb1ecOCOWUNYhvRSh5X2/TXNwp6O
	 VS5KvDh5FKS6FvxMnFUiCsXWoTfdrUSAm0m8R30iv0KUE2lvAKyaSL6G+AJcMvCnujpUe
	 bQ17P8au0N587Vz4gRG+X2AD4BDKgqj7ctPfWqvaQPiu87Vg/sTb5RkS/ZUvoQ5zXFnfA
	 tYSbp4ZVQ847hIGBIuvPlLznDoR/AYWPXeWe4OIRSc1TbJKrRVtAwARySURmGMRQqxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797889899;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=nN2VYALzjJt45tSJmCKa1CP1SRV93NN4vUCVSICPGhk=;
	b=w56E+FZcjxImI8PRGZ5xY98FsSzC9f2ekPev1cTRDQNHZqqGuzhDkPnzINmeWnUqvNEJ
	 XahstEhS3wHY4ZM1M+V8ROU7W2W8VQVN0McibvQqfQPLKEwCXDYtOyEJcb3gK9sQewCwz
	 5PEWAnT5TgNdukqoh6b1+r7iPGCWcramIY/JjDJdyNarWp+L4fiF+O9lEGUnYNMiocMsf
	 HM11aG4y31WJ5slJaWOjs4ORCRnTLh3nMiLat/Dg3Kt4OBlH/KNnxeoCqe7a2RS1AHbJp
	 jlSj6xqe7bmsEzL3SWS5LQxDxJydyc3xlxmcm/7aKyRMQIRqpWeuK36mTy7+XJdM9iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MbZsYWEZ;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74DA7606A336
	for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 21:51:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74DA7606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MbZsYWEZ
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso287738c88.0
        for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 13:51:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797889898; x=1798494698; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nN2VYALzjJt45tSJmCKa1CP1SRV93NN4vUCVSICPGhk=;
        b=MbZsYWEZEVPVZOFztBoU0HL3gQDtp2xI/kdsRwlnhoPHAZtP42c770A13ynTLKmwHE
         RaUWEIe5iNhbv6WKODtSEG9TqErd9V0oDjZmwTZjG58o2tgh2Uz6qUh80db3AmWFUUfo
         A3xSZjKWF4TGhg/zpnf4JZvP7C3NKEXOVHC3O1nCrs+Ni1YPj1M9mA58b04P+5bceIYr
         6iShMfi6JkOK7lOdtb8mT3YKt9K6i7P/o+ub3AR8Dnik7s6NgtlQ7QPZ94DdGwMAER2V
         WnItJHuKULv1DmIuKrvpcB/IVu0VidLaM59aDPKhr8tKrUXfE9wr9gFTkWrSmYVsYaEX
         hqAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797889898; x=1798494698;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nN2VYALzjJt45tSJmCKa1CP1SRV93NN4vUCVSICPGhk=;
        b=zhc3pPr+wuhnEVewPDqdRJyUkMjGmlArMcadTQv183TIeQN/GSfrRwcmqpttwbg0OE
         Xa9vnaMyLMEoH/P7Y1wX79UGmMzOM5FsybmlnsBkd+4dVpgVUgFnqzORnIk3Cuq/ZY3K
         mMOeSyNlhZbJu/8PnWTuR31w/xk2Qe+D3rzEOr2C8NqMro4JkAEo/bxwfSvUOThvsTNH
         mE9Vs9tja+ETapDPXLTggYg9+40BwDit+Q9nH/de4j5IPFC4X7i3bjTbZSxc7ZAQJRwO
         k3KKOQNwJbgDs+BYp/zTyraGBRqhDuTRXaIz62DEJn3qgqqxlIoYiXxA0qHaIOmLHW/n
         I/8w==
X-Forwarded-Encrypted: i=1; AL+hErGhsyTOd5miMtMKzatI27In1DHbUTDcGigQbcYLeDA54PaRVhCNQsA5+/vrMiTkfWUBNeQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uFgpO1CGyYtC+3z+4spVxMTGDrVopx8ccvjBQvnyzI4aGe8rpWT
	7V3IWvJspW1SgRCl1ttUj5PMUxZSw2vSMmeIOrn4zl5CxwU4FSqydwvI
X-Gm-Gg: AZFdTZfiwotXIyzjixe/Dr3RDU/CpobmlWJlpnP8O1XXwAH0/uqZa6KupoNChBRRPhW
	/Pq2Ecw1WMdd3Nfne2XndqPmtv2SGG7Ln7b0ZJwtD6SvmibRREvQJmReL7dCYienI1BA8mJHkgb
	QwN/GHG421k7H94Dta71jlqaVR2MIYH+1NE8yjgZBkuoeHiIcmRrY7WIjcOTJ+VaytGD/+izydV
	NAI+5v4+sNOF7IrGJL4tFw9xB5xDozoi6SVsyFIPymDqSFbFDHkRGrm/WgmecOI8ktXuPYf47yM
	Ya0ic9c9naHEr0xUUIzfkwAOMR1Fu6qPHP4y+i7PkFo8cqCRZqLV0nesAe19Dt8xan5IsiMnpT/
	+clBwNF/SJRQlxdHeXaoeyb7Y5oRmJ4CronWo55Wd+lraZMZBlSGOmNz0113ffuuRixXCf7pla+
	H8goMSUGt3snqs1zw3L5CE3iz98b7aw/Xptc90pxrVPiC6lVumxyRpn8bkL6HH+5VXMwoQyCrV6
	37x+tydVXciPDxE9R1tzN5HmNEJJ7aX4cDVU39PbxJywbd4n5Kl/lQH1Jddz77BzTXvgIBK4sxC
	w6r9mEQvfuNZVAKpg3cnnxzUyXpGsHTtZBQqmJFWXvybw+wLNWB3mRpqbfE=
X-Received: by 2002:a05:7023:e5c:20b0:1c7:592a:50a7 with SMTP id a92af1059eb24-1c7592a5501mr2712734c88.23.1797889898431;
        Mon, 21 Dec 2026 13:51:38 -0800 (PST)
Received: from [192.168.0.2] ([197.250.83.30])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm28206745c88.0.2026.12.21.13.51.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 13:51:38 -0800 (PST)
From: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>
Date: Tue, 22 Dec 2026 00:50:02 +0300
Subject: [PATCH v2 2/6] mfd: zx297520v3: Add socsys to the mfd host driver
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261222-zx29usb-v2-2-24b72874c3e5@gmail.com>
References: <20261222-zx29usb-v2-0-24b72874c3e5@gmail.com>
In-Reply-To: <20261222-zx29usb-v2-0-24b72874c3e5@gmail.com>
To: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>, 
 Navid Ghahremani <ghahramani.navid@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev, linux-pm@vger.kernel.org, 
 linux-phy@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2283;
 i=stefandoesinger@gmail.com; h=from:subject:message-id;
 bh=HgSZJqEBsRffV/BGAs7vERANn2+/pLnv1LelUvGSqn0=;
 b=owEBiQJ2/ZANAwAIAT0TvMhUTxoiAcsmYgBrKZ8cI8aas/z+f35Rb01HSBYHy43UTBSf56Ian
 z3peTVAzUWJAk8EAAEIADkWIQRDFvS2qgVbJ5UyXWw9E7zIVE8aIgUCaymfHBsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQPRO8yFRPGiKDTBAAqlpB7PSxJOkaVV9J07GU4iih3JVuHvC
 8O9vnW06KLD95OnxRmnciuVmWZg52r/RDu0fz7i0GbZVr/1nf5HTCwFlzS0P3LNOcEcgpweF5wj
 /gtfy5tAwz4KrXfKa+FEvCBIx00uFzhobHkJQbS5004sVXflXfue/UdoC9eXiKZbT56AWWVeA6J
 0cvcfBmiiAktnKV/fuUw+llIIsQOKj+2KopAW0wpgtZaKLbB8MheeoQZYTM0V6Tyn7j4nQSbK3U
 +tXyZ9qrkC6va0DurG3Qvc6VlmMJSRB0lu++V0OG3euf1ZixWNbmhVZypMwBdAIG04p9nX83Bg9
 fbMUMkStSqmDRCuohKcjjGfgVmLXeq5F9zB1GsXmIB4iaOsRmgXOeMl3ALcDVe4PCQUFIIkISN4
 J6kggJVDR0reo/g6u0PLJGIvcnkIervegoQatREyKwN5nKG+xvdB/QH/P3t1rKjnYICqsXt8gSi
 FyvNjMnJQRC++GJ2T4Zek4B+/lv/Ey2IXwGt4J7yzTKCv/XY2q/cYpOcouL93uJMY+wQ07I2R01
 MECOWhJQUSDv5aGYudhsIdedpRaOWf1Oau4QLp61M5hrPArMmDAmRFf/FRpESlcuZO8wNOXzDj0
 iTa84fLEXbbcBxmZJ/fZzG+cidGTud/zQnl8ivVsD8i+1P+PsWek=
X-Developer-Key: i=stefandoesinger@gmail.com; a=openpgp;
 fpr=4F9C2C8728019633893EBBB98CB81F9A72BBA155

This patch adds the parts of the zx297520v3 socsys controller, that can
be exposed via established driver APIs to the MFD host driver, so that
drivers in the respective subsystems can consume them. For now this is
only a power domain controller, which controls power for USB, GSM and
possibly a cryptographic engine.

The socsys registers also contain reset controls for the ethernet PHY
and switch. This patch does not yet add it, it will come later.

Signed-off-by: Stefan Dösinger <stefandoesinger@gmail.com>

---

v2: Removed the reset child for now, as no driver is submitted in this
patch series. I'll add it later when implementing ethernet support for
this SoC.
---
 drivers/mfd/zte-zx297520v3-crm.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/mfd/zte-zx297520v3-crm.c b/drivers/mfd/zte-zx297520v3-crm.c
index 7c29a860be3f..2db985bc0a4a 100644
--- a/drivers/mfd/zte-zx297520v3-crm.c
+++ b/drivers/mfd/zte-zx297520v3-crm.c
@@ -23,6 +23,7 @@ enum zx_device_type {
 	TYPE_TOPCRM,
 	TYPE_MATRIXCRM,
 	TYPE_LSPCRM,
+	TYPE_SOCSYS,
 };
 
 static const struct mfd_cell zx297520v3_topcrm_cells[] = {
@@ -42,6 +43,10 @@ static const struct mfd_cell zx297520v3_lspcrm_cells[] = {
 	MFD_CELL_NAME("zx297520v3-lspreset"),
 };
 
+static const struct mfd_cell zx297520v3_socsys_cells[] = {
+	MFD_CELL_NAME("zx297520v3-socsys-power"),
+};
+
 static int zx297520v3_crm_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -77,6 +82,11 @@ static int zx297520v3_crm_probe(struct platform_device *pdev)
 					     "Failed to deassert reset control\n");
 		break;
 
+	case TYPE_SOCSYS:
+		cells = zx297520v3_socsys_cells;
+		num_cells = ARRAY_SIZE(zx297520v3_socsys_cells);
+		break;
+
 	default:
 		return -ENODEV;
 	}
@@ -88,6 +98,7 @@ static const struct of_device_id of_match_zx297520v3_crm[] = {
 	{ .compatible = "zte,zx297520v3-topcrm", .data = (void *)TYPE_TOPCRM },
 	{ .compatible = "zte,zx297520v3-matrixcrm", .data = (void *)TYPE_MATRIXCRM },
 	{ .compatible = "zte,zx297520v3-lspcrm", .data = (void *)TYPE_LSPCRM },
+	{ .compatible = "zte,zx297520v3-socsys", .data = (void *)TYPE_SOCSYS },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, of_match_zx297520v3_crm);

-- 
2.56.1

