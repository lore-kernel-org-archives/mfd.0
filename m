Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785282;
	b=i3xKbzTt9xNh13Vz7HCtskaCvxoIC8HeSpSiYLR0zsX42Ftp6ixFAn4W34g+nxkumPk+
	 cBBg025jg5Zx0/BjO5d/qB4mtaY+DfGKbD9HHs4zfiTtDSOpB1CsTGzb59YrD1KWF9ncm
	 UCYXa+t3miJEwcGS+ruBb7a0ZDY4wp7oXypHPartoa4KtHz9erMvxN5YbrGodlHpnLPf4
	 cQKt6UIbPqwj4LPuUGkgV6dZhysqhbcz5bAO7eJWhcnT/DajRb/vlUVe1SA259cSIZdjB
	 MP3L3/JmhGhlytv4yVrPImkPbSZUAF00OUR409DCnQfKqOrl9Hdv5sV18Y8nk3oepHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785282;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ropai2ChRARL9zqp+QzgLQrAxoNEMZFTEtaEdAA0Q7Y=;
	b=f3boZq2KC2TIQiE8HU77fRAR2MEh/XCsQk7KReDNrQSuHlDTA7g1vx45F/UOEAlsauBE
	 E1inQqv90XIWug/sGAHfeu0dPpQOCYwp2+HPTL1lRlwVU8cWm9TyKbNfDMNLerHSPAaAO
	 e+dUlckw0gEULTPMFEhY3MyC3atmXNLzfO2b7dAZx0avaAzmvNJSAfolLZVEHOXtWLDkN
	 NT3M5d6uB5OXrgY/s88sZoqWn/4bEzQ/fDNRG39eXUXNl7d8KwrJYRepn6uhPdjL7HaBI
	 cBvJj8bUf23i49Kw69PU2U8GtMMDeQzbd+l4kAS+bd796HUZphF/wgxFU4sXJnrvYng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T7Q35Zb2;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0100606A684
	for <mfd@lists.linux.dev>; Wed,  9 Dec 2026 03:01:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0100606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T7Q35Zb2
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b41e5a1719so219598a91.3
        for <mfd@lists.linux.dev>; Tue, 08 Dec 2026 19:01:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796785280; x=1797390080; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ropai2ChRARL9zqp+QzgLQrAxoNEMZFTEtaEdAA0Q7Y=;
        b=T7Q35Zb23yGTug6IOitilYs9mz8ViZW84a6iKV9812ol/2wGolt4jsA471QUq9nUdW
         EGZLZ81YbRK48gE8fqJ6/c78WaU7AAQeOyxhoENOk18eNlNon8kmMLNd4+sFpiJA88LR
         AwycWd3WZG0eThZTrNeJ1N7Bh2HKCDyTS0neKKdiqOeHaaXROUhOijj9eg/sR2Bdv/TC
         gMHdlHAhOurQ3585zvkCIEiNI3bcN9UZZ0zswxlAurFBmIwpzXUAWu9NGCRRfM2xZ+T7
         lL7hqKcJD9jBdcZAMdJ6VhRUnPSa4upDyMADnMYSGuW8Snnhx9WEuAEo5ux2DHAd11je
         6qMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785280; x=1797390080;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ropai2ChRARL9zqp+QzgLQrAxoNEMZFTEtaEdAA0Q7Y=;
        b=JHqLavkLusDT0zNJU319Q5poRZehpC95oPQE2WsrTI+qVt4O5IHVojxtBrdlygFeDZ
         HUoqT2xm6cADpi85VfdKpeb1gTGNszwMpUHKXNucFk6JWiR7MybfQO6OkAkdUlSrfsZB
         0DicegwT5/qjYE3u8A9/lWZDNzq8+7bkl/hD03Jelv1rLGrVbw/Z3Qi4mDXHEQAEEMC4
         CBqq3+bLyORjoAs/iw93JaySt4tHicom4Ct+RQ6TK1XXIJCYOMg2xLn24yor5CO6WMsD
         8CdoFbe2GW6cRiIubHS9+P+pdjertuuB/day6Eo10htUhHj9RT3XbT2J44MW+1LnN0QB
         ia5w==
X-Forwarded-Encrypted: i=1; AL+hErF+tibPIFeoj01HZ6PtAwKujq5DjtZaBKKyP9RhMrxg7P4Sth0c2pTwlTjg+lnlDXmaD0o=@lists.linux.dev
X-Gm-Message-State: AB4q+uHKEhlANJ5rugJt7/mZiucv6SLnJgvdTK9gtwa8LUCeCOKImtNW
	bEx+uRbCxNRFnWPpNNOva+2Xf1J67VnjJ1j9qv3EXyLl9HL30Qy7AZsm
X-Gm-Gg: AZFdTZe0/DNuIeyFnXXPkoL5Q2eBPRQdL99B2TFTJsX9ooo5H7zBrj/XVj7Vs/vM91p
	tjD1wgTy243mKvQOrE4Zou4R5hyX1xTWiPBKIT15cwOfaK2rw2EVcO3LKmfBmUaca15feyLJUKt
	n5y14ymlN66QUi86G5piCLojJ/pOKVtFvJ8//2J7YonkCFRQMo0TbloCNrT7hv9tppL5TJ467Sf
	9Y8TGEwY10hhwrgmVyu1uK6W0cE9/3xQo0SckT568/5v0uhSIUNaodATn+zaNwVhV0BaqId4npD
	cPUOfxlAqFcUbPzZyIiseJG6amhnh+v5I9JoWoDdGlx4u/TFhe2ftZXrmNijI2VxKICR+svENas
	RJX3K9OlX8Kc+W1dwquTlLuYEoCh/uScrE9gO+IQK1LM26yi/Cb55Mc0rPjxz94aJkzDzNwHUZA
	s8gzegmNUfSEApm18O+08AHaDV9JKAIN8OqL08X/90ag8zJuavdbII+Ez0SHES/yU48hqxjYEGB
	J8iGfMhZvV/DIYM02DIqgJRbV5yJxMgHj18MugQ2yMdkIAZNMMn7tbX2EMTSvSn54LJ5GieWdHl
	bt0oIe262krTekpOdomufclHDBFe0ZGCnxFUpyqE
X-Received: by 2002:a17:90b:3912:b0:3b0:ac2c:1619 with SMTP id 98e67ed59e1d1-3b86f3e5460mr1581865a91.39.1796785279927;
        Tue, 08 Dec 2026 19:01:19 -0800 (PST)
Received: from shan-YTG-XXX.. ([209.33.160.121])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b873440280sm545265a91.3.2026.12.08.19.01.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:01:19 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: lee@kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	quic_adharmap@quicinc.com,
	sameo@linux.intel.com,
	shanshanzhang711@gmail.com,
	baijiaju1990@gmail.com
Subject: [PATCH v3] mfd: qcom-pm8xxx: Use raw spinlock for SSBI regmap
Date: Wed,  9 Dec 2026 11:01:06 +0800
Message-ID: <20261209030106.222878-1-shanshanzhang711@gmail.com>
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

The PM8xxx PMIC interrupt controller is a regmap whose .reg_read and
.reg_write callbacks go through the Qualcomm SSBI bus.  The regmap is
created with .fast_io = true and without .use_raw_spinlock, so it is
protected by a spinlock_t; the SSBI bus serialises ssbi_read() and
ssbi_write() with another spinlock_t; and pm8xxx_config_irq() takes a
third spinlock_t, chip->pm_irq_lock.

On PREEMPT_RT all three spinlock_t instances are rtmutex-backed
sleeping locks, but they are taken from atomic context:

- handle_level_irq() calls the irq_chip ->irq_mask_ack callback with
  the raw desc->lock held, and from hardirq context.  This leads to
  pm8xxx_irq_mask_ack() -> pm8xxx_config_irq() -> pm_irq_lock, the
  regmap lock and ssbi->lock.
- request_irq() -> __setup_irq() -> __irq_set_trigger() invokes
  ->irq_set_type while holding the raw desc->lock with interrupts
  disabled.  This leads to pm8xxx_irq_set_type() ->
  pm8xxx_config_irq() and the same three locks.  __setup_irq() itself
  is not modified; it is the caller that makes ->irq_set_type atomic.
- ->irq_unmask is called with desc->lock held as well.

Taking a sleeping lock there triggers "BUG: Invalid wait context" /
"sleeping function called from invalid context" on PREEMPT_RT.

Convert pm_irq_lock and ssbi->lock to raw_spinlock_t and switch the
regmap to use_raw_spinlock, so the whole chain uses non-sleeping locks.
Register the PMIC IRQ handler with IRQF_NO_THREAD so that it runs in
hardirq context on PREEMPT_RT as well: it only reads the PMIC status
registers and calls generic_handle_domain_irq(), so it must not sleep
and must not be force-threaded.

pm8xxx_read_block_irq() uses raw_spin_lock_irqsave() to keep the
locking discipline of pm_irq_lock uniform.  The lock is shared with
pm8xxx_config_irq() and pm8xxx_irq_get_irqchip_state(), which are also
called from process context; taking it with interrupts disabled
prevents the hardirq flow handler from preempting a lock holder on the
same CPU.

The critical sections only perform MMIO accesses and bounded udelay()
polling.  The documented worst case is 20us, and the poll loop times
out after 100us, which is valid with interrupts disabled under a raw
spinlock.

Fixes: c013f0a56c56 ("mfd: Add pm8xxx irq support")
Reviewed-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>

---
Changes in v3:
- Reword the udelay() polling description: the poll loop times out
  after 100us and the documented worst case is 20us (Sebastian).
- Add Reviewed-by from Sebastian Andrzej Siewior.

Link: https://lore.kernel.org/all/20261208090233.214120-1-shanshanzhang711@gmail.com/
---
 drivers/mfd/qcom-pm8xxx.c | 21 ++++++++++++---------
 drivers/mfd/ssbi.c        | 12 ++++++------
 2 files changed, 18 insertions(+), 15 deletions(-)

diff --git a/drivers/mfd/qcom-pm8xxx.c b/drivers/mfd/qcom-pm8xxx.c
index 0c3634f46cf3..2be2e65cbd43 100644
--- a/drivers/mfd/qcom-pm8xxx.c
+++ b/drivers/mfd/qcom-pm8xxx.c
@@ -70,7 +70,7 @@ struct pm_irq_data {
 
 struct pm_irq_chip {
 	struct regmap		*regmap;
-	spinlock_t		pm_irq_lock;
+	raw_spinlock_t		pm_irq_lock;
 	struct irq_domain	*irqdomain;
 	unsigned int		num_blocks;
 	unsigned int		num_masters;
@@ -83,8 +83,9 @@ static int pm8xxx_read_block_irq(struct pm_irq_chip *chip, unsigned int bp,
 				 unsigned int *ip)
 {
 	int	rc;
+	unsigned long flags;
 
-	spin_lock(&chip->pm_irq_lock);
+	raw_spin_lock_irqsave(&chip->pm_irq_lock, flags);
 	rc = regmap_write(chip->regmap, SSBI_REG_ADDR_IRQ_BLK_SEL, bp);
 	if (rc) {
 		pr_err("Failed Selecting Block %d rc=%d\n", bp, rc);
@@ -95,7 +96,7 @@ static int pm8xxx_read_block_irq(struct pm_irq_chip *chip, unsigned int bp,
 	if (rc)
 		pr_err("Failed Reading Status rc=%d\n", rc);
 bail:
-	spin_unlock(&chip->pm_irq_lock);
+	raw_spin_unlock_irqrestore(&chip->pm_irq_lock, flags);
 	return rc;
 }
 
@@ -105,7 +106,7 @@ pm8xxx_config_irq(struct pm_irq_chip *chip, unsigned int bp, unsigned int cp)
 	int	rc;
 	unsigned long flags;
 
-	spin_lock_irqsave(&chip->pm_irq_lock, flags);
+	raw_spin_lock_irqsave(&chip->pm_irq_lock, flags);
 	rc = regmap_write(chip->regmap, SSBI_REG_ADDR_IRQ_BLK_SEL, bp);
 	if (rc) {
 		pr_err("Failed Selecting Block %d rc=%d\n", bp, rc);
@@ -117,7 +118,7 @@ pm8xxx_config_irq(struct pm_irq_chip *chip, unsigned int bp, unsigned int cp)
 	if (rc)
 		pr_err("Failed Configuring IRQ rc=%d\n", rc);
 bail:
-	spin_unlock_irqrestore(&chip->pm_irq_lock, flags);
+	raw_spin_unlock_irqrestore(&chip->pm_irq_lock, flags);
 	return rc;
 }
 
@@ -333,7 +334,7 @@ static int pm8xxx_irq_get_irqchip_state(struct irq_data *d,
 	block = pmirq / 8;
 	irq_bit = pmirq % 8;
 
-	spin_lock_irqsave(&chip->pm_irq_lock, flags);
+	raw_spin_lock_irqsave(&chip->pm_irq_lock, flags);
 	rc = regmap_write(chip->regmap, SSBI_REG_ADDR_IRQ_BLK_SEL, block);
 	if (rc) {
 		pr_err("Failed Selecting Block %d rc=%d\n", block, rc);
@@ -348,7 +349,7 @@ static int pm8xxx_irq_get_irqchip_state(struct irq_data *d,
 
 	*state = !!(bits & BIT(irq_bit));
 bail:
-	spin_unlock_irqrestore(&chip->pm_irq_lock, flags);
+	raw_spin_unlock_irqrestore(&chip->pm_irq_lock, flags);
 
 	return rc;
 }
@@ -482,6 +483,7 @@ static const struct regmap_config ssbi_regmap_config = {
 	.val_bits = 8,
 	.max_register = 0x3ff,
 	.fast_io = true,
+	.use_raw_spinlock = true,
 	.reg_read = ssbi_reg_read,
 	.reg_write = ssbi_reg_write
 };
@@ -555,14 +557,15 @@ static int pm8xxx_probe(struct platform_device *pdev)
 	chip->num_blocks = DIV_ROUND_UP(data->num_irqs, 8);
 	chip->num_masters = DIV_ROUND_UP(chip->num_blocks, 8);
 	chip->pm_irq_data = data;
-	spin_lock_init(&chip->pm_irq_lock);
+	raw_spin_lock_init(&chip->pm_irq_lock);
 
 	chip->irqdomain = irq_domain_create_linear(dev_fwnode(&pdev->dev), data->num_irqs,
 						   &pm8xxx_irq_domain_ops, chip);
 	if (!chip->irqdomain)
 		return -ENODEV;
 
-	rc = devm_request_irq(&pdev->dev, irq, data->irq_handler, 0, dev_name(&pdev->dev), chip);
+	rc = devm_request_irq(&pdev->dev, irq, data->irq_handler, IRQF_NO_THREAD,
+			      dev_name(&pdev->dev), chip);
 	if (rc)
 		return rc;
 
diff --git a/drivers/mfd/ssbi.c b/drivers/mfd/ssbi.c
index 551a18fcaa85..313251b2693e 100644
--- a/drivers/mfd/ssbi.c
+++ b/drivers/mfd/ssbi.c
@@ -65,7 +65,7 @@ enum ssbi_controller_type {
 
 struct ssbi {
 	void __iomem		*base;
-	spinlock_t		lock;
+	raw_spinlock_t		lock;
 	enum ssbi_controller_type controller_type;
 	int (*read)(struct ssbi *, u16 addr, u8 *buf, int len);
 	int (*write)(struct ssbi *, u16 addr, const u8 *buf, int len);
@@ -236,9 +236,9 @@ int ssbi_read(struct device *dev, u16 addr, u8 *buf, int len)
 	unsigned long flags;
 	int ret;
 
-	spin_lock_irqsave(&ssbi->lock, flags);
+	raw_spin_lock_irqsave(&ssbi->lock, flags);
 	ret = ssbi->read(ssbi, addr, buf, len);
-	spin_unlock_irqrestore(&ssbi->lock, flags);
+	raw_spin_unlock_irqrestore(&ssbi->lock, flags);
 
 	return ret;
 }
@@ -250,9 +250,9 @@ int ssbi_write(struct device *dev, u16 addr, const u8 *buf, int len)
 	unsigned long flags;
 	int ret;
 
-	spin_lock_irqsave(&ssbi->lock, flags);
+	raw_spin_lock_irqsave(&ssbi->lock, flags);
 	ret = ssbi->write(ssbi, addr, buf, len);
-	spin_unlock_irqrestore(&ssbi->lock, flags);
+	raw_spin_unlock_irqrestore(&ssbi->lock, flags);
 
 	return ret;
 }
@@ -299,7 +299,7 @@ static int ssbi_probe(struct platform_device *pdev)
 		ssbi->write = ssbi_write_bytes;
 	}
 
-	spin_lock_init(&ssbi->lock);
+	raw_spin_lock_init(&ssbi->lock);
 
 	return devm_of_platform_populate(&pdev->dev);
 }
-- 
2.43.0

