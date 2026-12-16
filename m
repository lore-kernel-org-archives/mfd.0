Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797438073;
	b=sJLj0yLsG1spPWnrlc3TsUS+d5YLqSzE2puUgLjLs0fSGVu5ZkeVScf7mtBMHuZufgyB
	 wnBDuOeuciFH1hmpjgonq0m21w5r+/JtxxKzjX21cV5eEFVjP7k5bv1j4yKGfQzT36RHD
	 4F9OGfffKPYYc4nxyyXod/qByvnXu89225wOzYXuSVM8oN2svOJQPI36Md8C6udwxanBs
	 jvbIbUQBxdwV2R3YABLdh6HAxHxGJppj2hZbQIwt7XVH5+sI0JfzaRc2GAdxb5y9fdjMJ
	 nD6pLEwhl2UKyMWD5yQi4euaun012iN/9n2KyY4l0WVxH5W1zKICtDkSX7V4QmzoA9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438073;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IOZ6Kf90xZliisGiHiDl8102GDPQn/E+frMZE6VjxCk=;
	b=LEp+C9ZA9zB/B/+wrFXtv6rUApCOagH7Zaqfj/4nDDyq9mnfxmrvMVnANagM5tlZaDAy
	 lckkm24hY/PhgRrMJpYbEYhPOUfijF6EfW/+dwky215t6yqv5z8nr9ZEgzB/yYaVnYVpu
	 M4WBxpdtyQ4EYAn84mDbLfpqmcRIS6I7K0gQ1m4PRRAFXVIhy+37mSMlkAK7Bu4kVDqg+
	 tpKLEKYLmCR/TEkxNXCuRk9HT0M87EDWL8p2mWbf2S3dbYw+k5ektVcgGe/GtIAH2WLr9
	 Y1eglpJz4dL80telAKkA3TVLO0k7GaqosiDFIXWnGWxdHQxH6D+uQdPlRsTSd7W3v5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=RDd4iVUZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A821606A320
	for <mfd@lists.linux.dev>; Wed, 16 Dec 2026 16:21:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A821606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=RDd4iVUZ
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso341654a12.1
        for <mfd@lists.linux.dev>; Wed, 16 Dec 2026 08:21:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797438071; cv=none;
        d=google.com; s=arc-20260327;
        b=ZtB0zhWmUOQ7GBcxHQ/+zsmRH3BYeXxdDoEYMZUmuDz5TbexJpY1SLR95WYAOa7FsK
         IXXeL1v34iMlG8mL44Y3yr4eITCtMJ4iFCL3WQjv2rWyQjQl3Tvfs+Ux3UgANcmiHbOJ
         V/XcJ2UTnfpTg7KPnb8J0OwwLYtcGbOsEkysQI017IRoOWO8JVyTrHzsENwPkVVtV0og
         2svzKXpcdrGO+CPlGHjcqr5GbDPvEQvhpusLRl12sZ88xw/iGDD1DEnmDM11YDUM1APm
         D7NE+cUiSuDBnnJp86Q0eKV32fP+nyX+UCHtdczknQhk5D5/+rM7I394S9ycucL78Pm1
         d9TA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IOZ6Kf90xZliisGiHiDl8102GDPQn/E+frMZE6VjxCk=;
        fh=zwB8K7evyPyQiWgGOGiARPkNVxeKJa4Rkk4rZfR5vHU=;
        b=F6eDw7DCnlPD8Cc//d/WpX9QQJSFS5890WkI4QWo2inlBo89iujladbd45T3SnCnAM
         fDWISEqmROFKifekQAK8wUUulZNb+S9j/Vjz2fd/ZtVvT/0LaAMSM3h2ulWWtJwSIeFD
         b87LOpkuBY17ilHPDPCD53gHE76GzLG4V1Mz4l2ISkqdJY9nMN1yuiyl+WUxCzaiyziw
         pciVBhgBfgGoqspeU2OPq/lThZ72VqaVWLOupMg2RmykPzcUcEohGoMJWcm6RmFNkhXS
         SVbiLO7upzoj7yxMTj15i4jFXkiKe6ZfUqmMOGQCeqYYzTFWOjHs06F00xDPKph0LSqz
         mx2A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797438071; x=1798042871; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IOZ6Kf90xZliisGiHiDl8102GDPQn/E+frMZE6VjxCk=;
        b=RDd4iVUZDpgeYWWrL0rcEFEMzrOsb0HNhibM3qG6VPuUx6TgXLN1siJPFVEfkG8wDA
         j5z9Pxj1/At0XiVqX4HFilLae4/3qePi+0VS6nZJdoKaygQ+eqKlJTneENK8fOzoxRzi
         0xy33N8UP0I+L2xZsSR9YgHVBFd3zeIu9jx9ijMmjPS79FsFCVXtJlU81+jEn8YoxzSt
         hlMQYGE4QPo/2TZEXq3rLW4MV5tVMzOdHH+qXmYMiqnvHGcZH5yiRckqK6G1nMsnZSrY
         ri5mfYpPz8n7EiwYr9LLPnaAqdcCe49UA6iYuaw1Tas8sK2Ia3Hs+YmTnVf6iQ7uVgdK
         /Jiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797438071; x=1798042871;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IOZ6Kf90xZliisGiHiDl8102GDPQn/E+frMZE6VjxCk=;
        b=JRbUn4JznDcJ3kmhXE/diE7TFHaixkEbP19hie64kES9AnhRTZD71XdtVk7wL0KfA5
         DfoiTlK9LluNEMOdmWqNlKF+pSbZflzPAhEr1ENgQFIa0XzjfxcRKN48qFp8+YF9fxFQ
         12rj38IqrUjguOrMItpZ0VxMwMDQjbBV1ee3dJ4Q1M/cb1xhXX9lZfnw1aMEwh3tgs69
         GxZyypQDr4MRRsW6psbVMDDoChIZ3+3dEEu5sFl9mm1GaEfNcJx2ntwH/NzXOXOUsX23
         CTPvhV/HXQbHVwnMsbl6AsK7tAFh4sy2zF8IHF5sGQOC2nk3Uf4BFEJ5NzNJJPdY9Gda
         dIMA==
X-Forwarded-Encrypted: i=1; AL+hErEbG5QkYJ98q9nDwJLLmX0DylLTONXc7elVrKiQ7WutPEQROdy2nVMIfwaV00+mdTK+iv8=@lists.linux.dev
X-Gm-Message-State: AB4q+uFgyY5T6xJzMzdCMx5yvk2a3MApzq4Cc1pMheAl+m8FQdGRkVN/
	2dSiKeciN7xW9nHCJyoqhszkzFf8PtIhUeGxlcq4CBn47fc1rx+lXjGPh/+CQupnJAz4esGToZF
	5qxkG6CNsR9PzYbqfN7+ShX8BtUi5bYhNhSDd1+nGGw==
X-Gm-Gg: AZFdTZfSReUcEMMQ/2gFx60uSfyrShWpTBB8jljgJSs/OvcscjSx3LZemb2Zg/wBrnz
	YXkXhu+usJEbo+EIfzVTjwgq2mrVuKwNDVsJUxjG0kC3K6a2xRcXneEP5wKh9StNvZ9e78r861n
	4agh0AA9kf+DlTLdoLVtokxMBYDZ0j8at5BVwEzvNTFkglbmIjDCb+eULRPRHPjAVTS7FqNvCFE
	9cqccSnst/8MzjFoXpkMK6aCPer7tNL7Du9cA1IP/PJbqv6Truro2cpAotmGy2IUhheHjkYFHmj
	fq3wbMh1TpRZlLHAt48zwzFMZvKEha2onLBDZRqdO/rO6YXE3SP2sznbV6RfaHi4pxOyYxqHBpm
	VsC5Dw4IePW0WRcsjU8Ok1xha+DiSKpu0SOnHmn1hCVjxKd1NMXD7zw8j4pOMcb7Ty+3AGEBdvs
	6RMA61tbQY3Z48z4vQ2xL/lFkBPJ7AytZdST43/g==
X-Received: by 2002:a05:6402:438b:b0:6c8:2c89:5c1a with SMTP id
 4fb4d7f45d1cf-6ca905b89f9mr329126a12.5.1797438071274; Wed, 16 Dec 2026
 08:21:11 -0800 (PST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261216-sec-acpm-fixes-v2-0-6f20d64def7a@linaro.org> <20261216-sec-acpm-fixes-v2-2-6f20d64def7a@linaro.org>
In-Reply-To: <20261216-sec-acpm-fixes-v2-2-6f20d64def7a@linaro.org>
From: Peter Griffin <peter.griffin@linaro.org>
Date: Wed, 16 Dec 2026 16:20:58 +0000
X-Gm-Features: Aa3M54otGvCyfw6MJrINRuEwIXfkpyqPlV20bgp6XhSQ44vS4zva9Om88SXKtSs
Message-ID: <CADrjBPoKcYCFZBodi=cf-MM+6YeZOpDONJKXXKgc=0m2PCOUnA@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] mfd: sec: Use REGCACHE_FLAT_S for s2mpg1x regmaps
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
> All S2MPG10 and S2MPG11 regmaps in sec-acpm use REGCACHE_FLAT with
> .num_reg_defaults_raw. This causes two problems:
>
>   * REGCACHE_FLAT does not implement .drop, so when an ACPM write to a
>     non-volatile register fails, regmap cannot invalidate the cached
>     entry and subsequent reads return the failed write's value instead
>     of hardware state.
>   * The common and meter regmaps on both PMICs, as well as the S2MPG11
>     PMIC regmap, have unreadable register gaps left invalid in the cache
>     bitmap by regcache_hw_init(). When debugfs inspects those gaps,
>     regcache_flat_read() warns about a zero-initialized flat cache and
>     returns 0.
>
> Switch all seven s2mpg1x regmap configs to REGCACHE_FLAT_S so failed
> writes drop their cache entry and unpopulated entries return -ENOENT.
> Also drop .num_reg_defaults_raw so cacheable registers are populated
> from hardware on demand instead of triggering eager probe-time ACPM
> reads.
>
> Fixes: 5338709089b7 ("mfd: sec: Add support for S2MPG10 PMIC")
> Fixes: 3a17ba6557e2 ("mfd: sec: Add support for S2MPG11 PMIC via ACPM")
> Cc: stable@vger.kernel.org
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
> ---

Reviewed-by: Peter Griffin <peter.griffin@linaro.org>

>  drivers/mfd/sec-acpm.c | 21 +++++++--------------
>  1 file changed, 7 insertions(+), 14 deletions(-)
>
> diff --git a/drivers/mfd/sec-acpm.c b/drivers/mfd/sec-acpm.c
> index b62372235a88..dbf0fa7bd2df 100644
> --- a/drivers/mfd/sec-acpm.c
> +++ b/drivers/mfd/sec-acpm.c
> @@ -89,8 +89,7 @@ static const struct regmap_config s2mpg10_regmap_config=
_common =3D {
>         .rd_table =3D &s2mpg10_common_rd_table,
>         .volatile_table =3D &s2mpg10_common_volatile_table,
>         .precious_table =3D &s2mpg10_common_precious_table,
> -       .num_reg_defaults_raw =3D S2MPG10_COMMON_SPD_DEBUG4 + 1,
> -       .cache_type =3D REGCACHE_FLAT,
> +       .cache_type =3D REGCACHE_FLAT_S,
>  };
>
>  static const struct regmap_range s2mpg10_pmic_registers[] =3D {
> @@ -142,8 +141,7 @@ static const struct regmap_config s2mpg10_regmap_conf=
ig_pmic =3D {
>         .rd_table =3D &s2mpg10_pmic_rd_table,
>         .volatile_table =3D &s2mpg10_pmic_volatile_table,
>         .precious_table =3D &s2mpg10_pmic_precious_table,
> -       .num_reg_defaults_raw =3D S2MPG10_PMIC_LDO_SENSE4 + 1,
> -       .cache_type =3D REGCACHE_FLAT,
> +       .cache_type =3D REGCACHE_FLAT_S,
>  };
>
>  static const struct regmap_range s2mpg10_rtc_registers[] =3D {
> @@ -172,8 +170,7 @@ static const struct regmap_config s2mpg10_regmap_conf=
ig_rtc =3D {
>         .max_register =3D S2MPG10_RTC_OSC_CTRL,
>         .rd_table =3D &s2mpg10_rtc_rd_table,
>         .volatile_table =3D &s2mpg10_rtc_volatile_table,
> -       .num_reg_defaults_raw =3D S2MPG10_RTC_OSC_CTRL + 1,
> -       .cache_type =3D REGCACHE_FLAT,
> +       .cache_type =3D REGCACHE_FLAT_S,
>  };
>
>  static const struct regmap_range s2mpg10_meter_registers[] =3D {
> @@ -217,8 +214,7 @@ static const struct regmap_config s2mpg10_regmap_conf=
ig_meter =3D {
>         .wr_table =3D &s2mpg10_meter_wr_table,
>         .rd_table =3D &s2mpg10_meter_rd_table,
>         .volatile_table =3D &s2mpg10_meter_volatile_table,
> -       .num_reg_defaults_raw =3D S2MPG10_METER_BUCK_METER_TRIM3 + 1,
> -       .cache_type =3D REGCACHE_FLAT,
> +       .cache_type =3D REGCACHE_FLAT_S,
>  };
>
>  static const struct regmap_range s2mpg11_common_registers[] =3D {
> @@ -273,8 +269,7 @@ static const struct regmap_config s2mpg11_regmap_conf=
ig_common =3D {
>         .rd_table =3D &s2mpg11_common_rd_table,
>         .volatile_table =3D &s2mpg11_common_volatile_table,
>         .precious_table =3D &s2mpg11_common_precious_table,
> -       .num_reg_defaults_raw =3D S2MPG11_COMMON_SPD_DEBUG4 + 1,
> -       .cache_type =3D REGCACHE_FLAT,
> +       .cache_type =3D REGCACHE_FLAT_S,
>  };
>
>  static const struct regmap_range s2mpg11_pmic_registers[] =3D {
> @@ -327,8 +322,7 @@ static const struct regmap_config s2mpg11_regmap_conf=
ig_pmic =3D {
>         .rd_table =3D &s2mpg11_pmic_rd_table,
>         .volatile_table =3D &s2mpg11_pmic_volatile_table,
>         .precious_table =3D &s2mpg11_pmic_precious_table,
> -       .num_reg_defaults_raw =3D S2MPG11_PMIC_LDO_SENSE2 + 1,
> -       .cache_type =3D REGCACHE_FLAT,
> +       .cache_type =3D REGCACHE_FLAT_S,
>  };
>
>  static const struct regmap_range s2mpg11_meter_registers[] =3D {
> @@ -371,8 +365,7 @@ static const struct regmap_config s2mpg11_regmap_conf=
ig_meter =3D {
>         .wr_table =3D &s2mpg11_meter_wr_table,
>         .rd_table =3D &s2mpg11_meter_rd_table,
>         .volatile_table =3D &s2mpg11_meter_volatile_table,
> -       .num_reg_defaults_raw =3D S2MPG11_METER_LPF_DATA_NTC7_2 + 1,
> -       .cache_type =3D REGCACHE_FLAT,
> +       .cache_type =3D REGCACHE_FLAT_S,
>  };
>
>  struct sec_pmic_acpm_shared_bus_context {
>
> --
> 2.98.0.rc1.278.g4ba0cf19fe-goog
>
