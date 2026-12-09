Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821487;
	b=IWk9uo0gkBwTlY+RptOX5ZvK3E86fmcOey1xNSSJh3iaLrDbVEYS75L5MyFrMamnko3N
	 2YVVnpsYUhWxaquHBvhDs/uJQ5peY+NolOg8I/3s+UV3O5JyG6Lmb7M7MPGlCtGPR2RxN
	 hSjmlwK5wYeRfFx8gk04gTYX/n8slJL370jeCKUj1//8v4hz/76lnbZ5eAekfz8INqg9D
	 tEVeaxpaQl26qHaEb+a3TaFBa8WLPz+dStjOPPdkc88j35cfXHuQFZaR7JRHr8FurLJSD
	 cmxxytRE7fRyL8iJPdtvEFDpGjnK3UliBzJVRlSHz9h9SDmqF+8fsjLZ5Q5wgh9+GuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821487;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=EklqsVr66YAfil3eC7ZOeVgaNylg+xpZnHaE9viD93Q=;
	b=JMH/29knTMm5M5Ux9Rzcrb5gMzOIjBbmVBEkCUozVVjzv9owgze854Qm8INxcTH/UwNw
	 GBjPqYf+3TEFta+lEKX7eEOm9hrxNAUU/A0O/2nVbN/H2wabn7xttWMk4eL4ltWutKCKC
	 2y8ESSjuVecaLHx4f4Fq8vHyczzkhjaOaEwwOKNdafWGDe+KYa4FJ6Vbp4WW+qZSGp2rC
	 0ZPwr6nquCXhrjctVL04BuEPb/s8SEiXojyFBaeuVejD6dp8JqH0YwM5l7F77c6s5JyFa
	 IqkkoflBoQZieqUalRowC0N0gYKZZ7hmSeaMNFaaqpN62GWfO4X3CqZGal2MqHxIvhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=JRsuwge7;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EB3B606A31D
	for <mfd@lists.linux.dev>; Wed,  9 Dec 2026 13:04:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EB3B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=JRsuwge7
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7051207a1;
	Wed, 9 Dec 2026 21:04:42 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: lee@kernel.org
Cc: mfd@lists.linux.dev,
	sre@kernel.org,
	linux-pm@vger.kernel.org
Subject: [PATCH 2/3] mfd: max8998: Remove the IRQ domain on probe failure
Date: Wed,  9 Dec 2026 21:04:38 +0800
Message-ID: <20261209130439.4178606-3-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209130439.4178606-1-liguangshuo@mail.sdu.edu.cn>
References: <20261209130439.4178606-1-liguangshuo@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa25ae7fbe903a1kunme981c2a548ca7
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCGkodVkofHh4ZQx9MH0IdGFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVCQklOS1
	VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
	b=JRsuwge7Ao/yekVtalEWdru4bh0bT2AwVOhEJ3hWzwa3KUhC9QvXqYdZsS778hQXjunl3AQZyusn0Z8hfmBCJppoonSkqWZh7xEBaMzcrcgdhlNjcGDzGQPl5DZFzRR7PyAwRt+YpD+daaCu/xSvVjNR2TzIthiBWDSW3byC/Cc=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=EklqsVr66YAfil3eC7ZOeVgaNylg+xpZnHaE9viD93Q=;
	h=date:mime-version:subject:message-id:from;

A failed parent IRQ request or child registration leaves the IRQ
domain and its mappings pointing at the device-managed MAX8998 data.

Propagate IRQ setup errors to probe. Release only the parent IRQs
that were requested successfully and dispose of the mappings before
removing the domain.

This issue was found by our static analysis tool under development.

Fixes: 443c6ae253e9 ("mfd: max8998: Add irq domain support")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/mfd/max8998-irq.c | 22 +++++++++++++++++++---
 drivers/mfd/max8998.c     |  5 ++++-
 2 files changed, 23 insertions(+), 4 deletions(-)

diff --git a/drivers/mfd/max8998-irq.c b/drivers/mfd/max8998-irq.c
index b0773fa6e07f..d5af49b45765 100644
--- a/drivers/mfd/max8998-irq.c
+++ b/drivers/mfd/max8998-irq.c
@@ -206,6 +206,16 @@ static const struct irq_domain_ops max8998_irq_domain_ops = {
 	.map = max8998_irq_domain_map,
 };
 
+static void max8998_irq_domain_remove(struct max8998_dev *max8998)
+{
+	int i;
+
+	for (i = 0; i < MAX8998_IRQ_NR; i++)
+		irq_dispose_mapping(irq_find_mapping(max8998->irq_domain, i));
+	irq_domain_remove(max8998->irq_domain);
+	max8998->irq_domain = NULL;
+}
+
 int max8998_irq_init(struct max8998_dev *max8998)
 {
 	int i;
@@ -244,6 +254,7 @@ int max8998_irq_init(struct max8998_dev *max8998)
 	if (ret) {
 		dev_err(max8998->dev, "Failed to request IRQ %d: %d\n",
 			max8998->irq, ret);
+		max8998_irq_domain_remove(max8998);
 		return ret;
 	}
 
@@ -253,18 +264,23 @@ int max8998_irq_init(struct max8998_dev *max8998)
 	ret = request_threaded_irq(max8998->ono, NULL, max8998_irq_thread,
 				   IRQF_TRIGGER_FALLING | IRQF_TRIGGER_RISING |
 				   IRQF_ONESHOT, "max8998-ono", max8998);
-	if (ret)
+	if (ret) {
 		dev_err(max8998->dev, "Failed to request IRQ %d: %d\n",
 			max8998->ono, ret);
+		max8998->ono = 0;
+	}
 
 	return 0;
 }
 
 void max8998_irq_exit(struct max8998_dev *max8998)
 {
+	if (!max8998->irq_domain)
+		return;
+
 	if (max8998->ono)
 		free_irq(max8998->ono, max8998);
 
-	if (max8998->irq)
-		free_irq(max8998->irq, max8998);
+	free_irq(max8998->irq, max8998);
+	max8998_irq_domain_remove(max8998);
 }
diff --git a/drivers/mfd/max8998.c b/drivers/mfd/max8998.c
index ec9fa4487f01..d5fc4a28cb4a 100644
--- a/drivers/mfd/max8998.c
+++ b/drivers/mfd/max8998.c
@@ -188,7 +188,9 @@ static int max8998_i2c_probe(struct i2c_client *i2c)
 	}
 	i2c_set_clientdata(max8998->rtc, max8998);
 
-	max8998_irq_init(max8998);
+	ret = max8998_irq_init(max8998);
+	if (ret)
+		goto err_rtc;
 
 	pm_runtime_set_active(max8998->dev);
 
@@ -217,6 +219,7 @@ static int max8998_i2c_probe(struct i2c_client *i2c)
 err:
 	mfd_remove_devices(max8998->dev);
 	max8998_irq_exit(max8998);
+err_rtc:
 	i2c_unregister_device(max8998->rtc);
 	return ret;
 }
