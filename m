Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894439;
	b=jQMIymdgwYv4KREU+4T9JGg0vgp2frADHWDz8qIV3mQm0iTUeEoYTcUFrTws4eIHgn8P
	 18TsxsDchhkRaE6tBZByC7KNLSJGOgg30EpNdV435Qi/c7mlcyAwQJZU4Fpt6BXaZSL4U
	 7SOv/hnAKVexV/l1KGQnOlA3sgItfFSGWVTQP7ox8grSfrHW7yzeJT/vOF8CI7YJTjmcR
	 7BeMQAngVFftK4ShNK3SwZc7d52cotXkaMpj78+oWyjoSkdAXPsZ2+mLcle9ORJ/JkcJy
	 rMAWpUVNFWn4yiUkHAuzvdbpveunAXfI8t8Zn7H0NOe/nz6bJveyZBEk+lbp2Q6ZGhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894439;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bemt+1bVgZ2Ap4aYEJb3e5q+rvcpGsyexh1ASidR/Jg=;
	b=TBkRC4X3iJXQZMnvF0ApVIAeacnjwK0QFikBsQpA5LD+U243tRuS9YJLQCSRJ5lnQf5C
	 DEinFXSYSg9GuKwDgjdLShfMckTZSE9+FmPSBfwJ294TUbvHwqZ5082mafCJG/7MRdYDd
	 4dzOGlHCzHuXmcNkP43PJuTXCdgl8iKX0QVfEZPxOkJGQKufiGCNo2olRPgL57xco6glh
	 B8zPvrU5JisdPdbsPbR/RL8g3/4EmQ6RTrItJo+Leb/Y9+GNpanNd9KLHYVjyEj6xNiko
	 Yqj6fx8OZPTKS4GeXCaP6XNzsG+Ixozp+WNlr8jktEfZ1W15pYlOSSVv3q3kqmZ+K0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XRWdbE89;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 092EB606A32D
	for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 09:20:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 092EB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XRWdbE89
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e32ddf6faaso438185b3a.1
        for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 01:20:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894437; x=1797499237; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bemt+1bVgZ2Ap4aYEJb3e5q+rvcpGsyexh1ASidR/Jg=;
        b=XRWdbE89A6JHf3lD3v8d/6L2v357e53d95zBQCM2RZdH//HYLMNH3fO+dK3uRU82tP
         2fT6XwwfqQWBXf39DeIoOpz3yHs1XUTKpninpdMpgzkGjz3tK2J1I9djScOKaMRk3u1F
         dVuf0RjMO5ziYixvjCI7TTqzYxLikfHrOG+lv+yEkzLuSv0BaaeDCP0UcmwgfWyKJzbq
         JMvZBOoGBAemRaZl6eD96Fmn3K59cTAYvQoOFkSJs4gfhBhVCv88N1tuo2OcPb/zOCZt
         HZYqzNt6+QY+kMYY/nyZTwTwcDZdLUkN84NEF+Pl7RmlP6AXwe0ll6MYAi0Ihr2Nvc42
         gb8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894437; x=1797499237;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bemt+1bVgZ2Ap4aYEJb3e5q+rvcpGsyexh1ASidR/Jg=;
        b=yUDsCXiviRbGZnh8NF3rHz7400n30lhesces/tFVNsIYU4JKHPNB+UrLIUWPtlTXHL
         l0GI3wzrZL+a8kF107V0GGQmClL/998OPMEski/PrICoA75/pz40NEytTjGQdpJG8fcv
         Kjk0bqJgowIfXbRdWrtkKpBke2Fkmnp+f787DmhoMKIWSwtxmYkS+KLWGJLZM6pfoQbE
         u4+W2sgeUBPeDKhiQ+yLgu/Js7kKcPVOL6k6hzSwrvnahznsyvNLAhli/e0sA9GcGBPB
         7FRR7id4xxEYT46jICHJkTKf3l+QayBJHsbJ92FFywOmGeIm2oE5oWbVLS0xZvJFEYIZ
         zmTA==
X-Forwarded-Encrypted: i=1; AL+hErH5tvI/2N0aatUOiqBz2CLN2/9Gyc8GOticRy5brtaul7S8qeoW7UYR0QTlGbEJ3n4Uuvo=@lists.linux.dev
X-Gm-Message-State: AB4q+uHBKgOy7XbAmGQXOemqnX8Ktu+D9P8KaUcnsmI4JZbwteP4yNmN
	NkF+LWzOuniUOe7FxcV0gh+xer75cGSWQhGdBIjlP7MTZ3USQC0HQABv
X-Gm-Gg: AZFdTZdD8uRxK1GKrE+bMlCSym30rEuHTbMr9weJLTNjNaDXswFdM6ehJWpbaVAgBYK
	vk1f6+IAk9YNKf3s8/y10vBHHGvGaUmJqTfkWUe4GjjDmQZHYjKq4hu9n/Q9z5XBPHCSHzU/qzB
	lsTIA1h4G5Lftr9p6MkUBB6B5aLdp3n2t/i+f2yHL1RN2pZwZ3aYYijVNoa9ihT+YcGS31J13hY
	OXxlRwWT7bcgJMA4ojNG7BzGywqt5RH9Djey1ZoplTkSBaDAUGD+zHhV6OxL2v9C8CwM9pITl18
	KLRfcYtMpJLJhEf8a3t7WrzoiI4HAJvQHrJwjK+xwRFH6FlWbnWysPE2yTmpp7h591MpBlGBrrp
	gbe82wMcQ0ju7Ouv26HzssgLL4G0PHi52oG9FAOFfCkYDwaQqK9vBy2b2g0ebF4HtYji1fcLFLa
	zb/E2kwQdXDUNdOz+Z2MFq9EjRbCmI+uoFdwpa5qU0jL/hsjOJun9kI5pLYnovWPBjMl9GG0dHo
	cVEezE9qQgFzhSXy8/J0lnZvoP9Xy1EBADUxBAcRRrOAQrsP9mgWdMey8F8XBrfCdyvZX+qxagm
	kr8gnoSN6ZqX0ds9Oty919m7uo/wKtojibialYBvaK3JBIDjT1QOyPwJgd9b58ZNLMg83fo=
X-Received: by 2002:a05:6a00:450b:b0:8df:9f99:edee with SMTP id d2e1a72fcca58-8e6678c129emr1617458b3a.16.1796894437367;
        Thu, 10 Dec 2026 01:20:37 -0800 (PST)
Received: from hcdev-d520mt2.. (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fcb5d2bdsm3367425b3a.54.2026.12.10.01.20.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:20:37 -0800 (PST)
From: a0282524688@gmail.com
To: Lee Jones <lee@kernel.org>,
	Ming Yu <tmyu0@nuvoton.com>
Cc: Ming Yu <a0282524688@gmail.com>,
	linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev
Subject: [PATCH v11 10/13] mfd: nct6694: Extract core device management into a separate module
Date: Thu, 10 Dec 2026 17:18:10 +0800
Message-Id: <20261210091813.2572606-11-a0282524688@gmail.com>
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

Move the IRQ domain and IDA handling, which do not depend on the
transport, from the USB driver into a new nct6694-core module. The
core retrieves struct nct6694 from the driver data of the transport
device, and the transport keeps registering its own MFD cells.

The USB driver now creates the IRQ domain before submitting the
interrupt URB, and kills the URB before the domain is removed.

No functional change.

Signed-off-by: Ming Yu <a0282524688@gmail.com>
---
Changes in v11:
- Rebased on the dummy_irq_chip change in patch 5.

Changes in v10:
- Rebased on top of "mfd: nct6694: Drop the unused IRQ enable mask";
  the irq_chip moved to nct6694-core.c no longer has
  .irq_enable/.irq_disable.

Changes in v9:
- None.

Changes in v8:
- Pass only the transport device to the core and retrieve struct nct6694
  from its driver data.
- Let the transport register its own MFD cells.
- Rename nct6694_core_{probe,remove}() to nct6694_device_{init,exit}().
- Return -ENOMEM when the IRQ domain cannot be created.
- Folded in the v7 patch "Submit the interrupt URB after the core is
  registered", whose issue no longer arises.
- Moved the Kconfig split to a later patch.

Changes in v7:
- None.

Changes in v6:
- Reordered to sit before the transport-abstraction patch; no functional
  change.

Changes in v5:
- Split from the monolithic v4 patch to follow the single logical change
  principle.

 MAINTAINERS                 |  2 +-
 drivers/mfd/Makefile        |  1 +
 drivers/mfd/nct6694-core.c  | 76 +++++++++++++++++++++++++++++++++++++
 drivers/mfd/nct6694-usb.c   | 64 +++++++------------------------
 include/linux/mfd/nct6694.h |  3 ++
 5 files changed, 95 insertions(+), 51 deletions(-)
 create mode 100644 drivers/mfd/nct6694-core.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 0177c783dabd..94fe3fdd7427 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -20062,7 +20062,7 @@ S:	Supported
 F:	drivers/gpio/gpio-nct6694.c
 F:	drivers/hwmon/nct6694-hwmon.c
 F:	drivers/i2c/busses/i2c-nct6694.c
-F:	drivers/mfd/nct6694-usb.c
+F:	drivers/mfd/nct6694-*.c
 F:	drivers/net/can/usb/nct6694_canfd.c
 F:	drivers/rtc/rtc-nct6694.c
 F:	drivers/watchdog/nct6694_wdt.c
diff --git a/drivers/mfd/Makefile b/drivers/mfd/Makefile
index af81e00b3573..20a5de726071 100644
--- a/drivers/mfd/Makefile
+++ b/drivers/mfd/Makefile
@@ -124,6 +124,7 @@ obj-$(CONFIG_MFD_MC13XXX_I2C)	+= mc13xxx-i2c.o
 
 obj-$(CONFIG_MFD_PF1550)	+= pf1550.o
 
+obj-$(CONFIG_MFD_NCT6694)	+= nct6694-core.o
 obj-$(CONFIG_MFD_NCT6694)	+= nct6694-usb.o
 
 obj-$(CONFIG_MFD_CORE)		+= mfd-core.o
diff --git a/drivers/mfd/nct6694-core.c b/drivers/mfd/nct6694-core.c
new file mode 100644
index 000000000000..288a6960657f
--- /dev/null
+++ b/drivers/mfd/nct6694-core.c
@@ -0,0 +1,76 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright (C) 2026 Nuvoton Technology Corp.
+ *
+ * Nuvoton NCT6694 core driver providing the IRQ domain and IDA pools
+ * shared by all transport drivers.
+ */
+
+#include <linux/device.h>
+#include <linux/idr.h>
+#include <linux/irq.h>
+#include <linux/irqdomain.h>
+#include <linux/mfd/nct6694.h>
+#include <linux/module.h>
+
+static int nct6694_irq_domain_map(struct irq_domain *d, unsigned int irq, irq_hw_number_t hw)
+{
+	irq_set_chip_and_handler(irq, &dummy_irq_chip, handle_simple_irq);
+
+	return 0;
+}
+
+static void nct6694_irq_domain_unmap(struct irq_domain *d, unsigned int irq)
+{
+	irq_set_chip_and_handler(irq, NULL, NULL);
+}
+
+static const struct irq_domain_ops nct6694_irq_domain_ops = {
+	.map	= nct6694_irq_domain_map,
+	.unmap	= nct6694_irq_domain_unmap,
+};
+
+/**
+ * nct6694_device_init() - Set up the resources shared by all transports
+ * @dev: transport device whose driver data points to the struct nct6694
+ *
+ * Return: 0 on success or negative errno on failure.
+ */
+int nct6694_device_init(struct device *dev)
+{
+	struct nct6694 *ddata = dev_get_drvdata(dev);
+
+	ida_init(&ddata->gpio_ida);
+	ida_init(&ddata->i2c_ida);
+	ida_init(&ddata->canfd_ida);
+	ida_init(&ddata->wdt_ida);
+
+	ddata->domain = irq_domain_create_simple(NULL, NCT6694_NR_IRQS, 0,
+						 &nct6694_irq_domain_ops,
+						 ddata);
+	if (!ddata->domain)
+		return -ENOMEM;
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(nct6694_device_init);
+
+/**
+ * nct6694_device_exit() - Release the resources set up by nct6694_device_init()
+ * @dev: transport device passed to nct6694_device_init()
+ */
+void nct6694_device_exit(struct device *dev)
+{
+	struct nct6694 *ddata = dev_get_drvdata(dev);
+
+	ida_destroy(&ddata->wdt_ida);
+	ida_destroy(&ddata->canfd_ida);
+	ida_destroy(&ddata->i2c_ida);
+	ida_destroy(&ddata->gpio_ida);
+	irq_domain_remove(ddata->domain);
+}
+EXPORT_SYMBOL_GPL(nct6694_device_exit);
+
+MODULE_DESCRIPTION("Nuvoton NCT6694 core driver");
+MODULE_AUTHOR("Ming Yu <tmyu0@nuvoton.com>");
+MODULE_LICENSE("GPL");
diff --git a/drivers/mfd/nct6694-usb.c b/drivers/mfd/nct6694-usb.c
index 6387e2e49794..8f9c7b7d9471 100644
--- a/drivers/mfd/nct6694-usb.c
+++ b/drivers/mfd/nct6694-usb.c
@@ -11,7 +11,6 @@
 
 #include <linux/bits.h>
 #include <linux/interrupt.h>
-#include <linux/idr.h>
 #include <linux/irq.h>
 #include <linux/irqdomain.h>
 #include <linux/kernel.h>
@@ -283,23 +282,6 @@ static void nct6694_usb_int_callback(struct urb *urb)
 		dev_warn(ddata->dev, "Failed to resubmit urb, status %pe",  ERR_PTR(ret));
 }
 
-static int nct6694_irq_domain_map(struct irq_domain *d, unsigned int irq, irq_hw_number_t hw)
-{
-	irq_set_chip_and_handler(irq, &dummy_irq_chip, handle_simple_irq);
-
-	return 0;
-}
-
-static void nct6694_irq_domain_unmap(struct irq_domain *d, unsigned int irq)
-{
-	irq_set_chip_and_handler(irq, NULL, NULL);
-}
-
-static const struct irq_domain_ops nct6694_irq_domain_ops = {
-	.map	= nct6694_irq_domain_map,
-	.unmap	= nct6694_irq_domain_unmap,
-};
-
 static int nct6694_usb_probe(struct usb_interface *iface,
 			     const struct usb_device_id *id)
 {
@@ -344,26 +326,12 @@ static int nct6694_usb_probe(struct usb_interface *iface,
 		return -ENOMEM;
 
 	ddata = &usb_data->core;
-
-	ddata->domain = irq_domain_create_simple(NULL, NCT6694_NR_IRQS, 0,
-						 &nct6694_irq_domain_ops,
-						 ddata);
-	if (!ddata->domain) {
-		ret = -ENODEV;
-		goto err_urb;
-	}
-
 	ddata->dev = dev;
 	usb_data->usb_dev = usb_dev;
 
-	ida_init(&ddata->gpio_ida);
-	ida_init(&ddata->i2c_ida);
-	ida_init(&ddata->canfd_ida);
-	ida_init(&ddata->wdt_ida);
-
 	ret = devm_mutex_init(dev, &usb_data->access_lock);
 	if (ret)
-		goto err_ida;
+		goto err_free_urb;
 
 	int_pipe = usb_rcvintpipe(usb_dev, NCT6694_INT_IN_EP);
 	usb_fill_int_urb(usb_data->int_urb, usb_dev, int_pipe,
@@ -371,27 +339,27 @@ static int nct6694_usb_probe(struct usb_interface *iface,
 			 nct6694_usb_int_callback, ddata,
 			 usb_pipe_endpoint(usb_dev, int_pipe)->desc.bInterval);
 
-	ret = usb_submit_urb(usb_data->int_urb, GFP_KERNEL);
+	usb_set_intfdata(iface, ddata);
+
+	ret = nct6694_device_init(dev);
 	if (ret)
-		goto err_ida;
+		goto err_free_urb;
 
-	usb_set_intfdata(iface, ddata);
+	ret = usb_submit_urb(usb_data->int_urb, GFP_KERNEL);
+	if (ret)
+		goto err_device_exit;
 
 	ret = mfd_add_hotplug_devices(dev, nct6694_usb_devs, ARRAY_SIZE(nct6694_usb_devs));
 	if (ret)
-		goto err_mfd;
+		goto err_kill_urb;
 
 	return 0;
 
-err_mfd:
+err_kill_urb:
 	usb_kill_urb(usb_data->int_urb);
-err_ida:
-	ida_destroy(&ddata->wdt_ida);
-	ida_destroy(&ddata->canfd_ida);
-	ida_destroy(&ddata->i2c_ida);
-	ida_destroy(&ddata->gpio_ida);
-	irq_domain_remove(ddata->domain);
-err_urb:
+err_device_exit:
+	nct6694_device_exit(dev);
+err_free_urb:
 	usb_free_urb(usb_data->int_urb);
 	return ret;
 }
@@ -403,11 +371,7 @@ static void nct6694_usb_disconnect(struct usb_interface *iface)
 
 	mfd_remove_devices(ddata->dev);
 	usb_kill_urb(usb_data->int_urb);
-	ida_destroy(&ddata->wdt_ida);
-	ida_destroy(&ddata->canfd_ida);
-	ida_destroy(&ddata->i2c_ida);
-	ida_destroy(&ddata->gpio_ida);
-	irq_domain_remove(ddata->domain);
+	nct6694_device_exit(ddata->dev);
 	usb_free_urb(usb_data->int_urb);
 }
 
diff --git a/include/linux/mfd/nct6694.h b/include/linux/mfd/nct6694.h
index 24cfe6a03ef0..26e9034daa53 100644
--- a/include/linux/mfd/nct6694.h
+++ b/include/linux/mfd/nct6694.h
@@ -89,6 +89,9 @@ struct nct6694 {
 	struct irq_domain *domain;
 };
 
+int nct6694_device_init(struct device *dev);
+void nct6694_device_exit(struct device *dev);
+
 int nct6694_usb_read_msg(struct nct6694 *ddata,
 			 const struct nct6694_cmd_header *cmd_hd,
 			 void *buf);
-- 
2.34.1

