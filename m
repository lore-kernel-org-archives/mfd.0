Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.234.120.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620371;
	b=On9A1mse3sNhend1EpyP3jiti7yIDOa72AMM/BK1okvS4yzxds09HZU3Ao3B313Tr7KF
	 ASmv4QnYGIKqQ2wlNHFQdF91N6FKdVitFDy657zovy/Hc6unpOI+x3EA53KSu87CkmllB
	 AV7+m5mtgbMPgxl0oEUU5gXLKzHmjIku6U7NWWSnmRcX5v2L5Q1LfGTL3ygJthVGXv+ol
	 w+qbj3FqwPWN8aUqYj2NHckjAtXq213gw/koqPmfq+0kcg5uZ9pHBNw2zTByqZyz7dngD
	 p9Vyb+kkGTJEe2BRyhP3wKWjuMLNfHAiwGElNZEmYt9tYtSQ18xRsAoIAdL+g8goDRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620371;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=zVdHDjJqQOw6Q469I5NX1aymaJQAUhDhfTUrW+A1cqo=;
	b=n0ywEicLSsSrVDm95u3+x2QVrmAR1qwP1Ndd9GEDJ3rtmkH3RYWPglejADHBIwGcxfHO
	 esxh1AHlfmn3xq+Nb81c+mZMO+lXJtCFMiGUwFofPMgAf6FY0XWraJ4Zo84OgbGXZk5Xq
	 57sFz55QX6GbTv0CN3GcdHHg5c73vfF7+4Q+3yjwvb/jwwOFToAdxvF3VxTqxAUDXUfmh
	 cPrHYTZ0hMLNpzm9c8Evck3gOO1NIZ8LPgfySvwxXb7dmxKNm/BsI4D+McuHm+KyMQ3q6
	 kXJiaF1KM/utLplajervivCXTFXTBeea3NmoxzgnJpk4QRiRPR6KOf0ptPQfgjmccbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=erikinkinen.fi;
	spf=pass smtp.mailfrom=erikinkinen.fi;
	arc=none smtp.remote-ip=172.234.120.78
Received: from mail.erikinkinen.fi (mail.erikinkinen.fi [172.234.120.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B61B606A69B
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 08:46:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B61B606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=erikinkinen.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=erikinkinen.fi
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id F3D8E20221;
	Wed, 30 Dec 2026 08:46:09 +0000 (UTC)
From: Erik Inkinen <erik.inkinen@erikinkinen.fi>
To: Lee Jones <lee@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	ChiYuan Huang <cy_huang@richtek.com>,
	Andy Shevchenko <andy.shevchenko@gmail.com>,
	ChiaEn Wu <chiaen_wu@richtek.com>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH 2/2] mfd: mt6370: Register the indicator only when described
Date: Wed, 30 Dec 2026 10:44:39 +0200
Message-ID: <ac4f5ac471bff33a6f91b9b4ac86dd1ff454a8a9.1798619643.git.erik.inkinen@erikinkinen.fi>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <cover.1798619643.git.erik.inkinen@erikinkinen.fi>
References: <cover.1798619643.git.erik.inkinen@erikinkinen.fi>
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

The MFD core still creates a platform device when it cannot find a
matching child node. On the Volla Phone and Volla Phone X, which have
no indicator LEDs, this causes the MT6370 RGB driver to probe with
zero LED outputs and fail with -EINVAL at boot.

Register the indicator separately when an available child matches
"mediatek,mt6370-indicator". Keep the independent flashlight in the
common cell array so the camera flash remains available on both phones.

Fixes: b2adf788e603 ("mfd: mt6370: Add MediaTek MT6370 support")
Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
---
 drivers/mfd/mt6370.c | 25 +++++++++++++++++++------
 1 file changed, 19 insertions(+), 6 deletions(-)

diff --git a/drivers/mfd/mt6370.c b/drivers/mfd/mt6370.c
index a7e5808b98ab..1f14d29d6323 100644
--- a/drivers/mfd/mt6370.c
+++ b/drivers/mfd/mt6370.c
@@ -12,6 +12,7 @@
 #include <linux/kernel.h>
 #include <linux/mfd/core.h>
 #include <linux/module.h>
+#include <linux/of.h>
 #include <linux/regmap.h>
 
 #include "mt6370.h"
@@ -137,13 +138,14 @@ static const struct mfd_cell mt6370_devices[] = {
 		    NULL, NULL, 0, 0, "mediatek,mt6370-charger"),
 	MFD_CELL_OF("mt6370-flashlight",
 		    NULL, NULL, 0, 0, "mediatek,mt6370-flashlight"),
-	MFD_CELL_OF("mt6370-indicator",
-		    NULL, NULL, 0, 0, "mediatek,mt6370-indicator"),
 	MFD_CELL_OF("mt6370-tcpc",
 		    NULL, NULL, 0, 0, "mediatek,mt6370-tcpc"),
 	MFD_CELL_RES("mt6370-regulator", mt6370_regulator_irqs),
 };
 
+static const struct mfd_cell mt6370_indicator =
+	MFD_CELL_OF("mt6370-indicator", NULL, NULL, 0, 0, "mediatek,mt6370-indicator");
+
 static const struct mfd_cell mt6370_exclusive_devices[] = {
 	MFD_CELL_OF("mt6370-backlight",
 		    NULL, NULL, 0, 0, "mediatek,mt6370-backlight"),
@@ -286,10 +288,21 @@ static int mt6370_probe(struct i2c_client *i2c)
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to add the exclusive devices\n");
 
-	return devm_mfd_add_devices(dev, PLATFORM_DEVID_AUTO,
-				    mt6370_devices, ARRAY_SIZE(mt6370_devices),
-				    NULL, 0,
-				    regmap_irq_get_domain(info->irq_data));
+	ret = devm_mfd_add_devices(dev, PLATFORM_DEVID_AUTO,
+				   mt6370_devices, ARRAY_SIZE(mt6370_devices),
+				   NULL, 0, regmap_irq_get_domain(info->irq_data));
+	if (ret)
+		return ret;
+
+	/* Only boards with an indicator describe its LED outputs. */
+	for_each_available_child_of_node_scoped(dev->of_node, child) {
+		if (of_device_is_compatible(child, mt6370_indicator.of_compatible))
+			return devm_mfd_add_devices(dev, PLATFORM_DEVID_AUTO,
+						    &mt6370_indicator, 1, NULL, 0,
+						    regmap_irq_get_domain(info->irq_data));
+	}
+
+	return 0;
 }
 
 static const struct of_device_id mt6370_match_table[] = {
