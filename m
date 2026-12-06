Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796585736;
	b=37NovdlDmPjMEX9DRk86o8gIWJgz63V/HTNzDgL8PqWjLcd7638yBtrstfXEmy9aZads
	 RG1QqHnoMmUFeXzVddEHGNbqRosVO9lHpG61CvXw7i73UvmB7Yll9kDMaZGszaGPuIA5B
	 Nz18UVe+lHxvVmpviXAW1l42cIPKCiOZWVdXM18fsP/LVkkbzMbiuj9Bfj1Mllg+tBh0L
	 hmDhLoRSiBiZ1xATMN9AOz0jHkA2bDxA4dKajICo/nGdm5tfWrx0LdwaLpnXjXjUADBp5
	 MiN4G6lk33OeMzYYJ71cPwKpPU+vyAU4JEBmAsDIRoKb1zh361XFNeQ0zExgQ3ADz0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/qi5oJXoaK3qGqiZmqktoKff7or5vshMLpDNcgDqj1M=;
	b=t0VG2p7Ocn3jDCgGw1IoNC1D8WL1Dc8UCFEctJs5pGxIiAmtiGfm3prBxMdDA2ZjR67F
	 4/Qtt2+WjsI8zYY5UqGrnF7/7K49QkkueBiDVv2agwMPCcLrmPfSPZntQqXI16IbZsHjh
	 HrUA9/UV2QkPOfegAqEIrSW847tL5R4PceCoBdJlsdCiJRzo3cZmYQfX9W0sFk9YWVKD8
	 cvAu3F+uZ7rRKrKkMft0uwM0dqHeMwGVoNJ0AfLHaNJhtB+EJ+IcqRGu3TCwywYvZiBS+
	 vo9n7J2E2BqaW3SsctHA5tMioH9I4HihMzU/7sNZk+IcPzkvUK6YnT/lkwSQghO7Bvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0wgtBatJ;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0912D606A337
	for <mfd@lists.linux.dev>; Sun,  6 Dec 2026 19:35:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0912D606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0wgtBatJ
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso23414965e9.1
        for <mfd@lists.linux.dev>; Sun, 06 Dec 2026 11:35:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796585734; x=1797190534; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/qi5oJXoaK3qGqiZmqktoKff7or5vshMLpDNcgDqj1M=;
        b=0wgtBatJF9PmGrIFqJzUo7mp4/6yszauUgKQVBiobizeyoD4s/81leYZF6L9VugZWR
         qUPP73MTaFtGjU7Pbnc00lHEfr2KcxiOCFDoXMElS4/+mqiRYM8kKXq3GZrWgDyj/Odu
         QkJhCVggtE7ntmrz7R0lc0u56dtg95W6yOHWxLRnq/Hk+yFF2PC4Q1DC4H2EEy+xAGB8
         hNy3iSST/a09/hZvYakWESGCESGYw11d5bew7JBKH59y4NjCsjIkWOlnByxDrxFLtwQF
         rYlX4UeRSoBK4WXl3riik75tSEfCKXK/GHRPPDlq53klJTQbgf7uFZq0XN+jY98Zsrwr
         kSEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796585734; x=1797190534;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/qi5oJXoaK3qGqiZmqktoKff7or5vshMLpDNcgDqj1M=;
        b=bH+fu9WNu1FqiZksqO/U/opVr47whBCE3jRB7m1cNukRZKbcMt0kQRuOgg0Z2txWtk
         4TGKoVITlFyvRVXDWBKoqop2TbO+SRkMDiyoLamfsWknDQoEKQvstrPAM/FWU+eOHlQu
         VZ1D40xGAO1+10T535jUmyC66llojdrRgqwNe/1MePEYWxkgA0tjYvxpjUUjX4SP8Y+J
         vXFoo1aSnvKO4Z4O5OmqhjmMSkh+33ilsc5hbrSBTmzNAxK0Z7t2ai3UJ5b1jjfhDnMh
         psoLDACI2ekQuA1B9bQt88wfsDM4VetMYzAcPTjWNb6ienKXAtLvt+KTzKsQIz/N2u7m
         wphQ==
X-Forwarded-Encrypted: i=1; AL+hErEWKlvfLLC+8rFK8scLn7I9pb/pLr5ibL6frrL06m9Be3vG14io9/lyDN+zqes6+EGnGtQ=@lists.linux.dev
X-Gm-Message-State: APuU4Z+H2nv3K73AOszZZVVIMfrF3jv5QyF6ZsEjDDXd32LdZAhGDCVK
	6SKrW5oBYaoKCpk+7+5L0djQrzbxlUQTlD7YiJOz2gZP0jrzbOjKZitz
X-Gm-Gg: AZFdTZd0YunaF9et8HtHW6lys52pP47kOIF3oue/ElpHybUzlh2FXWPF2wmMUhiYsG6
	EuzVg7XiZD+kV4Ni3zD0ACGEzr3DK7Z94kbzMhEIucgYM02TPLetK9BvpDzXh+jkLL6knwK1kmk
	wbaA/NGbkGrHzyIKD5BQKDP6cFKE2bTrRhAPydcSZqURi4xK9PngcVxWBgtaVu41zARe6xnyKnn
	s3ea2cMi+G/6Q0BGspP2O+nkvHzuxdOoHIcK9mCYXyV1KXo31YWnex1XR2DoWj19om9EcCrxWDd
	lnPliHDHqiRueVwKhTxzT8EiVKkMxkOvhwUsN7p3Akg9MpwqBTJkZteiyd7fJuERGMRc1dXJTmw
	a4sRIUFKH7QYrc6OWRLskJr3bCksdLfU+VzMji7erMQ7rACu+R+jBZVG9nd+1P+57aZRLJ71/hP
	8lCsHIZ0x5ixMPit2Kdzwx+ZwWr0UZv6cftQFlJnyUQXZUVXJ5N2aYqVI3tnRgMhM1GYRfioQwT
	TF/9QLiiaspLo5N0q6MrtDThlmjNHGv0eDhc39OLF5xJIGn8RcQM0zcHYVmfMtIYqE4AD4qqR6M
	UEPB2bcVKzHUF6RP+KiaL2F33Q==
X-Received: by 2002:a05:600c:4f47:b0:4a8:cb23:f71b with SMTP id 5b1f17b1804b1-4bbeb89d91amr172983005e9.18.1796585734369;
        Sun, 06 Dec 2026 11:35:34 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm18612109f8f.34.2026.12.06.11.35.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 11:35:34 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: Linus Walleij <linusw@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH v2 1/4] dt-bindings: mfd: brcm,twd: Add BCM47622
Date: Sun,  6 Dec 2026 20:35:25 +0100
Message-ID: <20261206193528.136838-2-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206193528.136838-1-wafgo01@gmail.com>
References: <20261206193528.136838-1-wafgo01@gmail.com>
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

BCM47622 has the same timer/watchdog block as BCM4908 but a larger
register window (0x100 instead of 0x4c), so it cannot fall back to
brcm,bcm4908-twd.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 Documentation/devicetree/bindings/mfd/brcm,twd.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/mfd/brcm,twd.yaml b/Documentation/devicetree/bindings/mfd/brcm,twd.yaml
index e5136a37b0a3..793b1949d41f 100644
--- a/Documentation/devicetree/bindings/mfd/brcm,twd.yaml
+++ b/Documentation/devicetree/bindings/mfd/brcm,twd.yaml
@@ -19,6 +19,7 @@ properties:
   compatible:
     items:
       - enum:
+          - brcm,bcm47622-twd
           - brcm,bcm4908-twd
           - brcm,bcm7038-twd
       - const: simple-mfd
@@ -35,6 +36,9 @@ properties:
   "#size-cells":
     const: 1
 
+  reboot:
+    $ref: /schemas/power/reset/syscon-reboot.yaml
+
 patternProperties:
   '^timer@[a-f0-9]+$':
     $ref: /schemas/timer/brcm,bcmbca-timer.yaml
-- 
2.56.1

