Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796025742;
	b=Uqn8ej1C2D1DXTuU9BGyaYGvwJgpzzLMfw7hzBiBxYTaBsnckDsulLWvt44YNCHUS6Et
	 FxrG9db/T2XcemoSCM0XnM29Y7HjE/R271i4BbJA5Xr8kdrHzL4L3XcizzkOPZbvh9JMO
	 pXMHQKZ3mZHTfu5mugEfIETiLwy0qS+qbJtTTP4rNhqj8rJucfQ+zRDXBIrSf+N/KOSHE
	 UChL4s0CYcLXiSQWKgzhr5Azx5qRmdDhfCY5M5nrkamUClWoTmGo1VlbH+c4mC1yozUgs
	 RFbZiUgs54/CdkHAEQPnP61sp1L0kH3jRHgVQEcasPCsB+R3I7L9W7giFvYegSQyJPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025742;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=ayZNjsp7hJugRVpkZpS9OmMVD5ecgCg0bpiy3j2+xQo=;
	b=t09yRyoq2IfPW54wLCmCjhM81iT5kgqovYWRLI59YnYfSHb8VD2OGcJXe3yXJBHzxxYU
	 7wGNoQubHyIT/KR5rZPHOdUYHBCmERIRY0t8PBHdDZK/Z/hNVZmITWzdoo6Npifoj21xI
	 G94URFiCg+cYGINyxlM8C74cvjZ4W+z+8QN5Z3YgH/VVBaIS540pISFNCAyKW3pX+r4UG
	 L3xhlONKcUwkKwo0BlquA4cCbcVV+gTMsPoxTsv2CYrtGRlyptn34K7qlhoP6Qh9yQx+h
	 EYu97N61BMJFd/p8PNNOJTMwKHbfX31vNoTHrmrz1mfIcCaDmSO7ZLQIfM5kM6osnQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Q+C2TS4z;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 815CC606A686
	for <mfd@lists.linux.dev>; Mon, 30 Nov 2026 08:02:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 815CC606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Q+C2TS4z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=ay
	ZNjsp7hJugRVpkZpS9OmMVD5ecgCg0bpiy3j2+xQo=; b=Q+C2TS4zeQ87TN6kSd
	LJSiKf3EbtRGAdHGAXJVET+BFlzWtA9fLZmBUyg6+IOjylPnPh5RGY9OEWkaXDAm
	I/Zmhp7GSWqasqY5t9SjyzmM8JJyf4m3fj21bNLOqg2bHv/5E9vXcnsP/0+xhCV2
	yeWhc+YE7cW8j7gBdwt2xvXSc=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgBXvYJrLQ1raNEvJA--.34865S2;
	Mon, 30 Nov 2026 16:01:48 +0800 (CST)
From: Wanhui Fu <fuwh1120@163.com>
To: lee@kernel.org,
	linusw@kernel.org,
	sameo@linux.intel.com
Cc: mfd@lists.linux.dev,
	Wanhui Fu <fuwh1120@163.com>
Subject: [PATCH] mfd: tc3589x: Fix IRQ resource leaks
Date: Mon, 30 Nov 2026 16:01:46 +0800
Message-Id: <20261130080146.2338022-1-fuwh1120@163.com>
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
X-CM-TRANSID:PygvCgBXvYJrLQ1raNEvJA--.34865S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Kw4UWr18ZFy3Ar1rXr45trb_yoW5Jr4kpF
	4xWr15CF43Jr1ag3Wfta18ZFyrKw1xt34S9a12kw1xCwnFyrs5t3WUtF42yrW7ua97GF4U
	Jr4xtFW8GrsYqaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zR7rcfUUUUU=
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7Q2EJGsNLW3YGwAA3l

tc3589x_irq_init() creates an IRQ domain that is never removed on
subsequent probe failures or removal. The parent IRQ requested by
request_threaded_irq() is also not released.

Additionally, mfd_add_devices() creates IRQ mappings that must be
disposed of before removing the IRQ domain.

Fix these issues by removing any registered child devices, freeing
the parent IRQ, disposing of the IRQ mappings, and removing the
IRQ domain in the appropriate cleanup paths.

Fixes: 15e27b108824 ("mfd: Provide the tc3589x with its own IRQ domain")
Link: https://lore.kernel.org/all/tencent_B020C4282210FCEB4C140D22B8A5E7C4C307@qq.com/
Link: https://lore.kernel.org/all/20260921104730.354304-1-lgs201920130244@gmail.com/
Signed-off-by: Wanhui Fu <fuwh1120@163.com>
---
 drivers/mfd/tc3589x.c | 26 ++++++++++++++++++++++++--
 1 file changed, 24 insertions(+), 2 deletions(-)

diff --git a/drivers/mfd/tc3589x.c b/drivers/mfd/tc3589x.c
index ca506c157bde..430c2fe63e57 100644
--- a/drivers/mfd/tc3589x.c
+++ b/drivers/mfd/tc3589x.c
@@ -246,6 +246,19 @@ static int tc3589x_irq_init(struct tc3589x *tc3589x, struct device_node *np)
 	return 0;
 }
 
+static void tc3589x_irq_exit(struct tc3589x *tc3589x)
+{
+	unsigned int i, virq;
+
+	for (i = 0; i < TC3589x_NR_INTERNAL_IRQS; i++) {
+		virq = irq_find_mapping(tc3589x->domain, i);
+		if (virq)
+			irq_dispose_mapping(virq);
+	}
+
+	irq_domain_remove(tc3589x->domain);
+}
+
 static int tc3589x_chip_init(struct tc3589x *tc3589x)
 {
 	int manf, ver, ret;
@@ -414,16 +427,23 @@ static int tc3589x_probe(struct i2c_client *i2c)
 				   "tc3589x", tc3589x);
 	if (ret) {
 		dev_err(tc3589x->dev, "failed to request IRQ: %d\n", ret);
-		return ret;
+		goto err_domain;
 	}
 
 	ret = tc3589x_device_init(tc3589x);
 	if (ret) {
 		dev_err(tc3589x->dev, "failed to add child devices\n");
-		return ret;
+		goto err_irq;
 	}
 
 	return 0;
+
+err_irq:
+	mfd_remove_devices(tc3589x->dev);
+	free_irq(i2c->irq, tc3589x);
+err_domain:
+	tc3589x_irq_exit(tc3589x);
+	return ret;
 }
 
 static void tc3589x_remove(struct i2c_client *client)
@@ -431,6 +451,8 @@ static void tc3589x_remove(struct i2c_client *client)
 	struct tc3589x *tc3589x = i2c_get_clientdata(client);
 
 	mfd_remove_devices(tc3589x->dev);
+	free_irq(client->irq, tc3589x);
+	tc3589x_irq_exit(tc3589x);
 }
 
 static int tc3589x_suspend(struct device *dev)
-- 
2.25.1

