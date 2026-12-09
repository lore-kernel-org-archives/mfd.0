Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796839431;
	b=X2Au1g5nwijL8Mg/d/DbCP0dtZADe6HcA8w5ovHcTBP0Dik+AwLk1Du/SZaiKiwHQdlp
	 ORWoxjUcCiRw9aNBY9ygHm9Y6lauxEb9w0tPVmQKYii+h3LUXvBt18AePv21aMkJZ8q+0
	 SPq7Vih2d6SxVVCvVVkpbPpFrD5HaY4i4P89FNC67eXEhEC4rzuz/d8TA+ZD5Z8/Li1Ru
	 7NTMok0itVIk8Jz7O+wELQ0fU9wU+XMhZYAbb76PCeIMf+eprKIMT5HAkJ7FJX8kjXkrZ
	 yk5aSUzfOXxykauQtBL74x1GEPPNjVLmx7ggGIjaxbQHq4u6OrqtjXALRwTZEZX4xig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796839431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=X5/Db0zAbIIg0ghqh4VK6BRq4us/tSQuvxQbrDuhigg=;
	b=K4QZU4OwrJ+EK6bShjuFgmMDyAyhi3g9osU99fQ9DVjmhFGnG9MjCtmArOD9Y9rljE2Q
	 MAK1mZ83/mVEUhtsmvGLfwKhs6qG8hVPyceb+29n430YwgVa8P3hO8YZwwujaihmFeBEh
	 KbkWwYrOKxDo9n+QaMH0P4gmQoS+YNIleBvzUQf4wluBQw5wehMJ9FPUBsRfUZ6n1qHSp
	 1rCEk8BRNTF5I01j1K6nxBdstZMi8zR35jo58AvSWi+ndXO0qgMawaMhaX/1WDY5ykwcn
	 DwL3Kf6g4SdJcConx6+TVbnRos8UOtq3AZd538sK3TaFJlwR1f8cW3VylPAc5RqWPBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=odmAOr3d;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB4E1606A32F
	for <mfd@lists.linux.dev>; Wed,  9 Dec 2026 18:03:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB4E1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=odmAOr3d
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso888516f8f.2
        for <mfd@lists.linux.dev>; Wed, 09 Dec 2026 10:03:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796839429; x=1797444229; darn=lists.linux.dev;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=X5/Db0zAbIIg0ghqh4VK6BRq4us/tSQuvxQbrDuhigg=;
        b=odmAOr3d6QTJZn2OEJaH5CTLGJUeRjQMniKMgMt7slhoDj2/8iaYskOThsNzWyLEcP
         p6DY73qGAqzKObMqigIa4l3O1L2Km1MtB3/fjtGgcmEZ+pnT9XpHCiHeoOj0pWxQYTHy
         xV/b3zUpncU522ufFmY0WQC8Dyva3Je52uLJECxMStJe2GrXJN7ttX7+IB6rDbXL1AZp
         VBTRYIT08Ry/UwEYF18dyDg2s0m+phY1lZV0XakTiSNpik/L2Q3VhSgWpTf0RXyUvCI8
         Zhh/CwCp9zNmOMmEqWu0r3dQtA0fdUGIIA231h5hpPNiaQ+B1qehtOz7Qcp+CDb0qGRb
         r19g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796839429; x=1797444229;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X5/Db0zAbIIg0ghqh4VK6BRq4us/tSQuvxQbrDuhigg=;
        b=RMwc/WGHLtynkO4dKiAxOd3Z3U1M+tAMkFsAB1QhnclNYFpobOdtRL8zhj91scpGhs
         eSFQiojsD5L3shH7UQNi94uGg39t8Wz7tuz3jNEXFuE9BeoXA5PLT4mGO0CV7zi3tGdH
         VUSEUACSrqMgV1V/NFslNUk4EGE1uVoe8hJJbh4EPGOHenCBPHeKZJbuRFwCPwlLiIMb
         ZiiDkI2yLSPQeCyRSqZ753E3laztbynJjlssQCxc7OCnUECVO+KRK5LgMPZw2TS+mbxi
         aucJNYWvBERiN8oFWGKqGY7rSj7mvJdB5++yCnr7xvui5AUaEYInJR1pT2PtzD1ZBvY1
         AG2Q==
X-Forwarded-Encrypted: i=1; AL+hErG4RXz8uaW4uPv9NNg0jGVU9f8vkecciS2/9YU6fleQeQY41wuV6zxrogq26Pp30XOzi3o=@lists.linux.dev
X-Gm-Message-State: AB4q+uGnQVP02hjeMc6AffLIWByArwLWwDTHYVS9paN5UIEOVJf/dcKK
	DYrDUzeGy49KHbV4KTVjxC+zmO8CYFYvTPNLs7wQXDEdtnm9J7jUvXu2
X-Gm-Gg: AZFdTZfVPMd4QWLpFu/bliCPZANTPFd7ah6jLXV+dJ5K2UZZDndyWVNUlokB+yAjpJK
	Zy1+axmYD2A8Q4oQRXyN+2WDNbmnAP7C1kI4hqWSwK/J0YnJFw/FwR11z/EaacTsFN3cN1KzbPt
	qs1iJJnfC4l+Wu2cZEjJbY1xdTSOLr7tYZQ7HhXdDoWdQJBIyhUEYnR/ylrSdghLLcoOaCbB+F2
	N7phzz2GvHhJzcM+qBr5fhjQz4/6hcbltHnyN2hkhkEAEZClKia+N52r/R1Wmv38U+UHCYPqLQn
	V0wmNpf9N4VtKJCVu47mXmZlHZClMgMBzPvq100ER6gbKpFtS3oq/RI+mv73BI1e/B6Hgva6H7d
	+cIW9COl/uKDqwKCXEAB2yWk9Fey+T8SiYw2I2htAoMOjoNKETsmARmn4OWYOaeAIFu+POGwQS3
	J2ME1MbBG4YAxPanlm3POdULHyCUDLRWTpJtVmj0Ma/FfMF3P9HCcueAbLX4evTAzemATa0cka2
	hO/R+2XKsluAqgeZJHPEhx1xBPlYRpXD64M8PlAE740+w60DFPREHSiSVyw8sztmCVp2waJg/63
	hPHQfbXN/UjuG63b5pk+R1tlH0D/NvAwfQ0L4WaQXEJtCLOxmr8yXJb8
X-Received: by 2002:a05:6000:4718:b0:48e:6264:c373 with SMTP id ffacd0b85a97d-4e048b6ec66mr6863310f8f.14.1796839428860;
        Wed, 09 Dec 2026 10:03:48 -0800 (PST)
Received: from localhost ([188.66.38.63])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca733asm7783885f8f.4.2026.12.09.10.03.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 10:03:48 -0800 (PST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 21:03:43 +0300
Message-Id: <DNGEEZNYTZ5P.3C3PUCBS9BGZW@gmail.com>
Cc: "AngeloGioacchino Del Regno" <angelogioacchino.delregno@collabora.com>,
 "Stephen Boyd" <sboyd@kernel.org>, "Brian Masney" <bmasney+clk@redhat.com>,
 "Jerome Brunet" <jbrunet+clk@baylibre.com>, "Matthias Brugger"
 <matthias.bgg@gmail.com>, "Lee Jones" <lee@kernel.org>, "Rob Herring"
 <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Philipp Zabel" <p.zabel@pengutronix.de>,
 <linux-clk@vger.kernel.org>, <linux-mediatek@lists.infradead.org>,
 <linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
 <mfd@lists.linux.dev>, <devicetree@vger.kernel.org>
Subject: Re: [PATCH 06/19] clk: mediatek: Add MT6895 topckgen clock support
From: "Alexander Letuchiy" <asalde.le1@gmail.com>
To: "Roman Vivchar" <rva333@protonmail.com>, "Alexander Letuchiy"
 <asalde.le1@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
 <20261207-clk-mt6895-v1-6-50b3bea13c96@gmail.com>
 <TcXydNskgLTHSg_s1LIe78tB_3JPNeyYOABzwlMuredpg7vsKnZoqctairBglM8L6JJ-dDgHoFO78GlIAILPjqBG3DjTEN2Ps4fdCGY7ras=@protonmail.com>
In-Reply-To: <TcXydNskgLTHSg_s1LIe78tB_3JPNeyYOABzwlMuredpg7vsKnZoqctairBglM8L6JJ-dDgHoFO78GlIAILPjqBG3DjTEN2Ps4fdCGY7ras=@protonmail.com>

Hi Roman,

On Wed Dec 9, 2026, Roman wrote:
> Is tck_26m_mx9_ck a true clock or downstream leftover which can be
> replaced with clk26m?

It's a leftover, the vendor driver just defines it as clk26m with a 1:1
factor. I removed the other aliases like that but missed this one. Will
switch to clk26m in v2 and drop the ID.

> Where is ulposc provided?

Only in the SoC dtsi as a fixed-clock, and that isn't part of this
series. It's an internal oscillator, so I'll register it in topckgen
like MT8192 does and remove it from the dts.

> These look identical. Rename array to something like seninf_parents and
> simply use it for seninf1 and seninf2 (and other clocks too, where
> applicable).

Sure, will merge these and the other duplicates (camtg*, apll_i2s* and
so on).

Best regards,
Alexander
