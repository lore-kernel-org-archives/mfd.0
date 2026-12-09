Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840959;
	b=2pMvm86rNqbZ5TfDMlUTftTVZ/SpVrqIJxwcUKqTbNpfeZWEVXLvHObW1t/brBXkVx0Y
	 tZVTAMRBWQFGg/FGECZ0U19KoY19XM55PqhK0RAdwKuZUD9oCIQDOKRwNh96yfbHuoi30
	 fiPSyJeo7vUTZXKUH3z0hLKCgJdL39rNfxomWaPWgsT+F/2stBAzRQLb1vkiCQq4KCKV6
	 Mcuop701Nago/+uvZ1m+R71CijTx9GlRwVwO695NeQsAbBo9cqTy/nWc71To7/Zfg1dwo
	 9MKxjFyRW1oXABq2+T6Azl3LSvqOFFWoKPlGypRcxNYO1/9cdU5JWt54HGhnwyiuoVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840959;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=P9BoBjGlBH85ICmWEUS3i+n+7qh1WhrDeZpqbOjdVOc=;
	b=OXppTiL+QEYGSh18iPer7mHgJ/rZNeQOX89/8nVgt1V/bUIcPEdMpOIDtrULWR2SE0kc
	 eW4kVTvZvkQAYmpwzm1my3r85w54SSTnsPgEVw3dxDinwC8V7DjaBsJ+dQsunQ75Jn1Hj
	 cI1MDbFlpV2RGJFyheeYDuB5LAp7jM32jH08rZZKSP6KnPLeBrhXlwVScrWPTZTkn6k57
	 OCsdU+q/dGKKanE8HEEem4cwVRCY7h5z+wAwTXbDOVY2KYgcyS8qh7ekhT8DPRgSWMzLx
	 52GVmJi3utZMBBxDyIgubQIe/K1JlYcyKNQxjic01wnKlDSyh+6PCUhfLlBVB0X6F5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ThgAOWva;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F20E606A31A
	for <mfd@lists.linux.dev>; Wed,  9 Dec 2026 18:29:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ThgAOWva
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F4AE1F00936;
	Wed,  9 Dec 2026 18:29:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796840959;
	bh=P9BoBjGlBH85ICmWEUS3i+n+7qh1WhrDeZpqbOjdVOc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ThgAOWvaT5CTNrmuv28qYH7vgEldUVpfDDE29xMkk5Kqk/3lBU7B0lmK8x164r2Nt
	 GASaXx+f2h7i8keKhZGSxpACj8v0z7mCvoWX6m69Yr2Ha8N5telHiBApVjiGSECczl
	 fX7gM/DWhYDHXJZOClu3KnVuh6aRmM0VHrWxGwhHIsaAWb9qzFnqMYsaicD9GqYUii
	 83j+HEuE1AJBvi3WmWtzLujC94qNDTTCojnCO/M98d1pHC8RrFSFQBH5I/9pw3rBzE
	 ls6rq1QrxvJcMYsHsRPnVH99yH5PGzhBhhGYUcsd4IvHuNaFprprEl0eLmAxXq1DpQ
	 EEN/ovvaZ2Dig==
Message-ID: <sashiko-outbox-259365@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/6] mfd: max8907: Add restart handler
Reply-To: sashiko-reviews@lists.linux.dev
To: "Svyatoslav Ryhel" <clamor95@gmail.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261209180645.22996-5-clamor95@gmail.com>
References: <20261209180645.22996-1-clamor95@gmail.com>
 <20261209180645.22996-5-clamor95@gmail.com>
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
Date: Wed, 09 Dec 2026 18:29:18 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] mfd: max8907: sleeping allocation in max8907_restart() atomic
  context
- [Medium] mfd: max8907_restart() omits reset delay before fallback
  restart handlers
--

commit 70aecfe3ee33e8ba53d702ce418d9c6e2dfe2a54
Author: Svyatoslav Ryhel <clamor95@gmail.com>

mfd: max8907: Add restart handler

This commit adds a restart handler to the MAX8907 MFD driver that sets
MAX8907_MASK_SOFT_RESET in MAX8907_REG_RESET_CNFG and registers it when
the device is configured as the system power controller.

> diff --git a/drivers/mfd/max8907.c b/drivers/mfd/max8907.c
> index 5ba28ab2f49c9..12f60b968cc63 100644
> --- a/drivers/mfd/max8907.c
> +++ b/drivers/mfd/max8907.c
> @@ -185,6 +185,16 @@ static int max8907_power_off(struct sys_off_data *da=
ta)
>  	return NOTIFY_DONE;
>  }
> =20
> +static int max8907_restart(struct sys_off_data *data)
> +{
> +	struct max8907 *max8907 =3D data->cb_data;
> +
> +	regmap_update_bits(max8907->regmap_gen, MAX8907_REG_RESET_CNFG,
> +			   MAX8907_MASK_SOFT_RESET, MAX8907_MASK_SOFT_RESET);

[Severity: High]
Can regmap_update_bits() sleep here in atomic restart context?

devm_register_restart_handler() registers max8907_restart() on the atomic
restart notifier chain, which do_kernel_restart() invokes under
rcu_read_lock() with IRQs disabled.

max8907_regmap_gen_config uses REGCACHE_MAPLE without reg_defaults or
fast_io, and MAX8907_REG_RESET_CNFG is not marked volatile.  On reboot this
misses in the cache, so regcache_maple_write() allocates with GFP_KERNEL
and acquires the non-raw spinlock mt->ma_lock.

That triggers invalid-context splats, risks a reboot hang or deadlock under
direct reclaim or PREEMPT_RT, and silently skips the hardware reset write
in _regmap_write() if the allocation fails with -ENOMEM.

Marking MAX8907_REG_RESET_CNFG volatile in max8907_gen_is_volatile_reg()
avoids caching it, provided max8907_gen_is_writeable_reg() is updated to
keep it writeable.

> +
> +	return NOTIFY_DONE;
> +}

[Severity: Medium]
Should max8907_restart() wait with mdelay() after a successful reset write
before returning NOTIFY_DONE?

Returning NOTIFY_DONE immediately lets notifier_call_chain() invoke
lower-priority fallback handlers before machine_restart()'s trailing delay.
On Tegra platforms, tegra_pmc_restart_handler() runs at SYS_OFF_PRIO_LOW
and triggers a CPU warm reset before the PMIC soft reset can finish.

Checking the return value of regmap_update_bits() would let an I2C error
log a message and fall through immediately to fallback handlers, while
waiting on success gives the PMIC reset time to take effect.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209180645.2299=
6-1-clamor95@gmail.com?part=3D4
