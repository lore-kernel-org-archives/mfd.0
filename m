Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894436;
	b=yLrpwlYfkTWPv4j+Q0qOXFRM1TSnZYMVHiAcT3jz6+3ynjObiRh+o859e9IlawTTUOE2
	 IIJchSYQlwmvx25Eyy5zaWx96xAb5G552VOwHmrzxU4mKNHBeub+5zvj000bbB2t4nTWh
	 tWkPiIjXYC562BvZDzSlHlzVIItkNqYgulNDOXpD9a4WaZRjYfbs6jFjNEMQqvFANX9PA
	 HQBOjEA69X422Db2dXMMmPR+8MNFm9oDYYG/aXDJEl7uFAQUBNzrvukNLl/PBfj8jlUBq
	 vd+Yk/mL2ZSOLuIRUQTaM2J3fodMD2No93K6pcZLt9bec4aSpS0PThACiigVx+vL9CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894436;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WOpeZ7h6LhgM39gXe+/bKrlH/1FGryKuVWBATLpT2zA=;
	b=LVBLVI/COGTGd3AlBK8gHHCu+ujJDLqse+NBi7L2HP76W7JhyNeJgmjpcNLaLoRyehEB
	 fHa9DNTRhd+treuE+MlNOWndhDoZgiL0E0mZJE0W1LNteSS8XgpZsAwGhZJFoaGaGY29j
	 lKFzxQ44tZsb9qdW8fZtjAjuQKN0sPeYuwF9/jFl3PTSBskTZnB2IGAZKwbJ796qy7c6t
	 UghCF2Z6rRjXteD7GWRW8rZOiN6qxC4tVCcXrfMQdPKeKL1BGD2qsIbe1IHnJpdA0aW9v
	 V27DtG/iIVp7qAFG42tWEYLHhm/+HE7gcx85fDncX0wkAs09luX4MYJiFX/chXujKUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MZiZrP5Z;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47F41606A31D
	for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 09:20:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47F41606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MZiZrP5Z
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso253479a91.3
        for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 01:20:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894435; x=1797499235; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WOpeZ7h6LhgM39gXe+/bKrlH/1FGryKuVWBATLpT2zA=;
        b=MZiZrP5Z6HawFOiaIIg+YDU+BlLuTUUs7hS2AapIZtEcckvjAgfKc7cB/Swt52pEVK
         dh7tA258uGsO2PoATk2qxbQj4hu8vhE+OroYrKDOVM8iNxxK9mKETD164ihbF4VQs7jK
         3WQfm4c0WZgulGVSIhPc+7PX1iYuMw5PtbmD07O79SbJArAMsHVPJNz2QZvzSHsVak2S
         nedRUGNRRdvZN92eo6O3rwEhcbT6axINTxhqmers0hi8P9ZTKGFl2ehrZnqiE+oATzmT
         FPRbTsNYFlXS21xOQb0VGQCVUeO1cLIbKmm00XHLLyPlCtY1DkcTj/uPlG4Ajfn9HLHY
         ZGFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894435; x=1797499235;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WOpeZ7h6LhgM39gXe+/bKrlH/1FGryKuVWBATLpT2zA=;
        b=T9KSCrxagU46whuG1deN8OmVgqfqNEXJs0x9ntkgUNkKjxnXlAO2ZSdp0irySGLoXw
         H9JSt6gTwitMXyHcPuwFrGhfKc8Ag6CZgVx+fZskvHjt9AKut+TxJlDIDBk4+bDLEC/m
         stD67+m39Am8B/43M0K8gXovSBJ1hTcpscXXlQEhg6+M3sx2oeV1JIAA12VwwMhw6Fap
         k7AM3uhdfjCsaQ3hxmhhR6puyAwr7UA1PR4kBVCoJ1k3O3xRIfsb8HDlfo9iLGB0OqWz
         mXsQDfq2fH6kGZKkhvLjphl08xFCkyxRv4H5GV9N2YtNmPD3M/+goUgS+5WAJuMNxn+F
         6aPA==
X-Forwarded-Encrypted: i=1; AL+hErGmI9dSuwcZwMvuA4MZVnI6Kx5q7UiKXaJFtwoLcgSZ9Dlr6ApL04qXJETY8ON1GtUq/fg=@lists.linux.dev
X-Gm-Message-State: AB4q+uGIMk+ofvWVp+hvrU3MKNkHRSG0zXyu5ugP8GO6tBPcXwY11q7H
	GXjFHHxVWy/7egS9cl9jqUA5BsW6eXxQz7u2wpS2N7f4K0p1w+/CKR2e
X-Gm-Gg: AZFdTZfSqn9n5ScklOx9O6bKpMX7UcqDBdPOUHkxtjN201dqz94BkSUvZIHK3e3rtE3
	7PTEGwrzuGxNI4iRNkM4SrJbfYWw/q4kPQJCZNAR2gmFyT9uSGhiAVLQnt9HXF/TA/gWrlhIeo+
	dNniLrLuzOP9gg+1I79vUMsL2qQT20siTA4uUHTVHNOIOdoNP8jt+v2U3Rf34r0u7njMfrGtYhL
	har9m9N04Z32gG9us7oEUvlTQkn2f95MauKH75CPKkkNXwCXGXOnpQfqtReuTOATEFLvtVkot3J
	mFqgbtBcDRP1K6KWI/WMIxaeo6EqZO+I96FUA4R/PF2xwIDS1sdOml+GVW7BWssuhCjGLAY30Qu
	zGoPrj/YRQ50owBo1ZQpkcUVca7VBGXjngjs+WQtYZNnIZwkpbgRqBWLuZ1KMvAFBBde+waXU2g
	iyfGLvbX2ePEajobkScj0FEyNxWM3bUAWxfWBY9JzWqFU1tkt4YUV0BTXWOX9VQX7HuWwCy2yR4
	xbzf/Q7pYFiSoowQGjUir/VC16avbvq126PpMJRH/UcFxDv1CYlbgodq2MPxgp5lAte9RMg/eW+
	q+5iMUgxyCr6IlW1C7b6v3xcvrTF01gryht3ldzAQsW+g5cyfoc0i+5FfeG9PcESMOx+oXHZ
X-Received: by 2002:a17:90b:590d:b0:3b5:29e:11a1 with SMTP id 98e67ed59e1d1-3b86f748988mr6031995a91.53.1796894434592;
        Thu, 10 Dec 2026 01:20:34 -0800 (PST)
Received: from hcdev-d520mt2.. (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fcb5d2bdsm3367425b3a.54.2026.12.10.01.20.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:20:34 -0800 (PST)
From: a0282524688@gmail.com
To: Lee Jones <lee@kernel.org>,
	Ming Yu <tmyu0@nuvoton.com>
Cc: Ming Yu <a0282524688@gmail.com>,
	linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev
Subject: [PATCH v11 09/13] mfd: nct6694: Rename driver to nct6694-usb
Date: Thu, 10 Dec 2026 17:18:09 +0800
Message-Id: <20261210091813.2572606-10-a0282524688@gmail.com>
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

Rename nct6694.c to nct6694-usb.c to reflect that it implements the
USB transport, in preparation for the core and HIF transport added in
later patches. The module is renamed to nct6694-usb accordingly.

No functional change.

Signed-off-by: Ming Yu <a0282524688@gmail.com>
---
Changes in v11:
- None.

Changes in v10:
- None.

Changes in v9:
- None.

Changes in v8:
- Only rename the file; the Kconfig split moves to the patch that
  introduces nct6694-core.c.

Changes in v7:
- None.

Changes in v6:
- None.

Changes in v5:
- Split from the monolithic v4 patch to follow the single logical change
  principle.

 MAINTAINERS                              | 2 +-
 drivers/mfd/Makefile                     | 2 +-
 drivers/mfd/{nct6694.c => nct6694-usb.c} | 0
 3 files changed, 2 insertions(+), 2 deletions(-)
 rename drivers/mfd/{nct6694.c => nct6694-usb.c} (100%)

diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa2..0177c783dabd 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -20062,7 +20062,7 @@ S:	Supported
 F:	drivers/gpio/gpio-nct6694.c
 F:	drivers/hwmon/nct6694-hwmon.c
 F:	drivers/i2c/busses/i2c-nct6694.c
-F:	drivers/mfd/nct6694.c
+F:	drivers/mfd/nct6694-usb.c
 F:	drivers/net/can/usb/nct6694_canfd.c
 F:	drivers/rtc/rtc-nct6694.c
 F:	drivers/watchdog/nct6694_wdt.c
diff --git a/drivers/mfd/Makefile b/drivers/mfd/Makefile
index f8101d2a9ce9..af81e00b3573 100644
--- a/drivers/mfd/Makefile
+++ b/drivers/mfd/Makefile
@@ -124,7 +124,7 @@ obj-$(CONFIG_MFD_MC13XXX_I2C)	+= mc13xxx-i2c.o
 
 obj-$(CONFIG_MFD_PF1550)	+= pf1550.o
 
-obj-$(CONFIG_MFD_NCT6694)	+= nct6694.o
+obj-$(CONFIG_MFD_NCT6694)	+= nct6694-usb.o
 
 obj-$(CONFIG_MFD_CORE)		+= mfd-core.o
 
diff --git a/drivers/mfd/nct6694.c b/drivers/mfd/nct6694-usb.c
similarity index 100%
rename from drivers/mfd/nct6694.c
rename to drivers/mfd/nct6694-usb.c
-- 
2.34.1

