Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894424;
	b=3Tc1zQRO8rK+xIf+2h3UayM/9IawUVnFvD1Jl53JZAIPbIbCnIGKs7wNKWDnZ9wQDeaI
	 WPbeM6iwyUElxmTSEidVwf1rPaQ51MAlVBKTPMHzMAkzUIbsUDjTxVLzlzsr9G48TA9DQ
	 KgdUlVkgRJ+Qes+aFNGB0kPn2b7kOqtGXJQJqh8Nf58wXe+MAmUc2k2x9KrKfj5cgQkyc
	 vezJlFCz3Yl90unW3NAj4CxcnwlzL+XRLRfOopmgAqQx6xepONC3cM0tElXtZtb6Y9WzS
	 /aOhqrprcQx14ETo5yGcGFku0Dq2AGL2IpfXPFj9c9S95dTR73jwDXA7+RAOGt/uVrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894424;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5I7d3/2zSAGuUMR8mlIdLRX93iPM+0/J22DiufthS6Y=;
	b=JY6rqGPkuHSp6NNHbHy+aZrOH6RX0MLUeIJthRwiOtmNAUQJ8ecDWuwY4mVnVe7eWN95
	 x1awzyd/TjzHk3Po39HcT6av2ybyBxENHiw0QiHM1K/xhRolJvoFUj1ZG6Ui5dd37dnHo
	 iRIuotY93plS2jGI9D0cNOmznPy7gUEG26iLh8vUKKsIOwXXClGZBTXOwaEwvp2na824p
	 M5CTpt/OZo8o7Xs382Uyb7dk0PoAB7PtrNtYB/xHpipCg+PBo99gXka0bPiEYGBnCds9t
	 dNPQ45zyxKl7Z4d/JXtEJkjflkp543CZfALK4H6pLMWXGD6UpPSBohj0vBQCbWckzIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WfQTa8bB;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67DC0606A334
	for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 09:20:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67DC0606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WfQTa8bB
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e07f81c279so1382981b3a.1
        for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 01:20:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894423; x=1797499223; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5I7d3/2zSAGuUMR8mlIdLRX93iPM+0/J22DiufthS6Y=;
        b=WfQTa8bBllH/uPQxS5xRtGWDp/METO58QMX4qhWm5qva5gumt4o7p/NIUtemLsqijw
         5fUEYQglHuG0rpfVnt8A06A6FctW9+2rFkG2jVvrqaEW4eX3iK8tOKSMPPyYMmBfssfR
         TO4Nig9+7e2RZLSOqZTqbTOvBN+WZnclaeSq7JikoaCLmC/Ql/T/SJb5MzB1x9PaQZFP
         kan2K2F+/91qt/9Q8ZQtQXIBj/reMdP0lHPiUek2k69uPIHiGWKGW94B7unA+RH9sT5Y
         uSp7sG8may1CZZm5jYLlqN6B6H13ewlKK/G5cCG1icRdufa6ZvbGK1Fe81VYoNlNOu3y
         ClXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894423; x=1797499223;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5I7d3/2zSAGuUMR8mlIdLRX93iPM+0/J22DiufthS6Y=;
        b=vHPzIqbfyTKlMYPYqj2tPWVofQcSwNDbnb3kOHq33x5TRhkcgqZQr0kU4NVJPcBTGX
         KWc7PIC3LYrEsGcrNp+b8bxLnsAkDPN9phYUFmyiwQ3i0Ilglh79a7JDUlgR/cd1khNt
         roHi1HGx5D5p/aujlrkApNWrdPQ4ke0GUsybTq/8bYJBBvQO9lPqaVU37o69bNaS5LEt
         cCfnYLP7yP3dWctegDlie7lVojqe075KgtuyPzj38LdK9a/dbisBSUzF9OZVDV+NNEN1
         iyaVszNO1d9SadS+mnRp46sodlNJpsJUIhwl9VpQTrBndQnTkuf8DXIFmtrGVvFdIWok
         WrfA==
X-Forwarded-Encrypted: i=1; AL+hErFLzOkl9mUCp/nhLJJqIFkZD7ANkTsgE0y/vhLgkD5ugEgPYb5DAWbPL9Yd/58JstyKEFI=@lists.linux.dev
X-Gm-Message-State: AB4q+uEsxjKLbw/Lq3UWbMdmcbZ/Hx8JRvV+FEJ5IBatZ4gww7RLR25u
	zvTWDX7Gsj7zSVVGt644TTWUUAMjfx6DbVVARiwruWnYir1chW9zJuQZ
X-Gm-Gg: AZFdTZej+RwJkJGoXBJab7xWV0Nvc1vRmyVNlxUyHXvtS8iirQCQg+4H4p4OpSgV6vf
	i6COk2ut9kN4f2Y0AVLekv+6wNy3nbij4AJ+ckW8jZcEgmBNT9h6eqktpFEshVD4zpkKL7HdFk2
	keONNRUW6xorcJ1ms/k+pEa1nhMy0N4spNUh9MUdE5o3DbA0Lhnjc8xgEQjHELAcBidzU30On15
	RErq3Rou48yjNdgXHrB1WCT6xTTmdy2Iwzc0QtEaNlIt7DYmLhbx2SF6MzHCdmrrvQTmF3sVe3i
	ueVpqw3/iIYhCEnnel7A40HQwe7MZ0w0dTqseTXK+9uAAptSudrl0neEJFzZ6+zUNHBpbMPKGLO
	CLR9+sh275vrG7j+ggoqQ6x6ZULyD9O5ik8uyIpSTc9Zi5EtcJcyidbWBnGZ375zodzRuTJZhs0
	RFNdfxCmOvLMj9nImjLZBhVoG+ICDUrEtFtxZ8VC4CMtxOAm4tslIRTT6tr+dVg+DoQZV5zqiyj
	LE99G+leBaH6ds3F5zZ6ak13usYb4Ssh230FtL6k+8F/4ucvcsSmqkEubh/Q+DXmiSyV/UxI6Q2
	FUfii4MYYq/gyg8CVE7RWjg8OtTBcnBlxJmNfMzcX/ts+weHO6Z1oZonqdLO/tbMv3NV8S0=
X-Received: by 2002:a05:6a00:3d01:b0:899:67fe:3c52 with SMTP id d2e1a72fcca58-8e4ff0faedcmr6179867b3a.15.1796894422691;
        Thu, 10 Dec 2026 01:20:22 -0800 (PST)
Received: from hcdev-d520mt2.. (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fcb5d2bdsm3367425b3a.54.2026.12.10.01.20.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:20:22 -0800 (PST)
From: a0282524688@gmail.com
To: Lee Jones <lee@kernel.org>,
	Ming Yu <tmyu0@nuvoton.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>
Cc: Ming Yu <a0282524688@gmail.com>,
	mfd@lists.linux.dev,
	linux-rt-devel@lists.linux.dev
Subject: [PATCH v11 05/13] mfd: nct6694: Drop the unused IRQ enable mask
Date: Thu, 10 Dec 2026 17:18:05 +0800
Message-Id: <20261210091813.2572606-6-a0282524688@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210091813.2572606-1-a0282524688@gmail.com>
References: <20261210091813.2572606-1-a0282524688@gmail.com>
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

From: Ming Yu <a0282524688@gmail.com>

The .irq_enable and .irq_disable callbacks only update the irq_enable
bitmask under irq_lock, which is a spinlock_t. Nothing ever reads that
bitmask, so the callbacks do not mask anything. They also take irq_lock
while the IRQ core holds desc->lock, a raw spinlock. On PREEMPT_RT this
is an invalid wait context.

The device has no interrupt mask that the host can program, so switch
to dummy_irq_chip, which also sets IRQCHIP_SKIP_SET_WAKE, and drop
irq_enable, irq_lock and the now unused chip data. While a child
interrupt is disabled, handle_simple_irq() keeps it pending instead of
calling its handler, and the IRQ core resends it once it is enabled
again. The behaviour is therefore unchanged.

Fixes: 51dad33ede63 ("mfd: Add core driver for Nuvoton NCT6694")
Suggested-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Signed-off-by: Ming Yu <a0282524688@gmail.com>
---
Changes in v11:
- Switched to dummy_irq_chip and dropped irq_set_chip_data(), as
  suggested by Sebastian, and reworded the commit message accordingly.
  Did not carry Sebastian's Reviewed-by, since the patch changed.

Changes in v10:
- New patch. Drop the .irq_enable/.irq_disable callbacks, which only
  update a bitmask that is never read and take a spinlock_t while the
  IRQ core holds the raw desc->lock (reported by Sashiko on v9 06/12
  and 09/12).

 drivers/mfd/nct6694.c       | 36 +-----------------------------------
 include/linux/mfd/nct6694.h |  2 --
 2 files changed, 1 insertion(+), 37 deletions(-)

diff --git a/drivers/mfd/nct6694.c b/drivers/mfd/nct6694.c
index 6b8b951f0166..0460f03282e9 100644
--- a/drivers/mfd/nct6694.c
+++ b/drivers/mfd/nct6694.c
@@ -19,7 +19,6 @@
 #include <linux/mfd/nct6694.h>
 #include <linux/module.h>
 #include <linux/slab.h>
-#include <linux/spinlock.h>
 #include <linux/usb.h>
 
 static const struct mfd_cell nct6694_devs[] = {
@@ -250,39 +249,9 @@ static void usb_int_callback(struct urb *urb)
 		dev_warn(nct6694->dev, "Failed to resubmit urb, status %pe",  ERR_PTR(ret));
 }
 
-static void nct6694_irq_enable(struct irq_data *data)
-{
-	struct nct6694 *nct6694 = irq_data_get_irq_chip_data(data);
-	irq_hw_number_t hwirq = irqd_to_hwirq(data);
-
-	guard(spinlock_irqsave)(&nct6694->irq_lock);
-
-	nct6694->irq_enable |= BIT(hwirq);
-}
-
-static void nct6694_irq_disable(struct irq_data *data)
-{
-	struct nct6694 *nct6694 = irq_data_get_irq_chip_data(data);
-	irq_hw_number_t hwirq = irqd_to_hwirq(data);
-
-	guard(spinlock_irqsave)(&nct6694->irq_lock);
-
-	nct6694->irq_enable &= ~BIT(hwirq);
-}
-
-static const struct irq_chip nct6694_irq_chip = {
-	.name = "nct6694-irq",
-	.flags = IRQCHIP_SKIP_SET_WAKE,
-	.irq_enable = nct6694_irq_enable,
-	.irq_disable = nct6694_irq_disable,
-};
-
 static int nct6694_irq_domain_map(struct irq_domain *d, unsigned int irq, irq_hw_number_t hw)
 {
-	struct nct6694 *nct6694 = d->host_data;
-
-	irq_set_chip_data(irq, nct6694);
-	irq_set_chip_and_handler(irq, &nct6694_irq_chip, handle_simple_irq);
+	irq_set_chip_and_handler(irq, &dummy_irq_chip, handle_simple_irq);
 
 	return 0;
 }
@@ -290,7 +259,6 @@ static int nct6694_irq_domain_map(struct irq_domain *d, unsigned int irq, irq_hw
 static void nct6694_irq_domain_unmap(struct irq_domain *d, unsigned int irq)
 {
 	irq_set_chip_and_handler(irq, NULL, NULL);
-	irq_set_chip_data(irq, NULL);
 }
 
 static const struct irq_domain_ops nct6694_irq_domain_ops = {
@@ -356,8 +324,6 @@ static int nct6694_usb_probe(struct usb_interface *iface,
 	ida_init(&nct6694->canfd_ida);
 	ida_init(&nct6694->wdt_ida);
 
-	spin_lock_init(&nct6694->irq_lock);
-
 	ret = devm_mutex_init(dev, &nct6694->access_lock);
 	if (ret)
 		goto err_ida;
diff --git a/include/linux/mfd/nct6694.h b/include/linux/mfd/nct6694.h
index 69e4652cf16c..2022b8fcc096 100644
--- a/include/linux/mfd/nct6694.h
+++ b/include/linux/mfd/nct6694.h
@@ -91,13 +91,11 @@ struct nct6694 {
 	struct ida wdt_ida;
 	struct irq_domain *domain;
 	struct mutex access_lock;
-	spinlock_t irq_lock;
 	struct urb *int_in_urb;
 	struct usb_device *udev;
 	union nct6694_usb_msg *usb_msg;
 	void *data_buf;
 	__le32 *int_buffer;
-	unsigned int irq_enable;
 };
 
 int nct6694_read_msg(struct nct6694 *nct6694, const struct nct6694_cmd_header *cmd_hd, void *buf);
-- 
2.34.1

