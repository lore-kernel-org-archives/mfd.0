Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626497;
	b=IYuUXt4hDQIc/ajINN19pSvUrDjkyDiT2cqRgYhmbvoP+iQMugHSCwg32E/zdZ+EM0gj
	 XdFiXi/60GM/EytrAHQjeMXpZAS00W2RI3/o8uOXIB4+42aWfwyS4EZjJHHbc1QAyKf5J
	 Lp/g6H+XyYuy1ntBAxoSfxNn7Uj0mZZDWtWHL/hAn3xLdS+CmweDUVcLXogyjAx+PvNpc
	 vCm0Kal1F39pF3Ojk5mDjpHhymzfbNTY7wLS1xOBjStXTK9KT1JcWgwQxoEF7ojdZCaFL
	 PvEDw0nN6BZWoTGmnBxtpy3V8XN51rohYDqTN+GOPU3GainNHPV+NKRysnv7s/+H09A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BCU+X/Aq4QTtZczn4HGIDEM/6WvBghJk1a+10U7+ilM=;
	b=CmHAxjzOzfHGRGmxqg9G8affUyZPENuMFIVUeJ+FGfpm2IhtUU2MKrrwIsQY1+Wq8qsk
	 x8v4pCYrI1FHChhz941jyWoakVIeiy2oIwF116BXILUY6Cm5G+x1ME87jgY0D3OEcchIV
	 eXsOIjDQre7x0Q9MDdE2+IeRtqdBlr3X5iYn6UHaKeCYvxiB51TrqRl1ixLgdOwT8qkSF
	 CAbuz5cBs4l264xuw59RUajQmmbaVEzxFjQe5bspc1W+eeDuUICSTkSB8gq88LfrdXbhy
	 /axSgTmakvDZs8Vi0DdYFFjHiCVHmrH9Lu7IsrS/rLOb9GUIl65uuu0AiRzKWBauDlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d6nv+yG8;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9161606A321
	for <mfd@lists.linux.dev>; Mon,  7 Dec 2026 06:54:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9161606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d6nv+yG8
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so244077b3a.2
        for <mfd@lists.linux.dev>; Sun, 06 Dec 2026 22:54:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796626496; x=1797231296; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BCU+X/Aq4QTtZczn4HGIDEM/6WvBghJk1a+10U7+ilM=;
        b=d6nv+yG8ZC/alAi2yWTbc0X61q5CplvwwR0SU4VKsQg/ZxeNq4KZPxksBhT1QZqCGp
         r7rqViSN7TGANjEpOpCH03JW2lJ2XDeo49DWYqrQRREJhNjMV7SUpvMyWrWvKmAnX3eV
         8bvLUzeHnsKYjDIS8HB6qa1iZsoOC3daN7wn/DQnK0dNnlrUpURBlI4gqs/S7rTfgmqT
         UiyfWUY0AysfI5cCOT22/uANPf5sSdqRQk4jm83tUO4jQ4KqzllXoWNq26k0uS5INRcA
         G79roFKLOdwWS7vBfLtSW1uWN7ZBCIxPDVKChh927x/bGvZUH0UolMRci9AxF/9EkRuT
         lVGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796626496; x=1797231296;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BCU+X/Aq4QTtZczn4HGIDEM/6WvBghJk1a+10U7+ilM=;
        b=wenIPQ00THuDTsn8/Ht4BRORib3VP8y8Yuo1SR43B2NPahIKAIPudIFn/AEYH96maq
         1+TiQwr6C3KX8G1GSDJGlmvNoUthFh5Oe5uxjoRGyEbX3Xljdl4BNrmYFbOdXmYn3Qx9
         eTQi19Qz0J9nJhrKzEzq5ZLFcSWQj8bDdAphcWeNvM/IUCi6XumOZxODTt6ZgEXffKNa
         OsYGiUFyRO1o/zZLZEJfXbN4jxyCQwj8h1NUH4NWgN92agmaNjKxsyKqCU2qbqBYgxl+
         4b3emzFkStZYDALJtW1FB4dydD16s1elpuI+0krXX17z3bq0IEA/8lci+0uZGEsk2ndU
         1eWw==
X-Forwarded-Encrypted: i=1; AL+hErHq0vfLWMq+kNGJilIgJ3+kIKpOYx/mdIQQ/nisggrHm2D6MZRVRfrcMnK5Hss8UWF46pg=@lists.linux.dev
X-Gm-Message-State: APuU4Z93UVoSU9wgFULr1Lv7dlAOXK3jWPviI0OXP4M9OjPUAiEYcQ2d
	VY6BYGy1m+tIQxUTDsYwbk5xhn2d0LxmmFDKl1TzX0TYzPQ5CLL/H4mn27gUBsCv6Asw1jxD
X-Gm-Gg: AZFdTZeZBfA2gEyCjhhEx+9OPcJgHNEG4OJ/pN49A7Bn0IcE2cey/xBB33vA5P/uwJb
	9jiltQ/yvt07YzoGsX6BFMNEMf2lmk1BY/LOuMgi814NVAOPaxO7MWS8EYDTq+7mZBwn6wpBCto
	W6eBmaIyqQx69TAQiDTuvU1hEREahLCND0nTR/sjpXr/uxvGJdsyohtVw/riqZS4bLYWu2VhfBY
	vLmVIpU6bpgFhMjeLwuXBLwythICNyxm6+fEYTjPLrG+YB2fUBhmiqENXKKzgOksGlM4KC2PLqn
	0m/m+9rx8cYtEJ/zZH6uA/VLbhWYNLsWvn5bdqfE7MA2fwQac0Z5IgMvL64/d/ZPPBif/Ie4S+x
	cA6iI7s/O4oPE8X6WnNfl7DYwrD1wZ/R8KuumoxnEnBIxaXlw+slGC8ceK76lmAhpJnzTYMv2Kg
	k8jSGjW2/IWOBmEgJ3zloy1edXFNn4B5MZJkrGfDppuQnUiAEp/y4d66jt2+tBPlz39VtIGK96/
	AOLkt4MI0fchwn8cLklM9hf2y2GXagvXjtG8yNgY5WYnCTnVSz02OorpA8G0T0855LH42oXMt9P
	xmqyuZNZzbpC+dOBxjreWbIYPVIT513RgLjeQOCHjqNoSBxKigDitxgoQqT/7A==
X-Received: by 2002:a05:6a00:e0d:b0:8dc:b7d9:5f30 with SMTP id d2e1a72fcca58-8de2da15f0bmr8288957b3a.36.1796626496149;
        Sun, 06 Dec 2026 22:54:56 -0800 (PST)
Received: from shan-YTG-XXX.. ([64.118.131.33])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e227c88afdsm801824b3a.32.2026.12.06.22.54.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 22:54:55 -0800 (PST)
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
	shanshanzhang711@gmail.com,
	baijiaju1990@gmail.com
Subject: [PATCH] mfd: qcom-pm8xxx: use raw spinlock for SSBI regmap
Date: Mon,  7 Dec 2026 14:54:39 +0800
Message-ID: <20261207065439.18991-1-shanshanzhang711@gmail.com>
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
- __setup_irq() calls ->irq_set_type with the raw desc->lock held,
  which leads to pm8xxx_irq_set_type() -> pm8xxx_config_irq() and
  the same three locks.
- ->irq_unmask is called with desc->lock held as well.

Taking a sleeping lock there triggers "BUG: Invalid wait context" /
"sleeping function called from invalid context" on PREEMPT_RT.

Convert pm_irq_lock and ssbi->lock to raw_spinlock_t and switch the
regmap to use_raw_spinlock, so the whole chain uses non-sleeping locks.
pm8xxx_read_block_irq() also needs raw_spin_lock_irqsave(): on
PREEMPT_RT the PMIC IRQ handler is force-threaded, so this code runs
from the IRQ thread while the same lock is acquired from the hardirq
flow handler, and a plain raw_spin_lock() could deadlock against it.

The critical sections only perform MMIO accesses and short udelay()
polling, which is valid with interrupts disabled under a raw spinlock.

Fixes: c013f0a56c56 ("mfd: Add pm8xxx irq support")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/mfd/qcom-pm8xxx.c | 18 ++++++++++--------
 drivers/mfd/ssbi.c        | 12 ++++++------
 2 files changed, 16 insertions(+), 14 deletions(-)

diff --git a/drivers/mfd/qcom-pm8xxx.c b/drivers/mfd/qcom-pm8xxx.c
index 0c3634f46cf3..2b09f790dbb7 100644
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
@@ -555,7 +557,7 @@ static int pm8xxx_probe(struct platform_device *pdev)
 	chip->num_blocks = DIV_ROUND_UP(data->num_irqs, 8);
 	chip->num_masters = DIV_ROUND_UP(chip->num_blocks, 8);
 	chip->pm_irq_data = data;
-	spin_lock_init(&chip->pm_irq_lock);
+	raw_spin_lock_init(&chip->pm_irq_lock);
 
 	chip->irqdomain = irq_domain_create_linear(dev_fwnode(&pdev->dev), data->num_irqs,
 						   &pm8xxx_irq_domain_ops, chip);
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

