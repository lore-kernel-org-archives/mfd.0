Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673848;
	b=OCPLrABcZUY7uU/fcyt00RGJPjArc4DJlFlaI0/5OSBHIxtteGPiIZ8RxTZadKDCK1yn
	 orp2tRT55UdbLQcvgw1SgUp+WFdtkt5mbkiQ10P83IST99AyxdaxCC4FEKepNSzy4gs6v
	 5CQ0fyHEtUWGq0GjMIS1Djb3kC9/12KKnlDIzENCWQIUzeJaYg/hnJnlFgbOSo34rthHl
	 fn5mzOSA2XHDYXvRKR8J140Yu3KwcmCMZXjEsGtpd4VXk4jz2+q+c4RIzzZxHCTR70M1T
	 5WEipHCfdlX1VyEtDtdiUEw0CmegmjfsEVlTg15Hu9fJ5L3KubqeJLOH7ema/fzcsuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673848;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=r81coFmxJsTfirr49IM7a5fE+GgN5ZOuWisN7UXBvgE=;
	b=PYs/z7zo8ukSqqPD63FFh2RGsKvbP9L/jsnARH9rxUW5GKnk9twjL7w+8WCB0t42N23k
	 kSewucDnqkagiIUTSTpcMsBq6ZIItMN0bWH3SgQXX7vxmnmmEi5xP3Ux8nYsvA8RrVhiN
	 HOycvFm2qKETizonP9BO3lklLn+VboYXF5RwGE6q0p+YvxBQ26SmiJq8OY5Iv4bI8K9SR
	 ScyTmJtkdOsnejDYzDZHoEFsAdizfXKd8GH8gdPWrj6MBl0jnPRkU/Z0w+RqeO/Dn/au+
	 JGrwhzeLyqRkkxCasXC1/Or3jDMHR5Wv9jkDdOHFCjn4TWkA00y1//k4R+RGu5tUM9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FcgIyKte;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA8F8606A31C
	for <mfd@lists.linux.dev>; Mon,  7 Dec 2026 20:04:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FcgIyKte
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9ACF01F0093B;
	Mon,  7 Dec 2026 20:04:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796673848;
	bh=r81coFmxJsTfirr49IM7a5fE+GgN5ZOuWisN7UXBvgE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FcgIyKtetG4eRGgfzccpOrAwm1A1NzKjpCfvyzQZUny44gy/d6j8UeYd4g712kqL5
	 LSsRJWSEhGip/THJhYN13MGA9A5aSAq9VvtxAs8ieP+PWOKyhWYR4gFHdFk2hfUfs/
	 6Rf3wWRliE09polFrfuN1HsSJ+sH2xRqV+DQLA7lZaTZFGTWYozbQNV15IINWLr27K
	 5QkAr2VottizoqJkrKam6SguL8t7/q5WRLDaKXVRTHUOQvo7DCQHSwAo3m2sW0nIOg
	 Qd9FlIarrcjvcOu45mFdGsXBj1lprLkIxbkYA2hAMzFYCpzUGPS4GEq1KChkr6GKw8
	 byp1s5RuNLCZA==
Message-ID: <sashiko-outbox-254965@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 11/11] i2c: cgbc: Fetch the status of a write
 transfer
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGhvbWFzIFJpY2hhcmQgKGNvbmdhdGVjIEdtYkgp?= <thomas.richard@bootlin.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261207-cgbc-i2c-storage-devices-support-v9-11-4fa27a0815d3@bootlin.com>
References: <20261207-cgbc-i2c-storage-devices-support-v9-0-4fa27a0815d3@bootlin.com>
 <20261207-cgbc-i2c-storage-devices-support-v9-11-4fa27a0815d3@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 20:04:08 +0000
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] i2c: cgbc: zero-sleep 1s busy-wait polling on writes in
  cgbc_i2c_xfer_msg()
--

commit 34b68b6e849b6415bc3c8ac1499228bb79503270
Author: Markus Haberlander <markus.haberlander@rosenberger.com>

i2c: cgbc: Fetch the status of a write transfer

This commit polls the Congatec Board Controller I2C status after sending a
write command in cgbc_i2c_xfer_msg() until the controller is no longer busy,
propagating hardware errors and treating non-idle states as errors.

> diff --git a/drivers/i2c/busses/i2c-cgbc.c b/drivers/i2c/busses/i2c-cgbc.c
> index c936b650a2d7d..cf4a555061486 100644
> --- a/drivers/i2c/busses/i2c-cgbc.c
> +++ b/drivers/i2c/busses/i2c-cgbc.c
> @@ -254,6 +254,22 @@ static int cgbc_i2c_xfer_msg(struct i2c_adapter *ada=
p)
>  		ret =3D cgbc_command(cgbc, &cmd, cmd_len, NULL, 0, NULL);
>  		if (ret)
>  			goto err;
> +
> +		ret =3D read_poll_timeout(cgbc_i2c_get_status, status,
> +					status !=3D CGBC_I2C_STAT_BUSY, 0,
> +					USEC_PER_SEC, false, adap);

[Severity: Medium]
Should this read_poll_timeout() pass a non-zero sleep_us instead of 0?

With sleep_us set to 0, poll_timeout_us() skips usleep_range() and spins
tightly without sleeping or rescheduling on CONFIG_PREEMPT_NONE kernels.
Each iteration calls cgbc_i2c_get_status() -> cgbc_command(), which acquires
the shared MFD cgbc->lock and polls the board controller I/O ports.

During a write transfer (several milliseconds for 32 bytes at 50-100 kHz,
and up to a full second if a target clock-stretches SCL or the bus stalls),
this burns 100% CPU and contends on cgbc->lock with sibling MFD drivers such
as cgbc-wdt and cgbc-hwmon.

Because cgbc_i2c_xfer_msg() already runs in sleepable context, passing a
small non-zero sleep_us (for example 50-100 us) while keeping
sleep_before_read false avoids adding latency when the status is already
idle while yielding the CPU when the controller is busy.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-cgbc-i2c-s=
torage-devices-support-v9-0-4fa27a0815d3@bootlin.com?part=3D11
