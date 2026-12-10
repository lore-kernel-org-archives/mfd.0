Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894443;
	b=0lwCdfBurVEmA7iINmJjdDGqOxqV1msNrMXfp5kBj6trsnx+ll+exFqI7R0Hij6Qlwe2
	 Qn75YEGU8O7nTKYUfH8bKhlPxRqvGurBsaQTvBpgokH5zrFkoAI4Kls0AEhCEnKhYVEuj
	 xmUm96uhpZ/WQxVs/2lloIjrViAzmdZrQwwoJVoC2SRsFLXT9yO88a0NCa8pLt6a0+2O2
	 ShcE+nxQyjn+HvFKU1Yyukn3Rx6wI8t1t7F+loXDkCEvZ+9DYG4zzBw2T4h3TeM+jww7t
	 V8hWPQMCalLW4xa+i9jAKfPdw+5sCAWN3UIEsa4pw8/dRiGXWwnyn5iazp44pvlsfWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sx5+ftBkaYlQvZKYXOTS3hIkwjM04ojNWUR5/1qS3rg=;
	b=HbGzMQ85cbyQgG5+kIRfazr0eF1O1gBESmxBSvNL8ToU5woJGa6yjrhXj7e4XU7Lzieg
	 JZ+2tC2iQ2xHo1j8vGY0uconfvA0TZSfPqu2Z9zIQjDACAS2wocw2YM9MzwuMKWD5IDu6
	 xW7U7mnHlVKdiUnmsk+VbGoM+D4VCAPNhH/SjVrph8ncBN3DZZW25Rp1Ro2ln+tJSDDXY
	 9QM6JBf6V8sVgZq6yKbKLpZWZodcm4dY2F2zn6ib/3hgUz8aZ4p1QKMHY/kb7GzWaLrpM
	 3mEJuvO426BRcdB4eoM26iPPQdMXzBryjc5k9haL+X1UiDD05PufNdACllezpa9WeRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H1I6cCn2;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC297606A31D
	for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 09:20:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC297606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H1I6cCn2
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso407603b3a.1
        for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 01:20:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894442; x=1797499242; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sx5+ftBkaYlQvZKYXOTS3hIkwjM04ojNWUR5/1qS3rg=;
        b=H1I6cCn22NunZfLSVWHEiDS2Dpw9vQYkqwkJGbGt3TdYQoHljWqx8Ca3fuN6Uom1g7
         dGGYNI7Wa1d6I3mzGm7svi3bcOpZyXNal2WxDdQONxI4eUswNXOGX6xmcBFq8f8zDD2k
         qVV080q2dQyCsmEsAaf3m9inuid+euBSHru14+GFyG1HxbUGE69vcngfGWpgzR+hI5aJ
         IesEmm6u8kuLMClmCVnWSc5n5mf3i0CmDCvVeSpW/EtVekr4wydP5V/GHOTJdnAX+4ZM
         eiXkcs1PuYTVyRS0ctRQGzf48rt1FN/nhwavBxL3Brkt2s7f2MmYVviLCAAfmJMaxWLe
         7XtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894442; x=1797499242;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sx5+ftBkaYlQvZKYXOTS3hIkwjM04ojNWUR5/1qS3rg=;
        b=1u0H2Sfzya9bdPLxzAI6Wfkm04fQME3MC9rBrZa5//bG2P1wkCaP/MjlR3QArLAi16
         +SqSwBF8LlmKs7yVUskNxMEz2BKiaxn4PdgjRYf8+PNhEnRngcGVNnu4oNOsIGW7kloW
         +bgcAa4lZmUU6SHrPDIzm66AphiiXnWV7Nt/sd78TKPWIDHG0Z426xJykL/Iq8ORhBTb
         fOSPp/W0eJKrUhXC6LKIWDP+aLrsWfsnUUbpUv13ti034B/uMw+u2UQrY79ZGVxeTjr5
         ui/OjIud2RmXeAw6ijx2S4fOWfe8cA80UYYUUj0cvATvZ2z2DVI0/8CLPkBC7rmi9GOt
         s85g==
X-Forwarded-Encrypted: i=1; AL+hErEPC90mtfZwfiiY6Adyi2AtLb5nuuz2LPjGpBUozKtvnl/0EgAUyXtBPZLw0EWuvjC8CIk=@lists.linux.dev
X-Gm-Message-State: AB4q+uG9K8ll2iSSmFzs3dkP5ZFGv1GjTxweNiJ0XIb+Utk5ZwMSmfjJ
	F9SVn804qwHj5AFYlci93lYzQgp5gPw5vMMxuXihIg+ZBnJeurr7HR9ujJ6PcA==
X-Gm-Gg: AZFdTZe4DQJmMsBnBycxhvrkpVNX+hn7Qb8I/SQILeK2YCZ0JVY0VJUXNF1mRAWZU84
	+kKR6XGEardJ2E/eDBJmaQHx9XRXGV3UsXAtMrEkQKNWDNPVMng4nKlf8CDclF6fvsQcZ+A3W6G
	W+fR9u48Zykfp6lUHnGgLz6y9jaTHXx8H2IxnKAIl5d0fSpo3eOq3qVBPkZAmzEZt9nktYLwLQP
	6tVTTdo79iEaQBTcf1nXNI6ZV8pghKyOPTWSwj+fmIDsgruDYQ3XuVkcAq2d1OdPpx95Z1/TZ0G
	9biykHrnvcNZkQtuTfN+6d+J9r78lJqkYUjwNPfujBv98rDAMZvTxZYqiGSSjInC+rMovmWgwf+
	eptTyURJObaXNPYhDQbWzJqyMonBhwFknPe3HBc+BQ3WWACHydSSwrEBsLCRWOoT74bFgvJsuHm
	75mvCeMSFgSW2J0faIy0vi3+fQ9tbI0bX0pSKOVcj3eiyyQQVq9YU2gNkFA0hBEPYozafR5DQLB
	Z2VNVvmKPkX4bkXwFnNQIkLitEKZbQSRdp0jg0IED0YpaMMFzfccZ+EGoxF+oUzuRTlNtHoKwkF
	xlpi0cziR9Zz6gRjhrHyjvUrN+boPzUHn2AleGc/4lJCkeJWDDFRfHFDS645y3QAWON+5+8=
X-Received: by 2002:a17:90b:5708:b0:3b8:adaf:3cbd with SMTP id 98e67ed59e1d1-3b8adaf3d7emr122007a91.37.1796894442019;
        Thu, 10 Dec 2026 01:20:42 -0800 (PST)
Received: from hcdev-d520mt2.. (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fcb5d2bdsm3367425b3a.54.2026.12.10.01.20.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:20:41 -0800 (PST)
From: a0282524688@gmail.com
To: Lee Jones <lee@kernel.org>
Cc: Ming Yu <a0282524688@gmail.com>,
	mfd@lists.linux.dev
Subject: [PATCH v11 12/13] mfd: nct6694: Add a Kconfig symbol for the USB transport
Date: Thu, 10 Dec 2026 17:18:12 +0800
Message-Id: <20261210091813.2572606-13-a0282524688@gmail.com>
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

Now that the sub-device drivers only access the device through regmap,
the core no longer depends on USB.

Build the USB transport under a new MFD_NCT6694_USB symbol and keep
MFD_NCT6694 for the core. MFD_NCT6694_USB defaults to MFD_NCT6694 so
that existing configurations keep the USB transport enabled.

Signed-off-by: Ming Yu <a0282524688@gmail.com>
---
Changes in v11:
- None.

Changes in v10:
- None.

Changes in v9:
- None.

Changes in v8:
- New patch. Split out of v7 "Rename driver to nct6694-usb and update
  Kconfig"; MFD_NCT6694 remains the user visible core symbol and
  MFD_NCT6694_USB defaults to it to keep existing configurations
  working.

 drivers/mfd/Kconfig  | 20 ++++++++++++++++----
 drivers/mfd/Makefile |  2 +-
 2 files changed, 17 insertions(+), 5 deletions(-)

diff --git a/drivers/mfd/Kconfig b/drivers/mfd/Kconfig
index 3c59ef8768e2..8b969dc37312 100644
--- a/drivers/mfd/Kconfig
+++ b/drivers/mfd/Kconfig
@@ -1183,18 +1183,30 @@ config MFD_NCT6694
 	tristate "Nuvoton NCT6694 support"
 	select MFD_CORE
 	select REGMAP
-	depends on USB
 	help
-	  This enables support for the Nuvoton USB device NCT6694, which shares
+	  This enables support for the Nuvoton NCT6694, which shares
 	  peripherals.
 	  The Nuvoton NCT6694 is a peripheral expander with 16 GPIO chips,
 	  6 I2C controllers, 2 CANfd controllers, 2 Watchdog timers, ADC,
 	  PWM, and RTC.
-	  This driver provides core APIs to access the NCT6694 hardware
-	  monitoring and control features.
+	  This driver provides the core support shared by the transport
+	  interface drivers, at least one of which must be enabled.
 	  Additional drivers must be enabled to utilize the specific
 	  functionalities of the device.
 
+config MFD_NCT6694_USB
+	tristate "Nuvoton NCT6694 USB interface support"
+	depends on MFD_NCT6694 && USB
+	default MFD_NCT6694
+	help
+	  This enables support for the Nuvoton NCT6694 connected through
+	  its USB interface. The driver uses USB bulk transfers to send
+	  commands to the device firmware and an interrupt transfer to
+	  receive its interrupt status.
+
+	  To compile this driver as a module, choose M here: the module
+	  will be called nct6694-usb.
+
 config MFD_OCELOT
 	tristate "Microsemi Ocelot External Control Support"
 	depends on SPI_MASTER
diff --git a/drivers/mfd/Makefile b/drivers/mfd/Makefile
index 20a5de726071..2efffab949c9 100644
--- a/drivers/mfd/Makefile
+++ b/drivers/mfd/Makefile
@@ -125,7 +125,7 @@ obj-$(CONFIG_MFD_MC13XXX_I2C)	+= mc13xxx-i2c.o
 obj-$(CONFIG_MFD_PF1550)	+= pf1550.o
 
 obj-$(CONFIG_MFD_NCT6694)	+= nct6694-core.o
-obj-$(CONFIG_MFD_NCT6694)	+= nct6694-usb.o
+obj-$(CONFIG_MFD_NCT6694_USB)	+= nct6694-usb.o
 
 obj-$(CONFIG_MFD_CORE)		+= mfd-core.o
 
-- 
2.34.1

