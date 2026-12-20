Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782319;
	b=WpOFRmFqNc64p/Vn6LWD38OwEwWs+9dCV4+rFw2lqfdSVGmi5tUEuYIvu6WZGMgA838C
	 egrw+oE9FNun5ktebEh3pfdSw93q+umsReo6lD60ASZFd5cZsacFGXr/BTv6y1Qn8OSsj
	 BmzMYq2iPm6NRGdRkf8Ae4wKsqC9O5Ac6/BnlLxGYT9h4zQwqDpRieYZsFUKt0PaFI1Yk
	 cvNJFsrjO3BkqSA4UHRWEM0iWRXV9EKOTiPUXQ1hug9iwqJsWa1EXqtUTxtpGOBI7wZyu
	 fGGF6bTX/+hYZOdXvRNMvuYdVBMBMEiDo9l15RpmgwVnh0TV7RLamAZlGQMZTXZk7Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782319;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2RMkiB/k2x1cWxR+a/TvHvBhQ/Z+nyrIDjoznWLiPbw=;
	b=LguOH7NQCBQhmoan7BFcB+ZbO7/4xxVvMT9uYuA8Mysrp/Dh09RCIlmKHEj/uBAXaIbh
	 aJDagKkEpx5aasSqEO2ygSS9pXxohdjj7CA0RMKS0H8ONzxOdlPwydA32Pvf/SWQDt+Vw
	 7hVHLvapNiRggtMeJiRh8fbH6NdZfpW3xlPa00UObWNA+P8Ht6j7G4sanLBGtqj65t6vg
	 Oze4bQOJ6ZglkSF7pVn8yAEQyme6yxxX2NwyVCDlyvI/YFW8rPRs793jebdDpuAgVAif4
	 UNmBUhA6Yaie1yBJj3kV4BF4EAUQdXh7Z2KOBoVIjaBdVLsrriDej7GKcnEAKySY1NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WBNuhDuh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AA83606A31A;
	Sun, 20 Dec 2026 15:58:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WBNuhDuh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FCE21F000D9;
	Sun, 20 Dec 2026 15:58:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797782318;
	bh=2RMkiB/k2x1cWxR+a/TvHvBhQ/Z+nyrIDjoznWLiPbw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WBNuhDuhKLQ8u7ECHLkW2hcI/3AJNmWbelQuryKsf0lqiqn2V9F798tkK1sbItALT
	 /Bw53U35QISEzHHFtyGdotyEcHOkGAcrFLStmXhB7wb/JSbNSOj6gZ2E3reiYTjF2x
	 N9Ov2Q5SrtFZWDskjQ0J9NikLcekNWtvLVGCGePnQoCWDYtNw+nJpJTV0+2Bzff/nu
	 Hmw5LlD1xwDHgrWEstKatllqnRIZwMLH9wsxqX2nvFzVF3UjSZ4URNw88lWqoQP853
	 m5CmJr/U+e9v/VgvXdOYYK6k03ahYXivSpZF9/BlnILXydwQMY4Nuex5lg78YXkmVf
	 5TgwEsRR2O+aA==
Message-ID: <sashiko-outbox-280498@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 3/6] irqchip/realtek-rtd1319: Add driver for Realtek
 DHC RTD1319 SoC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yu-Chun Lin" <eleanor.lin@realtek.com>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261220154408.2351892-4-eleanor.lin@realtek.com>
References: <20261220154408.2351892-1-eleanor.lin@realtek.com>
 <20261220154408.2351892-4-eleanor.lin@realtek.com>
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
Date: Sun, 20 Dec 2026 15:58:38 +0000

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [High] irqchip: build failure from nonexistent
  devm_irq_domain_create_linear()
- [High] irqchip: build failure from nonexistent guard_chained_irq()
  call
- [High] irqchip: UAF from undisposed child IRQs and pending redirect
  work on remove
- [High] irqchip/realtek-rtd1319: UAF and leak on unbind/unload without
  IRQ disposal
- [Medium] irqchip: level-IRQ storm redirecting IRQ_ALWAYS_ENABLED
  WDOG_NMI on SMP
- [Medium] irqchip: UAF and NULL deref from unsynchronized chained IRQ
  teardown
- [Medium] irqchip/realtek-rtd1319: UAF on teardown with in-flight
  chained IRQ handler
- [Medium] irqchip/realtek-rtd1319: suspend/resume race with
  handle_level_irq()
- [Medium] irqchip/realtek-rtd1319: MISC RTC IRQs enabled without subset
  mask coverage
- [Low] irqchip: missing HAS_IOMEM dependency for REALTEK_RTD1319_INTC
- [Low] irqchip: 32-bit overflow in realtek_intc_xlate() wraps bank
  index to 0
--

commit 7231c0bf613954fb5814b14bc51fc7d1f22bbadb
Author: James Tai <james.tai@realtek.com>

irqchip/realtek-rtd1319: Add driver for Realtek DHC RTD1319 SoC

This commit adds the Realtek RTD1319 ISO and MISC interrupt controller
driver, its Kconfig and Makefile entries, and a MAINTAINERS entry.

> diff --git a/drivers/irqchip/Kconfig b/drivers/irqchip/Kconfig
> index 16059abb1b295..26dae90299e24 100644
> --- a/drivers/irqchip/Kconfig
> +++ b/drivers/irqchip/Kconfig
> @@ -287,6 +287,17 @@ config REALTEK_DHC_INTC
>  	select IRQ_DOMAIN
>  	select REGMAP_MMIO
> =20
> +config REALTEK_RTD1319_INTC
> +	tristate "Realtek RTD1319 interrupt controller"
> +	depends on ARCH_REALTEK || COMPILE_TEST

[Severity: Low]
Does REALTEK_RTD1319_INTC need to depend on HAS_IOMEM?

Selecting REALTEK_DHC_INTC builds drivers/irqchip/irq-realtek-intc-common.c,
where realtek_intc_probe() calls devm_ioremap() unconditionally.  On
architectures with CONFIG_HAS_IOMEM=3Dn and CONFIG_COMPILE_TEST=3Dy (such as
ARCH=3Dum with default NO_IOMEM=3Dy), lib/devres.c is not compiled and link=
ing
fails on an undefined reference to devm_ioremap().

> +	select REALTEK_DHC_INTC

[Severity: High]
Does selecting REALTEK_DHC_INTC break the build because
devm_irq_domain_create_linear() does not exist?

Commit "irqchip/realtek-intc-common: Add basic support for Realtek DHC SoCs"
added drivers/irqchip/irq-realtek-intc-common.c behind the promptless
REALTEK_DHC_INTC symbol, and this patch compiles it for the first time:

drivers/irqchip/irq-realtek-intc-common.c:realtek_intc_probe() {
	...
	data->domain =3D devm_irq_domain_create_linear(dev, of_fwnode_handle(node),
						     32 * desc->bank_num,
						     &realtek_intc_domain_ops, data);
	if (!data->domain)
		return -ENOMEM;
	...
}

include/linux/irqdomain.h only provides irq_domain_create_linear() and
devm_irq_domain_instantiate().  Note that devm_irq_domain_instantiate()
returns an ERR_PTR on failure, so switching to it also requires checking
IS_ERR(data->domain) instead of !data->domain.

[Severity: High]
Will compiling drivers/irqchip/irq-realtek-intc-common.c also fail on
guard_chained_irq()?

realtek_intc_handler() calls guard_chained_irq(chip, desc), which is not
defined in include/linux/irqchip/chained_irq.h or elsewhere in the tree
(chained_irq.h only provides chained_irq_enter() and chained_irq_exit()).

> diff --git a/drivers/irqchip/irq-realtek-rtd1319.c b/drivers/irqchip/irq-=
realtek-rtd1319.c
> new file mode 100644
> index 0000000000000..1d26febf50cbe
> --- /dev/null
> +++ b/drivers/irqchip/irq-realtek-rtd1319.c
[ ... ]
> +#define MISC_NMI_WDT_MASK	0x00000004
> +#define MISC_NORMAL_MASK	0xffffc0d2
> +#define MISC_UART1_MASK		0x00000028
> +#define MISC_UART2_MASK		0x00002100
[ ... ]
> +static const u32 rtd1319_misc_isr_to_scpu_int_en_mask[32] =3D {
> +	[RTD1319_MISC_ISR_UR1_SHIFT]		=3D BIT(3),
> +	[RTD1319_MISC_ISR_UR1_TO_SHIFT]		=3D BIT(5),
> +	[RTD1319_MISC_ISR_UR2_TO_SHIFT]		=3D BIT(6),
> +	[RTD1319_MISC_ISR_UR2_SHIFT]		=3D BIT(7),
> +	[RTD1319_MISC_ISR_RTC_MIN_SHIFT]	=3D BIT(10),
> +	[RTD1319_MISC_ISR_RTC_HOUR_SHIFT]	=3D BIT(11),
> +	[RTD1319_MISC_ISR_RTC_DATE_SHIFT]	=3D BIT(12),
[ ... ]
> +	[RTD1319_MISC_ISR_WDOG_NMI_SHIFT]	=3D IRQ_ALWAYS_ENABLED,
> +};

[Severity: Medium]
Can redirecting RTD1319_MISC_ISR_WDOG_NMI_SHIFT on SMP cause a level-IRQ
storm?

Under CONFIG_SMP, realtek_intc_chip sets .irq_set_affinity to
irq_chip_redirect_set_affinity and .irq_pre_redirect to
realtek_intc_mask_irq().  When WDOG_NMI fires on a CPU outside its effective
affinity mask, generic_handle_demux_domain_irq() -> demux_redirect_remote()
calls realtek_intc_mask_irq() -> realtek_intc_irq_set_enable(), which
returns early because mask =3D=3D IRQ_ALWAYS_ENABLED.

demux_redirect_remote() then defers handle_level_irq() (and therefore
irq_ack) to the target CPU and returns true, so realtek_intc_dispatch() also
skips realtek_intc_irq_clear().  The level-triggered parent GIC SPI is EOId
while bit 2 in MISC_ISR stays asserted and unmasked, causing a tight hardirq
storm on the local CPU (or an infinite hang if desc->action is NULL or the
target CPU is waiting on the local CPU).

[ ... ]

> +static const struct realtek_intc_mask rtd1319_intc_misc_cfgs[] =3D {
> +	{ MISC_NORMAL_MASK, },
> +	{ MISC_NMI_WDT_MASK, },
> +	{ MISC_UART1_MASK, },
> +	{ MISC_UART2_MASK, },
> +};

[Severity: Medium]
Are the MISC RTC interrupts (bits 10, 11, and 12) missing from every subset
mask in rtd1319_intc_misc_cfgs?

rtd1319_misc_isr_to_scpu_int_en_mask assigns BIT(10), BIT(11), and BIT(12)
to RTC_MIN, RTC_HOUR, and RTC_DATE, so unmasking those hwirqs enables them
in MISC_ISR_EN_OFFSET.  However, the bitwise OR of the four subset masks is
0xffffe1fe, leaving bits 10-12 uncovered.

Because realtek_intc_dispatch() masks ISR status bits against
subset_mask->ints_mask, these RTC interrupts will never be dispatched or
cleared, either dropping them or causing a level-triggered IRQ storm if they
share one of the four registered parent GIC SPI lines.

[ ... ]

> +static int rtd1319_intc_probe(struct platform_device *pdev)
> +{
> +	const struct realtek_intc_desc *desc;
> +
> +	desc =3D of_device_get_match_data(&pdev->dev);
> +	if (!desc)
> +		return -EINVAL;
> +
> +	return realtek_intc_probe(pdev, desc);
> +}

[Severity: Low]
Can a malformed 2-cell DT interrupt specifier overflow 32-bit multiplication
in realtek_intc_xlate()?

In drivers/irqchip/irq-realtek-intc-common.c:realtek_intc_xlate():

	} else {
		if (intspec[1] >=3D 32)
			return -EINVAL;

		*out_hwirq =3D (intspec[0] * 32) + intspec[1];
	}

intspec[0] is never checked against data->desc->bank_num (1 on RTD1319).  A
bank index such as 0x08000000 overflows 32-bit unsigned multiplication to 0,
silently wrapping into bank 0 and bypassing the hwirq_max check in
irq_domain_associate_locked(); other out-of-range bank indices trigger a
WARN() splat there instead of returning -EINVAL from xlate.

[Severity: Medium]
Can realtek_intc_teardown_irqs() free driver memory and unmap MMIO while a
chained parent IRQ handler is still running on another CPU?

All RTD1319 ISO and MISC parent IRQs have shared_irq_mask =3D=3D 0 and are
installed with irq_set_chained_handler_and_data().  On probe error rollback
(for example, if a DT provides fewer parent interrupts than subset_num) or
on remove, realtek_intc_teardown_irqs() calls
irq_set_chained_handler_and_data(parent_irq, NULL, NULL) without
synchronize_irq(parent_irq).

CPU0                              CPU1
realtek_intc_handler()
  realtek_intc_dispatch(subset)
                                  realtek_intc_teardown_irqs()
                                    irq_set_chained_handler_and_data(...,
                                      NULL, NULL)
                                  devres_release_all()
                                    regmap_exit(data->base)
                                    iounmap(regs)
                                    kfree(data)
  regmap_read(data->base, ...)  <-- use-after-free

Because irq_set_chained_handler_and_data() does not wait for an in-flight
chained handler, devres can tear down the regmap, MMIO mapping, and
realtek_intc_data while CPU0 is still executing realtek_intc_dispatch().

> +static DEFINE_NOIRQ_DEV_PM_OPS(realtek_intc_rtd1319_pm_ops, realtek_intc=
_suspend,
> +			       realtek_intc_resume);

[Severity: Medium]
Can realtek_intc_suspend() and realtek_intc_resume() race with
handle_level_irq() for IRQF_NO_SUSPEND or wakeup-armed interrupts?

DEFINE_NOIRQ_DEV_PM_OPS runs during dpm_suspend_noirq() and
dpm_resume_noirq(), while secondary CPUs are still online and
suspend_device_irqs() has left IRQF_NO_SUSPEND and wakeup interrupts active.
realtek_intc_suspend() snapshots the volatile scpu_int_en register into
data->saved_en[i] and writes data->saved_en[i] & wake back in a separate
step without serializing against handle_level_irq() mask/unmask transitions:

CPU0                              CPU1
handle_level_irq()
  mask_ack_irq()
    /* clears bit B in hw */
                                  realtek_intc_suspend()
                                    regmap_read(..., &saved_en[i])
                                    /* snapshots bit B =3D 0 */
  handle_irq_event()
  cond_unmask_irq()
    /* sets bit B =3D 1 in hw */
                                    realtek_intc_update_enable(...,
                                      saved_en[i] & wake)
                                    /* clears bit B =3D 0 in hw */

On resume, realtek_intc_resume() restores saved_en[i] with bit B =3D 0, and
resume_device_irqs() skips the IRQF_NO_SUSPEND IRQ, leaving it permanently
masked.  In the reverse interleaving, writing a stale saved_en[i] with a
bit set can re-enable a wakeup IRQ that irq_pm_handle_wakeup() just masked
or an in-flight IRQF_ONESHOT IRQ before its handler finishes.

> +static struct platform_driver realtek_intc_rtd1319_driver =3D {
> +	.probe =3D rtd1319_intc_probe,
> +	.remove =3D realtek_intc_remove,
> +	.driver =3D {
> +		.name =3D "realtek_intc_rtd1319",
> +		.of_match_table =3D realtek_intc_rtd1319_dt_matches,
> +		.pm =3D pm_sleep_ptr(&realtek_intc_rtd1319_pm_ops),
> +	},
> +};
> +module_platform_driver(realtek_intc_rtd1319_driver);

[Severity: Medium]
Does exposing .remove without .suppress_bind_attrs =3D true allow a NULL
pointer dereference in realtek_intc_handler() during driver unbind or rmmod?

irq_set_chained_handler_and_data(parent_irq, NULL, NULL) clears
desc->irq_common_data.handler_data under desc->lock, but chained handlers
run without holding desc->lock:

CPU0                              CPU1
realtek_intc_handler(desc)
                                  realtek_intc_remove()
                                    realtek_intc_teardown_irqs()
                                      irq_set_chained_handler_and_data(...,
                                        NULL, NULL)
  subset =3D irq_desc_get_handler_data(desc)
  realtek_intc_dispatch(subset)  <-- NULL pointer dereference

If CPU0 enters realtek_intc_handler() just before CPU1 clears handler_data,
realtek_intc_dispatch() dereferences a NULL subset_data pointer.  Adding
synchronize_irq() (or prohibiting unbind/unload) would close this window.

[Severity: High]
Does realtek_intc_remove() cause a use-after-free by leaving child IRQ
mappings undisposed and pending SMP redirect work unflushed before
devm_irq_domain_remove() runs?

realtek_intc_remove() only tears down the parent IRQs and returns to devres
cleanup, which calls irq_domain_remove(data->domain), regmap_exit(),
iounmap(), and kfree(data).  irq_domain_remove() requires the caller to
dispose all linear revmap mappings beforehand and does not clear
irq_data.domain or irq_data.chip_data on mapped child irq_descs, nor are
pending desc->redirect.work items queued onto remote CPUs flushed.

Any in-flight irq_redirect_work() running handle_level_irq() on another CPU,
or any subsequent child driver IRQ callback, will dereference freed
chip_data, freed regmap, and unmapped MMIO.

[Severity: High]
Will unbinding or unloading irq-realtek-rtd1319 while simple-mfd child
devices still hold mapped IRQs leak irq_desc entries and leave dangling
pointers into freed driver and module memory?

Because the RTD1319 ISO and MISC DT nodes carry simple-mfd, child platform
devices are populated independently and remain bound when
realtek_intc_rtd1319_driver is unbound or removed via rmmod.  Since
realtek_intc_remove() never iterates over the domain to call
irq_dispose_mapping(), mapped child irq_descs are leaked and retain
irq_data->chip_data pointing to freed realtek_intc_data (whose data->desc
also points into unloaded irq-realtek-rtd1319.ko rodata), causing a
use-after-free on the next child free_irq() or irqchip callback.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220154408.2351=
892-1-eleanor.lin@realtek.com?part=3D3
