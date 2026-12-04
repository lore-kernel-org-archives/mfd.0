Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796352530;
	b=QD43RKt7vW0+/lmQeJMZn3yQn0TSDIynf3POzmqFX9V2qlvRLsxRItaa6Y7R3PHKhs7u
	 XzaL9lhXYoaUBjgDruSiSp7QiJnaBvkEZkax3Kwk14Z3PrmHh1Ya9Ia9s1gmhDJi5KUk/
	 np8W5MqBoaIN9fpPrjPy9pP8gyokc/QSIq0c60MNFANNwpfExq16hbWtNea2MjZPzBRMG
	 qJ9nZqDMEa1eYqINhUIOl0e+VcZ1qWYbui1GR2sxKr9DAhFOPYaHzaVIwBK8Pi7wMv0WO
	 1E/ndwW0fI8nzt31PL7Vtxp974FTMjhsr7AtG70xR0IOsYf6pfLPk/G1+wvFe4h6pXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796352530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yvSrLypgMrdIk8S3MJ+uZ/gHVkS6UWS13dYrc2tVSjY=;
	b=4BhR0ui9rlt2rCiFNM/aa8xEzOXluKir1xnTJGAwM9iC2TDlOJdxWfh2aBOEXR32/NBE
	 SZOaAK6Z7G+R+guZTXHxhPXe2oABSpvPdqVLKYj4RTBOuOxil4RkEy6vPgRvCHXjKV6Gl
	 RZKuMJpv+gRTE1SakHKfDqNMjUbkjpdpScJjhNHEag/XNYjup3JclqVUn+I5phvKXqnZ6
	 2nphFgHqYTirp9yS9pKzupSTO9e2PeFFVWAeEoxP5eKJVSb/e5Vv0IzVwh97IusCyw3c8
	 FI5m9g44T2fmdlEznWuGBaSrxUIZ33HxWZw65xNIWTXEaGVGlNPDLR6sw46IkklvpnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SvrwvMwb;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94624606A32C
	for <mfd@lists.linux.dev>; Fri,  4 Dec 2026 02:48:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94624606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SvrwvMwb
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b51a9606e8so186135a91.3
        for <mfd@lists.linux.dev>; Thu, 03 Dec 2026 18:48:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796352530; x=1796957330; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yvSrLypgMrdIk8S3MJ+uZ/gHVkS6UWS13dYrc2tVSjY=;
        b=SvrwvMwbYJQOpfxSAgDvsWEIz0xVAUwhORHiNUQdLPZBkHIE5+dvd2rncE0ANlAza/
         mLaKZ4xzeBXYQeeYlbkwaRd4OEEsEnMMDA6hlObpRpISi2m6nFb3bcUG0EgDQ3meau2A
         k+spPutqQWCp0B2pdFHQNiFwO+4uLzU3yWFYIW7sGWytJy0BLIepa5UCgviB65T1EMlX
         okTWK7j8sSWvBSOs+LYUg/J4E9y1QvyXBHJvwp182t+FIe3id3lzpn3QYWCcxIvVNVWQ
         I7RajYzSciLvGzsES00ZwqQzHHhHx73n+cGDR91iKnRTuQ/hVHhFllyqOTh3TxGa/IKi
         61BQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796352530; x=1796957330;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yvSrLypgMrdIk8S3MJ+uZ/gHVkS6UWS13dYrc2tVSjY=;
        b=CdpdND9YedgXEcIKtGb/fIJx1mMMansRsexv5dheJsAG++PPgOCGZjNw9rEsbMJtrI
         XFdPOXoc7YPrkqx6WQelr0NZPPh2qRiO972SwpDIbgfY5u4IURythdLseVW248sB1Hw1
         rP+yXXQ3g1Fnz45U0F/GjTGPr0qWnZgyBXaWWVDF1nQYsuFc3+lSFY2MRROURz2l1d8S
         AebPxh6ALCaaDIlkxWbt6X5Rt7XXx+j4KezLyI19ePNSczFgis0Icv2BxhSMK67ck0yJ
         B1m+K+SdsYPEk7NvNh0rwZeUv+ZwkHJEXi8yi43oQk31m1tYlHDuUPrguELLRa4TI3zM
         3OwQ==
X-Gm-Message-State: APuU4Z/k28GtJr5igBR31nVHKtZNB2D9M3YuW82iqrXXhK5hzFtc59RC
	zYTj5LJ5l0BvBPqRxbqkkfB/yNLkNG3NVf4Vn5EZhbrTWvNB0eBHaNfrVcB1ZZ0=
X-Gm-Gg: AZFdTZc7/gd3SRbtFdghNxK5/67S+mcxzmHVTHNOHyA4JDxbTN4Hq5KvDEl5BuqyOT+
	QICYn5d7EwXWZYxXzlleljHxSui0nEQlb+w6xHWLCR/cvaU5YLP9iyZDfMwI+Et5z20rZjXyf12
	MhQ742dAQhhZVte4n2DQHgssjHE96Bxh0KNQ12nxaP0B8sqn/w9YJMm1Vd9EJh3GO7eeYQLTqV9
	ekcat70jpoTaMLLdNXeM8jR3jGZ8ri6IV3S0h/Zy+2yBEdx+C3W040k59F3M7gosj8189F9habR
	UL75Fn13lkdUsWAsGKbN9eeznc0QpSnu2sO6ZIVEslV90cFpQo5CmOiHUa8SbO8WCbBxnNTVtpU
	6NSfCdKFklwuE8ws63VYN0a7rSxLwmOsxg8p7hFk3qt70RBR25Hdvf1+rSWnKlBFls4bt6FhM+p
	wh/bYn2UJW3y7shl2fLEps9NRssMwNydxFv9zAdTBF/wD52vXRfRa4sadiGXknr0tBnR03uoOja
	EuX0ejpNeMxbiETWGY1hgyZyIu6OQCGlzAgBgpFfNhxNHg0TfHyK50Sr9FQsMMtXG9TVYdjNzkn
	/QB+3T4Bg1NCxL1n6/KApGaHidD2z2+7wvOvcJnwaw==
X-Received: by 2002:a17:90a:e704:b0:3b4:f92:ade8 with SMTP id 98e67ed59e1d1-3b5e05493fdmr465206a91.7.1796352529792;
        Thu, 03 Dec 2026 18:48:49 -0800 (PST)
Received: from CONGTHANH ([2405:4802:703:8c30:8dda:609b:7346:d02d])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de120fef80sm533659b3a.13.2026.12.03.18.48.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 18:48:49 -0800 (PST)
From: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
To: mfd@lists.linux.dev
Cc: Lee Jones <lee@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Peter Geis <pgwipeout@gmail.com>,
	Quentin Schulz <quentin.schulz@cherry.de>,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH] mfd: rk8xx-core: Leave a warm restart to the next handler
Date: Fri,  4 Dec 2026 09:48:39 +0700
Message-ID: <20261204024840.159492-1-congthanh.ml.2509@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.2
In-Reply-To: <sashiko-outbox-248402@kernel.org>
References: <sashiko-outbox-248402@kernel.org>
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

On Thu, 03 Dec 2026 18:35:35 +0000, sashiko-bot@kernel.org wrote:
> Does skipping DEV_RST leave RK817_SLPPIN_FUNC_MSK armed with
> SLPPIN_DN_FUN across a normal warm reboot?

Yes, I think it does. kernel_restart() runs device_shutdown() before
the restart handlers, rk8xx_shutdown() sets SLPPIN_DN_FUN in
RK817_SYS_CFG(3) on RK809/RK817 whatever system_state is, and with
DEV_RST skipped nothing clears it: rk817_pre_init_reg[] does not touch
it, and only rk8xx_resume() writes SLPPIN_NULL_FUN.

My tests did not cover this. The warm restarts I ran were all
reboot=panic_warm after a panic, which goes through emergency_restart()
and does not call device_shutdown(). A plain reboot with reboot=warm,
which does run rk8xx_shutdown(), was not tested.

For v2 I would add a patch before this one, so that rk8xx_shutdown()
sets the power-down function only when system_state is
SYSTEM_POWER_OFF and a restart leaves the sleep pin function as it
was. Lee, Peter, would you rather have that, or the sleep pin function
cleared at probe in rk817_pre_init_reg[], or both? Before v2 I will
also run plain warm reboots on the board and read RK817_SYS_CFG(3)
after them.

> Should it include:
>
>   Fixes: 56f216d8efbc ("mfd: rk808: Add reboot support to rk808.c")

I left it out on purpose: the handler has restarted the PMIC in every
mode since that commit, so this is a change of behaviour rather than
a fix of a regression. I can add the tag if Lee prefers.

Thanks,
Nguyen Cong Thanh
