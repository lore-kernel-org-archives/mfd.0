Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797080000;
	b=RqJa2DAZrDwDY64l7iW7cm2nCm7JwONLe9+PcX28WjeZjqHvt3plhXkxMgndrBMjngVG
	 GxsZ2YEPok9iTmat5csbMtyCLrQQNvA52w2IubgZahQtfqJ6dJIeAg+Q4QTA3HmomdcAd
	 4uohu6JghvtasWjw4B9fLjRFaI1tNhTPR9DESxZXresGARM6UEEnvje4Bj/bIMNFG6lwu
	 yNh7lNYr7b7y9La6OHrAI6TOGJyPvdpJA1xOyWwGqFYKY0wBW3eYgmXVZr4I0qQVuSK7L
	 JgzZ2v+LKIzUiw3lueYizTKEDa2tD7yoj4xoriqevOrJaogoAhbEqXCBI4GU0xQNnzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797080000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hvTKPpnWQ5l+/WKdWrLklfPDgniacz+rL3/9CsirSdg=;
	b=IKfx+XqZV6vdqedW7C47qzkRw56SmaRcXg4eMnIMkhMkMmGxZlZC1ZfHqX5QG6R6wyIc
	 nt01Q/1wbE73XjnXW78f1pJcW6y/bW3hD5pEC2HiMITnMv0EUnw2E19xupmgnRNvE4ZAX
	 lVDDxT9dek3BB+jkYJpre2Wwr+srWk7yESVGf3hzcaZLJc2ZrDLRHTXJDNZzavye3nSCh
	 B8R+RXLtC+3sv9vtlbrwMDpw8NaXrCYPfaTdn6dogBUFx1jIwW9QCje+sgcfB7Dl9/7uo
	 XQpLJ/5/lC6qf/fBXcFcRWtBUUtHENis/DKEwYeQmcI8gWJelQM9YiBgk1B7xlIrVAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jXkbgghJ;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB7AA606A339
	for <mfd@lists.linux.dev>; Sat, 12 Dec 2026 12:53:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB7AA606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jXkbgghJ
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b167ffd132so2983256a12.1
        for <mfd@lists.linux.dev>; Sat, 12 Dec 2026 04:53:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797079998; x=1797684798; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hvTKPpnWQ5l+/WKdWrLklfPDgniacz+rL3/9CsirSdg=;
        b=jXkbgghJ5Y0FR5FxsnBhx3AUc9OuPDhsXKg9IpzTEyei36lkQe7rhl13o+iB2riY63
         lQpzyyyCMzz5GOn6r6ZyuW0jZEKuv2PqXtwmo+jzL0JmydwD5FX1lkc1E3qRPH5fSUdR
         StQaI7fM0cU+miPNGixxvTCLT3Hk9Hhc99MqfXgZBKusfhp5WEccrxxXST3IngI54CKS
         6aW6houQM+3pfGCusa1WiizJGgol8LT67+JNXF4Z6BsvTU3oxgNHzsNTRYXrNvuxtK1W
         1j92+ntyis+89K4bz4Tp18ghdd8m/MfiFcMzCoAQUMdqV/Jk324USd6YmwRtHoI2r9Lp
         dvGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797079998; x=1797684798;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hvTKPpnWQ5l+/WKdWrLklfPDgniacz+rL3/9CsirSdg=;
        b=gDlmh5afBKVAK69eQc+4XDABzCDb/5vITIBXXBOUtcoMP6OkpZmx6bRkl27hMWqmnd
         bgRCWWY2emUVrQedrLfUzZnbiE4+eIB3/rO7IuD75p1vFZuIOkWCQ9LilTTCLxztXegn
         j0qSuM/aIeBxgxT4T75Q5pI5FNOntAUuJ0NxGXePU4Tek/5BTTJR+XJIo80e45ajrxkq
         j3FxNO8bn+C9kwHQB59WjB4f3HPGOcDZNJJs4+M3JMIrRTJOl6XHPrKEKfd9eOoekje1
         yeflLy1ban5u18ghljceQaeVtzuln9ezDr3juv9cBIOJB46uNt6RmswBR39vz1kaYvwa
         g6bg==
X-Forwarded-Encrypted: i=1; AL+hErHChPKR+D0vn1PEtN+0nJCp1h/GUPhueZ1+1fdWzTREvRTqIduHzagTXxwCr/cyVN1a8Ms=@lists.linux.dev
X-Gm-Message-State: AB4q+uFVWSgO+6Ipwwpyn/f5B99+3WFLAGTm4v1nt2Id4J5VZVtACnxz
	IdPT0BxPWeFc/bimMbkZuMOrwbCoaLmlkocKqLN1sKcy5K9lh232lHHt
X-Gm-Gg: AZFdTZddfMPNoZhHrPlw5tlQFZBxxIomc/OlNpYjpkW73J0yD7jbzLFZTCPELnOoj7P
	3DR+6KFkIUaNPYXVTHYJoUDKPVpBipdiieuCFr79JAk6mWpEoki5BhnHBco8lUQ1plqx0VRUzo4
	7+CTQVYd8HkPiiAooyDUwSAdIf7+LXZW9xrxf+WneB1Xh0kwHYEX0Zrp1fWCRQ4RfUmxQGa08oS
	xvm/0XG8U8Wr0F0kZpJj6T9iYHqO4SQrZLA5e3mcSfs1PQ2+JLh38OTsW5fiNPhJYDzk2WZcRiM
	f6r1jYU56eC2epwZYWFxo/tETJLYXLSg3PEXI6mMxcukuuJH92Xq+sg+f+D03ZkZrFeu79/CzMj
	Walz5A+RJYkgOYH6+BRZqHLnZfkfEnBYg0xjjtT/XjAA8IJheQW76xi6Xfpbkp6W4aJwmrRXITR
	tLyoCZKwSJpzMqA2WAkTJvX3793R7KEjgCUtWT/06Y0L/fDozxJvB568YT47t1yfylXimlt6tbl
	sC1VCNf7v/atGrcZ+Y5Akng+9Il1Zsz8ufdnH/EGzkXElCvZSDMCl0dIKGSTIb06yg51SCtXN0+
	aIzJLML9L7udPFP63SCFL9ii/Lk=
X-Received: by 2002:a05:6402:c743:b0:6ba:201b:ca31 with SMTP id 4fb4d7f45d1cf-6c368877fe5mr770956a12.6.1797079998184;
        Sat, 12 Dec 2026 04:53:18 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40acb9de7sm106300a12.4.2026.12.12.04.53.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:53:17 -0800 (PST)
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
Subject: [PATCH v4 1/3] dt-bindings: arm: bcmbca: Add ASUS RT-AX56U
Date: Sat, 12 Dec 2026 13:53:09 +0100
Message-ID: <20261212125311.1494299-2-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212125311.1494299-1-wafgo01@gmail.com>
References: <20261212125311.1494299-1-wafgo01@gmail.com>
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

RT-AX56U is based on BCM6755 from the BCM47622 family. Add it to the
BCM47622 entry and allow brcm,bcm6755 as SoC compatible there.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml b/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
index 354bb1420cdd..62f0ca8e1775 100644
--- a/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
+++ b/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
@@ -25,8 +25,11 @@ properties:
       - description: BCM47622 based boards
         items:
           - enum:
+              - asus,rt-ax56u
               - brcm,bcm947622
-          - const: brcm,bcm47622
+          - enum:
+              - brcm,bcm6755
+              - brcm,bcm47622
           - const: brcm,bcmbca
 
       - description: BCM4906 based boards
-- 
2.56.1

