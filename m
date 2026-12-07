Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655156;
	b=tn969x2xFM2oJr6p4sNYztK4FMdzAOwYF/a+qiEJ/YEilr40UxpCtjpGmIiyJRaUaC7Z
	 Q8SGMHYPbQRpu8B3PZz04mNN5ru91Q9vLuy5xXVVSqp99RNEMQjs4AAFGakFRjfanb40F
	 7rwkU7rMe2o85KwrHOWqN5tr62NTfIka7xWEatJ3jxLQMMWWD7NQMd3milsO67OviRQje
	 l5IJgh75I3Myuv3R8TxWbnhWtGwU9QObiKUlp0vrB9gro7U7fQ1SWlaSGClybDVUfjSxQ
	 gC7iUh2YVYqLaERvru08Jg5IrODv9qr2dDSqaFraBX/HR6GcQqp1XffhRSt9f2hiI6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KegdKGt+9wdD3nEbbBZeD64hNzrg01+Z5t6rcPrZnsw=;
	b=HXjztGilxD43qPlpZ77Pys8ozDbknW6tM0i5/CnO+1lslUwNLEbD7k9Qr7OoMaxyEtPr
	 TBh2PyYwE34v6n/vmZ6hHw/cZGd+1KHZBgp9QzL01FPNNh8Nx4RT+bGuzc5gsN+3HEWWH
	 d09UiErkwq1Iiy6jO7KuJuaUwEqdz/X/ew8+s/Z0fyrvI+rrIjmjLw5gV37dMdDBbw4Jt
	 iZfSwjmkqyDgayS7SYNBmurQd05HjOR1sOFZgmQUc+lrvry0lUdzhCDHyydYFb8QBqu3P
	 MC4aMO+fd6DMNKGirElMcXP5AYD6ft/o2ZCH+wyHsElw81NKLRdpIRboetE1YvMR8HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="fNmNPZN/";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC2D9606A321
	for <mfd@lists.linux.dev>; Mon,  7 Dec 2026 14:52:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC2D9606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fNmNPZN/
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-49d05d51553so23244345e9.2
        for <mfd@lists.linux.dev>; Mon, 07 Dec 2026 06:52:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796655154; x=1797259954; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KegdKGt+9wdD3nEbbBZeD64hNzrg01+Z5t6rcPrZnsw=;
        b=fNmNPZN/QVuaxp1l7Fyg71PvI2oF3OzKJJWWJ40ZLOTPCLR9QkB+YaXDGsYQUcpyxM
         eqLxyCOuuI6fML5bRMrmMVqwV6U0rH95ic+MaQmAUSM/dR6oCnkPqxfmL+h54iauIRq8
         b95bIGYDWXoNugNCZ2rPfkObdTT5dKAPZ5o3+XadP67r8CPESUNagz07X8UaRgN0ECiS
         eWx+/iIB7unI4co7a7G22sLdd9+h+mFZUJ0vHkqpj+XKyTYsHAaloCxDEseOh4DblUWJ
         G70bvYslAjNS3nhlQm0eShVRDXy953HqCQSQS9GB18XZYFZn4KU/Jy07DBqhf3+LZFdZ
         KBDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796655154; x=1797259954;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KegdKGt+9wdD3nEbbBZeD64hNzrg01+Z5t6rcPrZnsw=;
        b=Y3mmBV+C1+GF2KBkMXG1SwAU0iWSnkJdJrjNNq/s9n/Ilm5mQ2kbxP5Dm5CDPFIxQD
         h+xoIKSY0PFmvw31YSeF8QrFnmtnM6cdwDMEuPNie7rR1OgpjfAOMjRTzFePlLzDdNZG
         VVf+T0v2T+rHBkHzGVBcXNEou/vL3KVnzkt8Y2yRHOAh9nyJBhZ/lOGZnwUkLTQMAJ1F
         iqTJtpOOYmqvuHx9K1h0ERJaTbHntTcfugnkzq7gBkgzSgvJw7NfLHvejN3ONOOQgnbe
         PGholO/Kx9K4zB7zwheQemG9hFCe84FEP1lhaA3PSBJ7q8NKSMXZ8DEO0aIohfWYwqoj
         v+wg==
X-Forwarded-Encrypted: i=1; AL+hErFg4V0bpXGOmCpdB0YC+tS9ocKoB0YgbpnFRB1hW4PBgq8qgjVqAob08eNAafNNXSR8D78=@lists.linux.dev
X-Gm-Message-State: APuU4Z8jLKj2duApGKk4SyyUcMIYwxjwI9Ybr+35Gy1M2NxBg9vxjgcC
	DTM9NBsILIXYfFwxAo0L9mT2Ky3HLKU0xXzYpxDX9EWPiAWYOk/BEqNu
X-Gm-Gg: AZFdTZdgzR/khahKxBaqkWYV8jcJ1NnFiNNihMhwzzOwMfZTfPFOvSWFfDaElHFXzR9
	t2riUoyoZCcs1+TpxTls17TEJgCU7gXbnJU9QT98ffvsQApe3SMYpcqydwTNs69y8opccKtdE0t
	ZQQ0fg8CzWkP9YsclKDw2r8fdxQnsNn5QoLd0oI9t+jwEip6Li2L/gk2ldFw53UsdWpgI4T1Ygl
	TcKzLnWyk+8z7ijpOdDqvdGg9J0iGQ5IZJSgrTRfX09V/im4H41mjczqVf520y21IZIx1nu1iyh
	7Ix1Xvsu3T15q+zQaYzBG/TczZ20WX2IR3h+Mi8JGX6RzOpirstMoxPGM4dWBi3h1vDRUneEHSU
	GOCK8WYA0xfFRn7Smq3iyC8HeK+3WjXkclAfPAzkPOac6s99eQq/6BDxSwtX1UmjL1cFaXUKUj/
	PZUsiXR7A5MlIoM6OMZkBMrYv28IDYQdne6aYK4wrVq1b5L0BZAkaleXb9UMd7etssYoZ2ihaNs
	ngJWqiWe2ebz4W4yXabcYdbyAh9tYspHPuGHsDK8WDXW8Rjf0zxYjdPxZyBcdajS3xro5Zi+ltF
	V+4WPACjHRgeoGf0QOXToj4J+kig2YrNOhSBNhji6yy4j2SXl1Rd9hZKAUscC+79CxjcS5JyXr0
	qal71BF2EjqPfgWGHyJc9KONH/+o+OQh4vHs=
X-Received: by 2002:a05:600c:3104:b0:4bb:7e4e:de53 with SMTP id 5b1f17b1804b1-4bbeb8c8fcamr232176005e9.12.1796655153823;
        Mon, 07 Dec 2026 06:52:33 -0800 (PST)
Received: from zkzkzk-uk ([2a02:c207:3013:3986::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad151sm24220424f8f.15.2026.12.07.06.52.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:52:33 -0800 (PST)
From: Denis Pisarev <pisarevden@gmail.com>
To: arnd@kernel.org,
	lee@kernel.org,
	mfd@lists.linux.dev
Cc: arnd@arndb.de,
	brgl@kernel.org,
	linusw@kernel.org,
	broonie@kernel.org,
	lgirdwood@gmail.com,
	alexandre.belloni@bootlin.com,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	Denis Pisarev <pisarevden@gmail.com>
Subject: Re: [PATCH 10/14] mfd: remove unused rc5t583 driver
Date: Mon,  7 Dec 2026 15:51:28 +0100
Message-ID: <20261207145128.19039-1-pisarevden@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20260909132153.1596191-11-arnd@kernel.org>
References: <20260909132153.1596191-11-arnd@kernel.org>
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

On Wed, Sep 09, 2026 at 03:21:47PM +0200, Arnd Bergmann wrote:
> Ricoh RC5T583 support was added in 2012, but no upstream code ever
> defined the corresponding platform_data, and there is no devicetree
> support, so this is all dead code.

I tried to disprove this and could not. On mfd/for-mfd-next the probe
still returns -EINVAL without platform data, and nothing in the tree
instantiates the device. The NVIDIA Tegra vendor kernels carry a copy
of this driver, but the board I found using this PMIC (Cardhu PM299)
registers a separate downstream "ricoh583" driver, so I found no user
there either.

One bookkeeping note on soc/board-remove-7.3 (1982025236bc): Bartosz's
cover-letter ack ("For GPIO:") is on no commit of the branch, including
the four patches of this series that remove a GPIO driver (rdc321x,
adp5520, rc5t583, wm8350). His reply predates the fold of
gpio-rc5t583.c into this patch and quotes a diffstat without it.

Build-tested on for-mfd-next (93360adf2793) with ARM tegra_defconfig
plus the four RC5T583 symbols enabled, then again after the patch: no
warnings in either build, and the rc5t583 objects are clean under W=1.

Reviewed-by: Denis Pisarev <pisarevden@gmail.com>

Thanks,
Denis
