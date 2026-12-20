Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782742;
	b=Pz64Y1FEuQZNjeqa8Eox3O78HvJP3hP0LFpZ9GWPj/gUPkV/rlBePgphYDzxvmyczxiq
	 +148JJyxigCke0z5ysk3iN8r7SlNe5WOMf6ygzXMsT6qiJLuVJkVM8Q51hC/QBthVXpTC
	 lAlgGKZk0D3v0NYjSUZNl0IQ4J562QUVlXY8hKpdVkf9BBZmcNa2Qui1phtJf5f4Uc2FX
	 Du+GR8O537FXmK3hpfyrKmmMKEqmVWvRIKiwjYw/c4R41DtzSocMXl68LgtWa670GL9oI
	 xaYMLSIJmT/ywQkPEaHKQ29L/oyicWY/YQoov7GiQNTOH2CaPqKfWy6EwUnUWDcpMkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782742;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=biLhzsJ40SorFKI4FmZcGxffJkV9m7ZnhG9LXfZZt3E=;
	b=YeOUAl5QdTBnX6IpSheYpocFUnRoAuyx+k9cVwv4ikCPTE6KToqQg9h6BjZhzvyhtSis
	 7hxRLjFlv1ZkIeBQ2o2lzYE2tJfRHmBLwdev+Mh1LaWL6YLzF74/jQggkJosOiZzGAG/z
	 AfA3+6orUSQymxjtzCyK1ndubyYCz20LUM8cD6yr29G46uhTOMZnKAgmI2rCO/YYhXOe9
	 nePT/T2VJdzpQ3GHl0IJwo9LWyUk8VArJ6nmQg+9se/KRnJ8tBZgrmhXyNTELtVBLGW4i
	 REkRakE4fJIz3F9y996E6BTJvWGc17NHPzLNNhAHts7I6XFrH8j2rqRkTvRkG/jVpOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k4FizWcK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 830C5606A31A;
	Sun, 20 Dec 2026 16:05:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k4FizWcK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DB6B1F000D9;
	Sun, 20 Dec 2026 16:05:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797782742;
	bh=biLhzsJ40SorFKI4FmZcGxffJkV9m7ZnhG9LXfZZt3E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=k4FizWcKjYy0ZIHHeCPlXBNj5hoRsFX0lAwOrdo0Y3pmvV2uUZ3y6j+330Mp02DwG
	 w20ZluX8b56uDxwQR/XNKuXbDBaWA5kfjyrfqMB1BQ252ju75EhwsHDUlf8RR1/Q2Z
	 cqpaeEOp8cEAxuBAioufrn3pL5fBS/BY+czqFEDDAy4Ws6vLeB/y0pmmyw2/sB2TBT
	 N9MgP1tihow5EnLTHr4P2hOp8m+qzsAhDLggzpGhKtpsXskwiUairXggjIvJdflEpI
	 LPdMHAClVz+KCr1akRncXqcx5fg+nzpT6etJeD2be9W1spPFYcFuBZAvHTg8rMvpEk
	 3k8Oau9F53+jQ==
Message-ID: <sashiko-outbox-280512@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 6/6] irqchip/realtek-rtd1625: Add driver for Realtek
 DHC rtd1625 SoC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yu-Chun Lin" <eleanor.lin@realtek.com>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261220154408.2351892-7-eleanor.lin@realtek.com>
References: <20261220154408.2351892-1-eleanor.lin@realtek.com>
 <20261220154408.2351892-7-eleanor.lin@realtek.com>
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
Date: Sun, 20 Dec 2026 16:05:41 +0000

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] irqchip: undefined devm_irq_domain_create_linear() in
  realtek_intc_probe()
- [High] irqchip: undefined guard_chained_irq() call in
  realtek_intc_handler()
- [High] irqchip/realtek-rtd1625: shared_irq_mask breaks suspend wakeup
  on GICv3
- [High] irqchip/realtek-rtd1625: IRQ_ALWAYS_ENABLED on UR2 causes storm
  and no gating
- [High] irqchip/realtek-rtd1625: unbind/rmmod leaks irq_descs and
  leaves UAF pointers
- [Medium] irqchip: missing chained IRQ sync in
  realtek_intc_teardown_irqs()
- [Medium] irqchip/realtek-rtd1625: ISO 3-subset config mismatches 2-IRQ
  DT binding
- [Medium] irqchip/realtek-intc: non-atomic scpu_int_en save/update
  races in suspend
- [Low] irqchip: missing HAS_IOMEM dependency for
  CONFIG_REALTEK_RTD1625_INTC
- [Low] irqchip: unchecked bank index and 32-bit overflow in
  realtek_intc_xlate()
--

commit ea9580d58127800a676560b205bbbb29813bd30f
Author: James Tai <james.tai@realtek.com>

irqchip/realtek-rtd1625: Add driver for Realtek DHC rtd1625 SoC

This commit adds the Realtek RTD1625 SoC interrupt controller driver
supporting the ISO, ISOM, and multi-bank MISC/MISC2 interrupt controllers,
along with its Kconfig and Makefile entries.

> diff --git a/drivers/irqchip/Kconfig b/drivers/irqchip/Kconfig
> index 071a4d199d06d..13df7d4340e7f 100644
> --- a/drivers/irqchip/Kconfig
> +++ b/drivers/irqchip/Kconfig
> @@ -320,6 +320,18 @@ config REALTEK_RTD1619B_INTC
> =20
>  	  If unsure, say N.
> =20
> +config REALTEK_RTD1625_INTC
> +	tristate "Realtek RTD1625 interrupt controller"
> +	depends on ARCH_REALTEK || COMPILE_TEST
> +	select REALTEK_DHC_INTC

[Severity: Low]
Should REALTEK_RTD1625_INTC (and REALTEK_DHC_INTC) depend on HAS_IOMEM?

Selecting REALTEK_DHC_INTC builds drivers/irqchip/irq-realtek-intc-common.c,
where realtek_intc_probe() calls devm_ioremap().  When COMPILE_TEST=3Dy on =
an
architecture without CONFIG_HAS_IOMEM (such as ARCH=3Dum), lib/devres.c is =
not
built and linking fails with an undefined reference to devm_ioremap().

[Severity: High]
Does enabling REALTEK_RTD1625_INTC fail to compile due to
devm_irq_domain_create_linear()?

In drivers/irqchip/irq-realtek-intc-common.c (added in commit
"irqchip/realtek-intc-common: Add basic support for Realtek DHC SoCs"),
realtek_intc_probe() calls devm_irq_domain_create_linear(), which does not
exist in the kernel.  include/linux/irqdomain.h only provides non-devm
irq_domain_create_linear() and devm_irq_domain_instantiate(); if switched to
devm_irq_domain_instantiate(), the error check also needs IS_ERR() rather
than !data->domain.

[Severity: High]
Does enabling REALTEK_RTD1625_INTC also fail to compile on
guard_chained_irq()?

realtek_intc_handler() in drivers/irqchip/irq-realtek-intc-common.c calls
guard_chained_irq(chip, desc), which is not defined anywhere in the tree.
include/linux/irqchip/chained_irq.h only provides chained_irq_enter() and
chained_irq_exit().

> diff --git a/drivers/irqchip/irq-realtek-rtd1625.c b/drivers/irqchip/irq-=
realtek-rtd1625.c
> new file mode 100644
> index 0000000000000..73ef810bb1950
> --- /dev/null
> +++ b/drivers/irqchip/irq-realtek-rtd1625.c

[ ... ]

> +static const u32 rtd1625_misc_isr2_to_scpu_int_en_mask[32] =3D {
> +	[RTD1625_MISC_ISR_UR1_SHIFT]	=3D BIT(0),
> +	[RTD1625_MISC_ISR_UR2_SHIFT]	=3D IRQ_ALWAYS_ENABLED,
> +	[RTD1625_MISC_ISR_UR3_SHIFT]	=3D BIT(4),

[Severity: High]
Can marking RTD1625_MISC_ISR_UR2_SHIFT as IRQ_ALWAYS_ENABLED cause an
interrupt storm or hard-IRQ livelock?

realtek_intc_irq_set_enable() returns without touching hardware when the ma=
sk
is IRQ_ALWAYS_ENABLED, making realtek_intc_mask_irq() a no-op.  Because
realtek_intc_domain_map() uses handle_level_irq() and realtek_intc_chip
wires .irq_pre_redirect =3D realtek_intc_mask_irq under CONFIG_SMP, steering
UART2 to another CPU (via demux_redirect_remote()), disabling it with
disable_irq_nosync(), or handling it with IRQF_ONESHOT leaves the level
interrupt unmasked in hardware so its dedicated chained parent GIC SPI
re-fires immediately after EOI.

In addition, realtek_intc_enable_mask() skips IRQ_ALWAYS_ENABLED and
suspend_device_irq() skips chained parent IRQs, leaving UART2 ungated during
suspend even when it is not armed as a wakeup source.

[ ... ]

> +static const struct realtek_intc_mask rtd1625_intc_iso_cfgs[] =3D {
> +	{ ISO_NORMAL_MASK, },
> +	{ ISO_UART9_MASK, },
> +	{ ISO_RTC_MASK, },
> +};

[Severity: Medium]
Does requiring three subsets here conflict with the realtek,rtd1625-iso DT
binding?

realtek_intc_probe() calls realtek_intc_subset() -> platform_get_irq() for
each entry in rtd1625_intc_iso_cfgs and aborts probe with -ENXIO if any
parent interrupt is missing.  However, the realtek,rtd1625-iso example in
Documentation/devicetree/bindings/mfd/realtek,rtd1319-iso.yaml (added in
commit "dt-bindings: mfd: Add RTD1319 and later system controllers") only
provides two parent interrupts, so probing a node matching the binding fails
when requesting index 2.

[ ... ]

> +static const struct realtek_intc_desc rtd1625_intc_iso_desc =3D {
> +	.banks =3D rtd1625_intc_iso_info,
> +	.bank_num =3D ARRAY_SIZE(rtd1625_intc_iso_info),
> +	.shared_irq_mask =3D BIT(0),
> +};
> +
> +static const struct realtek_intc_mask rtd1625_intc_isom_cfgs[] =3D {
> +	{ ISOM_NORMAL_MASK, },
> +};
> +
> +static const struct realtek_intc_info rtd1625_intc_isom_info[] =3D {
> +	{
> +		.isr_offset =3D ISOM_ISR_OFFSET,
> +		.scpu_int_en_offset =3D ISOM_ISR_EN_OFFSET,
> +		.isr_to_scpu_int_en_mask =3D rtd1625_isom_isr_to_scpu_int_en_mask,
> +		.subset_mask =3D rtd1625_intc_isom_cfgs,
> +		.subset_num =3D ARRAY_SIZE(rtd1625_intc_isom_cfgs),
> +	},
> +};
> +
> +static const struct realtek_intc_desc rtd1625_intc_isom_desc =3D {
> +	.banks =3D rtd1625_intc_isom_info,
> +	.bank_num =3D ARRAY_SIZE(rtd1625_intc_isom_info),
> +	.shared_irq_mask =3D BIT(0),
> +};

[Severity: High]
Does setting shared_irq_mask =3D BIT(0) break suspend wakeup for ISO subset=
 0
and ISOM peripherals?

When shared_irq_mask is set, realtek_intc_subset() requests the parent GIC
SPI via devm_request_irq() with IRQF_SHARED | IRQF_NO_THREAD (not chained
and without IRQF_NO_SUSPEND), and realtek_intc_set_wake() only records
wake_active locally without propagating irq_set_irq_wake() to the parent IR=
Q.
Because GICv3 sets IRQCHIP_MASK_ON_SUSPEND, suspend_device_irq() disables a=
nd
hardware-masks the shared parent SPI during suspend, blocking all ISO
subset-0 and ISOM wakeup interrupts from waking the SoC.

[ ... ]

> +static const struct realtek_intc_desc rtd1625_intc_misc_desc =3D {
> +	.banks =3D rtd1625_intc_misc_info,
> +	.bank_num =3D ARRAY_SIZE(rtd1625_intc_misc_info),
> +	.shared_irq_mask =3D 0,
> +};

[Severity: Low]
Can a malformed 2-cell DT interrupt specifier overflow in
realtek_intc_xlate() for this multi-bank controller?

rtd1625_intc_misc_desc is the first multi-bank controller (bank_num =3D 2)
using 2-cell translation, where realtek_intc_xlate() computes:

drivers/irqchip/irq-realtek-intc-common.c:realtek_intc_xlate() {
    ...
		if (intspec[1] >=3D 32)
			return -EINVAL;

		*out_hwirq =3D (intspec[0] * 32) + intspec[1];
    ...
}

Because intspec[0] is not checked against data->desc->bank_num and the
multiplication is 32-bit unsigned, intspec[0] >=3D 0x08000000 can wrap into
the valid hwirq range and silently alias onto bank 0 or 1, while smaller
out-of-range bank indices trigger a WARN() in irq_domain_associate_locked()
instead of returning -EINVAL.

[ ... ]

> +static DEFINE_NOIRQ_DEV_PM_OPS(realtek_intc_rtd1625_pm_ops, realtek_intc=
_suspend,
> +			       realtek_intc_resume);

[Severity: Medium]
Can realtek_intc_suspend() race with an IRQF_NO_SUSPEND child interrupt or
concurrent wake update?

DEFINE_NOIRQ_DEV_PM_OPS runs during dpm_suspend_noirq(), while secondary CP=
Us
and IRQF_NO_SUSPEND interrupts are still active (and permanently so under
s2idle).  realtek_intc_suspend() reads scpu_int_en into data->saved_en[i] in
one loop and updates scpu_int_en to saved_en[i] & wake in a second loop
without locking across save and update:

CPU0                                  CPU1
----                                  ----
                                      handle_level_irq()
                                        mask_ack_irq()
                                          realtek_intc_mask_irq()
realtek_intc_suspend()
  regmap_read(..., &saved_en[i])      (captures bit X =3D 0)
                                        handle_irq_event()
                                        cond_unmask_irq()
                                          realtek_intc_unmask_irq()
  realtek_intc_update_enable(...)     <-- overwrites bit X back to 0

On resume, realtek_intc_resume() restores the stale 0 from saved_en[i] and
resume_irq() skips IRQF_NO_SUSPEND interrupts, leaving interrupt X
permanently masked in hardware.  Similarly, a concurrent
realtek_intc_set_wake() during async noirq suspend can lose a newly armed
wakeup bit.

> +
> +static struct platform_driver realtek_intc_rtd1625_driver =3D {
> +	.probe =3D rtd1625_intc_probe,
> +	.remove =3D realtek_intc_remove,
> +	.driver =3D {
> +		.name =3D "realtek_intc_rtd1625",
> +		.of_match_table =3D realtek_intc_rtd1625_dt_matches,
> +		.pm =3D pm_sleep_ptr(&realtek_intc_rtd1625_pm_ops),
> +	},
> +};
> +module_platform_driver(realtek_intc_rtd1625_driver);

[Severity: Medium]
Can unbinding or removing this driver race with an in-flight chained parent
IRQ handler?

Both realtek_intc_remove() and realtek_intc_probe() error unwind call
realtek_intc_teardown_irqs(), which detaches chained parent IRQs (used by
ISO subsets 1-2 and all MISC/MISC2 subsets) via
irq_set_chained_handler_and_data(irq, NULL, NULL).  That clears handler_data
before uninstalling handle_irq and does not synchronize with a handler
already running on another CPU:

CPU0                                  CPU1
----                                  ----
realtek_intc_remove()
  realtek_intc_teardown_irqs()
    irq_set_chained_handler_and_data(
      irq, NULL, NULL)
                                      realtek_intc_handler()
                                        irq_desc_get_handler_data()
  devres frees data, regmap, regs
                                        realtek_intc_dispatch(...)
                                          <-- NULL deref / use-after-free

This can cause a NULL pointer dereference or use-after-free of subset_data,
data->base, or unmapped regs during driver unbind, module removal, or
partial probe failure.

[Severity: High]
Does realtek_intc_remove() leak child irq_descs and leave dangling pointers
on unbind or rmmod?

realtek_intc_rtd1625_driver is a tristate driver with .remove set and witho=
ut
.suppress_bind_attrs =3D true.  realtek_intc_remove() only calls
realtek_intc_teardown_irqs() and lets devres call irq_domain_remove() and
free data without first calling irq_dispose_mapping() on mapped child virqs.
Because irq_domain_remove() does not dispose linear revmap mappings, every
mapped child virq leaks its irq_desc and retains dangling irq_data.domain,
irq_data.chip_data, and unloaded module rtd1625_intc_*_desc pointers,
causing a use-after-free on subsequent child IRQ operations or teardown.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220154408.2351=
892-1-eleanor.lin@realtek.com?part=3D6
