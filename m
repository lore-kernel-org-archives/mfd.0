Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796211060;
	b=T1yzX1twtYhBvsTqwAxgwhogj7ngTNrr2DGcrjfWl5DSIPRmZcsi0xc8hErbCQTPWELV
	 1Yg+/8ao0zVEPhqAbhOUBH7kTI8TyD7PexY+DPvYSzEtFmP6Q06PYAgQqM34yAFsw4NqQ
	 NTPK2gB+nICHBZtw+TP7SWKbAYLKoP7XwGMYVYV/CnbKI0XCQZ3VfcPO3m2upopHWm57I
	 8wN4NXUuX1KanUIZeNWsKIOwIbbqMOt70Qn7VSEbFGx+gRcqlEMq5DCp3rBmqzJs05qBT
	 nMolr2DWqFoaA8vj2+5goPSISCMxncPhX1xDmBHucZRmL5+YjcqFXeW2lRpfIZHPQgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211060;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=Oe7IJock2CNGeaNpjuti+BHwWSVaY7B9vvzLH2kXYAQ=;
	b=aS5Dug4sVA3Ty8fqVGGdYSibEOF1BI9fZT2S2wMmiIzP+JKeYp0aQzCa/3YsfK/BE2Sw
	 vsvja/Ekx0+JtBPvZBuNI0PtOBdugHwrOK3bb1kM0c47LcADNFm2pVeEEURxJjmqrjAK5
	 c9b63YZ7p+4RBW1gu+rF4D/rATRVWmNGRgqTlcXejDklfUg5EicYfnSVzb2gvv50xLLgr
	 Tz30v1iEEKddSIZbhOQPW8OvJ/npYqyeySz0NEj/hM8zi0Enm7ofOl0NOQ7N1TbQf4DWb
	 +kkJ34e38Z4vz1CSl1XRLQP+nSVebFpTK0IuXVJnDbnEJSklJzoN6RenFDLrRosxLJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=dREJtIKC;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9937D606A31A
	for <mfd@lists.linux.dev>; Wed,  2 Dec 2026 11:30:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9937D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=dREJtIKC
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56d4c059b;
	Wed, 2 Dec 2026 19:30:55 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: aaro.koskinen@iki.fi,
	andreas@kemnade.info,
	khilman@baylibre.com,
	rogerq@kernel.org,
	tony@atomide.com,
	lee@kernel.org
Cc: gg@slimlogic.co.uk,
	sameo@linux.intel.com,
	grygorii.strashko@ti.com,
	linux-omap@vger.kernel.org,
	mfd@lists.linux.dev
Subject: [PATCH] mfd: twl6030: Fix potential stale IRQ data on removal
Date: Wed,  2 Dec 2026 19:30:55 +0800
Message-ID: <20261202-561e10a4ba-mfd-twl6030@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa236859cfc03a1kunm353a386a57fc5c
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaT0xDVkMYQ0sfQkpLThpOS1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=dREJtIKCA3Z8DK6mpLyr7wZToNn9JLEspHuJx+DFUAhqyR2MkmuwFuttwYs5vEyJpX8E1SqgBYWZSZ4OUCKG6q5X5vA7JQkrnhNuIo1hxmxy9k/S2PvivDXJzwYuit/fnglNe54YHdvwhL2oAxt6gwXMHRwIzyc2tsSElJjEulY=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=Oe7IJock2CNGeaNpjuti+BHwWSVaY7B9vvzLH2kXYAQ=;
	h=date:mime-version:subject:message-id:from;

The TWL6030 IRQ domain remains registered after its managed data is
freed. The parent IRQ is also freed with a different dev_id from the one
used at registration, leaving its handler installed.

Free the parent handler with the matching dev_id, dispose of the child
IRQ mappings, and remove the domain after the children have been removed.

This issue was found by our static analysis tool under development.

Fixes: 0aa8c6853121 ("mfd: twl6030-irq: Create struct twl6030_irq")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/mfd/twl6030-irq.c | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/drivers/mfd/twl6030-irq.c b/drivers/mfd/twl6030-irq.c
index 502b1542186b..ffe1b5d750e9 100644
--- a/drivers/mfd/twl6030-irq.c
+++ b/drivers/mfd/twl6030-irq.c
@@ -364,18 +364,15 @@ int twl6030_init_irq(struct device *dev, int irq_num)
 
 void twl6030_exit_irq(void)
 {
+	unsigned int i;
+
 	if (twl6030_irq && twl6030_irq->twl_irq) {
 		unregister_pm_notifier(&twl6030_irq->pm_nb);
-		free_irq(twl6030_irq->twl_irq, NULL);
-		/*
-		 * TODO: IRQ domain and allocated nested IRQ descriptors
-		 * should be freed somehow here. Now It can't be done, because
-		 * child devices will not be deleted during removing of
-		 * TWL Core driver and they will still contain allocated
-		 * virt IRQs in their Resources tables.
-		 * The same prevents us from using devm_request_threaded_irq()
-		 * in this module.
-		 */
+		free_irq(twl6030_irq->twl_irq, twl6030_irq);
+		for (i = 0; i < TWL6030_NR_IRQS; i++)
+			irq_dispose_mapping(irq_find_mapping(twl6030_irq->irq_domain, i));
+		irq_domain_remove(twl6030_irq->irq_domain);
+		twl6030_irq = NULL;
 	}
 }
 

base-commit: c787bea172f881c6589d61671840bafee8738488
