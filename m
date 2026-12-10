Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796888614;
	b=PiGo/fwOuG4H4CgWDONvcNsV64aXefDOZ9njd1x++NQLp0rX88kGYDEx6N+1cS/c37qE
	 NmGpg1+G9+CqKiy+s/sl85h2wraC3cvZVzEpxlhmI+TPMAB4GDCNr5+e2Wi4vd/IiZ6Bh
	 QDuijcDfhZAOI5p200WV/wZKFJk6OhK0ow9Gl1Ff/7DYJORyjuX79IMPA5dppGY+8eiOH
	 LzqsUV+WB5W8gUw5E1RBmuTKTXeVC1cRJT02ENO8c4j3h/VJmpEV2iBVacRDm30Apff4E
	 5BItE4qgVX9nY4Qy0dUplbCmwYPfrrDLAWnPJI9LWDx4GiCDSZtMQ1m/SIO+1v6e97A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=EueIr2e2g1OboTc4iyAe/LqMn5nbZz+DyTRuxKgIPu0=;
	b=DPxvgPsMTq3+MSq8nT4P+7mGpf2+KzjJs9chHiZvTDW5xuUZsMqVLabJBl4FEPDZrXPe
	 3+Eqvumdw2IARhkhmWpNvLZ5DrD0aWSq8hqS7bRUP/nK+aDCea96pWlD40ZwhYxlM9i+z
	 j3AtcqDPUS1mM+B/F6C4RdGnm4sB/cZtyi9lVvrK4mxRlXC+3u2fHCKCy8gn3TVUQByus
	 nVL+cA/PJAD8ivYIAabsSoMUxlf27Fa7uLVIuke8VAq1wIlzSJjqHF9KfIucyDvDo1Kmt
	 YlHhDzrUUI1RkZh5QcA4+8+7vj5BVFkZqaoOaY+K1IsuQvZpil/em7gGbXYKVgvCYPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z4F6q1HM;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28212606A329
	for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 07:43:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28212606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z4F6q1HM
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cd69954c755so1313843a12.3
        for <mfd@lists.linux.dev>; Wed, 09 Dec 2026 23:43:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796888613; x=1797493413; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EueIr2e2g1OboTc4iyAe/LqMn5nbZz+DyTRuxKgIPu0=;
        b=z4F6q1HMJbwwCvMZ//jXcrqbiul1rz8x3Cqo9dXodll14WFnZyuDr1wHj/xA1exwFy
         DQNrJ4twpy4wzM0J+FBaVtwtrq05t6v8NR+OmX6UFh/x2g9cNt0V3g/OkCaezb96/7vH
         uhoRPFu9DTooyCgbkUqOLYtZqcUOlh4QU0tqPY7CHHdH8RdUL8Mflkp0b3Xf4UG4k9ii
         gjvnIjulfGt3gaFmnIYHiitL8WGFRY6SZMM2sZx/lpKRvEMEy+T/FzmaHlt7hZUjt3Vv
         Fm4teTj7lPYUwCEz5ROEF5kgGL4BZ+IS1FWpoHyoX7ffGwoGbYLG1lUaguCOzjhf33Ee
         /jWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796888613; x=1797493413;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EueIr2e2g1OboTc4iyAe/LqMn5nbZz+DyTRuxKgIPu0=;
        b=O0ycUzNk1UtMP0eCeuRiPSLiBF6y76bcRu57o4LMX3jMhs2PhcxZlxk7fJkez4sGDY
         nqh+njsg1M8dMfBbruA61rCSUOUWv/VabEA9PRe8I9IlPlX2XtykSU5z6wlfKSa9AL5U
         8fKTAaFLNyCLEpIbdw8I2firx/llmaVWp0wEJ3PWNBl11HDswglfu6cO7l9KnrSqt/nP
         eE+LSDQ6h6CWADsFInONw5MgjHfoIEJYRxEIBGpLHjOEqVr2y+prKpob4f1fLBR2Fc5Z
         wfxyj7lJqrCNTjvNJp4t3Q6cPgxL5srh1TImOFlLTyZsgiRcgc9sca2imHEljytur+IY
         Vy2A==
X-Forwarded-Encrypted: i=1; AL+hErFKBeaj1E4BFW+lSxgZsbHC6OfJPas+Lhd/tZ6Nun/Tu9Qh0UnKFPJ3gC6DFqms2dK+UHM=@lists.linux.dev
X-Gm-Message-State: APuU4Z+5RAfQ56aajO5bYSMLkmSLbsJ2evDkNb8iW02UnL0aCOHO/LqA
	WmEId4NI6wzfS1CHXnEGUt7L6uB/E3YCUtgUOESfezl1N9Rr2v5g6rG/
X-Gm-Gg: AZFdTZdjlrEh2FL2HRvjOTXpZk2SeZ+7zAeCzFGN3kAQmsyTNsO2kdJnwWtp98uayBB
	PRdmd5l/xjZIxG6BrXrOlh/YejJVCAJLcPkeb+ycyfkrDqRtMWhyg+STpKWnT/JPBbUcQKg2Kwz
	NHxVh/hptPon5Uxvmdv4+hVNloAgXCSqT1npisFFt8I51z6TfMnLyWzSsfnY3s1TZYMyXrpsjV/
	RH+g9jGbzi5EuEoZueJuNLp0Cwg3G3i/cEplmkX+qhUFgq0+Vef8KtebwB2KRaaGcPl0W+M4mrB
	YMzJOshUDoT5iM7wkuEEkHVCoUvJgvpMzQnJ4+dGPdjdDpGIVfGZgejStjSUYS4Gw8VnWAgx/CX
	yIm62/i2KN363nmuXaElhMTQqOxD15m055Ob7DuNBJY5y2POJo0B99TFYpd9oTl5PxbDDKzd4Q8
	W3N1QSrGxUqTWuGPvvjViW/CTWIeu8fNQvv6KyuCbImOz6ZmfrUkWM7da5JI14zDhORjF3Wotqt
	jisvndJf32hGMSBJ/5PQ8gkm34PX5sA/DKhKnLnAdWVh7g5SD657VaR1WHgzkwFaFlcAjYnq4jE
	l7fMsDqvSO+DbRBvrgKUlrgWEILjvPKBZVKgvWrGMIjlnfijR8PUokbocPvuI7kEmfT6TynxCN2
	n4ZoaseYT9I0ARdY3Z/P4aA1QaWQb3Tjr3LTXYvob
X-Received: by 2002:a05:6a20:a10e:b0:401:1e06:63b8 with SMTP id adf61e73a8af0-41c56ea0504mr5730242637.8.1796888613348;
        Wed, 09 Dec 2026 23:43:33 -0800 (PST)
Received: from shan-YTG-XXX.. (ec2-18-166-118-38.ap-east-1.compute.amazonaws.com. [18.166.118.38])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17949c806sm2314663a12.18.2026.12.09.23.43.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 23:43:32 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Lee Jones <lee@kernel.org>
Cc: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: Re: [PATCH] mfd: airoha: add EN7581 GPIO system controller driver
Date: Thu, 10 Dec 2026 15:43:21 +0800
Message-ID: <20261210074321.385708-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <axnG1S3C390grrCm@monoceros>
References: <20261209124817.322096-1-shanshanzhang711@gmail.com> <sashiko-outbox-258771@kernel.org> <axnG1S3C390grrCm@monoceros>
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Lee, Uwe and Christian,

Thanks for the reviews. I have posted v2 with the following changes:

On the Kconfig dependency reported by Sashiko, PINCTRL_AIROHA_AN7581 now
selects MFD_AIROHA_EN7581. This prevents a configuration where the
pinctrl driver is enabled but the raw-regmap provider is disabled and
falls back to a generic sleeping syscon regmap.

On the probe race, the provider now uses PROBE_FORCE_SYNCHRONOUS. The
provider is registered at subsys_initcall(), while the pinctrl and PWM
platform drivers probe later, so the shared raw regmap is published
before a child can create a generic regmap for the same node.

ARCH_AIROHA is no longer used alone as the default. The provider is now
restricted to ARM64 Airoha platforms and COMPILE_TEST, avoiding an
EN7581-only driver being enabled by default on 32-bit EN7523 kernels.

I also corrected the consumer description. The EN7581 GPIO sysctl
binding has pinctrl and PWM children; MDIO is not a child of this
controller, so that claim has been removed from the commit message,
Kconfig help text and driver comment.

On Uwe's comment, linux/mod_devicetable.h is now omitted.
linux/platform_device.h already provides of_device_id.

One clarification about your reply: I noticed that signature.asc was
attached. I understand that this is a detached OpenPGP signature and not
an additional patch or review comment; please correct me if I have
misunderstood.

I kept the provider under drivers/mfd for now. The parent node is
declared as an MFD/simple-mfd device and drivers/mfd/syscon.c is an
existing regmap-provider precedent in that directory. I can move it to
drivers/soc/airoha/ in v3 if the maintainers prefer that location.

This patch intentionally covers only EN7581. The checker finding and
the DT provider being fixed here are EN7581-specific; support for other
Airoha SoCs needs separate compatible-specific analysis and should not
be silently folded into this fix.

Best regards,
ShanShanZhang
