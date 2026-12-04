Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397063;
	b=VKq1ZWJt+KoQj3grX5pqge+3kZECaqJ3xxfsPm63+SSVvX6WEN9NiIfIIBgIm3mrcSTH
	 zcRCMuRLjkZ5IQ4Yfd1xNbwvrNXmwEwGnxCj+vSO5VwKVNQTdit65iDB/7P5BNCLU6tkS
	 HKzdTS9KBGQ6g2TOcuH9sPDzSI8l+BslfeUaIb/921JiPZBcu9ZOS5XtH03X8odaYn0Qb
	 PbhTh14wzaWJssVEmuX/rOOXumj4xgP9Ra0IYG0RL5A5xC3vAwk0zJlT+voDBqqoZ4r/r
	 lj6Jk8Ws6FF0rzwry4Jeiu7ppRy5kSY9am4Cgwxjvayw54Fyb4J20gKUD6OS9ItSCNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397063;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3c8ThEP1j5y+/BVuWYUmIX/ZLEECBDruBfVhom42TkY=;
	b=giQ5OC8ukgZm3HGi5yZ3LTPDzmueU8spbFQaJ6/tnSKZuRgVNiMf1YCVVIdkTDf7nG3l
	 QvYHaKQv02kduyPBtkEliTJvpZXMlO7gZNnUXoQGTMvc1WgWctw5oMmc4A8qe8EMGKVri
	 sllC8mfVm7WcvDRHu3KxHNmsfL3x7eczat79qzaMx/rikWFtJq4XK1hQS7ztu/ZGAaV4x
	 8bn4MOQxtAlP+Q9Sq7zNlaME1f3fKTM3250L4WNTv5AhomagCixqa9ykRpbT0CvtX+K/m
	 RBuLuQEOkDsbiUtH/vWW0AHgSzLuH4z0DdUxZDjwj6u120weQ4X1buKflIKCt/MQrPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=crINqFlv;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60F86606A686
	for <mfd@lists.linux.dev>; Fri,  4 Dec 2026 15:11:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60F86606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=crINqFlv
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c525b413cceso181541566b.1
        for <mfd@lists.linux.dev>; Fri, 04 Dec 2026 07:11:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796397062; x=1797001862; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3c8ThEP1j5y+/BVuWYUmIX/ZLEECBDruBfVhom42TkY=;
        b=crINqFlvUnU9C9emF0esXlbdqdqbs447e0YeWU0MAtxt6roKazm0HJU0CcqR3bJfWa
         3GVOiSEgj7IEbj6kI0VF5Z9nLLkqXLdF+vDPigNA5VEifrd9UAhbxgWmEGGJj8CMEnho
         4p0qrgh2vMS5w7snh7xdx/d7NXvyM3WPRkgQY4TQCWgFBW0n+0kmMBCvw1Tfv2gZPUMx
         Jm7VOlzRUefOn4ySs6kbqLQ3XU3yf4HzG8eXG39g4BlIt9FeMlg/7X08BGpXuiVcNVul
         sJz/Z+cT/YAopJi/I2bjy0tkh9OXDSxUMZDVVN3p7gzzEeXWze32ey8vd+6kTqA9s4F8
         NDnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796397062; x=1797001862;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3c8ThEP1j5y+/BVuWYUmIX/ZLEECBDruBfVhom42TkY=;
        b=bLPvbHC8d+9H9DAc98D4Tc2LizFNbZS1Qnm7lOqXM1d20/9M9O2EGBnooFUapCajTd
         bt0mH5z3sewVVPylqL4Ly2TT8hNJAezbtPDULAJ+0RCS5v9C+yYyRo6ihx0oek6eJK5p
         jA+hBnjoj+j9ojlvhUxQ9eSCYRNlueEawfXrzjfIPMeIEYVJXMABcM7GSVIol2l/IQXh
         P0r+Tu/F3UCq041zvfNy1R05zZaKv5BbkAfS02N2CxyVD+z38yoXXsr2u4LxO5NwpoB7
         MGMntPrLrJfirO7FkJhQ9i0iNZH+ygs1q4QEHe5+pDN3PIK/OUEc7Ndy/KxtopYZr9Bi
         eAAw==
X-Forwarded-Encrypted: i=1; AL+hErFiumSGJ2VUm/OJosk50SJZTZF2jfyj3BaneLtu3CuNUvtGBmVVXafACAA0YTud7lGS98k=@lists.linux.dev
X-Gm-Message-State: APuU4Z9jq+/8EDf+0vqNEzLcdz800vA2LgHNdfbDGpkR4/HdSx6sYXWw
	ZkuFyDK2B/hGVgk6ZXetBbXvRvm83Ob+DG3XNvfblfQl8r3g4qI1Z2Uy
X-Gm-Gg: AZFdTZflW+QhO8rvEAFzs+QcTENkBYJcHVO2ElnWjqyv8j4WXATjlxXpGZI/xqxqCsB
	acL9U9v40ITvsmxoK5YNiQ6Arb/4nFeKU1qR2Q8dLFWGdf3YzYmFvlsNmMdMvAChnTVUzPgZaVu
	qrI85Tb8S4e/J2uQtwHjveK9wNwdCt8nVDFeoSXDXwCa8QDEYc9KzzutyORWR9SCbGUtRzNh065
	j8yDgvsCItMMy+YvtSMabkUSKF+cOkLkBdy0vfFqISt+Tt8RHjml9wdWkSp4DKyxPsaLRUy0iTu
	G+v+FFhPIXoinIoh1kFFTsWJSM2rwxPX6xzjHNbqJFRPTRl8bQ733L05BtxdmyhwnE6HHkFfHAs
	LqK49vmQHnnWWPSJpjAG3TZvtYfV3omQnf+cYc4HyRGX1WLP8gkc7gzS81lhhft5fxUgubaObdt
	bKwnzm7rOXHiNCKTfQ3odgIpGDHn0Xof/2ynNXzkekNDITyeAYQFWGJjloonvvRUW4+EC0klFd/
	mXYXzXmvANV6gjIKv+K6gRZPAPXL8XSZw7jDQmgO7ESVILocCCK+6yI9YvrrVTUr34Q+PSMFiHL
	85GQSK1T3/NO0aMS89mSJhCXQcTn
X-Received: by 2002:a17:907:73c2:b0:c48:9228:bdcb with SMTP id a640c23a62f3a-c526200212emr173743566b.3.1796397061803;
        Fri, 04 Dec 2026 07:11:01 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:f785:7f17:f988:40ad])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3ffe1bsm128070866b.50.2026.12.04.07.11.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:11:01 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: Rob Herring <robh@kernel.org>,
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
Subject: [RFC PATCH 3/6] dt-bindings: mfd: brcm,twd: Add BCM47622
Date: Fri,  4 Dec 2026 16:10:49 +0100
Message-ID: <20261204151052.393800-4-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204151052.393800-1-wafgo01@gmail.com>
References: <20261204151052.393800-1-wafgo01@gmail.com>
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

BCM47622 has the same timer/watchdog block as BCM4908.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 Documentation/devicetree/bindings/mfd/brcm,twd.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/mfd/brcm,twd.yaml b/Documentation/devicetree/bindings/mfd/brcm,twd.yaml
index e5136a37b..217f621fa 100644
--- a/Documentation/devicetree/bindings/mfd/brcm,twd.yaml
+++ b/Documentation/devicetree/bindings/mfd/brcm,twd.yaml
@@ -20,6 +20,7 @@ properties:
     items:
       - enum:
           - brcm,bcm4908-twd
+          - brcm,bcm47622-twd
           - brcm,bcm7038-twd
       - const: simple-mfd
       - const: syscon
-- 
2.56.1

