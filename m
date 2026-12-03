Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796278774;
	b=1GcgOshMd8ks1p5P6Ul/meqvo9wtCvGOEwVnidrtAADgXuzlAC36x+BuyjxRomLBOBxe
	 kGpUKycjn9ZPdLJPIrV/4HpXOzqDy1PdKWeu95DP+pa/sFPrGUhxpJoZG1/kv3wnIxG7n
	 6GNxtGt0WO6QMh7fM0sM0qBxHu7lxO6XPFfEUNLQv0WRtI54IMemb+wjrmUWJ7yDtm8/h
	 kQOK4OQdPKmCoZnTBZW9LMlWh/rB2B2vemaNy6V5llRzL2KIwRmBFTeW6OIQTlUB9P21e
	 xlED3+zc+F8XQeI3quMvWcWbCZQ+pA/fPvCmrQ3ga8e80tsvUz6hcsc6xkOXaS+lRTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796278774;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=B6chWOTpHu3ncIDN1p4tRIY9OwoCvHRyNKoN7Fz4BSI=;
	b=DBJGC1QQ9JgmP/fJOZbHQvSvHZnd4ySa1TQnwam2EfCGxmFqaiRY92zCXdrT1Quka2Wh
	 jjgpLsX0DnzfhzquU5AtHFp27XI75/LKXvOSemn1Z082c/Il5BVNB7l5LPWvG0l6H2AG9
	 JmjKftuAKcHl6z0HRM6HqWTUW1+lXAvKYIK+HsLQ3JPSKkGTrUjP52hasxqhYp+le5gUi
	 6Wa+mZtOfJLUTKjYDIkQZLcDHsezQOtvyMqgD27bK7FW1d4G+2S4vo7LF0NuDU82IIMb9
	 p0lY8Upt7u7IDbgI/sM8UcdP91z9pWqMNP9IJT7qdAlDWcf+It37gzJ9sMjPv2XF/2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=KsaYkbao;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8C75606A32D
	for <mfd@lists.linux.dev>; Thu,  3 Dec 2026 06:19:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8C75606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=KsaYkbao
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56ef0eb02;
	Thu, 3 Dec 2026 14:19:21 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: lee@kernel.org,
	aaro.koskinen@iki.fi,
	andreas@kemnade.info,
	khilman@baylibre.com,
	rogerq@kernel.org,
	tony@atomide.com,
	j-keerthy@ti.com
Cc: mfd@lists.linux.dev,
	linux-omap@vger.kernel.org,
	liguangshuo@mail.sdu.edu.cn
Subject: [PATCH v2 1/2] mfd: lp873x: Remove the child devices on unbind
Date: Thu,  3 Dec 2026 14:19:18 +0800
Message-Id: <20261203061919.586692-2-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203061919.586692-1-202300460064@mail.sdu.edu.cn>
References: <20261126132803.4091137-1-202300460064@mail.sdu.edu.cn>
 <20261203061919.586692-1-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa23a8eb95003a2kunm1d28153d4f1e14
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZGElKVkJOSU1LHx9OHkxPQ1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=KsaYkbao9ea2rtYc+JWwIRpLIf3OEvBRzRhqnnEMFACPVhVevZeg7Nryx1LPNn5XJCq+NnqtkmbBPYm8n4f11y/d2/8t9AAOqyLmThy1TZ4jyf8JLEoBSvwKTx2J60q0i37GT2IUK5EYNQ5sKlSdPOisFYAJjNiDbNrI/lcXYrY=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=B6chWOTpHu3ncIDN1p4tRIY9OwoCvHRyNKoN7Fz4BSI=;
	h=date:mime-version:subject:message-id:from;

From: Tian Xuechen <202300460064@mail.sdu.edu.cn>

The regulator and GPIO children stay registered when the I2C driver
is unbound, although they use the parent's managed data. Use managed
MFD registration so the children are removed first.

Fixes: dc21c7ad3a8a ("mfd: lp873x: Add lp873x PMIC support")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/mfd/lp873x.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/mfd/lp873x.c b/drivers/mfd/lp873x.c
index ab7bd46..344e3b9 100644
--- a/drivers/mfd/lp873x.c
+++ b/drivers/mfd/lp873x.c
@@ -53,10 +53,9 @@ static int lp873x_probe(struct i2c_client *client)
 
 	i2c_set_clientdata(client, lp873);
 
-	ret = mfd_add_devices(lp873->dev, PLATFORM_DEVID_AUTO, lp873x_cells,
-			      ARRAY_SIZE(lp873x_cells), NULL, 0, NULL);
-
-	return ret;
+	return devm_mfd_add_devices(lp873->dev, PLATFORM_DEVID_AUTO,
+				    lp873x_cells, ARRAY_SIZE(lp873x_cells),
+				    NULL, 0, NULL);
 }
 
 static const struct of_device_id of_lp873x_match_table[] = {
