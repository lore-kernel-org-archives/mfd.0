Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796390619;
	b=dWjRYtnhBLf04gXKPykTtGQ3VA8hsKpHp/Rjt27OPElO66EsXHi2/gzR/Zjzyz7cerP9
	 VcFTt/iEps4Cy5gNehljAm2g2jgJ7OhVXjYaxht/7B25esKWdT8rBoCxQmt8gyydp8BHL
	 oJQnFGJKFEjuBcAp8u4egT33/o45cpYN83CUXbCpPjw66XSuK9n0Wf8G4VQfWmK7YH5+V
	 d/BXoVHMgMCHOUYA1v7Bx94+2LhbyjI7n64ijdXnM5kZaQzbaZjkUpSgwFQEU5CnZyff7
	 EC8bMrsa5wnz+WYotxCygkX5qo26pUB+wTebMEdMr4Y4WhkeAMbQNVCGl3NMEBDur2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390619;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IkeFCtwnfhNM5EymTuVBGG3a/MDf9STnKLA05cZaRqM=;
	b=pgQ4IZUMnKpWTsO/PQKLXQSRvDSQNraxXW75CL6ZOaX2Idf2+RXx62fLbM8XyhOUnxSY
	 ZQUf05GwXsmA7YO2AVxTUImEt/pBoaioYY6i+O5ZL0EKfEKemBuPGsIol887lC4IiZ4XE
	 /UJbqjvX7NmGXTKClxqF0RAOToYFD49627eYDEmN7UY0WqB2lJwbIPoQ2F4moEYmBG4MN
	 PSHrYc7qZ7olFQfYhiRS+yUbPzLDa9t67BTzB7UKERNUK6txQrXWlaX3U/sGEovz+yTq2
	 utSq/lj84HxyN1IBA1eJ3BZnL+GxVZCzY774pTWBQmUmbwQXxIk0p68YHQuVIz9fWog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GnqyEAAu;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F487606A322
	for <mfd@lists.linux.dev>; Fri,  4 Dec 2026 13:23:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F487606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GnqyEAAu
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38190551625so948451eec.1
        for <mfd@lists.linux.dev>; Fri, 04 Dec 2026 05:23:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796390618; x=1796995418; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IkeFCtwnfhNM5EymTuVBGG3a/MDf9STnKLA05cZaRqM=;
        b=GnqyEAAuhKn54tn8Rq8y7IzgCF8zVTU01QbwAvnlY/edIvez38NoojF5O9YoJK2vVA
         KXFEONoHdDlV2iZC/08NhD4qfQnDOKpLWNbzAafgtMHUuYPDm32YEzmoLmUl5tFQX1As
         LZN9gFbU8Q5hFSCZrGxJsLWJXt5s3XABKP+nMSNdLI/39Z2yVsgKSl7DruobL+gr7jw/
         rQba4NcK4IB7z6lXjav11PJVqjT3QA6Qf+SjNtesBgkfXGQM2JE6bnN/gyhmAMtBmxOY
         ZFVMsFG9IEiQ4JCTBg95YT46iXYoGvvTErmcWZaOLfzPFjDndU+9FK7OKarQ41Tlp51i
         v0fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796390618; x=1796995418;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IkeFCtwnfhNM5EymTuVBGG3a/MDf9STnKLA05cZaRqM=;
        b=Dt8kJFLpdeFMvYcdAFVxjht7VSfLt3HDiJtic1wx96a4nLMXo3S5fGHLMVQ6S4B9Bh
         oDeSgrh66RR044EIbCUTU/N3yyPGQXrbqhUtIDXZU7Iv5rB6iVwNv8qWVJPIGuRyYOkp
         9bh7oxPNG1k58zF0OaVIj1zQTij1FPS5qVqAV7HcAZQ87mnt58xLccJtik7AgylvWa2m
         7HNIJU4e6BQHo3Ji3THkmarD5YiIV9uLBwLCFqHv9j/+Ljo3FNxqTQ0bXP0gvh5MIEAG
         1+fDzTYYIQDe9KlDIzV2zDXMmmTVSQiMuJjakhRKwt2huAAGFvLP1l+pjKxi6wildKun
         nhTQ==
X-Forwarded-Encrypted: i=1; AL+hErHlfdq9nxmwsw2NFHPV0n9USYSG+JkZ2s8RVm8in4A/JorM1mJe1/BEI2HUrcHlVzv7ljU=@lists.linux.dev
X-Gm-Message-State: AB4q+uG19zQ8E4KlXIHpdjbB8gF93jGS8LLz7Q6O5NOyFUhaIgQvnWSy
	/u0cE5D2QAKBnpI9pOtuGg7U2eUU8m/PDvGQ+06clCZzHELXuRPvxDM=
X-Gm-Gg: AZFdTZfCerL3hEsIRWQvLSIqRHbulj3o1HVkPJaQDXZIkk4wpo0i1SOWpZ677F1NYbb
	R4Vlbb0CPuaacrar/bQ4OOaCtKeeQlkbS8RXpZ4Y+rM00v4cUtvkMWhkN5Ub7R0+wXClQGlh0TF
	HEaZdHRkGR+LK815TduW8nbndOk6Qu02I2xZ8FrkEcf95Z4PFJ+oPkfKuLoYD37J2kz/k1uAonm
	KfMrwdh9MOgv2VuDcN12NTmagHWfpyq7wbyBaDOEHLYHHIP+W4o3CGBuUe2+RHjjnGcakgCCdC9
	RDZPiOFzqGqHMabwnhkassJWaWaCq0To8S36//KM5EN8E7OfS/inA8c1+6ZDirM0jIwUe+yMHEW
	QcDc9xJNfGAiPGfrhEvtSBTNRqLMgURGY32s0gS5Rrtl5oTvYzjvwuCKqmA0XpxeCbheYgdjl/e
	g5szR0xPSJY/6R8HHWG48Zk4O/YwgucwIIbbWXTGDkrQwjPc55STHPMN7MSE0woKH5p5r3mnBoO
	efIxo76wEJFs6EJg6RclvUiHlXnv+1pU5MDl5iDcAzGkgY3rN4ihZ46jSNAr1TdYb8PNGm5Bj5j
	X3zHJ++cjf5bwwSFEPV0yds28juhCH8Uku+yIA36dKxMzGIv32NOBX2s7O6DjQ==
X-Received: by 2002:a05:7300:6d2c:b0:386:aff0:6109 with SMTP id 5a478bee46e88-38751fe24b0mr2770245eec.2.1796390618185;
        Fri, 04 Dec 2026 05:23:38 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([27.60.19.167])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e1c55sm7152700eec.16.2026.12.04.05.23.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:23:37 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: 
Cc: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>,
	Ihor Odainyi <pv4k@odayny.com>,
	Antoine Sidem <sidemantoine@gmail.com>,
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
Subject: [PATCH 11/14] acpi: disable battery and adapter for x86 apple machines
Date: Fri,  4 Dec 2026 08:12:51 -0500
Message-ID: <20261204131619.5059-12-atharvatiwarilinuxdev@gmail.com>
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

When macsmc-power is enabled on an Intel Mac, skip acpi-sbs
and the ACPI battery and adapter drivers, since macsmc-power
now provides them. This avoids duplicate devices.

Tested-by: Ihor Odainyi <pv4k@odayny.com>
Tested-by: Antoine Sidem <sidemantoine@gmail.com>
Tested-by: Aditya Garg <aditya.garg@linux.dev>
Signed-off-by: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
---
 drivers/acpi/sbs.c       | 5 ++++-
 drivers/acpi/x86/utils.c | 5 +++++
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/acpi/sbs.c b/drivers/acpi/sbs.c
index f10bbf13c..368bcae72 100644
--- a/drivers/acpi/sbs.c
+++ b/drivers/acpi/sbs.c
@@ -634,6 +634,10 @@ static int acpi_sbs_probe(struct platform_device *pdev)
 	int result = 0;
 	int id;
 
+	if (IS_ENABLED(CONFIG_MACSMC_ACPI) &&
+			IS_ENABLED(CONFIG_MACSMC_POWER) && x86_apple_machine)
+		return -ENODEV;
+
 	device = ACPI_COMPANION(&pdev->dev);
 	if (!device)
 		return -ENODEV;
@@ -664,7 +668,6 @@ static int acpi_sbs_probe(struct platform_device *pdev)
 					acpi_battery_add(sbs, id);
 		}
 	}
-
 	if (!sbs->manager_present)
 		acpi_battery_add(sbs, 0);
 
diff --git a/drivers/acpi/x86/utils.c b/drivers/acpi/x86/utils.c
index 418951639..2c54c0f67 100644
--- a/drivers/acpi/x86/utils.c
+++ b/drivers/acpi/x86/utils.c
@@ -14,6 +14,7 @@
 #include <linux/dmi.h>
 #include <linux/pci.h>
 #include <linux/platform_device.h>
+#include <linux/platform_data/x86/apple.h>
 #include <asm/cpu_device_id.h>
 #include <asm/intel-family.h>
 #include "../internal.h"
@@ -608,6 +609,10 @@ bool acpi_quirk_skip_acpi_ac_and_battery(void)
 	long quirks = 0;
 	int i;
 
+	if (IS_ENABLED(CONFIG_MACSMC_ACPI) &&
+			IS_ENABLED(CONFIG_MACSMC_POWER) && x86_apple_machine)
+		return true;
+
 	dmi_id = dmi_first_match(acpi_quirk_skip_dmi_ids);
 	if (dmi_id)
 		quirks = (unsigned long)dmi_id->driver_data;
-- 
2.55.0

