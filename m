Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894415;
	b=PcPD/WibY1/UOS/zIFZyh4CPDQ8mIGy9mgeS73jhsRxm8dgwWQbd15tifXUUQJoyTfqp
	 dtwYouppnBTIn2Ybk2CEjsiPu0PDuRAKsV3HiSf7T1BX4KqJVTX105QXRUIUUbvzqgEo3
	 66cueNHopiKFp9VUve7UQP5T8OrSJa8aIBE67enUyF5dHVI52uaY0oH/8Hf/dbNqrNMkB
	 HgdrzSUQ5Xf1nCeGibaAU8NVWIXqa7rCsqv3Qp5ZUD15WIqFaeC7TyX3x/b2CXCR1yQEZ
	 vxi2dbO1z13ncvdfx+Qw9Uu9pesYPNFKKknVtd3kYDws6t3ad/9z0/DsSl4ObsflWRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fTnh6BbMvqH8sDJGF6eDy9oiT7TSKxkS9t55wPH0i6E=;
	b=nn6wpame7yIYRLDFB2cN/YtNw8fhs5SziEOZFs2iwGXRlpA7lBV3Pky9acR9hW2Pk4l0
	 MEBPi/MZW3hi+d69l3Rga+sJCixZLZ6nSSTWR3aBlMMRYmB/ijhjxC6GfvBG5ot9kqfgj
	 9Ybvxa+34LnByjI5qO/R/x/dBG+TGcdl4Uzz2aYCUge2TgorfFV/YD0sOP66w2RsUuW4K
	 224EZD09HgdxZU7aDYdh8SIV/upWOghCY3MgY3PFGOqBh/4WwpIIFtwX0T14w9cn6/I05
	 4fakSmuZxd0l+7DI+ZQ/NCBZNiTknweH0Fkkr91QgFdN7wYP0szeAJy4mMTzu60Pqsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MkfU2b7O;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26D3E606A31A
	for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 09:20:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26D3E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MkfU2b7O
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8b271e573adso912510b3a.2
        for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 01:20:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894414; x=1797499214; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fTnh6BbMvqH8sDJGF6eDy9oiT7TSKxkS9t55wPH0i6E=;
        b=MkfU2b7OeV6kMQHs/SWxi30THmPrQZpZ50NCWLNyPc6xFoMDcjCAp7RWl2aaP8t1Go
         154BqfvY2LmQ5xtM+MujJs85DDRDo8v9bNDHcSlUIVjJpSBNtptvZgDfhJVEDH3QSoq/
         ZGVT76KmrUVWzIQ2MD/64OvV54P9FfQCJC8GFxJaqbNinl5lBbfXPGMYKme6/SJDLnuO
         4FTiHKWO7SwvRAhxhBB1jH1ZdQNpKGy+7sJL5YOot/roKP9GcI/0Dsx4sbGxQezp1Fx7
         A1JzOntC0qMd0sN/PyzH2gMUZbkoP2Ut59tQ9Hv/iqIaT5ls0hoK40fXNq9FGiQTFCCH
         8lQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894414; x=1797499214;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fTnh6BbMvqH8sDJGF6eDy9oiT7TSKxkS9t55wPH0i6E=;
        b=DqwUoOjrNf+pD/K2C8vm/6p1p4Ehj3osZD62eH3bbHgp+hYK9yfgdSmFjxKbXl3W0o
         HTV+ISE//uJV3Y+FlHuucHt9nUK4QiLSc0R0I1BKngQkNO0MftA+5k4IyeCXrPkOcRJY
         pRqexWJ7rnAHgkIdXEqLBfgqW2ydBhi86u5/RLCmVd+Q7amomOCMKhXeWm+V0uVPeTD+
         87EjZXPWbdgbB3jOjDUFMsDkfDhXpaJqYa0vBQbB15XW7qWVg0yNByPmedqsm22UCaJB
         O87xDA1SEnrZOFO7rvufCemFEXKmeE6JAcADCn6g3Y+LRKanKerVxcLtlIBFsr3yA1PQ
         fhWQ==
X-Forwarded-Encrypted: i=1; AL+hErG+iWkHxexDb7Ru1TynuzLel+BgKGy3n3SRQ8oscg/T/3InGO0G39jxgb+1ODvP9InAtH8=@lists.linux.dev
X-Gm-Message-State: AB4q+uEA9YWLRjaP9fXlbqSMEStjv9c11fFndZ/P9KmoXEck3YWhxAn7
	MC5K67jIp9AWYaikyFnuTTtMB685iw6goXxAEEXyfWUNhI7NRU4yACN2
X-Gm-Gg: AZFdTZfMS4IMVU4mrrcV/UKP7TgbxJoJLlUJMdAyiG852q1Cs/Wr/lTFOzeET2bjG6T
	de+vR8Ysd11Fsd3UYi5ueWQh1uZhMcMH6LJMOXxQkMNc8tNYQ7LrEizGgzi/8pdR697nbwKwWJf
	HIv761IDIm3Raq5PLBZHAmYYFdmxtdVdUDufuAe5Tz59Ds90icx4bn0tO3weETfVYFbkoz2nZdM
	PZ1PDg83WXHxeS9zUyOfskQNhcXkdX4ThRudjMPvGMFYeehI/jJthALZpTfkZLInxPUUi9+483i
	Y/TJRYRTbcLADbz3U8WG6ilx1KtaEqcDMZAnN/w0TKZ0AUL3UJ0dYoygCfbuRRHuLayGnVPU0Tu
	Di1QZ61Mr9Ouj6NKTVK74Z4zCTVQzs3hO7q4xfFM7lHEBwg+VBSgv2y2UJMurCmfjoFlYHEFUWo
	gui3jvPi+ocg/itYFI56d24p0fv5e4qiLZCz0v6e22g8WF4NkYuWDfRqRDb3XjQyCLCQxOSPz4M
	sXWCRpezSDLJopCUik6WNF8lYRrpVTFB/ccrt1Qtqs/A0EDSMS3lMXmQiQwqcAbU/qCz9fme5+w
	QCP45Wn4qVW5QFqNCZR4meKHHkyTdtqsmTGR5yJ/Z4sRcOZw2D2L1+kU+mp5lYet9ol7RaA=
X-Received: by 2002:a05:6a00:9286:b0:8a0:76ea:36a2 with SMTP id d2e1a72fcca58-8e50088fbadmr5106319b3a.54.1796894414318;
        Thu, 10 Dec 2026 01:20:14 -0800 (PST)
Received: from hcdev-d520mt2.. (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fcb5d2bdsm3367425b3a.54.2026.12.10.01.20.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:20:14 -0800 (PST)
From: a0282524688@gmail.com
To: Lee Jones <lee@kernel.org>,
	Ming Yu <tmyu0@nuvoton.com>
Cc: Ming Yu <a0282524688@gmail.com>,
	mfd@lists.linux.dev
Subject: [PATCH v11 01/13] mfd: nct6694: Validate the USB endpoints
Date: Thu, 10 Dec 2026 17:18:01 +0800
Message-Id: <20261210091813.2572606-2-a0282524688@gmail.com>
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

The probe reads endpoint[0] of the current altsetting without checking
that the interface describes any endpoint, and the bulk endpoints used
for the command transfers are never validated. A malformed device can
make the driver read past the endpoint array or submit URBs to
endpoints of the wrong type.

The interface exposes several interrupt and bulk endpoints, of which
only EP1 IN, EP2 IN and EP3 OUT carry the command interface, so the
endpoints cannot be looked up by type. Check that the expected
endpoints are present with usb_check_{bulk,int}_endpoints(), and take
the polling interval from the interrupt endpoint actually used.

Define the interrupt endpoint by its number, like the bulk endpoints,
as the pipe macros expect an endpoint number rather than an address.

Fixes: 51dad33ede63 ("mfd: Add core driver for Nuvoton NCT6694")
Signed-off-by: Ming Yu <a0282524688@gmail.com>
---
Changes in v11:
- None.

Changes in v10:
- Rebased on the current mainline, which allocates with
  devm_kzalloc_obj().

Changes in v9:
- None.

Changes in v8:
- Also validate the bulk endpoints. Keep the fixed endpoint numbers and
  check them with usb_check_{bulk,int}_endpoints() instead of looking
  up the first endpoint of each type, as the interface exposes several
  interrupt and bulk endpoints.
- Take the polling interval from the interrupt endpoint actually used,
  and define it by its number like the bulk endpoints.

Changes in v7:
- New patch.

 drivers/mfd/nct6694.c       | 29 +++++++++++++++++------------
 include/linux/mfd/nct6694.h |  2 +-
 2 files changed, 18 insertions(+), 13 deletions(-)

diff --git a/drivers/mfd/nct6694.c b/drivers/mfd/nct6694.c
index dabd83b9d455..b7088b2850f7 100644
--- a/drivers/mfd/nct6694.c
+++ b/drivers/mfd/nct6694.c
@@ -273,13 +273,25 @@ static const struct irq_domain_ops nct6694_irq_domain_ops = {
 static int nct6694_usb_probe(struct usb_interface *iface,
 			     const struct usb_device_id *id)
 {
+	static const u8 bulk_ep_addr[] = {
+		USB_DIR_IN | NCT6694_BULK_IN_EP,
+		USB_DIR_OUT | NCT6694_BULK_OUT_EP,
+		0
+	};
+	static const u8 int_ep_addr[] = {
+		USB_DIR_IN | NCT6694_INT_IN_EP,
+		0
+	};
 	struct usb_device *udev = interface_to_usbdev(iface);
-	struct usb_endpoint_descriptor *int_endpoint;
-	struct usb_host_interface *interface;
 	struct device *dev = &iface->dev;
 	struct nct6694 *nct6694;
+	unsigned int int_pipe;
 	int ret;
 
+	if (!usb_check_bulk_endpoints(iface, bulk_ep_addr) ||
+	    !usb_check_int_endpoints(iface, int_ep_addr))
+		return -ENODEV;
+
 	nct6694 = devm_kzalloc_obj(dev, *nct6694);
 	if (!nct6694)
 		return -ENOMEM;
@@ -318,17 +330,10 @@ static int nct6694_usb_probe(struct usb_interface *iface,
 	if (ret)
 		goto err_ida;
 
-	interface = iface->cur_altsetting;
-
-	int_endpoint = &interface->endpoint[0].desc;
-	if (!usb_endpoint_is_int_in(int_endpoint)) {
-		ret = -ENODEV;
-		goto err_ida;
-	}
-
-	usb_fill_int_urb(nct6694->int_in_urb, udev, usb_rcvintpipe(udev, NCT6694_INT_IN_EP),
+	int_pipe = usb_rcvintpipe(udev, NCT6694_INT_IN_EP);
+	usb_fill_int_urb(nct6694->int_in_urb, udev, int_pipe,
 			 nct6694->int_buffer, sizeof(*nct6694->int_buffer), usb_int_callback,
-			 nct6694, int_endpoint->bInterval);
+			 nct6694, usb_pipe_endpoint(udev, int_pipe)->desc.bInterval);
 
 	ret = usb_submit_urb(nct6694->int_in_urb, GFP_KERNEL);
 	if (ret)
diff --git a/include/linux/mfd/nct6694.h b/include/linux/mfd/nct6694.h
index 6eb9be2cd4a0..a5ad7be47bf9 100644
--- a/include/linux/mfd/nct6694.h
+++ b/include/linux/mfd/nct6694.h
@@ -10,7 +10,7 @@
 
 #define NCT6694_VENDOR_ID	0x0416
 #define NCT6694_PRODUCT_ID	0x200B
-#define NCT6694_INT_IN_EP	0x81
+#define NCT6694_INT_IN_EP	0x01
 #define NCT6694_BULK_IN_EP	0x02
 #define NCT6694_BULK_OUT_EP	0x03
 
-- 
2.34.1

