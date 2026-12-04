Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796390562;
	b=Oo6dGElAh4xiy1IHb94+V3MT3ZAUiLc2VZRHj9nnrFpVo9P9GsNvnQeSAJZtf/NeW7hV
	 pU+tkkn+5AnxOC1EZXok1B8qkhGZlMeBwXRkJvtPYVWLIWv4fGnIBhyridT2GqLDXz/4w
	 LTEDveVCorDLa5lKW6a0d+C1cdgEqDFQyBF8ITZiJT3uGOzsek9llV34vg+oe7TgI8sw8
	 VfhgUnYjnzxT2gAZS7HhJnHPDUv1LNRuUvfRSNZVY0BtvPcGP3XynleW3x0vn6uliLFvx
	 13Ag7QV1gZ6eO3hwNm0ExwpPZsdN6c6r9AZsIeuOWXh5GH4YEAuw3CLMBMLcaDbrWew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+DQy4zHk9hkQsjKpbOPgm+4LJMhT7+iSwsJ/p/a2HZk=;
	b=pD6wbl2XNeHvxcGHhQ0OHCs9fBDpHQMw4LaJgXNfOGyvHf1DSjbBgWkW/b+cEow3Ljo1
	 hTxR3HRw+3p4UM0cef8iXAPoMmONdVlUK92u2oyyjejkupF9hrO0n00neYesqN5P/oqE6
	 H+/pNceJJZMG4IL+wb5Uh4OhUA4aTm8Z3/qZBfw7GxVGvei/Q/nBTwrUsmQUQPxFfioYr
	 Htv6WaZqrkjm1B/Uui3gFBhd52TFK6pJgLHl+S5e4W1X4ZKrtmYRgc1+oECkxg92U4+C1
	 mXE3McooXrLesjE1+VQOb7v2MGhITz6aHcsDF8rV3XC+2PRsYMdxN5mLJelFSH1wEVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zqn+zfVR;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4593606A33C
	for <mfd@lists.linux.dev>; Fri,  4 Dec 2026 13:22:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4593606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zqn+zfVR
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-380c28f9e35so2041093eec.1
        for <mfd@lists.linux.dev>; Fri, 04 Dec 2026 05:22:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796390561; x=1796995361; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+DQy4zHk9hkQsjKpbOPgm+4LJMhT7+iSwsJ/p/a2HZk=;
        b=zqn+zfVRPsDPb8z1FVrEp6OAu3l0ZfYdPsub3ax+52ZgHsfmJfWgBuuFsIBlQN+X7D
         ED0Hl3shnxgFxC1InCLhXUNShUBq+o5ZSQs/kvmnyfmod1mFZOqacpGJuWs5hHvzK7DO
         ZPG1ZzXDSbwWxYvoNJWuKMeFIsjWmSkSeWeE8EPCTIVbUmTcahNfgeVqdTc3UohxCjAm
         Fa6lDhX2a207SZGO12HAmJ+o1//mzS0GWuMDgD0zTFemPXSgxC4fWkmvBdCtonTjfdTr
         eKHJJmGdw4wpg75OA9x9VH2Tqw4W1QVDryyCcsoTEGEpeAIQ/8Avcj4biERG/T5YNA+5
         fWng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796390561; x=1796995361;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+DQy4zHk9hkQsjKpbOPgm+4LJMhT7+iSwsJ/p/a2HZk=;
        b=MESSHp1a4clKepn3I3Ix/pR6DM31vakEUSqJNVHKAIl7WGM1w9a7XqXmsw+Y+a07hp
         yrFI2Hgp3FXEppCb5pO0YE4Go29IrsGnFssxq+5Ij+21jOMO9CvczomVTK+mv1Ua8gAR
         j+nzwOdeq0agnmP0URCcYv6LhMQT/wrt7y4Cy5N1CHC1W2LxMggL8K7dfKRjw5ZMPS2Q
         HOGL+OZACecbCoGEoZPrvS5mFE6jq5a1pZdW6IUFTmrMZW//YegrDW13dTyPwNV/G2Cj
         sRoBNEd1JWE5UGY9e9VLqQRFLm0tYn5A3NaZJ2D1xujBLLJ7D3YEcw+7PKJlgrZ8lW6h
         VJmw==
X-Forwarded-Encrypted: i=1; AL+hErGmJ4QPLr1Y+sVx3cQYulx5G94t9hcm2LtVbA6VJ+FSFcAEYwJZuQrT6zC1i+sbo1x1ovM=@lists.linux.dev
X-Gm-Message-State: AB4q+uFRm6wGMPk0HgArdrz1BnHImTHcNireRkn0kVRHq9aBxatnaJwh
	uSt6XZ5fyr1uA6GtGSrRtnxmpgbjw527AgHA7nYHrx00eBuhPUNpCNM=
X-Gm-Gg: AZFdTZeoMnMj4tC3znyfH++OoSMLnrMMRMRY3RrVRKWyjE5YIUTsoXSaP2Gc/j3pv7K
	QZjNmakCa/B5G3uSbqWlO+X3shsyG+T90yNIc/Hzz9g6XiSxsf0FlySgBiLx8DjwKCsBs6VPH4t
	8q7g0apCu5co5D1s6BSJUJjuUtqxuv9VuChH1h2XbKkBTil5v2IQK3nowtriv3xDIU09RHDufyv
	4E88B0SJmxqhx/bQXT6kFagR503zg2kthUu9h+qkGm7B2FAExDkiQF+T3UvCBbavECQip3ETl45
	WNEl4pVzFKSAmeYD/odOTc9zqPfiUzg5LBdgLjhRm/JqXDQc1ALvrrpMzPnessSQMxDDDczjQII
	1iDsY4svPN69hu2e/21VFd9caJrtaf4aHG/I24sv15BrF1UYy/x+GBVNfZzW54Rk1gGy+BXshJT
	63/kAbTvoKsfl6PId8yhRzsX13OEhuXB7WkvxvH+Wnsa0N/qo46oFLxAFIdblQZ5Ooea/KLwdQz
	yD8fuczXXuWwpupGEvuN1tyssi94zZCnulExg434erBmap5o/9pmF9+fEI0s8BCvTnrv/ODyvbr
	Ek6DJIS8fMgZoHuW/wB6iTtSmAAdFNwafKtfhbOlMZiN/J6lougaLQxJeIVAtg==
X-Received: by 2002:a05:7300:4312:b0:382:2ae3:b1d0 with SMTP id 5a478bee46e88-38742d574b9mr7045174eec.13.1796390560687;
        Fri, 04 Dec 2026 05:22:40 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([27.60.19.167])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e1c55sm7152700eec.16.2026.12.04.05.22.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:22:40 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: 
Cc: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>,
	Aditya Garg <aditya.garg@linux.dev>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>,
	Neal Gompa <neal@gompa.dev>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Sebastian Reichel <sre@kernel.org>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	linux-kernel@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-leds@vger.kernel.org,
	mfd@lists.linux.dev,
	platform-driver-x86@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	keyrings@vger.kernel.org,
	linux-security-module@vger.kernel.org
Subject: [PATCH 09/14] treewide: disable other rtc's in t2 macs
Date: Fri,  4 Dec 2026 08:12:49 -0500
Message-ID: <20261204131619.5059-10-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261204131619.5059-1-atharvatiwarilinuxdev@gmail.com>
References: <20261204131619.5059-1-atharvatiwarilinuxdev@gmail.com>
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

The CMOS RTC and the ACPI TAD clock don't work correctly on
T2 Macs. When macsmc-rtc is enabled, turn them off on these
machines so macsmc-rtc is the only clock.

Apple also uses RTC to update NTP instead of wallclock so we
do that also.

Tested-by: Aditya Garg <aditya.garg@linux.dev>
Signed-off-by: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
---
 arch/x86/kernel/rtc.c   | 5 +++++
 drivers/acpi/acpi_tad.c | 5 +++++
 drivers/rtc/rtc-cmos.c  | 5 +++++
 3 files changed, 15 insertions(+)

diff --git a/arch/x86/kernel/rtc.c b/arch/x86/kernel/rtc.c
index 314b062a1..90f24e6ce 100644
--- a/arch/x86/kernel/rtc.c
+++ b/arch/x86/kernel/rtc.c
@@ -3,6 +3,7 @@
  * RTC related functions
  */
 #include <linux/acpi.h>
+#include <linux/platform_data/x86/apple.h>
 #include <linux/platform_device.h>
 #include <linux/mc146818rtc.h>
 #include <linux/export.h>
@@ -101,6 +102,10 @@ EXPORT_SYMBOL(rtc_cmos_write);
 
 int update_persistent_clock64(struct timespec64 now)
 {
+	if (IS_ENABLED(CONFIG_MACSMC_ACPI) &&
+			IS_ENABLED(CONFIG_RTC_DRV_MACSMC) && has_apple_t2_chip)
+		return -ENODEV;
+
 	return x86_platform.set_wallclock(&now);
 }
 
diff --git a/drivers/acpi/acpi_tad.c b/drivers/acpi/acpi_tad.c
index 45459a4ca..a13716451 100644
--- a/drivers/acpi/acpi_tad.c
+++ b/drivers/acpi/acpi_tad.c
@@ -28,6 +28,7 @@
 #include <linux/ktime.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
+#include <linux/platform_data/x86/apple.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
 #include <linux/rtc.h>
@@ -845,6 +846,10 @@ static int acpi_tad_probe(struct platform_device *pdev)
 		return -ENODEV;
 	}
 
+	if (IS_ENABLED(CONFIG_MACSMC_ACPI) &&
+			IS_ENABLED(CONFIG_RTC_DRV_MACSMC) && has_apple_t2_chip)
+		caps &= ~ACPI_TAD_RT;
+
 	if (!acpi_has_method(handle, "_PRW")) {
 		dev_info(dev, "Missing _PRW\n");
 		caps &= ~(ACPI_TAD_AC_WAKE | ACPI_TAD_DC_WAKE);
diff --git a/drivers/rtc/rtc-cmos.c b/drivers/rtc/rtc-cmos.c
index fa04ece15..f930a36d0 100644
--- a/drivers/rtc/rtc-cmos.c
+++ b/drivers/rtc/rtc-cmos.c
@@ -33,6 +33,7 @@
 #include <linux/init.h>
 #include <linux/interrupt.h>
 #include <linux/spinlock.h>
+#include <linux/platform_data/x86/apple.h>
 #include <linux/platform_device.h>
 #include <linux/log2.h>
 #include <linux/pm.h>
@@ -944,6 +945,10 @@ cmos_do_probe(struct device *dev, struct resource *ports, int rtc_irq)
 		.priv = &cmos_rtc,
 	};
 
+	if (IS_ENABLED(CONFIG_MACSMC_ACPI) &&
+			IS_ENABLED(CONFIG_RTC_DRV_MACSMC) && has_apple_t2_chip)
+		return -ENODEV;
+
 	/* there can be only one ... */
 	if (cmos_rtc.dev)
 		return -EBUSY;
-- 
2.55.0

