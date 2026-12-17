Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797547324;
	b=a8IA1FuhSNoxwYDWymvEGR5onAJ4GwRjk2J2Au3PGeuamJOGiW7SV4l40F7F6JFPvwvJ
	 9/dJytBGJA2GPkdPT97SDxnlOZAaO9TDV/kYLbIZf5AiHSwoxzE/C1Qdt3DiqwGYniyMg
	 iWOKLdLQNdWKbjhu+jDGsI5034EYcpvG5UgcPk8p/CmmDFl19d5CVVO2BE6c760yuJKVu
	 4dQDtVwzhaAvyupxWzcwoj5B9zIJtzv72ktHsOK32/6KoaGeAXR+l/egbkG3vLt0DFseH
	 0urVyUuhcigx9OjiHpQw++C9ouX6u8bihBsx+EE+FYG5WZiuqn+qnJQAoo4Cg+SCqdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797547324;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wPeM7g+o9OLY6KB5wx+kasrkgzQIdrCCOpwBZ3AAnvQ=;
	b=5Lemk8Yogi7Yrd54sXULhspECSN/d9KbS6847v/6qhAoiZKKrDWHHx+f+nKPjuNIucoR
	 XLMTYdumNjiEPFOhxTMdXB104Ne/UxGFeiBcYvpOJGKqn195iEp2OI++ZxtQbaNf14Brn
	 QzTCTwwNprtjxlFNVzt6LuBwm1UGkh75vXApBAvE12eH42VDAfkGFpGd29Xrh0hXIFYop
	 wSkEs26BTUJf4pcSwUG42RyY7jQ6rLZh3FqN8xPIrXwP2FteJT9Cs9pvSYPx6sjZJ1dhn
	 ME3QSMacB+6vimfJzbOYRGBA26S1yd1L5yse4DdMBIW0tk+8/4aEshspxSRb3XuXHFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=COdN1uLd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C790606A323;
	Thu, 17 Dec 2026 22:42:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=COdN1uLd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF2131F000D9;
	Thu, 17 Dec 2026 22:42:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797547324;
	bh=wPeM7g+o9OLY6KB5wx+kasrkgzQIdrCCOpwBZ3AAnvQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=COdN1uLdyiUy8oaR2UiD87agJ4E5Mlj8ZBp7hwwcRszj+9HuUGPGZAtTUl88OWb9Z
	 dglXIBz2uj/5eANirNv3y4pKRQ6MA9cGvfeEmFuCKy9bz9wpWQtdBt92d2bCn1CnuH
	 9JhHy5EBPhajTGOgkuj6zTwTydpbxjEWzFFGMlrePTaC8rVL8H7dkyg7AGKcE4ceNH
	 yG0/0lbprhy7OgYZZsTzH+4nnmY2q1ou/GOOMLNfrnXh79Kob2zz6bN8LldyjvNE2o
	 wjNL9nkBuObTqXp+LBeGHxTBhoDfjulQvZ16PHxrT4YCE4rtz/axF9cQvFQ9woSBvj
	 T1g90syHEY/8Q==
Message-ID: <sashiko-outbox-276335@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 09/18] iio: adc: s2mpg10-meter: add sampling
 frequency control
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIERyYXN6aWs=?= <andre.draszik@linaro.org>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261217-s2mpg1x-odpm-v2-9-662d53412758@linaro.org>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
 <20261217-s2mpg1x-odpm-v2-9-662d53412758@linaro.org>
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
Date: Thu, 17 Dec 2026 22:42:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] iio: adc: s2mpg10-meter: torn rate read in
  s2mpg10_meter_read_raw()
--

commit 7ecb359a23a1aa6b5eb1669e02cc79431052299b
Author: Andr=C3=A9 Draszik <andre.draszik@linaro.org>

iio: adc: s2mpg10-meter: add sampling frequency control

This commit adds per-channel sampling_frequency attributes for the S2MPG10
meter's internal and external rate domains, along with dynamic settling
delays after rate changes.

> diff --git a/drivers/iio/adc/s2mpg10-meter.c b/drivers/iio/adc/s2mpg10-me=
ter.c
> index 2929c02472f3e..1bed1bf27f908 100644
> --- a/drivers/iio/adc/s2mpg10-meter.c
> +++ b/drivers/iio/adc/s2mpg10-meter.c

[ ... ]

> @@ -500,11 +556,106 @@ static int s2mpg10_meter_read_raw(struct iio_dev *=
indio_dev,
>  		default:
>  			return -EINVAL;
>  		}
> +	case IIO_CHAN_INFO_SAMP_FREQ: {
> +		const int *freq;
> +
> +		if (s2mpg10_meter_is_ext_power(chan)) {
> +			const int *int_freq =3D
> +				s2mpg10_meter_int_freqs[READ_ONCE(st->int_rate)];
> +			const int *ext_freq =3D
> +				s2mpg10_meter_ext_freqs[READ_ONCE(st->ext_rate)];
> +
> +			freq =3D s2mpg10_meter_freq_uhz(int_freq) <=3D
> +			       s2mpg10_meter_freq_uhz(ext_freq) ?
> +			       int_freq : ext_freq;

[Severity: Low]
Can these two separate READ_ONCE() loads of st->int_rate and st->ext_rate
produce a torn read of the effective external power sampling frequency?

iio_read_channel_info() calls read_raw() without holding a lock against
concurrent s2mpg10_meter_write_raw() writes, and st->lock in write_raw()
does not exclude lockless readers.  Starting from int_rate =3D 7 (1000 Hz)
and ext_rate =3D 0 (7.628125 Hz):

CPU0                                CPU1
s2mpg10_meter_read_raw()
  READ_ONCE(st->int_rate) -> 7
                                    s2mpg10_meter_write_raw()
                                      WRITE_ONCE(st->int_rate, 0)
                                    s2mpg10_meter_write_raw()
                                      WRITE_ONCE(st->ext_rate, 4)
  READ_ONCE(st->ext_rate) -> 4
  min(1000, 122.05) =3D 122.05 Hz  <-- torn read

CPU0 reports 122.05 Hz even though the effective external power rate moved
from 7.628125 Hz to 7.8125 Hz and was never 122.05 Hz.

Packing both rate indices into a single word read with one READ_ONCE()
would prevent the torn snapshot without blocking readers behind fsleep()
in s2mpg10_meter_start().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-s2mpg1x-od=
pm-v2-0-662d53412758@linaro.org?part=3D9
