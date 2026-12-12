Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797111847;
	b=StAjhrigoQkDq9gTs2apT4MuzcnJOIXR7o9I6DbAvywOzqnfSap+f3PQza67GoBnCdwg
	 /2wpvj8OXY69cNTuI7ifvm5D/vEqGJNh3qvhjzJvlwdivJPL4fCqDVeoP2+shyus8b2kc
	 9kkCu9zzAdlwTzeRUWyyqfzf4fYTByj6SEwIrNFYz6Tf7CHK6EtUA1VmOapXwID/xp1K/
	 yfZkZDMiOFnud2cXUIS6Dw8Qrobdsso/OxE0fnwgWol6ZewzRwUkJjtbO+qnT4uhxUIKb
	 nYmmyJuHnkDIjONrfL5mEzsrezEAm1ov/9KhWTwqUGFfKlVgKiKgksaeaXB7goxNb9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797111847;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=l+UFa1u/XGQ55vwPF2NTZ1xFRdtB8FMaw7YoDviGfd0=;
	b=fES94h4pFe20XARM7kMUZvtyNfVHEBjZlHwQJ4UVqLAVwEcgcUDsd3q9/eil/ZTt/mDa
	 sZ6ajr8nh9tc3Xe7CQfXdcY0uAjIZQ4vrpaDs7nbZrWE5XIwm3GJLkJOppwX7GN3Te3oj
	 73kyAOP/OsJZhL5FGnt2TS64vTr5trDY3FL3PIC9ICCl7N6Hkh4mPKKAslowHf/opzwb2
	 d+UAfYdV2vpBoOxsmbVh5BNhdnMnEXexfOuK/KcN5Wm7rpZN/ZPbZCJQ+mqaOH5RrZuYk
	 Kt/yGQJJeTLwwqAcLbAKOyk9o9WStFDmiKI70MiUe6k+Sis4Djxu5p7IUj4G8HV5LPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JRPbMKwG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5799606A31A
	for <mfd@lists.linux.dev>; Sat, 12 Dec 2026 21:44:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JRPbMKwG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 598611F00936;
	Sat, 12 Dec 2026 21:44:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797111847;
	bh=l+UFa1u/XGQ55vwPF2NTZ1xFRdtB8FMaw7YoDviGfd0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JRPbMKwG6KTlIEE/e+8WQkKL3qJJlp1jwzEfgMtGev1LBliitl9InY6goUkkdS1hl
	 xJY0Qw3pK1UxOgPZD2MHrcVMKQ4pc7kSFHxyYGaX9RTc7KcoXOJrYEvI0zWxDI/YzC
	 kvV7RQHFOhgOz2FV172thdlbKmyQDDBA89S/29GaGruTzvn6mFyaDzethbVzwa5uJ1
	 Y8hBQhdoBW7NVKCI6EUZvzC2nKLnb/iPVje7L8xMbnXrgavKhJs5KmiUA2bOHCFoop
	 f0rN3/0UVAQxP/qVBN7xeGbf/doWJbZMnbIwrQv37PK1l8goYf/A+dQNR4Q2WhJYi/
	 VR3cGhWoSiIVg==
Message-ID: <sashiko-outbox-266040@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mfd: mc13xxx: Use devm_mfd_add_devices and
 devm_regmap_add_irq_chip
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Kurz" <akurz@blala.de>, mfd@lists.linux.dev
Cc: lee@kernel.org
In-Reply-To: <20261212213241.3895-1-akurz@blala.de>
References: <20261212213241.3895-1-akurz@blala.de>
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
Date: Sat, 12 Dec 2026 21:44:06 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] mfd: devm_mfd_add_devices() breaks parent-owned
  mc13xxx_irq_free() on unbind
- [Medium] mfd: mc13xxx_common_exit() destroys mutex before child
  devices are removed
- [Medium] mfd: stack UAF in mc13xxx_adc_do_conversion() during parent
  devres teardown
--

commit 122f7baecbce374de193efb78e9de29a62ef6681
Author: Alexander Kurz <akurz@blala.de>

mfd: mc13xxx: Use devm_mfd_add_devices and devm_regmap_add_irq_chip

This commit converts mc13xxx to use devm_mfd_add_devices() and
devm_regmap_add_irq_chip(), removing the explicit mfd_remove_devices()
and regmap_del_irq_chip() calls from mc13xxx_common_exit().

> diff --git a/drivers/mfd/mc13xxx-core.c b/drivers/mfd/mc13xxx-core.c
> index 786eab3b2d03c..015522b14d077 100644
> --- a/drivers/mfd/mc13xxx-core.c
> +++ b/drivers/mfd/mc13xxx-core.c
> @@ -381,7 +381,7 @@ static int mc13xxx_add_subdevice_pdata(struct mc13xxx=
 *mc13xxx,
>  	if (!cell.name)
>  		return -ENOMEM;
> =20
> -	return mfd_add_devices(mc13xxx->dev, -1, &cell, 1, NULL, 0,
> +	return devm_mfd_add_devices(mc13xxx->dev, -1, &cell, 1, NULL, 0,
>  			       regmap_irq_get_domain(mc13xxx->irq_data));
>  }

[Severity: High]
Does switching to devm_mfd_add_devices() break mc13xxx_irq_free() and
leave child IRQ handlers armed after child private data is freed?

mc13xxx_irq_request() and mc13xxx_irq_free() attach and release child
IRQs via devm on the parent mc13xxx->dev.  With devm_mfd_add_devices(),
devres_release_all() detaches all parent devres entries before
devm_mfd_dev_release() runs child .remove() callbacks.

When mc13783_pwrbutton_remove() calls mc13xxx_irq_free(), devm_free_irq()
hits WARN_ON() with -ENOENT and skips free_irq().  Because
devm_mfd_add_devices() probes synchronous children before registering
devm_mfd_dev_release, LIFO teardown runs child removal before
devm_irq_release().

mc13783_pwrbutton_remove() then calls kfree(priv) while button_irq() is
still armed with priv, causing a heap use-after-free if an interrupt
arrives before devm_irq_release() runs.

[ ... ]

> @@ -502,8 +503,6 @@ void mc13xxx_common_exit(struct device *dev)
>  {
>  	struct mc13xxx *mc13xxx =3D dev_get_drvdata(dev);
> =20
> -	mfd_remove_devices(dev);
> -	regmap_del_irq_chip(mc13xxx->irq, mc13xxx->irq_data);
>  	mutex_destroy(&mc13xxx->lock);
>  }
>  EXPORT_SYMBOL_GPL(mc13xxx_common_exit);

[Severity: Medium]
Can mc13xxx_common_exit() destroy mc13xxx->lock while MFD child devices
are still using it?

__device_release_driver() runs mc13xxx_common_exit() before
devres_release_all() invokes mfd_remove_devices().  Child teardown paths
like mc13783_pwrbutton_remove() then call mc13xxx_lock() on the destroyed
mutex, triggering DEBUG_LOCKS_WARN_ON under CONFIG_DEBUG_MUTEXES.

[Severity: Medium]
Can removing the synchronous mfd_remove_devices() call cause a stack
use-after-free in mc13xxx_adc_do_conversion() on unbind?

mc13xxx_adc_do_conversion() allocates adcdone_data on the stack,
registers MC13XXX_IRQ_ADCDONE via mc13xxx_irq_request() on the parent
device with &adcdone_data as dev_id, and sleeps in
wait_for_completion_interruptible_timeout().

Previously, mc13xxx_common_exit() ran mfd_remove_devices() before
devres_release_all(), so mc13783_adc_remove() drained active hwmon sysfs
readers before parent devres teardown began.  Now an in-flight conversion
can race with parent unbind:

CPU0                              CPU1
----                              ----
                                  mc13783_adc_read()
                                    mc13xxx_adc_do_conversion()
                                      mc13xxx_irq_request(..., &adcdone_dat=
a)
                                      wait_for_completion_...()
devres_release_all(mc13xxx->dev)
  remove_nodes()
                                      /* woken by signal or timeout */
                                      mc13xxx_irq_free() -> -ENOENT
                                      return  /* pops adcdone_data */
                                  <irq thread>
                                    mc13xxx_handler_adcdone()
                                      complete_all(&adcdone_data->done)
                                        <-- stack use-after-free
  release_nodes()
    devm_irq_release()

If the wait wakes up after remove_nodes() empties mc13xxx->dev's devres
list and before release_nodes() frees the IRQ, mc13xxx_irq_free() skips
free_irq() and mc13xxx_adc_do_conversion() returns with the handler still
armed, allowing mc13xxx_handler_adcdone() to corrupt freed stack memory.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212213241.3895=
-1-akurz@blala.de?part=3D1
