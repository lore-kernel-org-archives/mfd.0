Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797438003;
	b=LJ9oJg365H+2iyVcS0IGX9EA44IT6lIxc0GZfoRn8PlCiTL9owAtbwmOGXheM/82KeXA
	 Y4VP+KrvToeoj7prDatrIha8g1m5D4LfbhTXFxnSv235gqA0h020Fvv/RL63wUEHOMEFE
	 OTKGLOTiAnA9cISCO9hsb2jjJDYs1nPZH1NCNfVN0u5lkqj1dTPY8Nk9nP5dctRer6tSm
	 YL14Y8i2b9inp7ZoCO8Izj7xMSDTLu/h7j5JWuYi/Q1OulmkuIZVHfeyMuWsUq1t7WS5G
	 6flRSdnu/UrJTRcOGztkZXPMkztLl+pqITfPg+scA5T+kfaXZQMZe2JywfEfBh3cHMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438003;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pR7F6w8zA0+FGkVvWLmE3cCLzOeqnZ3PvJ7fl0h4Nxg=;
	b=RK92TNQjckEttZlUYzzpVZDD0WgNbLPgwG/LSxF7paVpHPBWFHtTW5vdrMzQ6vW7c3NQ
	 Nn4gmfGz681zbfkk68aYde6YLkUKG3jf+6NWEWP8ljvrovziGVhkRbTlahIwyVvfiO2ff
	 2iZBANo10GGSA3oC+HRm87WCDFI1bwkqdnnsBqklh87tQ7zIAgQVc3YCCe9KpqnT3fJww
	 QlL3Y0ymFJ0Kra7NMYuPSNh++VbtDkCUHZ0Jt0YWkb4YqE8uYL8+CPlWrtoCKmPqlGcZz
	 Mg5551ZZwibGQFQlZphL0nCcHkFtmroBjrEXY5mF7njAQ/5XpmdfkT7Fq1SS77AcMdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="M/9FMK6q";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BC08606A320
	for <mfd@lists.linux.dev>; Wed, 16 Dec 2026 16:20:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BC08606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=M/9FMK6q
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so2553207a12.3
        for <mfd@lists.linux.dev>; Wed, 16 Dec 2026 08:20:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797438002; cv=none;
        d=google.com; s=arc-20260327;
        b=OQQfXRZ3db8g7sP5lKdETcaEQBre4kdilAYctVu98pNkUimhiA94HB6ForAcj9cjZl
         BCWFZK61aE+oOk0lkYegeBj6yq2SrXXWu0gMx7iwOCag/pGA99ngTdvvkC48rzY57L/H
         uLgqMvJX2H0W59x2ameCZjBMGTRWpOGAizgFOAiq/yscihGi+v/EGOoO4xMGVErnR1ue
         kgYychE52kWk4HEnt5CHIlwN7krelGPHJ+uyRcl33Kb9ueayU1AIOdshIhNQU5gDQARD
         dgOEdiAL935i2d3CBlDZd9mn8is8gLjpNRO/dmCwnaV3co4JmwcM2i512zXNTf2X8QRz
         Ck9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pR7F6w8zA0+FGkVvWLmE3cCLzOeqnZ3PvJ7fl0h4Nxg=;
        fh=uLfoQVhpkMdmx1rm6ARpXZAcM8Sem15LZ961RbXDAGI=;
        b=VfMAgnyNLS0kDJdDWr2A/7q2wngSn5K3QMdY2gcqQCr0j6pgYA3jLysJpUlxPj8N4I
         eIY82Snt8AGrcfWUHZyvaD/vl9SEkujUnpOwsCbIoVkqvme7Xg4bLBAxoI1H+/flAMrm
         XTE0KaRPcCKIJuLNZPBfTnq2U/4rmlwW5w4lbaXN5quPGnhm3K8s1kDDd2v8e22G50D+
         AEEibmRHB8aTAXx6LWSHfU3NQsiwZo7ei+Vsd+fFwhX4w1y/FybWzyyxTmJarnGvRNEG
         lSdMxg5BOmHy8GEnwOe5BfKBoTjIK2a495E5XiejD8onNVzFJUGMymCahSlY/YJFgLwM
         rDIA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797438002; x=1798042802; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pR7F6w8zA0+FGkVvWLmE3cCLzOeqnZ3PvJ7fl0h4Nxg=;
        b=M/9FMK6qJ3Helk9kjhHY2jPHcl4k11HgHgR0KvENX+eNloep7zxLJ2Ast1e/KHgkKa
         qKaL1mpu1psIVXzO+GkFL2OdST3I2pEuf609puOwUn9rAVjNWkyosv9XEblMweVr+Ch/
         EZACvJD4y7Bc4NZG+j4E+C+90Fu1eSG+XURdTv1cpNBLSfGoJHhC0ItxGw1XK/QeEGtu
         M1LAVTbHI/hwKYHnZB6ZjG2Hn4U67AVlfoOQXoxdDNPRsQZzIAX8hMlcaH2ktDVnUTxO
         a5x3jDgorwkkcK95NvO8vUF1Y1xJLjeJyYpyvp34In80onEiPJIDapFOxP7pLwxSjr9W
         vXqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797438002; x=1798042802;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pR7F6w8zA0+FGkVvWLmE3cCLzOeqnZ3PvJ7fl0h4Nxg=;
        b=0txCdzIoiKoFp4d2Bp1fQQLUELR/1cteUnLg13m6E2N4+DshoggLbwcK6yV6aUHREc
         OLB3OKkUGHjPdumzNrRZy9O0ahzLepLBZFJ88SIXM8dMtomJYsfMBu3LFh8gwpGMlRSX
         yWCJoLNn+yS2Bc9OWonK3Pwu1AJsXhFTR3t0NO9vTnNFrIDhoEFPH/myXCYXBpz7o5Xw
         zBk8iUXY8Gqth7XNmsRcwaOtBGb5S7OVTnGK0mkUukw1xYDZWbP1wO/pyGa1TbupVovi
         eQlbMV11cdIlnJCVNcEJu2kP6asIkteiYDNqLluIAHnw9kmMs6Z7h2iYu0n2rMRmwTOf
         eE2w==
X-Forwarded-Encrypted: i=1; AL+hErGNGpbFXyUP5dq0BlveKTMGz2hfELh+DJU+QVQmVvKLpRcrUNFJ9fLBDA88o1WV7qSFHqA=@lists.linux.dev
X-Gm-Message-State: AB4q+uFqbCrq5CklzRoAJvsuO2wt3LTvL8ze04m6WnExZWOjEnc0Gtex
	tg2r6RrIrigQ/P/hni0t/viXI82ibeYCOR4tG68/wLVnvhAWXqrEhnkkcrD8yVeE1PkoPKMF1mJ
	i3UbCrEYOCgIXz6FVMZIsdt2NrpNivriTRbEf/zip9w==
X-Gm-Gg: AZFdTZfv7SoA3JVKv4vgw76JUtOcPf07RrDycti5SLEVynx/VGGc+rz32ry3tVG0hHo
	Lnr+tx5C+ZlqGIecH2Xy3XL8fHrXmDgMoM5v4icXU01ppWwcoVr2WMjhLOapTanPMCbkOMQEdnH
	GsIxOI9Z7SCQm5dVUIJllxNeX3X05lalIB2a+hwjsOvJcYYZgYgcN27WQTC5f8EEo9NVwPb0EWk
	ny9buE8HUsJhyzTtOYVWLj5TZpjqVPY8Wf7R0LNo9NNPgDGszPHRFgmzm4GgnmoSpJPN47FtLsm
	/eLt4oM7kJY3ggZpuK+CX+6UYvDWRV1iR+6t3apFuaunkcb7qZmzLbpj6RveWrv14AfO3wAPu0v
	tQPZA9Jqw8V10eCEmA8dL2j0XLP6pOVil9bc5EqE9URpDxJjrwJ10LFQSU0t6t1ICuARc6Y+lVD
	cppwwlxGO83UcvJWTJ
X-Received: by 2002:a05:6402:60c:b0:6c8:4534:b242 with SMTP id
 4fb4d7f45d1cf-6c931ea9792mr1756258a12.13.1797438001803; Wed, 16 Dec 2026
 08:20:01 -0800 (PST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261216-sec-acpm-fixes-v2-0-6f20d64def7a@linaro.org> <20261216-sec-acpm-fixes-v2-1-6f20d64def7a@linaro.org>
In-Reply-To: <20261216-sec-acpm-fixes-v2-1-6f20d64def7a@linaro.org>
From: Peter Griffin <peter.griffin@linaro.org>
Date: Wed, 16 Dec 2026 16:19:50 +0000
X-Gm-Features: Aa3M54rXfmMcHNBrFrRk3Bwsj3Gpz3zvkeoDQMbwcC4LF29dYx9xrlIh22hLd_4
Message-ID: <CADrjBPpxdZRgqB4Z_sPUZnEjy9FZB_==y2ZcRL5wc+iWP-h8Cg@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] mfd: sec: Mark s2mpg1x METER_CTRL2 as volatile
To: =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Cc: Lee Jones <lee@kernel.org>, Tudor Ambarus <tudor.ambarus@linaro.org>, 
	Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
	linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, 16 Dec 2026 at 14:17, Andr=C3=A9 Draszik <andre.draszik@linaro.org>=
 wrote:
>
> The meter regmaps of the S2MPG10 and S2MPG11 cache the METER_CTRL2
> register. METER_CTRL2 contains the ASYNC_RD and ONESHOT_RD bits though.
> Setting one of them makes the PMIC transfer measurement data into the
> readable data registers, and the PMIC clears the bit afterwards.
>
> With the register cached, regmap doesn't notice that the PMIC has
> cleared the bit: it skips the write when the bit is set a second time,
> and reads return the stale cached value. Measurement data can therefore
> be latched only once.
>
> Mark METER_CTRL2 as volatile.
>
> Fixes: 5338709089b7 ("mfd: sec: Add support for S2MPG10 PMIC")
> Fixes: 3a17ba6557e2 ("mfd: sec: Add support for S2MPG11 PMIC via ACPM")
> Cc: stable@vger.kernel.org
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
> ---

Reviewed-by: Peter Griffin <peter.griffin@linaro.org>

>  drivers/mfd/sec-acpm.c | 18 ++++++++++++++----
>  1 file changed, 14 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/mfd/sec-acpm.c b/drivers/mfd/sec-acpm.c
> index dfba9e08e09e..b62372235a88 100644
> --- a/drivers/mfd/sec-acpm.c
> +++ b/drivers/mfd/sec-acpm.c
> @@ -187,6 +187,11 @@ static const struct regmap_range s2mpg10_meter_ro_re=
gisters[] =3D {
>         regmap_reg_range(0x40, 0x8a), /* Meter data */
>  };
>
> +static const struct regmap_range s2mpg10_meter_volatile_registers[] =3D =
{
> +       regmap_reg_range(0x01, 0x01), /* METER_CTRL2 (self-clearing bits)=
 */
> +       regmap_reg_range(0x40, 0x8a), /* Meter data */
> +};
> +
>  static const struct regmap_access_table s2mpg10_meter_wr_table =3D {
>         .yes_ranges =3D s2mpg10_meter_registers,
>         .n_yes_ranges =3D ARRAY_SIZE(s2mpg10_meter_registers),
> @@ -200,8 +205,8 @@ static const struct regmap_access_table s2mpg10_meter=
_rd_table =3D {
>  };
>
>  static const struct regmap_access_table s2mpg10_meter_volatile_table =3D=
 {
> -       .yes_ranges =3D s2mpg10_meter_ro_registers,
> -       .n_yes_ranges =3D ARRAY_SIZE(s2mpg10_meter_ro_registers),
> +       .yes_ranges =3D s2mpg10_meter_volatile_registers,
> +       .n_yes_ranges =3D ARRAY_SIZE(s2mpg10_meter_volatile_registers),
>  };
>
>  static const struct regmap_config s2mpg10_regmap_config_meter =3D {
> @@ -336,6 +341,11 @@ static const struct regmap_range s2mpg11_meter_ro_re=
gisters[] =3D {
>         regmap_reg_range(0x40, 0x9c), /* Meter data */
>  };
>
> +static const struct regmap_range s2mpg11_meter_volatile_registers[] =3D =
{
> +       regmap_reg_range(0x01, 0x01), /* METER_CTRL2 (self-clearing bits)=
 */
> +       regmap_reg_range(0x40, 0x9c), /* Meter data */
> +};
> +
>  static const struct regmap_access_table s2mpg11_meter_wr_table =3D {
>         .yes_ranges =3D s2mpg11_meter_registers,
>         .n_yes_ranges =3D ARRAY_SIZE(s2mpg11_meter_registers),
> @@ -349,8 +359,8 @@ static const struct regmap_access_table s2mpg11_meter=
_rd_table =3D {
>  };
>
>  static const struct regmap_access_table s2mpg11_meter_volatile_table =3D=
 {
> -       .yes_ranges =3D s2mpg11_meter_ro_registers,
> -       .n_yes_ranges =3D ARRAY_SIZE(s2mpg11_meter_ro_registers),
> +       .yes_ranges =3D s2mpg11_meter_volatile_registers,
> +       .n_yes_ranges =3D ARRAY_SIZE(s2mpg11_meter_volatile_registers),
>  };
>
>  static const struct regmap_config s2mpg11_regmap_config_meter =3D {
>
> --
> 2.98.0.rc1.278.g4ba0cf19fe-goog
>
