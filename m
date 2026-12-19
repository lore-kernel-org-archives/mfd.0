Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797670691;
	b=QUKcpRFjr/cd4zf/v3YEy0tu1mTfdOhd8ZsrHq/vVaOzWQNrKNh6UzLCBp39uIuLeAE8
	 Q9+IX7vJj2bixhZE/c3oFpnLWwQXN+Mul7j0uzJR8GDn3Ct3WaLQ9rU/2MkXKm9OBu6ug
	 K8Fs9zrH8Od0sS8dqjxZS2jjz53eaXRXLiYIHhrT8CF5c50VllrCfJ3v7DNYH1qnF1f2V
	 AJlBRUn6WGepdpYJ95s7qBVLymUlVrdZIP4GGmj0CVWlYbnzG4GZ2PMGA7DwyqF7s771S
	 6usHzBbhOJPlI2dQ0LbedMEZNERHa6lOz4Wz2tHea999MGJrXvdMM7gkX53ejDiEd/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797670691;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hw9JD6TiZD/CNz/S+I6Hwu80kPGZYOs49lBS0wf5IG4=;
	b=ezF61gynL7W2nAFvQht3UIv8UWd1hniw8CPhkcM7Zn33p/81iZ9eKNx3/mwHTRhvoUoz
	 RLa5sRgKG+M4tAGzSOCrRlMbsxrOXwTYNKPN4dwho9iJjbxbuHADchW1LmNTfiYLj34J1
	 gV0NSrO7XHAVCAEoW+tNoNiwUbSjBqM+UqrCQSqPROyWuXUHJtTMb1nBgcizyHfxc9N8N
	 iEPLaFY8Q/EQB71xxR2QSY+cXtbzDiaFiFUyssIRZOJi/5qNjqHqVexsx2YPhl/Va2RtB
	 M5+F83BzFg1SkzHTCGYBBHUJCLfv43wwFAWhFcQpZAAsI1iDE/pmH5Oa3MAtFoMyrPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jl1D7akA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E81AE606A32F
	for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 08:58:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jl1D7akA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 622C51F000D9;
	Sat, 19 Dec 2026 08:58:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797670690;
	bh=hw9JD6TiZD/CNz/S+I6Hwu80kPGZYOs49lBS0wf5IG4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jl1D7akAnVp0xDE4l/MLQB2rduOz5JPZ8IGrByjeuMlvLelrLgSPPN2qWRc/ouolO
	 ofPvNaB2g3au7k0/6WHR1Xt5DC8kxWAZ/ze9jZ/YMBn37a68donW0ZNNf7OthrJcLg
	 vIbJbn9D5E2zuezPUogjsCINgO9fOykUMKny/bbDd8z4qzdJhMmSOTiu8KDVjpr+Jp
	 CzuVTzA+My9EJOskcz+yA22u+WCURImpU74JUn80yLXYoBtuJWZcGMquZ8aALjt3HW
	 D6jHnWBFItgftwUp0m9uC8GlRbKgEYX9m3Uf3sKntlK1z2HLcSL44p9YDpd4T5r/8k
	 dBp4SAC1m9PeA==
Message-ID: <sashiko-outbox-279244@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 1/1] mfd: intel-lpss: Register dummy IRQ handler for
 =?utf-8?b?ScKyQw==?= host controllers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andy Shevchenko" <andriy.shevchenko@linux.intel.com>, mfd@lists.linux.dev
Cc: lee@kernel.org
In-Reply-To: <20261219083932.1005277-1-andriy.shevchenko@linux.intel.com>
References: <20261219083932.1005277-1-andriy.shevchenko@linux.intel.com>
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
Date: Sat, 19 Dec 2026 08:58:09 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] mfd: intel-lpss: permanent dummy IRQ_HANDLED handler disables
  storm protection
- [Medium] mfd: intel-lpss: missing IRQF_COND_SUSPEND in dummy IRQ
  handler registration
- [Medium] mfd: intel-lpss: dummy IRQ handler force-threads on every
  shared IRQ
- [Low] mfd: intel-lpss: unconditional FW_WARN logged for all LPSS I2C
  controllers
--

commit ee3dfc665f1c891372bdeae69173748f6c56bcf0
Author: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

mfd: intel-lpss: Register dummy IRQ handler for I=C2=B2C host controllers

This commit splits intel-lpss.c into intel-lpss-core.c and
intel-lpss-quirks.c and registers a shared dummy IRQ handler for Intel LPSS
I2C host controllers before adding MFD child devices.

> diff --git a/drivers/mfd/intel-lpss-quirks.c b/drivers/mfd/intel-lpss-qui=
rks.c
> new file mode 100644
> index 0000000000000..010861278ad18
> --- /dev/null
> +++ b/drivers/mfd/intel-lpss-quirks.c

[ ... ]

> +static irqreturn_t intel_lpss_dummy_irq_handler(int irq, void *data)
> +{
> +	return IRQ_HANDLED;
> +}

[Severity: High]
Can unconditionally returning IRQ_HANDLED from a permanent dummy handler
defeat spurious-IRQ storm protection on every Intel LPSS I2C IRQ line?

intel_lpss_probe() registers this handler via devm_request_irq() for every
LPSS_DEV_I2C controller with no platform gating or teardown.  Because
note_interrupt() only increments desc->irqs_unhandled on IRQ_NONE,
irq_disable() can never trigger on that line.

If a level-triggered Direct IRQ pad stays asserted (for instance when the
consumer driver is absent or unbound), EOI immediately re-triggers the IRQ
in an infinite loop, pinning a CPU in hard-IRQ context and risking
livelock.

Quiescing the Direct IRQ pad in pinctrl/ACPI where PADCFG0_GPIROUTIOXAPIC
is managed, or scoping the workaround to affected platforms with a bounded
lifetime, would avoid disabling storm protection.

> +int intel_lpss_register_dummy_irq_handler(struct device *dev,
> +					  const struct intel_lpss_platform_info *info)
> +{
> +	int ret;
> +
> +	ret =3D devm_request_irq(dev, info->irq, intel_lpss_dummy_irq_handler, =
IRQF_SHARED,
> +			       "intel_lpss_i2c_dummy_handler", dev);

[Severity: Medium]
Should this pass IRQF_SHARED | IRQF_COND_SUSPEND?

If the IO-APIC IRQ line is shared with an IRQF_NO_SUSPEND handler,
irq_pm_install_action() triggers WARN_ON_ONCE() when another action lacks
IRQF_NO_SUSPEND and IRQF_COND_SUSPEND.  i2c_dw_probe() already sets
IRQF_COND_SUSPEND here, and the dummy handler touches no device state.

[Severity: Medium]
Does registering this handler without IRQF_NO_THREAD add an extra forced
threaded IRQ wakeup to every shared interrupt under CONFIG_PREEMPT_RT or
threadirqs?

irq_setup_forced_threading() converts the dummy action into a permanent
SCHED_FIFO kthread with IRQF_ONESHOT for every LPSS I2C controller.  Every
interrupt on the shared IO-APIC line then wakes that kthread and keeps the
line masked in desc->threads_oneshot until irq_finalize_oneshot() runs.

Adding IRQF_NO_THREAD is not a drop-in fix either: the dummy action
registers first without IRQF_ONESHOT, so forced-threaded idma64 and
i2c-designware would fail __setup_irq() with -EBUSY on the IRQF_ONESHOT
mismatch.  Scoping or releasing the dummy handler avoids this regression.

> +	if (ret)
> +		return ret;
> +
> +	dev_info(dev, FW_WARN "GPIO might be configured in Direct IRQ mode, app=
ly dummy handler\n");

[Severity: Low]
Should FW_WARN be omitted here since no firmware bug has been detected?

Because intel_lpss_probe() calls this unconditionally for every LPSS I2C
controller, healthy systems log multiple "[Firmware Warn]:" lines at boot,
which triggers false positives in log scanners such as fwts.  Dropping
FW_WARN or using dev_dbg() would avoid spurious firmware warnings.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219083932.1005=
277-1-andriy.shevchenko@linux.intel.com?part=3D1
