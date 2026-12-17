Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797547685;
	b=tIjna1dChRq2O8omgHtCLrzYpEFK6+XniwpuQAsJNKexecz6hAtI4bPlQR3t9i8KMAtK
	 J4/eQUp3GeocjNC0kbYJQR7IIKAZLnIHTwk6Lr4qL5GzyyU6OLaHa4zBAzRQVMm5e9DSm
	 bntgEzfha7StLjrFcg64fPU3Pl5+XWOKRVdqOzwdIDGDLobfurHJeZ6VymqOk8JHXltN3
	 hq+28w02cFIocLm2SRkiQAAiDAIsSxPbcPjS5Y80gpHGZlB/8s1Pgp/+MrVfKW4GeE3GW
	 8yIvEErrvsYo6Y99Lll54Ex/MkIK3QodPF9ITPy4o7BOa3tl/kC9HKtwguCnp+nyZtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797547685;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=K+6TIuQH+tw++3Ze7aT8CKMtFHV9fFOpuCevBDZeK00=;
	b=jv9VXPSNjaItcFswclEnlQTbvCspzzAE+lBJL+LxJy5UPQaDFL6fKv1z7XtJECWPFBGJ
	 c6/TMqFg00XdI4SxWY/usgFSRq5UsCOEADpTXgQIoL9SSPJITQVabNGilBcMOFkpLJ1T6
	 ht8VF/g4928bj9k1gL1dU/mVhXbbbKXAo3qju3x9FGFudVyrFJLMIq9fgKU4oTrUxwljm
	 5fqsq+49x4mLSnP5xMDULWNH9xxOxXpW+fqH08o4qTPRJ8K41QIQ1EF6Pfk6ErTugzKOp
	 LL3P3dJSVbuEvDmqi6Qy6cRMjt21wndjWjgnSwrVnjZDrcET5E6dKsI11NvJTqdud7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k6FmBKYB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 011BA606A31D;
	Thu, 17 Dec 2026 22:48:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k6FmBKYB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E8691F000D9;
	Thu, 17 Dec 2026 22:48:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797547684;
	bh=K+6TIuQH+tw++3Ze7aT8CKMtFHV9fFOpuCevBDZeK00=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=k6FmBKYB6yLg8X+cWdTrNyTOOq/K5WDDXRORPY/yUdTUEKpcs9A0/f7Mb2ZeTFpKu
	 VacPYYd4C1Qd8WVA4stOwSDA243OwT7soIlGb8qfPqxSfvWKjwscyidsYjZ1L8gmAV
	 JfsPYIwjmlfiZoUClATMOVWK6/4MKW1p/p0lux3WmZFdzwQIaCJgQf7s6GKnrBmNw1
	 Ij7xITeogq7/nZJwhraBwf17Hy2Kt6vwVu4UZnt0c5is0LBh2UxDbR7obccEx5kEFg
	 XlZnFbsy1CAueNvi2hMT0o9GplMByRg5pTcJRAPkcI/GAzPr3gMkSFTfb2zJAPp0oL
	 Nr+VSvhRE7G6A==
Message-ID: <sashiko-outbox-276348@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 12/18] iio: adc: s2mpg10-meter: add suspend and
 resume support
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIERyYXN6aWs=?= <andre.draszik@linaro.org>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261217-s2mpg1x-odpm-v2-12-662d53412758@linaro.org>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
 <20261217-s2mpg1x-odpm-v2-12-662d53412758@linaro.org>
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
Date: Thu, 17 Dec 2026 22:48:03 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] iio: adc: s2mpg10-meter: regcache_drop_region() fails on
  REGCACHE_FLAT
- [High] iio: adc: s2mpg10-meter: CTRL2 not volatile breaks
  s2mpg10_meter_latch()
--

commit 3b5cb560fc82ab0b4872d2b62aa2f4087a856a07
Author: Andr=C3=A9 Draszik <andre.draszik@linaro.org>

iio: adc: s2mpg10-meter: add suspend and resume support

This commit adds system suspend, resume, and hibernation PM callbacks to
stop the S2MPG10 power meter on suspend and restart it asynchronously via
delayed work on resume.  For hibernation, it restores the DSM trim offset
before power-off and invalidates the regmap cache before reinitializing
hardware on thaw and restore.

> diff --git a/drivers/iio/adc/s2mpg10-meter.c b/drivers/iio/adc/s2mpg10-me=
ter.c
> index 0c4624e4f1ccb..0a3fc465315fd 100644
> --- a/drivers/iio/adc/s2mpg10-meter.c
> +++ b/drivers/iio/adc/s2mpg10-meter.c

[ ... ]

> @@ -617,6 +663,30 @@ static int s2mpg10_meter_hw_init(struct s2mpg10_mete=
r *st)
>  	return s2mpg10_meter_dsm_trim_init(st);
>  }
> =20
> +static int s2mpg10_meter_ensure_hw_init(struct s2mpg10_meter *st)
> +{
> +	int max_reg, ret;
> +
> +	lockdep_assert_held(&st->lock);
> +
> +	if (!st->needs_hw_init)
> +		return 0;
> +
> +	max_reg =3D regmap_get_max_register(st->regmap);
> +	if (max_reg >=3D 0) {
> +		ret =3D regcache_drop_region(st->regmap, 0, max_reg);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	ret =3D s2mpg10_meter_hw_init(st);
> +	if (ret)
> +		return ret;
> +
> +	st->needs_hw_init =3D false;
> +	return 0;
> +}

[Severity: High]
Can regcache_drop_region() ever succeed on this regmap?

In drivers/mfd/sec-acpm.c, s2mpg10_regmap_config_meter uses REGCACHE_FLAT,
and regcache_flat_ops does not implement .drop, so regcache_drop_region()
always returns -EINVAL.

On hibernation thaw or restore, s2mpg10_meter_restore() sets
st->needs_hw_init, so s2mpg10_meter_ensure_hw_init() fails before clearing
it.  All subsequent reads and buffer enables then fail with -EINVAL, and an
active buffer leaves s2mpg10_meter_resume_work() retrying every HZ forever.

Switching the meter regmap in drivers/mfd/sec-acpm.c to REGCACHE_FLAT_S
would allow dropping the cache across hibernation.

[ ... ]

> @@ -642,6 +712,57 @@ static void s2mpg10_meter_refresh_work(struct work_s=
truct *work)
>  	schedule_delayed_work(&st->refresh_work, delay);
>  }
> =20
> +static void s2mpg10_meter_resume_work(struct work_struct *work)
> +{

[ ... ]

> +	if (st->num_energy_slots) {
> +		ret =3D s2mpg10_meter_latch(st, true);
> +		if (ret) {
> +			s2mpg10_meter_stop(st);
> +			dev_err_ratelimited(st->dev,
> +					    "failed to latch meter on resume: %d\n",
> +					    ret);
> +			schedule_delayed_work(&st->resume_work, HZ);
> +			return;
> +		}
> +	}

[Severity: High]
Does s2mpg10_meter_latch() always time out because S2MPG10_METER_CTRL2 is
not marked volatile?

In drivers/mfd/sec-acpm.c, s2mpg10_meter_volatile_table only covers
0x40..0x8a, omitting S2MPG10_METER_CTRL1 and S2MPG10_METER_CTRL2.  After
s2mpg10_meter_latch() sets ASYNC_RD, regmap_read_poll_timeout() keeps
reading the cached bit as set and returns -ETIMEDOUT.

When energy channels are enabled, this causes s2mpg10_meter_resume_work() to
stop the meter and reschedule itself every HZ forever without setting
st->running, and s2mpg10_meter_suspend() fails to latch accumulators.

Because CTRL1 and CTRL2 are non-volatile, regmap_update_bits() also bypasses
the ACPM bus atomic update_reg callback and writes cached bytes instead,
risking clobbering firmware-managed bits like NTC_SAMP_RATE.  Marking both
registers volatile in drivers/mfd/sec-acpm.c would fix both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-s2mpg1x-od=
pm-v2-0-662d53412758@linaro.org?part=3D12
