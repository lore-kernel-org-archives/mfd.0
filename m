Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797547668;
	b=W5y+eGwHMo2YzGGRVSuZUkAE2e/8s9Df7GDkMj2ctXEllqWrsZARHDcn3l7yU84uPMxc
	 97Q8hh8MvwwUn1B1fK9PloIctbhjgxC5PAywcmu0YghSBsKe5ifmuFzeS0m/M1iaIQCfa
	 W9egTtcylpdUkC0fyqGeWPgGMlm83wbHokm3E0inIhmr53jYBuboQxGZBbQWu+77KYSMo
	 teJ3XyBNaG9O2h46jcsqHt5pB8NSP0VSL8X5pp+9BYA8+6PT1wOilrShMG2t2RYx+Pmwi
	 WvobBndMtCyINvlEt60mZ4HtGjqoyMQF0IfFQ6qnGWOjTjyCuxQSJT3IRJZirhDhETg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797547668;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MCudi3kNXrAazDDcaqVeZgYn9xXnONJO7u55zfop7GU=;
	b=jLAzW6TSlANIJu4GD4kNkEz/Plu8ux+NAI5xFdbQ9rOsyzerX6sdtAsWORtgVIAuQPYN
	 Kl4wug8R6gyW0f2J1sqVPURP6TgvIovVdOccyOnJ/l0J16gaj1BOJ8epS9FJitIpndgWO
	 PqySc/xAX/i8yy4cqHK7UBO8qAYCIzwcWrPR/7gMXMZkxccf97E94zpWyXAWypquhXjkV
	 8XSt1kjesGrHlgeEg5iuywz3eyABBgTXqveJHAAdSfmUEUMUz0j1mOQBlVUKNjC3LihZV
	 GpVaIQyZPiucV2grr4mFXGShQS9eAG95YrJhd6pQq3luLLkDZlp0jl/VQiAmfT6/dzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="EQYUZ/O7";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97785606A31D;
	Thu, 17 Dec 2026 22:47:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EQYUZ/O7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E94CE1F000D9;
	Thu, 17 Dec 2026 22:47:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797547668;
	bh=MCudi3kNXrAazDDcaqVeZgYn9xXnONJO7u55zfop7GU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EQYUZ/O71h6NaYQtmEOMT9PsVgejBU42PRboXd9iaqy3KNM7mOUaWhVT7GpS+UGg5
	 pjlLS0Kt1LV2KkwvpNC0MG9E+VbRn9RRCSl2bwE8lvc0aX5KwDf0TLMQshY4+DP6Om
	 j9SYNcFf7utWUs2fGlnh658geg9o2dtGCOQEhmegDt8AJbKt+S+IL8T4edRLf1ODzu
	 hpi9aDV5ssN7EYMcgd1bMfaOtizzzlBPzhOVI2iPea8wb5ZGdhPvGX+hU0SwmUPP5L
	 1RcDI+vl6XGeeAfWMd0bN+00q4DoPzlMmW08nMn3kSDW0rsz3jEBsGucb4Izh3bgRJ
	 LX51JGiKOBrMw==
Message-ID: <sashiko-outbox-276347@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 14/18] iio: adc: s2mpg10-meter: add S2MPG11 support
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIERyYXN6aWs=?= <andre.draszik@linaro.org>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261217-s2mpg1x-odpm-v2-14-662d53412758@linaro.org>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
 <20261217-s2mpg1x-odpm-v2-14-662d53412758@linaro.org>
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
Date: Thu, 17 Dec 2026 22:47:47 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] iio: adc: s2mpg10-meter: cached CTRL2 causes
  s2mpg10_meter_latch() timeout
- [High] iio: adc: s2mpg10-meter: regcache_drop_region() fails on
  REGCACHE_FLAT
--

commit 796c412a772bf59aba3b6f0a961279791d06f2f6
Author: Andr=C3=A9 Draszik <andre.draszik@linaro.org>

iio: adc: s2mpg10-meter: add S2MPG11 support

This commit adds S2MPG11 power meter support to the s2mpg10-meter driver
by adding its regulator input table, chip info, and OF/platform match
entries.

> diff --git a/drivers/iio/adc/s2mpg10-meter.c b/drivers/iio/adc/s2mpg10-me=
ter.c
> index b92e9c3ac076e..b733b5cf30fd2 100644
> --- a/drivers/iio/adc/s2mpg10-meter.c
> +++ b/drivers/iio/adc/s2mpg10-meter.c

[ ... ]

> @@ -138,6 +139,16 @@
>  #define S2MPG10_METER_DSM_TRIM_HIGH		GENMASK(7, 6)
>  #define S2MPG10_METER_DSM_TRIM_OFFSET_WA	28
> =20
> +/* Registers shared at identical addresses between S2MPG10 and S2MPG11 */
> +static_assert((int)S2MPG10_METER_CTRL1 =3D=3D (int)S2MPG11_METER_CTRL1);
> +static_assert((int)S2MPG10_METER_CTRL2 =3D=3D (int)S2MPG11_METER_CTRL2);

[Severity: High]
Can s2mpg10_meter_latch() ever see S2MPG10_METER_CTRL2_ASYNC_RD clear
when CTRL2 is cached in REGCACHE_FLAT?

In drivers/mfd/sec-acpm.c, s2mpg11_regmap_config_meter (like
s2mpg10_regmap_config_meter) sets cache_type to REGCACHE_FLAT and only
marks the read-only meter data registers volatile, omitting CTRL1 and
CTRL2.

When buffered capture uses an IIO_ENERGY channel, s2mpg10_meter_latch()
sets ASYNC_RD and polls CTRL2 with regmap_read_poll_timeout().  Because
CTRL2 is non-volatile, regmap_read() only returns the cached byte with
ASYNC_RD still set, so the latch always fails with -ETIMEDOUT.

Leaving CTRL1 and CTRL2 non-volatile also causes regmap_update_bits() on
those registers to bypass sec_pmic_acpm_bus_reg_update_bits() and write
full cached bytes.  Marking CTRL1 and CTRL2 volatile in the meter regmap
configs would fix both issues.

[ ... ]

> @@ -1841,12 +1911,14 @@ static const struct dev_pm_ops s2mpg10_meter_pm_o=
ps =3D {
> =20
>  static const struct of_device_id s2mpg10_meter_of_match[] =3D {
>  	{ .compatible =3D "samsung,s2mpg10-meter", .data =3D &s2mpg10_meter_inf=
o },
> +	{ .compatible =3D "samsung,s2mpg11-meter", .data =3D &s2mpg11_meter_inf=
o },
>  	{ }
>  };

[Severity: High]
Does hibernation thaw or restore always fail with -EINVAL on S2MPG11
(and S2MPG10) because the meter regmap uses REGCACHE_FLAT?

s2mpg10_meter_restore() sets st->needs_hw_init and calls
s2mpg10_meter_ensure_hw_init(), which invokes regcache_drop_region().
Since s2mpg11_regmap_config_meter uses REGCACHE_FLAT and
regcache_flat_ops has no .drop callback, that call always returns -EINVAL.

This leaves st->needs_hw_init stuck true so every later read or buffer
enable fails with -EINVAL, and if buffered capture was active,
st->resume_work retries and logs errors every second indefinitely.
Switching the meter regmap to REGCACHE_FLAT_S would add .drop support.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-s2mpg1x-od=
pm-v2-0-662d53412758@linaro.org?part=3D14
