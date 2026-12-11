Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996309;
	b=Lnw8bln3HXJSQygrj921XgiSSbdndJTQYbwgzn0Ru0s2nvzWcXK5v6XRUUNmHzUMYuqm
	 NAC10aBjGkpJSyGJcx/XAaApdwt6nkPs8CrAYAoIZpZ1e/GAAzGFkl55ooJUMqsqXBPJl
	 5vPxMVVMZSSJqokIvRz8V7LmqQI+X2WgWvrc2r8Zjf8FhUw/dWVTNVk/4qZXUNgPEaaE0
	 Lp2ponG9M/s5Sn24kdO/9629S+VGeY4XyowiBSTi7VKxnmwDAWlnH9FMkVkLz+dtXKpdt
	 93vneJpjouP9/uXrhMGEKZK+d62qHW5fHEclDx19yuQVdNQwP4nc+DGX6DVIIj1zkLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996309;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=aysf1jQ5AwjoxeacM10/zWJ0jlBmVgv5G4i/G2C63FQ=;
	b=vxQpD5CXFO/62qPzSfVA1X01QMPFA5rR0tbiWHbzZQV9zLeW8Xf14QmijaWZd4JgKlpm
	 pocFPGZcWox/knYKjKjujSRexlrrHXQCNp0SMWv1m5JH+a3o4QFlp8Y55JYlUR8e6V7//
	 pFT8Yj8L0qQOc6OkkK/tl1F9cmdfzbprH6Ob8sKO7Nna2Hp8MQvZNqulw13uhJogM5pKs
	 QYl3MGhoZP63drjqIX3zcfDgIVbsBgXNqfT7SpoL4IwYTVj5DJFJ6U9lWlnD/28GMSmZJ
	 KsVcgcsR5NodHBezXby0fyRVUvHVT5bcLyh8Ep73M1jGapY1Igl+ww0/iSR2GDaoI4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b="GopMyz/a";
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDA00606A327
	for <mfd@lists.linux.dev>; Fri, 11 Dec 2026 13:38:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDA00606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=GopMyz/a
Received: from lgs.. (unknown [101.76.247.158])
	by smtp.qiye.163.com (Hmail) with ESMTP id 709d35605;
	Fri, 11 Dec 2026 21:38:23 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: lee@kernel.org
Cc: mfd@lists.linux.dev
Subject: [PATCH] mfd: tps6586x: Dispose of nested interrupts on driver teardown
Date: Fri, 11 Dec 2026 21:38:22 +0800
Message-ID: <20261211133822.20305-1-liguangshuo@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa2655389e303a1kunmd6dc4096df73e
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCGk1LVhpJQxlLQxlJSkIeS1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9MVUpOQ1lXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=GopMyz/aJHSoQtMnTZVWqUUnDEjR8At9ffELXw0idCLIJIVvJBMYh/yUOc/RUj2CyYWhpITky/qhfrNHbizAShPEwKTEenqEmSnd5xN4JCjhP8g7jr3l+8s8qnw49ENC9G/pEaxG8Xl84N3JSX59uyYXYP9ApLa/+FFsxRY0cpM=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=aysf1jQ5AwjoxeacM10/zWJ0jlBmVgv5G4i/G2C63FQ=;
	h=date:mime-version:subject:message-id:from;

The nested IRQ domain outlives the PMIC data on failed probe or removal.
Remove board and MFD children, release the parent interrupt, then
dispose of the remaining mappings before removing the domain. Release a
preallocated descriptor range if domain creation fails.

We found this issue with a static analyzer we are developing to track
memory objects that escape to kernel frameworks.

Fixes: 605511a848ae ("mfd: Convert tps6586x to irq_domain")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/mfd/tps6586x.c | 47 ++++++++++++++++++++++++++----------------
 1 file changed, 29 insertions(+), 18 deletions(-)

diff --git a/drivers/mfd/tps6586x.c b/drivers/mfd/tps6586x.c
index f524bbdc8f3b..be0c075173b6 100644
--- a/drivers/mfd/tps6586x.c
+++ b/drivers/mfd/tps6586x.c
@@ -218,13 +218,16 @@ EXPORT_SYMBOL_GPL(tps6586x_get_version);
 
 static int __remove_subdev(struct device *dev, void *unused)
 {
-	platform_device_unregister(to_platform_device(dev));
+	struct platform_device *pdev = to_platform_device(dev);
+
+	if (!mfd_get_cell(pdev))
+		platform_device_unregister(pdev);
 	return 0;
 }
 
 static int tps6586x_remove_subdevs(struct tps6586x *tps6586x)
 {
-	return device_for_each_child(tps6586x->dev, NULL, __remove_subdev);
+	return device_for_each_child_reverse(tps6586x->dev, NULL, __remove_subdev);
 }
 
 static void tps6586x_irq_lock(struct irq_data *data)
@@ -334,6 +337,16 @@ static irqreturn_t tps6586x_irq(int irq, void *data)
 	return IRQ_HANDLED;
 }
 
+static void tps6586x_remove_irq_domain(void *data)
+{
+	struct irq_domain *domain = data;
+	unsigned int i;
+
+	for (i = 0; i < ARRAY_SIZE(tps6586x_irqs); i++)
+		irq_dispose_mapping(irq_find_mapping(domain, i));
+	irq_domain_remove(domain);
+}
+
 static int tps6586x_irq_init(struct tps6586x *tps6586x, int irq,
 				       int irq_base)
 {
@@ -367,11 +380,18 @@ static int tps6586x_irq_init(struct tps6586x *tps6586x, int irq,
 							new_irq_base, &tps6586x_domain_ops,
 							tps6586x);
 	if (!tps6586x->irq_domain) {
+		if (new_irq_base)
+			irq_free_descs(new_irq_base, irq_num);
 		dev_err(tps6586x->dev, "Failed to create IRQ domain\n");
 		return -ENOMEM;
 	}
-	ret = request_threaded_irq(irq, NULL, tps6586x_irq, IRQF_ONESHOT,
-				   "tps6586x", tps6586x);
+	ret = devm_add_action_or_reset(tps6586x->dev, tps6586x_remove_irq_domain,
+				       tps6586x->irq_domain);
+	if (ret)
+		return ret;
+
+	ret = devm_request_threaded_irq(tps6586x->dev, irq, NULL, tps6586x_irq, IRQF_ONESHOT,
+					"tps6586x", tps6586x);
 
 	if (!ret)
 		device_init_wakeup(tps6586x->dev, 1);
@@ -390,10 +410,8 @@ static int tps6586x_add_subdevs(struct tps6586x *tps6586x,
 		subdev = &pdata->subdevs[i];
 
 		pdev = platform_device_alloc(subdev->name, subdev->id);
-		if (!pdev) {
-			ret = -ENOMEM;
-			goto failed;
-		}
+		if (!pdev)
+			return -ENOMEM;
 
 		pdev->dev.parent = tps6586x->dev;
 		pdev->dev.platform_data = subdev->platform_data;
@@ -402,14 +420,11 @@ static int tps6586x_add_subdevs(struct tps6586x *tps6586x,
 		ret = platform_device_add(pdev);
 		if (ret) {
 			platform_device_put(pdev);
-			goto failed;
+			return ret;
 		}
 	}
 	return 0;
 
-failed:
-	tps6586x_remove_subdevs(tps6586x);
-	return ret;
 }
 
 #ifdef CONFIG_OF
@@ -573,7 +588,7 @@ static int tps6586x_i2c_probe(struct i2c_client *client)
 			      NULL, 0, tps6586x->irq_domain);
 	if (ret < 0) {
 		dev_err(&client->dev, "mfd_add_devices failed: %d\n", ret);
-		goto err_mfd_add;
+		return ret;
 	}
 
 	ret = tps6586x_add_subdevs(tps6586x, pdata);
@@ -601,10 +616,8 @@ static int tps6586x_i2c_probe(struct i2c_client *client)
 	return 0;
 
 err_add_devs:
+	tps6586x_remove_subdevs(tps6586x);
 	mfd_remove_devices(tps6586x->dev);
-err_mfd_add:
-	if (client->irq)
-		free_irq(client->irq, tps6586x);
 	return ret;
 }
 
@@ -614,8 +627,6 @@ static void tps6586x_i2c_remove(struct i2c_client *client)
 
 	tps6586x_remove_subdevs(tps6586x);
 	mfd_remove_devices(tps6586x->dev);
-	if (client->irq)
-		free_irq(client->irq, tps6586x);
 }
 
 static int tps6586x_i2c_suspend(struct device *dev)

base-commit: 07aa4b02beee4a457f4d96b3a26d1a51faa2538f
