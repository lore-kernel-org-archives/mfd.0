Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796576260;
	b=n6y+3Gkx7fjg4J9RqrVJL4qiQwFeP1hBzOr5PI108G1DGU7lmQ2nKsyfp+NAbd32XJwR
	 vIFDbK50SJGM2a+DSWUQKBGrmaIfpXggCHYXhyKvUeF27b+zDRYp0HUwe+K6rTocdD6o+
	 MAOun9dC8Jl4sYHggTx+S17pT0BA2PHMqcBtUFX33LKnVuP2LvDoZwwO69JCERO0IZIEk
	 s0hkoca2BfYpAtNWzn/kuwxSS2bGf6JKE1tCmz1H2vVfK6ayvF58yPCV9m8H1lfGZhoGj
	 /rI0o56LfZrXazWyMSAZWUF/tzUVq/echKNMqvMSdQCvt8JfFYOHGxdd+vKm2EgXjuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796576260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bzSohGHpCQQ/xkW8/Cg7FYDGEWnRftcf/vDz6nZ13hQ=;
	b=J+I9a18CJ0SZJ7bwtaYTM9D13vMaUxd2O1z8+e8CDy1CNipuHw3+QygyHjOXlypBeGea
	 WctbFuCRRh+t5NKL0oLjDg1+4nXrv0WnnAbv9XSLBML25+P1O5KyViEI60+sOVdSl6fBu
	 elcjG3WIJr6jNxyYXgtLN3gnFchNb/ayRVR+HC0Ep3sTHq9v5KkZMhNcbwXWuxRFVN1UP
	 SaI6avSxMjPCJmsTmIifpDr74Ocfv+pj0bV4tzKTA77bg6b5mqSD3HAmsC0m0R9rLtmqI
	 nkw77XbHI3R3VHaLc1Rja+iALgAprwMl6IUtfIuzuE/twdwAknbdk6fpFT1VkZmqTsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vXKHv9oR;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1E21606A333
	for <mfd@lists.linux.dev>; Sun,  6 Dec 2026 16:57:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1E21606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vXKHv9oR
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso2391267f8f.1
        for <mfd@lists.linux.dev>; Sun, 06 Dec 2026 08:57:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796576258; x=1797181058; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bzSohGHpCQQ/xkW8/Cg7FYDGEWnRftcf/vDz6nZ13hQ=;
        b=vXKHv9oRAuKwdYrOKEaVvaribMWSwhiKEx+AXB26l07WbYHv2yAmDKOCvVgEFYu6TC
         qH9xHc/Bj4SA+emTPdNgnVdH092iQ7cCr/1Peyd/Crr/2wWasejusNpa4LSi7k4IAEQ6
         KmkDU0gCxgLpTP+CZuJJ34SrAsGiPxvRlnbG6XCivVSL5v0EUN08Yd86tpySqFbH47Dd
         KuczckIUvzrSzPYj1rWQYSGOXcSReNGENvKaFJQHO9UH9jbbxEAWDwN6eNmsajyFQ4AW
         9BIlstgShDMs4Cy2D5+aBXpcCTw/+VMEQXJ8nB6QQpfOdVljr8Vv4h026mQvZcUCvswX
         lTWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796576258; x=1797181058;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bzSohGHpCQQ/xkW8/Cg7FYDGEWnRftcf/vDz6nZ13hQ=;
        b=gt9mYLrTdRedXkmgZrBpO6HZozDMQuqRM6jmA377D1Ztu2Zc9o3t6EILKShg/9G8C+
         jCpZNjZS3jdGK36Tixj6/+aAcizzhpR7kjEPSRDNWB+nNVoDolRaFKQ4DqWcx9KpOQAs
         88OP8NLgim2LDc6van/p7zM39Bj7mMGzdVPBgWqyjB1euv31PgKGhWG4vzcEIj0FZFV2
         W7HATQ3cL+HeESfJb6Iurh2nwM4jUr6HMs162yLhynhI+y0054O7JpnJ//5WHgm7znrw
         rjXuyZyhCgcpV8Sr4K/SrP84lWFYuR0pFlX5/PokbU0DX37DWVqFrdcIc9lXkvndNmWD
         Z9tA==
X-Forwarded-Encrypted: i=1; AL+hErEtEH5Rzp66uMQdt5Tcy/nk5kSBOUOVuAAfL31ShBoDrEbYL+zIsFlVAYxPHsje88qA/1I=@lists.linux.dev
X-Gm-Message-State: APuU4Z8EswliraI5m0QjHW0TmexYX7Ulojg+If2qdKtdHocgoMDX+yRm
	Ra26QD9QY8IiYMaKrH/rHOtikDgUsu8GXvnEpRRXH+HyY/N5Bpp05/6c
X-Gm-Gg: AZFdTZeyFttGtJ0WXYzjtIoZitXDZ7ifCjgQdujv3FmedMUVuCwlXwVBDuRfJQFkyzq
	Cqwj8qujbB8Lm+OH5/RjCCKzvTY+xNuGNT9GzDgaj+LRtGK2Zzd3MCXFApboyNfE8ZjJIIA+uql
	koubXcEIkfL8j68CBQ3o4q6GLjU+2t/0+koxJU5sqJcU64gF++gIHx52baVu/8G7TVVvzooZ64t
	Ktf55gA4OFskV6a3Rlc06aonsYn2KXE3NJyOyZe6ak6sBFwxu5HVWijod3nXlfflrOCjRRQnu9z
	LODDViFcj8QNzbbfdzPi09NyOj7U8POIB41qvqwr7HKugh73V+2UERuwsaB3aICglFsGmMLaMGK
	FS+739EUo7BCNY8Nd5Mf1j98Jm4b4xC4Zmd804sechPYRDGXRKvTDoP8eVUwXbNXIftjUWyu99E
	TkBSA3Dt+zHoNo9zNo3S7dI/+XC2KafmKtzMVWKhPQfbo3J/PepkjHrqdBT4sUddqnkse0kXis9
	wu2zh73iraYiSEx5g0C5Jp/BalcENsoiuclqAe7LBj7pJg35YO7L3YpNCybuNrluja0SplxA638
	fh6RdD6fLhg19N7lP2WClh53So/DjwAGDanyTTtiHDDrRym6GZGGJO5HpqjpFce4uWW7PYwezA=
	=
X-Received: by 2002:a05:600c:4743:b0:4a2:1960:6fa with SMTP id 5b1f17b1804b1-4bbeb851326mr162961065e9.4.1796576258152;
        Sun, 06 Dec 2026 08:57:38 -0800 (PST)
Received: from localhost (ip-084-119-181-099.um24.pools.vodafone-ip.de. [84.119.181.99])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17364a9sm89861635e9.1.2026.12.06.08.57.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:57:37 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: linux-arm-kernel@lists.infradead.org,
	William Zhang <william.zhang@broadcom.com>,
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
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 4/6] ARM: dts: broadcom: bcm47622: Add TWD, reboot, MDIO and SYSTEMPORT0
Date: Sun,  6 Dec 2026 17:57:30 +0100
Message-ID: <20261206165732.71111-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <66f2bae3-721a-415e-a8d7-8f7e2730efa5@broadcom.com>
References: <20261204151052.393800-1-wafgo01@gmail.com> <20261204151052.393800-5-wafgo01@gmail.com> <66f2bae3-721a-415e-a8d7-8f7e2730efa5@broadcom.com>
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

Hi Florian,

On 12/4/26 09:45, Florian Fainelli wrote:
> This is dependent upon the bcm47622 systemport variant being accepted,
> you can omit that for now and add it later when the binding is accepted.

Ok, I remove the sysport0 node in v2 and send it again together with
the board part when the binding is accepted.

Thanks,
Wadim
