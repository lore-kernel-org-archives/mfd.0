Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803596;
	b=fWm6S9STRENhmxi11NRGnjPgmEamBfTOrsLvuBBbs/LyqjD+jCqQSEN325Nh1hMlN7Sn
	 X5nwJ96z1zUiJzU8GKHkr6e+AXVgz2y8MfcAY4C5J1TJ2et73gqB1iy07zzmFgbxmkn2w
	 EsnzpEUZmVN7B1CWonAQIQGVoi4Ea0psox8TUuwTRXBZL0B05TXZ9AiWlgRaINmC+bDjb
	 w/QZV/zSVBoz9O+Lnrg+la7seIXciwMfF7pwUGtDvec3ts2I8kpllUSU1tNUvoKdS7Zz/
	 h2S6ECnLlSG/7AmVxC9nxoIKE9tcsgR8ESAAm4EqGzLGvO4YHyLPBgja2a5oFjtUDMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1H4EvSL9a+JfeBc/bEz+Xw4bzSNtz9G9tp3D572R0P0=;
	b=2nENWD+14tacPQDgsKF198AQeos59DB4wjtN27c0Q1uH0aZzctDOobLmL18UWYbAU9xz
	 27PQfBrPfwXs5vQ5K2x+YX+sUR0T4ewr6dmbOG4WCo8WG4sW0fRqyKkp5HkG+dJBIKZTf
	 TVcl2ckHoxAC0kXggUPwabOI0UNN9LXOnaglqO5NTXQsHArc1/p8DctvRdneEgeyFJwUH
	 VLscQwlWo3vrKhQvM7LdyW+S0682fpPMeJbTgxgKMUoFjiSS4K9e8kL5QxOcO3kXqhojq
	 1xaWumJPao1mIR3/+Z9yRwb4WCVKPKqSyZ1sqVt57wMhTP6btsCvPf6oRPIi7SW2pkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FpJS6q9C;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E709606A68E
	for <mfd@lists.linux.dev>; Wed,  9 Dec 2026 08:06:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E709606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FpJS6q9C
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6bc48670261so2937807a12.1
        for <mfd@lists.linux.dev>; Wed, 09 Dec 2026 00:06:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796803595; x=1797408395; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1H4EvSL9a+JfeBc/bEz+Xw4bzSNtz9G9tp3D572R0P0=;
        b=FpJS6q9CZBiY0DU6vr2hAZ758LkGnp49smn3FpfXAS9RexWjzaGSnzBImsaS0TgORn
         JFtOn5i0LmdwpSn7z2yhip5SZsS4QPsKeT1Hz65F+aSAa/0bLwZQf+eqrn6WGPh1LjzR
         BofQ/nc31T4xhRfQYeFolYiiT7rr/mANAjZweVt2jrpmu3Cv8soewIL6BnC3+4SBFc1B
         EqKSxkULc0L0CkjeH1OwWYJWK33B24eIJPP2oKhtlTSFI9VbuuqMltS/MC+YaBbY6T18
         N8MM4agiKz7VRSR6l6F7OG0c1nosdjFDbn8TCN8mckGAo1xejZ6kNwK+rB0+Bq+sweI7
         M75w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796803595; x=1797408395;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1H4EvSL9a+JfeBc/bEz+Xw4bzSNtz9G9tp3D572R0P0=;
        b=edrqBQFFkHsKDU8EnwIfPtWtKrHWHUH1T9irVcUWUDxQKdn9HOgDzxT4Yjdl6s3Mo6
         1+ldmgXAog0Vme8r8CG9+RXJHzBEAMCNLKwSzAAvgstE0te48VraT5qHkxfMSkM4BSJm
         cPSSlPK7wOzmsySfWhTFyDa4woktMmItqJoG9X60wU0Qua81RcWP5zkUi+m4fgGdjb1T
         N+T8ria72mDSd9+Vl1dgWlkniucjpF+b7MmpGhSpf8mjVLoKWp2xG4dxzSB7WVKMyihS
         0GcbsbogJ8bQSGvOipNmkzkJyTAHUpRmr7C5O9wTjrGHc+6auR8uaQXohFmztVRTz6kq
         wmSA==
X-Forwarded-Encrypted: i=1; AL+hErF0SwAHYo7Nqg/xFFVMlQzvgUerhTzQniiu44Ia9KVcEeXhUDMAXlgW5ILjkwu3DxnPXeo=@lists.linux.dev
X-Gm-Message-State: AB4q+uG8DoV/rgF5fdyIZ5ShvTq7es0oneN5PtSIrmeM2s7hpqlCMwOe
	8YNWHWwiSvhagwZiJyke3pPbiUOi4T4r4PXdp+6ANs+v/t3D7uNwGAyY
X-Gm-Gg: AZFdTZfAy1Z7Ji5WTtyexOvoSvSNQ/B9kMCw1iDDZ59ZzQXIk1iRSZeTcefBQq8vPnz
	RYn6rN4ijrAfh8GSL9ahyisj26GkzQ2ROf795e0hdOtTU5H4gbXvvTyt7wKAZTU+oDIrQS1uU4D
	f9o5Q1UGqDc8gcQSxceXjOci/aOy6h5TJpKoViM+oMNeIT9nJH877Cw5g+dPhFOjRFxQf8+5Pmk
	FpkKYUJfNcnkCi+Ug9Dew0sHbMLRRoHd/KBE9RvL4bIMYjXINpF8elMRj7IITTFEDDmtLqH4x5E
	O1G6ZV6KVJPuoKDFrCMONYZja4ZBPCQPuIzT1nJPTtc8kub6XiCOi7Xr9nJ/1IpyVd3pu5RqAkQ
	IOpTcsrC7BI2KqNfjD8BR/TXlP/JrUa8WVq9WMV3fhaQzGn+P8ZT2ExKQyqL+uHYffc5VUIqLiw
	0IsvDHHC6xEcFwl92IRjHKUObTl6n+m7rHmRQpBqxxcs5rg0OQF00tcHXyjUPJdaca7b5yiE7hr
	E0hxoAeRyJA6O2xOzKEQTYQTseAEIpNnWW0JF9MWJ/jmN/IwPGTLnuzrMorVKV2V3qRZ5cH1z/O
	I80SVAdD3TJUoL/ONdT9tcbeeg==
X-Received: by 2002:a17:906:cec7:b0:c54:8ef8:123d with SMTP id a640c23a62f3a-c557700a366mr264589266b.20.1796803594833;
        Wed, 09 Dec 2026 00:06:34 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:bfe9:2afd:b7e0:2df])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf7c19sm57894666b.34.2026.12.09.00.06.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:06:34 -0800 (PST)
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
Subject: [PATCH v3 3/4] dt-bindings: arm: bcmbca: Add ASUS RT-AX56U
Date: Wed,  9 Dec 2026 09:06:28 +0100
Message-ID: <20261209080629.24676-4-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209080629.24676-1-wafgo01@gmail.com>
References: <20261209080629.24676-1-wafgo01@gmail.com>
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

Acked-by: Conor Dooley <conor.dooley@microchip.com>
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

