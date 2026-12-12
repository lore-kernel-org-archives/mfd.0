Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065513;
	b=ITerDdDLyj008NdlyXUCh5o6Boc8UNtYf6k6/1UtdOFnPXp8WUG9Ae9zci+iXkcQEoIw
	 82yBPClGS6y1exiWuOpnKTDeCKsIJnVuxZwy7LqUr7xAjJSQZ65StgPwjAqs2ltIJxFC/
	 x4FQaZ5dMdWZXJt09DqDe0Men1XwNLoV0stu4r2lw4k+dnSw6lcGNciBglzXjYUYHKe/M
	 qK/VPSsu+QuSwuVAXiADNTbqdcWHU1b1FK0hsM8U/31rP7ZEVo4DIlK1H56I1a1ucgrOS
	 5UW47fWXfe0eYeH9BScZeXZ80/cmFaqRVo/jokRptzYz/ztRGErr9iUU9MZzH/kZRRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+d/ZWBb9RECxf7EiQwgAtW73kH/b2v1iRe6jgt7v3hU=;
	b=XtndYeWq0KOsYUqQYJcf4D1ffkGwnDgF/aMsWFsszBr0eTaiww5BkMmEgOLdZdzkKT7g
	 UyY1X+U23ZtVwM4pRpGY2jR6tmxJzkfN0PKVY0JQ3dZyamTgvWPPgglb4pcht57v9SEPY
	 gfAHre/EnETeiZ8AX3P9aP0v930snPC24bH+dxaNnYpNEsLV5bna6XEsilDy8xzz458YA
	 wYVmRoyL1sgAoCJbp6ceh5SoxCHGUli2jh6/uV4UJOtBfz+/BVxTBjWDaMqK4J9yDBJHC
	 /KAtyhSap7anpgFGTknVUa6k1B3IpSX7eo62IakwmGC92HqcyH/+/xIrokPA882iITQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mc+N15vJ;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A694606A33B
	for <mfd@lists.linux.dev>; Sat, 12 Dec 2026 08:51:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A694606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mc+N15vJ
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f01f296937so14632735ad.3
        for <mfd@lists.linux.dev>; Sat, 12 Dec 2026 00:51:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797065512; x=1797670312; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+d/ZWBb9RECxf7EiQwgAtW73kH/b2v1iRe6jgt7v3hU=;
        b=mc+N15vJTjV1FNgJ9Lmr5K/QAuaHXYFnye19WpBd/gFOJUCOfrt4uzDGxIL0DQ5iT2
         1JChrepVIei3xksXAEfzrBCYdEczP7qGXCTWXAypo5YDvqujCpn2cEPy7LaD6csnrDTE
         aTtEcdrC5iTrud/9nrYle+33HZfMZLWgMNd86RY4H8sxygmxm0hB8UPRoR6fAk1DkfNe
         0MWlVP9i51IuWq8xLsscDA26ac24MWvbmdKQq2e4X43AKpnitbxUgA3CUaE34KfYpvpd
         u0PBZzItmIBqe11lI98f7q4z630spjzasEH7Sd4cuqY766k7ujFWyEUKSEpLzHeUiFK1
         eWTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797065512; x=1797670312;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+d/ZWBb9RECxf7EiQwgAtW73kH/b2v1iRe6jgt7v3hU=;
        b=Oic2Lizqsq2p4WioxgLVyIiuxe7vXVsVYk2/A9nXGVr/6xrKuCNTIcAlTrNyE2ghSB
         vHTtKNEosiQ68MED8NFXZGJ9e/gZF84BML7kCuwfpfQSZPqHMEOC0NRpMyDA4dg4g+jI
         Pm5A4WKlCDqSkBolYw5RI04sQhahciLrh/XCzmkUH5JSXuTFKSGeJgE0nxNEdSw2Giuu
         vc39HcS/3q3J/kwQT3CAhyDgR0OzsK3NERBE9eFvwutx1NscMsViZRkOXCDgI1knOK2h
         OOzfCZ55SXalpBoGgQxxuSBJeC3+JVb7NXG+1i/weOWu6vBWkiJF1IRWK5FvEFHKiJih
         zcxA==
X-Forwarded-Encrypted: i=1; AL+hErExcT/NgSkEQJsn/A0ArwS+pqq511pO3wPo22iP4nW99+pGfOYL3oV/oNNHZnUKKXD8b/w=@lists.linux.dev
X-Gm-Message-State: AB4q+uGrwfg9plxjvAhO2+vKZk8+U65OYfkuvX3zhfC7SQayFex6JBaT
	TQ0I13Y6sihEBfl/Gbm9NCKRYMe8GrpLNlEqajs1QgtU2T5E11jYIITf
X-Gm-Gg: AZFdTZd7TyzGoBT4NK9fJHGaXzaCBXcrmK9WFy5+IARlAKphDaYVy120uqfIdZVA0rR
	t0uZwa/9h5GibfM3CpcFKcitIBikCDCC22rNEhJjI8XVzGCFTLftkiC4G5M9kaBAkKtHuI2xEwX
	sYt6GVzqhTZqeZi9oGa+F68HwUFJFiq/2wwA1OyFNpdlJXByS33JGE33R+eU9TFdK/tRTbihJJL
	mgmMK0pD/VDiMCRe3N5jc3vNiMdMYu5Wg3/iz498D6IVYW8MoVCzuahVRhXB+SdzunpHqN8xHQE
	Ul0itKnFuc8UYlvMxF5DNLJ4FmMOfJWO0QffYbU/id/5XujJ8r7NL6+HEEfZntg9GJkT9I6DXUy
	sqEFN6KeNOMfLKpT8xO7S2navPatXvpjQKGVjwpwXrVcwUW6yhSE9vjkB6MOBzUXPVj9GK85OC7
	b/fsbrro13eRzCqCP6MEMaVN+d56U3eReRwLPPko8awA5fNwg5sqEODYFFEIrwerXp0RqoUJYji
	6lja1VeODi54r1wlohP5ZGRCV+BPNBnqS1+aP4Nxp7Jkk3vwvXQBtCezmZ9vQyIE7MA/g1gXRrn
	JTQnR5ojP4Fvvfi86FZXjQT3gY/mO6fHYbFsWJFmFg==
X-Received: by 2002:a17:902:f78e:b0:2e2:c283:354f with SMTP id d9443c01a7336-2f49f545f4fmr10706275ad.28.1797065512344;
        Sat, 12 Dec 2026 00:51:52 -0800 (PST)
Received: from shan-YTG-XXX.. ([23.151.104.235])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4ad4943ffsm1806125ad.6.2026.12.12.00.51.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 00:51:52 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev,
	mfd@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH 3/3] misc: hi6421v600-irq: Use regmap update bits
Date: Sat, 12 Dec 2026 16:51:18 +0800
Message-ID: <20261212085118.67875-4-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212085118.67875-1-shanshanzhang711@gmail.com>
References: <20261212085118.67875-1-shanshanzhang711@gmail.com>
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

The mask and unmask callbacks are irq_chip operations and run with the
genirq interrupt descriptor raw spinlock held.  They previously acquired
a private sleeping spinlock and then accessed the parent regmap, whose
SPMI transfer path also takes sleeping locks on PREEMPT_RT.

Serialize the read-modify-write with the regmap lock instead of the
redundant private driver lock by using regmap_update_bits().  Together
with raw locking in the parent regmap and SPMI controller, this keeps
the IRQ-chip path atomic-safe.

Fixes: bb3b6552a5b0 ("staging: hikey9xx: split hi6421v600 irq into a separate driver")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/misc/hi6421v600-irq.c | 32 ++++----------------------------
 1 file changed, 4 insertions(+), 28 deletions(-)

diff --git a/drivers/misc/hi6421v600-irq.c b/drivers/misc/hi6421v600-irq.c
index 7d2eb7ed7698..9cb69b83a344 100644
--- a/drivers/misc/hi6421v600-irq.c
+++ b/drivers/misc/hi6421v600-irq.c
@@ -22,9 +22,6 @@ struct hi6421v600_irq {
 	int			irq;
 	unsigned int		*irqs;
 	struct regmap		*regmap;
-
-	/* Protect IRQ mask changes */
-	spinlock_t		lock;
 };
 
 enum hi6421v600_irq_list {
@@ -135,36 +132,17 @@ static irqreturn_t hi6421v600_irq_handler(int irq, void *__priv)
 static void hi6421v600_irq_mask(struct irq_data *d)
 {
 	struct hi6421v600_irq *priv = irq_data_get_irq_chip_data(d);
-	unsigned long flags;
-	unsigned int data;
-	u32 offset;
-
-	offset = HISI_IRQ_MASK_REG(d);
-
-	spin_lock_irqsave(&priv->lock, flags);
-
-	regmap_read(priv->regmap, offset, &data);
-	data |= HISI_IRQ_MASK_BIT(d);
-	regmap_write(priv->regmap, offset, data);
 
-	spin_unlock_irqrestore(&priv->lock, flags);
+	regmap_update_bits(priv->regmap, HISI_IRQ_MASK_REG(d),
+			   HISI_IRQ_MASK_BIT(d), HISI_IRQ_MASK_BIT(d));
 }
 
 static void hi6421v600_irq_unmask(struct irq_data *d)
 {
 	struct hi6421v600_irq *priv = irq_data_get_irq_chip_data(d);
-	u32 data, offset;
-	unsigned long flags;
 
-	offset = HISI_IRQ_MASK_REG(d);
-
-	spin_lock_irqsave(&priv->lock, flags);
-
-	regmap_read(priv->regmap, offset, &data);
-	data &= ~HISI_IRQ_MASK_BIT(d);
-	regmap_write(priv->regmap, offset, data);
-
-	spin_unlock_irqrestore(&priv->lock, flags);
+	regmap_update_bits(priv->regmap, HISI_IRQ_MASK_REG(d),
+			   HISI_IRQ_MASK_BIT(d), 0);
 }
 
 static struct irq_chip hi6421v600_pmu_irqchip = {
@@ -237,8 +215,6 @@ static int hi6421v600_irq_probe(struct platform_device *pdev)
 	priv->dev = dev;
 	priv->regmap = regmap;
 
-	spin_lock_init(&priv->lock);
-
 	pmic_pdev = container_of(pmic_dev, struct platform_device, dev);
 
 	priv->irq = platform_get_irq(pmic_pdev, 0);
-- 
2.43.0

