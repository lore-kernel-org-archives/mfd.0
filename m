Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803595;
	b=4ztX/LCvEb4r40UM8egYO+QUlPBENW1m8a57QZAsK4O4fBUZuSX9gPhmP2clj8L5iZxj
	 Q1xXAok2eUGwENtn84lHegHuF83k1rceCn2Er+4ZHiWFVjbW5PrfqadAAGTABOpI3XPNS
	 npdxCFmvTrR9wwLfpbhrEpFLuVpFonsMkd8J7pVRb/oVf2urSigYMkUy6tA8/9/zQpwjs
	 lU4RFMgYCVBIu9ouU5DyXfQ4EJ3nT3n/RbFeGHQx5S2E89/MEAKYWR2YskyTuHm3lqrP/
	 PaiMp+00FObp5y6K5d/uCqOikBMzXUI7cTtSqqL2aoEaX5HpRNpBVHHeiOHjj6liNeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803595;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wqMvfgTgMQN4NgwNhggzns3bLjoj/53H4Juon/HGJhM=;
	b=0cTyFq+E91UKhXmuUt1Ed3atPbYmKm1LJot/es76Axgo5vGjZtxa0MN8vaFrvli4Wiza
	 /6VA74gTdaeKcxkzS2ZNH+7gEtlky1+Y3HEoqIRMaeAjGAgMcY5vd+8MNEBM2p5VgxkyR
	 KYLNYiv9e1pdXDJZoKI2pwUKtnbIis7i+Gd9TVC5/UX+YZNARFG7x3wvGmkFax0AtbVZz
	 Z20qd0trV+zUNOvZ2Wi4AePZ2176bMOy6DcdaTIsxXEBekQRFXXt81jiJQwtpsck5rxmU
	 fk2A93NwFRC/S8c6xGkisDOcmprkguSUJbuvKfz9k/yU+IW+YyRr7aHku24gFrRGcNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VGNlJira;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06A26606A33B
	for <mfd@lists.linux.dev>; Wed,  9 Dec 2026 08:06:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06A26606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VGNlJira
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6bc4867022dso704424a12.1
        for <mfd@lists.linux.dev>; Wed, 09 Dec 2026 00:06:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796803593; x=1797408393; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wqMvfgTgMQN4NgwNhggzns3bLjoj/53H4Juon/HGJhM=;
        b=VGNlJiraZA9WD9qf+VC1HjLFE1jHKG0+njNPPeFc3w8sZ/IAlLb5shYUQZw1kWQwxj
         ye8Vny/EFKqOcwlHa+KEGHxSmZ9y3DSblOqs8PqmCbqMRsNwliVSQtuuGjY4+VYpDW27
         vqa6uWIsF0f1tffQpiKyy8IlHOBsDGK0lu6hb6PRcDugqkItWuTvs2KcwtJ335M3DAfb
         6g9Pz2WG7+haW7XgbsEEToPCtcsZ2l3idXKVgQxTseXj6KUQ/eR15nt6lNeo5TUiMLD9
         4/22Vab2mqzvd8TALX5cBFtEwMhcJrqDzsGCt5pwiIgHwcZ15I16ak0p2dw8omse14W7
         /YHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796803593; x=1797408393;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wqMvfgTgMQN4NgwNhggzns3bLjoj/53H4Juon/HGJhM=;
        b=JUL6xlzA3g8qbn700UsW1sSyS+/et0wd3WgWbqyCwg1S/tP0uA0iIgtnNgXg1PIqTO
         u94aZnAeWJ2Kwb3LNyZ7ratou40hAr8lnurd8dr7qXgPs+cJvjigZJeftEaFoSC/JdUE
         +b+6Oza5TZhybmp/zviqnW303cTboh9ICtFYDZKim7X8JAqQKqdP1HK4zJUnvtM9sm39
         C3hBfmymjusO8tIPFITqB3TbFsWQtd9JvVwI+SMqWPekAu5gFYtosi4862oCB2CBh9RV
         VaOCO7vz/xz3fqIuv6lYlVQYzSYk+thusPCaNOyPnk2oNMT0Z6z4q4xCn3OcXNcFuGzj
         SYqg==
X-Forwarded-Encrypted: i=1; AL+hErGNY8E0RSoOmRe6lKXJpRwvXSD8liIgpqqsqJb8+nfoGZrggox+6OrEG2VRue70KmMxOoo=@lists.linux.dev
X-Gm-Message-State: AB4q+uGdpVsuPR2V85MM2MD1mNFt5sc7fXAQjKyHY/QNwFDybCnzA/jZ
	k8lL+0n1G0sQalsfiAq+b53j7hDNsBKESUQaDcxYoNawNfUsUfdSDb0E
X-Gm-Gg: AZFdTZeSXj/52cyzXo3/KemTXzLblfEMm8l/eFHljyq95Mse13TazTgO8b0Aj701bAU
	x7J0eZGrm9f1DCn1Huo6gqbyvicFOS6jLZxW4FemffSYc7EJb4r1fSnUItvQYxz1jciS2yqx0Ws
	aewCEjCcRanmCagxPXKtsRDuvMbuEnHH1He6Mt96XdxvVyOWFcgXoLzkXZaoXKPniD33edtdmVa
	94te/HhnHMStwKk7LPcwLYKi+MUwtgRR6ganoyhFHNT7qiWSkE5DewQ57eZvTUO6IR9dFw5EIG2
	MhtZSABp1ZYkhtP0OPDWixm6p+6PpvVWnG5PPkfnmo6Qztr5vfzfZOx8uDch82Q9ryR0TjgMkME
	1ulB9N+DvO3P3IfIbBUuIVRkiOjw6gyK5U4Ys3ts1N8a5q8WpmhZR3pYU9U3AMCrTP7fTElFoQI
	I5w5CNHTxJ9CswT6Ic+i+IG4Rlom0VbL+fzu7gOWRFM5SWmtmb6Mu5LBqUI3qdJ6cU43d4ZYsbi
	2/X5zAZ4/vIqprCPNmd39oYtSzVYV4a9GVE97uiTUdbJNN/1WJF5Zr4PHk3KfNCZjcPUZMnpSVf
	7cCL1N5HNbpzYwDhRAznGpS1Pw==
X-Received: by 2002:a05:6402:2747:b0:6bc:5f9e:cf0c with SMTP id 4fb4d7f45d1cf-6be65dfb3e5mr1039569a12.11.1796803593133;
        Wed, 09 Dec 2026 00:06:33 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:bfe9:2afd:b7e0:2df])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be6662fb56sm499059a12.11.2026.12.09.00.06.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:06:32 -0800 (PST)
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
Subject: [PATCH v3 1/4] dt-bindings: mfd: brcm,twd: Add BCM47622
Date: Wed,  9 Dec 2026 09:06:26 +0100
Message-ID: <20261209080629.24676-2-wafgo01@gmail.com>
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

BCM47622 has the same timer/watchdog block as BCM4908 but a larger
register window (0x100 instead of 0x4c), so it cannot fall back to
brcm,bcm4908-twd.

Reviewed-by: Linus Walleij <linusw@kernel.org>
Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 Documentation/devicetree/bindings/mfd/brcm,twd.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/mfd/brcm,twd.yaml b/Documentation/devicetree/bindings/mfd/brcm,twd.yaml
index e5136a37b0a3..70d034ef2ff4 100644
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
-- 
2.56.1

