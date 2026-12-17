Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797547486;
	b=SqbfdcpxQQvQeDWPQVT4F86BQEei1FsrHHSi4+droSRxkvsS5ZIZDAVbemJB3kuCaedZ
	 6DFbknVWToysXDzjQ5uvpQpaBhak0plfPbfbH4HjatyGAy7Q456Y3JPf6YWHSO6d+t8Xy
	 JiEjBvkfLGc6HeCtbO9QJgZ3xZmPPwm4FIShHOSYMjxBFzjyX8a2MvcemKQXoEXd5FLKa
	 A+KvPXm74muumCuN9tXS5lRcQC/lI4UQRYSck2K3XEXhqr1t3c6fUCkBJsWDIgr4kLiOA
	 p49TCDrr7+GPBAfI4mtxubhVkPjpZ3tARlFdep3U1Ykf9wo1l9nddrAOqpgx6l0NHCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797547486;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qbHMzdlIIQH/10qa7D6aYaoLL8ZzXz8e75MOmNQPdJg=;
	b=ipwpzV584ZOFUCm/LSJx9zS6ojDsdqqP4rJhcyOdMqaZzVtjSbM++9X+gpPJQw67Ed4M
	 UoQcZ8DTv/1962//fUixdvRvZJbm/woDI5Yheh/6uMXTEonm3v0RaCpgjUDm8J6aUXwZ9
	 MUU0pjagbwZVrHO/2zTfZU8w9v5W6Swi0lkY7ThUHc6wNk0pJ+hzpCJxAD/VLhwXyfeAl
	 RCZZmc+2rFYlMiHhLAkUZYhSeH2cQH2XWRWmzVoXo9H8hbsWAirUWO8VvAF9TxBuVTJ/+
	 GauwQxr+WNzn6JJOR6chg6Hl93YFoUrfXkqNiAVBWOZ02SuoSn6dtOOdQI03NL6Bjlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aFVsisX1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FFA4606A323;
	Thu, 17 Dec 2026 22:44:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aFVsisX1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B58F01F000D9;
	Thu, 17 Dec 2026 22:44:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797547486;
	bh=qbHMzdlIIQH/10qa7D6aYaoLL8ZzXz8e75MOmNQPdJg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aFVsisX1hR9QcQq2HZZ9gWijpTnr+RGEHQJxV3f6j6H1hTh/XVh3VinpW0nsETlFx
	 IN78xbGhT1Wtbvpa2jDuWHOHg33MbFUxrLHwZDldGDScAZyimZsl9mnwAVw7rLie6I
	 70zxlR5SWo8iZm1lQVrp9ZjEu4AVsGce5QkRmwvVtG6i2NSOe20QpNlRhNmVi2CRLR
	 gMX//d5QRYdIVXw7JmFyRV1LkGnMRzNUA9Kgq/vwZFLeus9c1M1V2FsDG28tS4MEAL
	 8GiyGUkV5GXQWWH8/bHCwJDUKRecLcGkb2A0aqTVq6wVqfFKZNdEXn6Jgdm/FXJfu7
	 vFGFJwn9sLXgQ==
Message-ID: <sashiko-outbox-276343@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 11/18] iio: adc: s2mpg10-meter: add accumulated
 energy channels
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIERyYXN6aWs=?= <andre.draszik@linaro.org>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261217-s2mpg1x-odpm-v2-11-662d53412758@linaro.org>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
 <20261217-s2mpg1x-odpm-v2-11-662d53412758@linaro.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 22:44:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] iio: adc: s2mpg10-meter: non-volatile CTRL2 breaks
  s2mpg10_meter_latch()
--

commit 817775d1e7d96d0e4431423c5512a62a0018da19
Author: Andr=C3=A9 Draszik <andre.draszik@linaro.org>

iio: adc: s2mpg10-meter: add accumulated energy channels

This commit exposes the PMIC's hardware power accumulators as
buffered-only IIO_ENERGY scan elements, using a delayed work item to
latch them before the 20-bit sample counter overflows.

> diff --git a/drivers/iio/adc/s2mpg10-meter.c b/drivers/iio/adc/s2mpg10-me=
ter.c
> index eb75d273d8053..0c4624e4f1ccb 100644
> --- a/drivers/iio/adc/s2mpg10-meter.c
> +++ b/drivers/iio/adc/s2mpg10-meter.c

[ ... ]

> +static int s2mpg10_meter_latch(struct s2mpg10_meter *st, bool discard)
> +{
> +	u8 acc_buf[S2MPG10_METER_NUM_SLOTS * S2MPG10_METER_ACC_BYTES];
> +	u8 cnt[S2MPG10_METER_ACC_COUNT_BYTES];
> +	u64 elapsed_ns, now;
> +	unsigned int val;
> +	u32 count;
> +	int ret;
> +
> +	lockdep_assert_held(&st->lock);
> +
> +	ret =3D regmap_set_bits(st->regmap, S2MPG10_METER_CTRL2,
> +			      S2MPG10_METER_CTRL2_ASYNC_RD);
> +	if (ret)
> +		return ret;
> +
> +	now =3D ktime_get_ns();
> +	fsleep(S2MPG10_METER_ASYNC_RD_US);
> +
> +	ret =3D regmap_read_poll_timeout(st->regmap, S2MPG10_METER_CTRL2, val,
> +				       !(val & S2MPG10_METER_CTRL2_ASYNC_RD),
> +				       100, S2MPG10_METER_ASYNC_RD_TIMEOUT_US);

[Severity: High]
Will regmap_read_poll_timeout() always time out here because
S2MPG10_METER_CTRL2 is cached?

In drivers/mfd/sec-acpm.c, s2mpg10_regmap_config_meter uses REGCACHE_FLAT
and its volatile_table only covers 0x40..0x8a, leaving S2MPG10_METER_CTRL2
(0x01) non-volatile.  regmap_set_bits() caches ASYNC_RD as set, and the
poll reads that cached value instead of the hardware, returning -ETIMEDOUT.

As a result, enabling buffered capture with any IIO_ENERGY channel fails
in s2mpg10_meter_postenable().  Leaving ASYNC_RD set in the cache also
causes later non-forced regmap_set_bits() calls to skip the bus write.
Marking S2MPG10_METER_CTRL2 volatile in drivers/mfd/sec-acpm.c fixes both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-s2mpg1x-od=
pm-v2-0-662d53412758@linaro.org?part=3D11
