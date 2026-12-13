Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.160.73.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797196496;
	b=D/rgFA7vqbeb7ZCCzXLsPcmOAXgt7oYSSFeA4+2xvlH8kfhy89vs5/Tw98GOJszFWe5u
	 jA2gVLzprwUfWPnJpTpkTHr25+TRw/1NesFvSGBkJ9Z3VzTRL7EpVLvW9J6m6wIsCicr9
	 NKM7+kKpYU+Y1PNk3Ljs9d60DDQXMbMRQR8ip37fg8waOyAwNXE1+opjxX8Qk32fts9q4
	 WivIIn9iL4PPuJyoPYKN/wA/xVjXVJw5i1wVShNzP7ltWXfo5pcfsuKBlmoEitW7Glnvj
	 HhJUpJmkjcTJ/bt/9xwDArwCiEqn8L6/HR9ATcAPDgWXOEU+pnlJeKsIWL09bouTL8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196496;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=/jJK/hhjDxwTqd8FuPODWDA/itdjm9TE7M4ceTD+Y4s=;
	b=epc4dZDdh5aQRXqUKEImns3152T6i8a7x+c9x4eYKTBFQ+ny6yOUUWhSgkVwgYOm/SzQ
	 R2fuyc9AAOfik972lDyC1tQsgU8q/apvB/Wqr79q2CfHIwWbO8qeVAN42YDSaBLKGBU8/
	 NHiN8oqQLQkCD4v6AbF0AwDnA+x/nuGn2s1N9eERPyq0rZfstFeD3RC8DxvnnO0wffPsn
	 4oYVuFU8r+smh+XvjdD92cbAqS3+wXwAIbVqX0Mjj3nWI+DmFlOgxhhx1NjSOnUvVd/aD
	 chtH2Web9g/OfLi/Hqd9YBYEJuSh4aUengBPCtoeWtg9uVLjA79f5O9m6tjzUL0yrWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blala.de;
	spf=pass smtp.mailfrom=blala.de;
	arc=none smtp.remote-ip=213.160.73.65
Received: from vs81.iboxed.net (vs10.datenmanufaktur-hosting.net [213.160.73.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76272606A33C
	for <mfd@lists.linux.dev>; Sun, 13 Dec 2026 21:14:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76272606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blala.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blala.de
Received: from blala.de (localhost [127.0.0.1])
	by vs81.iboxed.net (8.18.1/8.18.1/Debian-6) with ESMTP id 6BDLEpPw014651;
	Sun, 13 Dec 2026 21:14:51 GMT
Received: (from akurz@localhost)
	by blala.de (8.18.1/8.18.1/Submit) id 6BDLEpCK014650;
	Sun, 13 Dec 2026 21:14:51 GMT
From: Alexander Kurz <akurz@blala.de>
To: Lee Jones <lee@kernel.org>, mfd@lists.linux.dev
Cc: Alexander Kurz <akurz@blala.de>
Subject: [PATCH] mfd: mc13xxx: Use unified device property API
Date: Sun, 13 Dec 2026 21:14:46 +0000
Message-ID: <20261213211446.14641-1-akurz@blala.de>
X-Mailer: git-send-email 2.47.3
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

Replace OF-specific API calls with the unified device property variants
and drop the CONFIG_OF-guard that was required for OF-specific API calls.

Signed-off-by: Alexander Kurz <akurz@blala.de>
---
 drivers/mfd/mc13xxx-core.c | 20 ++++++--------------
 1 file changed, 6 insertions(+), 14 deletions(-)

diff --git a/drivers/mfd/mc13xxx-core.c b/drivers/mfd/mc13xxx-core.c
index 786eab3b2d03..770370c4cf68 100644
--- a/drivers/mfd/mc13xxx-core.c
+++ b/drivers/mfd/mc13xxx-core.c
@@ -9,8 +9,7 @@
 
 #include <linux/bitfield.h>
 #include <linux/module.h>
-#include <linux/of.h>
-#include <linux/of_device.h>
+#include <linux/property.h>
 #include <linux/platform_device.h>
 #include <linux/mfd/core.h>
 
@@ -390,34 +389,27 @@ static int mc13xxx_add_subdevice(struct mc13xxx *mc13xxx, const char *format)
 	return mc13xxx_add_subdevice_pdata(mc13xxx, format, NULL, 0);
 }
 
-#ifdef CONFIG_OF
 static int mc13xxx_probe_flags_dt(struct mc13xxx *mc13xxx)
 {
-	struct device_node *np = mc13xxx->dev->of_node;
+	struct fwnode_handle *np = mc13xxx->dev->fwnode;
 
 	if (!np)
 		return -ENODEV;
 
-	if (of_property_read_bool(np, "fsl,mc13xxx-uses-adc"))
+	if (fwnode_property_read_bool(np, "fsl,mc13xxx-uses-adc"))
 		mc13xxx->flags |= MC13XXX_USE_ADC;
 
-	if (of_property_read_bool(np, "fsl,mc13xxx-uses-codec"))
+	if (fwnode_property_read_bool(np, "fsl,mc13xxx-uses-codec"))
 		mc13xxx->flags |= MC13XXX_USE_CODEC;
 
-	if (of_property_read_bool(np, "fsl,mc13xxx-uses-rtc"))
+	if (fwnode_property_read_bool(np, "fsl,mc13xxx-uses-rtc"))
 		mc13xxx->flags |= MC13XXX_USE_RTC;
 
-	if (of_property_read_bool(np, "fsl,mc13xxx-uses-touch"))
+	if (fwnode_property_read_bool(np, "fsl,mc13xxx-uses-touch"))
 		mc13xxx->flags |= MC13XXX_USE_TOUCHSCREEN;
 
 	return 0;
 }
-#else
-static inline int mc13xxx_probe_flags_dt(struct mc13xxx *mc13xxx)
-{
-	return -ENODEV;
-}
-#endif
 
 int mc13xxx_common_init(struct device *dev)
 {
-- 
2.39.5

