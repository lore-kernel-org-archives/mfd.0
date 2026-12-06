Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796585514;
	b=fsa0GCunS3JM0CWqXVz/FchbN51UE+W0gPdOFpWVR3r3UJVvVlLts8ILJnq5jJp/SszS
	 P43Lq1ZOBI1gCQ4ipfUwRQLYmU1lJ0RH0KyLp9tosETMPLP+vymN2Qfo6VIau9UP99AdU
	 pRT5rKRifI2fj1/I+S4iol1B8sLsVnT10sSIcoKkaLu981rS0LJ9TZj7QTuwcZtyKwwlP
	 VZMZRJiWK7f6KioqM8EJLZbZPCGLrfDZrMSO5cfsArlCgXRS8Huik/5edPIchlFmETJ3u
	 seIYB3FBNEVTpC06ueKlEdvULbA0GMhGk05n+IP3obOV0YUekVinfegCKg1z45YnGDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585514;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2EeNap0uX6fCRX+ghhTxfGwwKwmS4HDG0DVktplWH0Y=;
	b=CfiZgpvymeLDPu9hmm1QdPQlaVrkulBZjNZfSFrdA2+pZohdAY0TYq+cNfz3eCUtX70q
	 cZI5Njpriocm2BGvEB3GWnaYaLYxtJRM0UGnk2DQFQf3jLkm8Dhvqq87Jir+64BNZNl0G
	 rKsvdn29kSZGJuThzHJkJ+wlaNTQncemklXIfbvGpJmWIhBJ4YF82FPaK53TXpRDbEAVc
	 lc7+lMHGfeWQSew17f/sr6+SyiwwFzlrOsMz8ExulJR+04VNGu5fP8usI2pPIOIh2b+pj
	 zeoVALN50WaNzAbGIMdw/dvDfh2lLnBnH/u3mkM09lX4fjYtKbgH3AmTixcPFCQKcJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hAvWc+MM;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BA15606A326
	for <mfd@lists.linux.dev>; Sun,  6 Dec 2026 19:31:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BA15606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hAvWc+MM
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4aa5833c263so1996345f8f.2
        for <mfd@lists.linux.dev>; Sun, 06 Dec 2026 11:31:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796585513; x=1797190313; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2EeNap0uX6fCRX+ghhTxfGwwKwmS4HDG0DVktplWH0Y=;
        b=hAvWc+MM8PcHvT9DUu1pGtoocNNuUhtmJHgSLXn+hW8uZaaLR53nXp9+ALRRJo1Inp
         2kLK1O8lmVRn1jlnYUvr/IC2OSaKzkCDiHdVmL0B/yjY8n1wVGLCAUUW2X2Urb0HOz4g
         90cz1vXFKgbqx6Z8UxRx69QDh/ZJp4CCUww3HpatpVzZAzm9dNxBFoo+3DtDEj7vQjxz
         80319t0yEdlwjjYYOm80CXQSiAC29ApVqFj+8sCDAVIraA9AU2arBJpDynN88liyzu6q
         P6q1zuYDq4c/DlYPgCYXSKcg6TsLsCs3KbFFj3Xrs+8AM0fTkvinmCMTpEyFs64rOKFj
         ZpYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796585513; x=1797190313;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2EeNap0uX6fCRX+ghhTxfGwwKwmS4HDG0DVktplWH0Y=;
        b=U3EWFgoAukEZ3typbczR9T5uDQlI5k8dCKyeBhsXDFy8+o7kX8nf3W0I5GrHJK4y76
         9ZjQmg0czvvb0SHnQ8+AyUjwzOMnNfvQVxSaslHHZnyjQpziD9pfjoPhO95njeYX4OrJ
         oGO3F0CJ64dea28bD8ATzQ99DA7lkqwMnHyuh/QQcZrVM90MzY3Yq//AdMRNBkLtp24q
         yPwbpBTIbwL3naFTrmgBwI/ZSCbv67+oipYFa6Uv/USEfHGuHD/yx9unwQUQITcO1t5Q
         Y4J/QKC7c81U1nlCKbfpRrGESaftPdTP5ms5fMPfYdmpVBxBiMuezjWldexj9lliq0K1
         kCKQ==
X-Forwarded-Encrypted: i=1; AL+hErFu1OGxT3FrY7H5mzhDZ3OvgXUC2My2vTNixn4Sn8dhQ2Ft05xrxgCQpE0JjaqMk0NJV6Y=@lists.linux.dev
X-Gm-Message-State: AB4q+uHS45cVIKxqD4aMJHQHjhZdafid6ooT7BcANpjf0svdj20rA53s
	Js+P5EKebjbAjIo8lIgx6nh877HOH6aukIU8DGxsDv3taqVEazSFnX6x
X-Gm-Gg: AZFdTZe6LZ03MlxJpmaSRKZCjs93RM01akBFRxNYOYG6wfAmEODDK4ywdX7U4vl93Tu
	+ci+IcVFTdDiepdGwIAYUh+K3DnwPJsom31bk0cX7m27vyRR67RjSEOEL4sotnOseveEct4VaOc
	F+a6DiH+exnR28go4aoLurLmjMzaC1c0luNq0k9CQwPveZhknAPZAFyFu7gvUE/M4xMzyR/cJCi
	/b1pSWqPFVnVSV8KhJNsYrOaVUgtM7d1Uk6LjfDespsoNmdv5l6ASChjLHsoqtl02OthOmbGavA
	l1RperbrCWrYAeRWTlhAmbO9hIVP6dEnP6/NExOOC4ctG4WkVG02cTgwlBOX5aqW58nwMx9kRng
	ZFJCEpaEhHe8U021u9zO/MDdHZ6EHJ9cWSHtOi10HnQwwZI1RuZzGOoTwKehGq/bs6J7TRwEtMR
	94VcG2ljiFmLCdQ1Adilxv7obY7r7mtzG3BLjjQpEMwWX73uPLc/OFOf/vx/+bXbExTz7e3IGyf
	/dSIAs8ILs7MLmOwPtGkllrxHwshx5iMquZsmzUXTjiB+7uY0Y/mN713AP6bg9OXjlQhadB31/c
	0G6nKcn2G0nNjxKPx6hZWtszaLQ=
X-Received: by 2002:a5d:5550:0:b0:4a7:9630:7b57 with SMTP id ffacd0b85a97d-4d1ec16d42cmr12618507f8f.44.1796585512652;
        Sun, 06 Dec 2026 11:31:52 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8aadsm19151230f8f.18.2026.12.06.11.31.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 11:31:52 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Jie Feng <hjf3108@gmail.com>
Cc: William Zhang <william.zhang@broadcom.com>,
	linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?utf-8?b?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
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
	Linus Walleij <linusw@kernel.org>
Subject: Re: [RFC PATCH 2/6] ARM: bcm: Add brcm,bca-smp enable-method
Date: Sun,  6 Dec 2026 20:31:44 +0100
Message-ID: <20261206193146.136175-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CABOQOSWoMPD5YR5pEXTNnjkJg74ZS3W+OHFoq90nKWp+Z-f3Hg@mail.gmail.com>
References: <20261204151052.393800-1-wafgo01@gmail.com> <20261204151052.393800-3-wafgo01@gmail.com> <CAHi4H7FF6FNFumAcQYNSC2P9SuexwRp7C_08fEoTbqtZ3gp0ww@mail.gmail.com> <20261206165727.71090-1-wafgo01@gmail.com> <CABOQOSWoMPD5YR5pEXTNnjkJg74ZS3W+OHFoq90nKWp+Z-f3Hg@mail.gmail.com>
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

Hi Jie,

On Mon, 7 Dec 2026 at 01:47, Jie Feng <hjf3108@gmail.com> wrote:
> There is already a patch for additional CPUs, see:
> https://lore.kernel.org/linux-arm-kernel/20261202-bcmbca-smp-gicv2-v2-1-da89fbb5dbb8@kernel.org/
> https://lore.kernel.org/linux-arm-kernel/20261205080738.1477219-1-hjf3108@gmail.com/
>
> This patch can be dropped entirely.

Thanks, you are right. I was wrong about CFE, with the direct SGI from
Linus' patch only the target core wakes up, so no pen is needed.

I tested both patches on RT-AX56U, all 4 CPUs come up (4 boots). I
dropped my SMP patches, v2 is based on soc/next with your and Linus'
patch as prerequisites.

I sent my Tested-by to both patches.

Thanks,
Wadim
