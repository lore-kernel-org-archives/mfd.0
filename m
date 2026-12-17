Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506397;
	b=G4Yi09CZCivv8HZm71O7kPn7gJH0CO96Ny1s9B8USSg8n2m50zIbTTA4xZMnJlAAW7mu
	 41778BTk2LuJKQQbzIvIIHEsTD1JMOLUpZVNWaGlol5Jv+m3p7t0iYBCL5FGiK6+/yRuf
	 3zXG7cHT24SzGDcPzogbQxqpXFzj5K1Mb9rtUpCsx937dcGgeXbKHtdpsTJHA4nWfh7Sv
	 fDoxQt0qefmbIMf6+8Y6sJu5x496PNuF/tYyJNhnJSM+H0WA+qlvAVTWhhLk7ezGuynas
	 Dmt79o08AS4EHePWEpwIGAVrJCd3M2VYxwXgo0pbjzNbge1ywpnrSunhUVknNUl0MEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506397;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=LSGWRQEhxUD3n/WzF9URR8DFs73FyZ1reMKsdxmHeeE=;
	b=W57A/ecQOV6LXOMIqYQxUcufYSLANyByOrrKPzbiYRqBxt/Wsyq2o1Zel6cUICt2FNK4
	 0TFKCa0eSJkselSUSQa8Q+eK8kt2BHjgGogTwnUImY1jh+ykthXbL4bth2qvbxIf4g+IP
	 jIVu08bpx9tp8YU+2p7wrGHSjmiVLw+zFrGB1Py1caN0sk8NxVPG4sbAWe+7Z7r7F3dIq
	 rv67bCLFWmmooWSAlWLm3znbNSgVfIAK5Vorh1jpka6hp+1z1qx4c0Kp+zFVc7chfH6WM
	 7jlHV55J+ncNj6rzakqaehxJagnTCVSlShx6NdHJdOIvW86vz8rdEjjK9/+tDcW3oGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=UJlUboi6;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DCD2606A31D
	for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 11:19:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DCD2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=UJlUboi6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=LS
	GWRQEhxUD3n/WzF9URR8DFs73FyZ1reMKsdxmHeeE=; b=UJlUboi6WPTl2qyiNR
	SZ6LHdYf55mtXVKEwOfM3WkuGy7iuXrPxPk9nrqKrKio6X6V0xiU+he95U8KklB+
	ER7tIIl2i92prB+eW2p+LIGh66jXPFwjziL5Nfjy9CLINlA/bqEUCsQPkHzqr3vT
	6J5+vYl3KVurqJa5+EVn2U2cU=
Received: from asif-Lenovo-Legion-Y7000-1060.taile08325.ts.net (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3vzZGxSNrLpyNQQ--.37627S2;
	Thu, 17 Dec 2026 19:19:36 +0800 (CST)
From: Wanhui Fu <fuwh1120@163.com>
To: lee@kernel.org,
	dtor@mail.ru,
	linusw@kernel.org,
	sundar.iyer@stericsson.com,
	jg1.han@samsung.com
Cc: mfd@lists.linux.dev,
	Wanhui Fu <fuwh1120@163.com>
Subject: [PATCH v3] mfd: tc3589x: Fix resource leaks on probe failure and unbind
Date: Thu, 17 Dec 2026 19:19:34 +0800
Message-Id: <20261217111934.3848234-1-fuwh1120@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:_____wD3vzZGxSNrLpyNQQ--.37627S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxurykAFy5GFyUtFy3uryDKFg_yoWrKrWxpF
	W7GF1ayFW7Xr1ag3W8Aw4jvFyrCr1xt34ayF43Kw1xCwn0vr4rta48XFy2yFyUZayxGF4U
	Jr4YqrW8Grs0vFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UVqcbUUUUU=
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7ggnxmsjxUieuwAA3n

tc3589x_irq_init() creates an IRQ domain that is never removed on
subsequent probe failures or driver unbind. The parent IRQ is also
left registered if child device registration fails or the driver is
unbound. IRQ mappings created for the MFD children must be disposed
of before removing the domain.

Register a cleanup action with devm_add_action_or_reset() immediately
after creating the IRQ domain. Use devm_request_threaded_irq() for
the parent IRQ and devm_mfd_add_devices() for the child devices.

This ensures that devres unregisters the child devices and frees the
parent IRQ before disposing of the IRQ mappings and removing the
domain.

Fixes: 09c730a488c3 ("input/tc3589x: add tc3589x keypad support")
Fixes: 15e27b108824 ("mfd: Provide the tc3589x with its own IRQ domain")
Fixes: 1383e00f79a7 ("mfd: tc3589x: Use devm_*() functions")
Link: https://lore.kernel.org/all/tencent_B020C4282210FCEB4C140D22B8A5E7C4C307@qq.com/
Link: https://lore.kernel.org/all/20260921104730.354304-1-lgs201920130244@gmail.com/
Signed-off-by: Wanhui Fu <fuwh1120@163.com>
---
Changes in v3:
 - Declare the loop counter in the for loop and pass the mapping
   directly to irq_dispose_mapping(). Thanks, Lee!

Changes in v2:
 - Use devm_add_action_or_reset() to clean up the IRQ mappings
   and domain. Thanks, Linus!
 - Use devm_request_threaded_irq() for the parent IRQ.
 - Use devm_mfd_add_devices() for the child devices.
 - Remove the unnecessary remove callback.
 - Change the commit message and Fixes tags.
---
 drivers/mfd/tc3589x.c | 43 ++++++++++++++++++++++---------------------
 1 file changed, 22 insertions(+), 21 deletions(-)

diff --git a/drivers/mfd/tc3589x.c b/drivers/mfd/tc3589x.c
index ca506c157bde..157573a458f1 100644
--- a/drivers/mfd/tc3589x.c
+++ b/drivers/mfd/tc3589x.c
@@ -232,6 +232,16 @@ static const struct irq_domain_ops tc3589x_irq_ops = {
 	.xlate  = irq_domain_xlate_onecell,
 };
 
+static void tc3589x_irq_exit(void *data)
+{
+	struct irq_domain *domain = data;
+
+	for (int i = 0; i < TC3589x_NR_INTERNAL_IRQS; i++)
+		irq_dispose_mapping(irq_find_mapping(domain, i));
+
+	irq_domain_remove(domain);
+}
+
 static int tc3589x_irq_init(struct tc3589x *tc3589x, struct device_node *np)
 {
 	tc3589x->domain = irq_domain_create_simple(of_fwnode_handle(np),
@@ -243,7 +253,8 @@ static int tc3589x_irq_init(struct tc3589x *tc3589x, struct device_node *np)
 		return -ENOSYS;
 	}
 
-	return 0;
+	return devm_add_action_or_reset(tc3589x->dev, tc3589x_irq_exit,
+				       tc3589x->domain);
 }
 
 static int tc3589x_chip_init(struct tc3589x *tc3589x)
@@ -287,9 +298,9 @@ static int tc3589x_device_init(struct tc3589x *tc3589x)
 	unsigned int blocks = tc3589x->pdata->block;
 
 	if (blocks & TC3589x_BLOCK_GPIO) {
-		ret = mfd_add_devices(tc3589x->dev, -1, tc3589x_dev_gpio,
-				      ARRAY_SIZE(tc3589x_dev_gpio), NULL,
-				      0, tc3589x->domain);
+		ret = devm_mfd_add_devices(tc3589x->dev, -1, tc3589x_dev_gpio,
+					   ARRAY_SIZE(tc3589x_dev_gpio), NULL,
+					   0, tc3589x->domain);
 		if (ret) {
 			dev_err(tc3589x->dev, "failed to add gpio child\n");
 			return ret;
@@ -298,9 +309,9 @@ static int tc3589x_device_init(struct tc3589x *tc3589x)
 	}
 
 	if (blocks & TC3589x_BLOCK_KEYPAD) {
-		ret = mfd_add_devices(tc3589x->dev, -1, tc3589x_dev_keypad,
-				      ARRAY_SIZE(tc3589x_dev_keypad), NULL,
-				      0, tc3589x->domain);
+		ret = devm_mfd_add_devices(tc3589x->dev, -1, tc3589x_dev_keypad,
+					   ARRAY_SIZE(tc3589x_dev_keypad), NULL,
+					   0, tc3589x->domain);
 		if (ret) {
 			dev_err(tc3589x->dev, "failed to keypad child\n");
 			return ret;
@@ -409,13 +420,11 @@ static int tc3589x_probe(struct i2c_client *i2c)
 	if (ret)
 		return ret;
 
-	ret = request_threaded_irq(tc3589x->i2c->irq, NULL, tc3589x_irq,
-				   IRQF_TRIGGER_FALLING | IRQF_ONESHOT,
-				   "tc3589x", tc3589x);
-	if (ret) {
-		dev_err(tc3589x->dev, "failed to request IRQ: %d\n", ret);
+	ret = devm_request_threaded_irq(tc3589x->dev, i2c->irq, NULL, tc3589x_irq,
+					IRQF_TRIGGER_FALLING | IRQF_ONESHOT,
+					"tc3589x", tc3589x);
+	if (ret)
 		return ret;
-	}
 
 	ret = tc3589x_device_init(tc3589x);
 	if (ret) {
@@ -426,13 +435,6 @@ static int tc3589x_probe(struct i2c_client *i2c)
 	return 0;
 }
 
-static void tc3589x_remove(struct i2c_client *client)
-{
-	struct tc3589x *tc3589x = i2c_get_clientdata(client);
-
-	mfd_remove_devices(tc3589x->dev);
-}
-
 static int tc3589x_suspend(struct device *dev)
 {
 	struct tc3589x *tc3589x = dev_get_drvdata(dev);
@@ -483,7 +485,6 @@ static struct i2c_driver tc3589x_driver = {
 		.of_match_table = tc3589x_match,
 	},
 	.probe		= tc3589x_probe,
-	.remove		= tc3589x_remove,
 	.id_table	= tc3589x_id,
 };
 
-- 
2.25.1

