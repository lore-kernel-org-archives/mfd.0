Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796585740;
	b=Fr/YTlb6pKEogAcWTKGIMwTxd6GyIsdkJLvjGJbmtZO10ew1HvC7UyUAVBib2E6cAcDl
	 UmH7cnJetP5bJL7CYTceokSrMbn+h4FfsXEPh9CoxiGihUlkIUDYAnOpol/8u3a2QNS0A
	 NgxOL4qqfz7gbfFm62qdlFvxEXAOR/ZPNt4IAl74hsirGDltK7Mx5L+uuLtxT6DE0Lnvd
	 WtU/OPmMVioRa+prmSQzBSevrC6BMSUcDOKLDESpt3g142EvDk6bAjzreIkwcN268mNF1
	 z/QXf4fAbYMnkXC/7UfQf7kkDez6RQ9T9RR7GvU7E6fMTNOs/3SPTZQ6kXcMjsiGlLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585740;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xtuNWb5hPGJirwpOzC5/jJMIRjIixxz84I9DTUyGKj0=;
	b=rCa8LigNW4XcsqzWuKREmBnQ3Rzilv1JD5GWpW6s31X4UdW8a2slKHRhENZhvE9Wvn1C
	 q1nPSIP8+EmjkDs/MtqOxMFgS3Ic3QE3KZDMo2jtKBLY7vNi9tXDtf2YI3ofDIThuCXaK
	 tKSPrfjSrbKy8SRaYp1GzaTwDfmfmPvHRXn714Ttkn948jQLYDClznkDxmreCwBeiCmhx
	 iO1loUh0r9BLA4OrARl3UoUhBkbTFPquah45V6lVYwgE4+XvuqgXbPKfDHbdxFRoZ6EQQ
	 bCJG4hPnjj6HJ/5/W75WwNJ5SzHDdbYb1/d5TC4SPz03qkF5S+b8y2uHriplbBTSydA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=deohrywy;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B0D8606A682
	for <mfd@lists.linux.dev>; Sun,  6 Dec 2026 19:35:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B0D8606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=deohrywy
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso1071468f8f.2
        for <mfd@lists.linux.dev>; Sun, 06 Dec 2026 11:35:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796585738; x=1797190538; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xtuNWb5hPGJirwpOzC5/jJMIRjIixxz84I9DTUyGKj0=;
        b=deohrywyclL7E5TE+PRahqbOff3mMgn1XJUH/L02+9wX4g5NHK4sARUGpSqy2xez6Z
         Vohb/EVoxE4xVNI70Db2owrbw8nQ+pEi7L6v465uj9OJ1wsCE92T43ScTQf38eLF1+EJ
         VzHHHGu3voGTbYhO5DBgYVABBo7/j97VQ7NRGVyzyNaTkQAKfFtXjz2D91TpN3rLmGEx
         DGTBuT5I72HDVyVw8FtIHdOUa+UbuVeabHh9E/pzco0IQ44a4LNPYsUElSis8/Bbtm8K
         C4ay8ffIEEEn7tmJlyRDN0IcogbyTzw89PtOeDFYxFFlk9z6qA8+7xAP6pNRauCilmxe
         NKAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796585738; x=1797190538;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xtuNWb5hPGJirwpOzC5/jJMIRjIixxz84I9DTUyGKj0=;
        b=GZ6mBv4ObTh0dJ5+C7H4MBWMx4doAIao1pJWiQz31wwdrdUkbuU1YSWSWGBeixgMy1
         VPv4X5UBnoYgQTqIiXUGIbfIXhzyvyPzWNYn/bLoqDeGa2pAEC/4a1umz5RQxJ1PD5Ia
         cjIqt5tNG5BAO7FzTx2e4ZyBJwRvX/h1RyZD0g9BTMzXbn991P2+suY8NrBcFTyj9iYw
         bCnAQffcnxT3P2xbmTYSbW9chpuxRTPjLIr4DX4XoY3UtF09yIzvk2McppZeXRFi3p7V
         456Z5jMZGw6QDD6m0RkQjgHWlfF76EfqV0h2mqoL1TR/ygKIUDmA4lEtFLXrX5Yc7PR7
         ElhQ==
X-Forwarded-Encrypted: i=1; AL+hErHuPEQXcHMFPtRyBJHZXgvusherZgPm7gWt9UeH0dOO34paTD7yw5hx/0A2juh6AASVzn4=@lists.linux.dev
X-Gm-Message-State: AB4q+uGXRQwa+QG7E1Xpq90wHUjyAcqmQiQx+V7Je5xrvt0oqyAkAXCh
	+2zMSUa34HTE2JyV9TTcy6ElhzFQnG0GHNzItPQ3EYL2HjmzJecXCX6z
X-Gm-Gg: AZFdTZcQXrEADRg7vyo6PezrTT3gOqwa3eyFFFeBEcwSL8tGQv+G90bcFVO5Z1agrLs
	gqT27f5xcmtJZOzYjHIt2MQpc6QmY/tfTa5iY9z9p9h9G3p1mo5xvwmzP4ZN+9zZ///A5UJLI/h
	PbJoIEjie8OTjHoAcw5Ryuo2aL3rkmFx4jcHsVXbJfAbi47NlQ92YEqZRmOriJgYLA3cjyZB6n/
	u3Wt+GP9iYxUzdczWkOBGlqKJ5Au6oszjwE8MSW+ZIxHKqbxdxrU3RerEh39B2wtI4XLR+q9tdl
	9ZwMIL43+/24EhztT790EItEXROZ/XegdMDQyahoNvOI5DTmKvEYH9EAFUPZydl5/eI+UM1Q1w8
	JMCU7WJj0OhOFcod8Gv0LbgSY55vm1btMIN2PufGmtf2m5SOYI2Ailrs87LI4tbNq5dFgUHVB+o
	NUjMsT4+sFFnG0DOnQkj/iJ+r/DMdGCJqVuIeKNKHVFIpNjY/zOSWE7n2WfGkAbRqvjCuaKwKM3
	gr5MtSQ/+Zlys+EJPneBdNtbp40f7mEy4FtxYcjKEm1/cMFMur8Q52NWfp/OthTtJHZd2UApXwE
	YHCFBYVa/61xOv0b7sFo1uwqzA==
X-Received: by 2002:a05:6000:3102:b0:4a3:7954:ac75 with SMTP id ffacd0b85a97d-4d1ea4b2cb1mr17755450f8f.37.1796585738457;
        Sun, 06 Dec 2026 11:35:38 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174452809sm19730078f8f.53.2026.12.06.11.35.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 11:35:38 -0800 (PST)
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
Subject: [PATCH v2 3/4] dt-bindings: arm: bcmbca: Add ASUS RT-AX56U
Date: Sun,  6 Dec 2026 20:35:27 +0100
Message-ID: <20261206193528.136838-4-wafgo01@gmail.com>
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

RT-AX56U is based on BCM6755 from the BCM47622 family.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 .../devicetree/bindings/arm/bcm/brcm,bcmbca.yaml          | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml b/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
index 354bb1420cdd..10635b056610 100644
--- a/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
+++ b/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
@@ -98,6 +98,14 @@ properties:
           - const: brcm,bcm63178
           - const: brcm,bcmbca
 
+      - description: BCM6755 based boards
+        items:
+          - enum:
+              - asus,rt-ax56u
+          - const: brcm,bcm6755
+          - const: brcm,bcm47622
+          - const: brcm,bcmbca
+
       - description: BCM6756 based boards
         items:
           - enum:
-- 
2.56.1

