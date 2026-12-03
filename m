Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796278773;
	b=g2lYd1Ft8l3+WLlpFEk1kha9ZtPSE8ErGIyg3aTJ5Mhy19lhLQmxYp7SHA+pToCPqKdC
	 nnijPfIbYoA5d/7ZiHWjM7o2/PlNJqTToKF6talBGsNSP5yGqKtzSIkJWK40Ta9Ag2c96
	 0+geHh526xJzMz51NQtlGgC507v1HF/F8ycHrgZhBau0/Me9oYMPd+Rz4jtlTxIPGnfsu
	 XKe81bzG6O6O4UL3IDz9u8Ruxl5INKBOi5VFCxUqCQIl6ZG//Hntqp6phwJuzS+SrpHNC
	 dJPqm3tKMcSk1ziMOu1k+XYvp2zF6jEhSVIqHPGyOTCAnnSXLy6Pu7N6mWr0cLLIfDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796278773;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=Nw2TVrsCI+u0Ex3EilA0jbnEn2UxXqcWth0AHIUCZjk=;
	b=p95YyY2dIS2APhtdhDoR4/Ts/gP5XWCSuj6cuLeJKOZiApTwvF/F1gKoU/d92aTUfDtP
	 eiigL1wjonKcKSkCIZCU4RGbwGDULp4IaBLand0LIHK6/UNNp/5DjxZCTNNo1p+7qRKcF
	 qyx/fePDO8GoSmtHKjOMk2HeRAm+e2YGtJI4eb7eOeb9xDPODll0tzMleURk8I8ykqkM6
	 2i1+gsjulEOXS+t/8f5KVqm6+LWp4Guu2qclkMr/Xe7IMFyL7+trdLhdxe1aBjXG420HC
	 lldz/xF9D10Z1IzI/FlEBjEgMNNxKx/eGc8NTNrwOU3Nx3jXp3gkDR+yrwuM7SmF2OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=I1X2hnol;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8B4E606A322
	for <mfd@lists.linux.dev>; Thu,  3 Dec 2026 06:19:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8B4E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=I1X2hnol
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56ef0eb03;
	Thu, 3 Dec 2026 14:19:22 +0800 (GMT+08:00)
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
Subject: [PATCH v2 2/2] mfd: tps65218: Fix potential use-after-free by child devices
Date: Thu,  3 Dec 2026 14:19:19 +0800
Message-Id: <20261203061919.586692-3-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa23a8ebd4f03a2kunm1d28153d4f1e17
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZTUofVhhCQ0hNQx5OSx9NGlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=I1X2hnolPrXG1QnZ7JeU2dhhVCzeStdmsjysdoiXZbZPO6h5yotx/ZZ9NS16/8NY8VB8ujIrti+Dbe+QwMr+8NMhFNaMuf8oKSk1NPWsWwW0cTtbEo+ZejoKdavWSDKKAbODdVjxMLqTTUM5nYg16IWnyAUPaphy3v68c/JDib8=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=Nw2TVrsCI+u0Ex3EilA0jbnEn2UxXqcWth0AHIUCZjk=;
	h=date:mime-version:subject:message-id:from;

From: Tian Xuechen <202300460064@mail.sdu.edu.cn>

The MFD children are not removed on unbind, although the parent context
and IRQ chip are device-managed. The children can retain access to
released resources.

Use managed MFD registration to remove the children before the IRQ chip
and parent context are released.

Fixes: 4531156db726 ("mfd: tps65218: Use mfd_add_devices instead of of_platform_populate")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/mfd/tps65218.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/drivers/mfd/tps65218.c b/drivers/mfd/tps65218.c
index 491c379..94d85f4 100644
--- a/drivers/mfd/tps65218.c
+++ b/drivers/mfd/tps65218.c
@@ -328,11 +328,10 @@ static int tps65218_probe(struct i2c_client *client)
 	if (ret)
 		return ret;
 
-	ret = mfd_add_devices(tps->dev, PLATFORM_DEVID_AUTO, tps65218_cells,
-			      ARRAY_SIZE(tps65218_cells), NULL, 0,
-			      regmap_irq_get_domain(tps->irq_data));
-
-	return ret;
+	return devm_mfd_add_devices(tps->dev, PLATFORM_DEVID_AUTO,
+				    tps65218_cells, ARRAY_SIZE(tps65218_cells),
+				    NULL, 0,
+				    regmap_irq_get_domain(tps->irq_data));
 }
 
 static const struct i2c_device_id tps65218_id_table[] = {
