Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782230;
	b=I6E00bx2aprReahpbDINgBsFhl7Dc480eqyGg1HEBQJSg76fZ3uBzrwBtS9MhZ1vXlLV
	 AYjMVuNKjJtYe1/mJYOCiPuLa5DT5JzPtO043pIoCAsDN8a+NI26fq4ONXZepzD44pZma
	 QGWusNywJxDfIUIBjQhNqf9yR3gANNiu3WwWoziClMXi/KNF8ZEb8OR0hQKgqyO91I4T6
	 Y91Ofm2z+2VSGEkKahwIRXY4M8p9SpIUZ+K18/8wrkUbKJnrhZa6XnUI7zwp8fNHsiQqJ
	 S1a/KuHbmnjDvp7xA2mmSe+4Cf0G3HxUVFqcv1CunndQew2UUcN3ogcpb5ZbMTe7lsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782230;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=v19rgfYX2Wqwsl1KNGYcncPG++UNE5eFvrJi2ekkpnQ=;
	b=1A/iGzLl/lXqOyIow7YrzRVE+tHjipRRkBrmtrK0aLdi4KqPqqM1e74nbFokwhHpBruD
	 zClQliNje6bUW2Y0J3eQUtQ+VpACxObSF14btwncgTUFF5ecL2oq5++DAATr1jRftUXlX
	 eCm5KBMUwHtUH1/PqAqr7Pn+/Jsw/H2phzoJ4FQqRWfMuYCYKODiLNX8nZOVzSY/QgpXp
	 CsyWIeauuhNKPxXjjOXs2XoqScBSfet6Zk5YWLhLW9FgZIIxS7GbPJ20wvxBwiud8g8TI
	 v54qwJ1drEMiyTfWE0dg4h6xzeuy+D3q8Gc/li1OTGlDlVDDoL4rjMaP3aF1RIMsKqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=osYTlOqV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DFD5606A31A;
	Sun, 20 Dec 2026 15:57:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=osYTlOqV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2C321F000D9;
	Sun, 20 Dec 2026 15:57:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797782230;
	bh=v19rgfYX2Wqwsl1KNGYcncPG++UNE5eFvrJi2ekkpnQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=osYTlOqVmDbeeRkvzrQoPb5z7WhRQoyqCIVCJxpqLejklKju0n1hKiFyh3NaChpYi
	 i9NQECx8y6L5Zr3FN5ZSgjrP+QFExFCFelYaN8cYwuorwMsC6nlSA5tGOXk3+EWxmY
	 jiiz15KrTimRVQzsw7KnbiiTATfeY1833p5JMR3JC6JHZ9aYS6PWtkUJVtsaXuQvWn
	 b2Ew9WG6CvAVMfhqlClpS8I5iWN2/MtGagFFOzA/6ZZ4M87SfRIqTnl0zSXI4Oqf2o
	 W5l0p7/ULJdLQ4wqo2woH8kW/yxRU/YFwDMyxGC07evY+1rsFWFKbGAlR9HkV8YjzX
	 ymHsMSyWnfqvA==
Message-ID: <sashiko-outbox-280496@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 4/6] irqchip/realtek-rtd1319d: Add driver for Realtek
 RTD1319D and RTD1325 SoCs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yu-Chun Lin" <eleanor.lin@realtek.com>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261220154408.2351892-5-eleanor.lin@realtek.com>
References: <20261220154408.2351892-1-eleanor.lin@realtek.com>
 <20261220154408.2351892-5-eleanor.lin@realtek.com>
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
Date: Sun, 20 Dec 2026 15:57:09 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] irqchip: realtek_intc_probe() calls nonexistent
  devm_irq_domain_create_linear()
- [High] irqchip: realtek_intc_handler() calls nonexistent
  guard_chained_irq()
- [High] irqchip/realtek-rtd1319d: UAF and leak on unbind/unload without
  IRQ disposal
- [Medium] irqchip: missing synchronize_irq() in
  realtek_intc_teardown_irqs()
- [Medium] irqchip: realtek_intc_suspend() races with active IRQs during
  suspend_noirq
- [Medium] irqchip/realtek-rtd1319d: DRTC IRQs excluded from MISC subset
  masks
- [Medium] irqchip/realtek-rtd1319d: WDOG NMI IRQ storm on SMP affinity
  redirection
- [Low] irqchip: missing HAS_IOMEM dependency on REALTEK_RTD1319D_INTC
- [Low] irqchip: 32-bit multiplication overflow in realtek_intc_xlate()
--

commit 3f0037ac32b4305db37baa912db4810d84181937
Author: James Tai <james.tai@realtek.com>

irqchip/realtek-rtd1319d: Add driver for Realtek RTD1319D and RTD1325 SoCs

This commit adds the Realtek RTD1319D and RTD1325 interrupt controller
platform driver, defining the ISO and MISC interrupt masks, register
offsets, and DT match entries on top of the common Realtek DHC irqchip
driver.

> diff --git a/drivers/irqchip/Kconfig b/drivers/irqchip/Kconfig
> index 26dae90299e24..465de2c6d7cd4 100644
> --- a/drivers/irqchip/Kconfig
> +++ b/drivers/irqchip/Kconfig
> @@ -298,6 +298,17 @@ config REALTEK_RTD1319_INTC
> =20
>  	  If unsure, say N.
> =20
> +config REALTEK_RTD1319D_INTC
> +	tristate "Realtek RTD1319D and RTD1325 interrupt controller"
> +	depends on ARCH_REALTEK || COMPILE_TEST
> +	select REALTEK_DHC_INTC

[Severity: Low]
Should REALTEK_RTD1319D_INTC (and REALTEK_DHC_INTC) depend on HAS_IOMEM?

Under COMPILE_TEST on architectures without CONFIG_HAS_IOMEM such as
ARCH=3Dum, selecting REALTEK_DHC_INTC builds irq-realtek-intc-common.c,
which calls devm_ioremap() in realtek_intc_probe().  Because lib/devres.c
is only compiled when CONFIG_HAS_IOMEM is enabled, the link fails with an
undefined reference to devm_ioremap.

[Severity: High]
Does enabling CONFIG_REALTEK_RTD1319D_INTC fail to compile because
realtek_intc_handler() calls a nonexistent guard_chained_irq()?

Selecting REALTEK_DHC_INTC compiles irq-realtek-intc-common.c from commit
"irqchip/realtek-intc-common: Add basic support for Realtek DHC SoCs",
where realtek_intc_handler() calls guard_chained_irq(chip, desc).
include/linux/irqchip/chained_irq.h only provides chained_irq_enter() and
chained_irq_exit().

> diff --git a/drivers/irqchip/irq-realtek-rtd1319d.c b/drivers/irqchip/irq=
-realtek-rtd1319d.c
> new file mode 100644
> index 0000000000000..11a8d5eaa2c06
> --- /dev/null
> +++ b/drivers/irqchip/irq-realtek-rtd1319d.c

[ ... ]

> +#define MISC_NORMAL_MASK	0xffe0ded6
> +#define MISC_UART1_MASK		0x00000028
> +#define MISC_UART2_MASK		0x00002100

[Severity: Medium]
Are the five DRTC interrupts (bits 16 through 20) intentionally omitted
from the MISC subset masks?

rtd1319d_misc_isr_to_scpu_int_en_mask[] maps bits 16..20 to
BIT(16)..BIT(20), so unmasking any DRTC interrupt enables it in hardware.
However, the union of MISC_NORMAL_MASK, MISC_UART1_MASK, and
MISC_UART2_MASK is 0xffe0fffe, leaving bits 16..20 cleared in every subset
of rtd1319d_intc_misc_cfgs.

Because realtek_intc_dispatch() filters the ISR with
subset_mask->ints_mask, DRTC interrupts can never be dispatched or
cleared, and if hardware routes them to the normal MISC parent GIC SPI, an
asserted level-triggered DRTC interrupt will cause a hardirq storm.
Depending on hardware routing, bits 16..20 should either be included in
MISC_NORMAL_MASK or given a dedicated DRTC subset.

[ ... ]

> +	[RTD1319D_ISO_ISR_WDOG1_NMI_SHIFT]	=3D IRQ_ALWAYS_ENABLED,
> +	[RTD1319D_ISO_ISR_WDOG2_NMI_SHIFT]	=3D IRQ_ALWAYS_ENABLED,
> +	[RTD1319D_ISO_ISR_WDOG3_NMI_SHIFT]	=3D IRQ_ALWAYS_ENABLED,
> +	[RTD1319D_ISO_ISR_WDOG4_NMI_SHIFT]	=3D IRQ_ALWAYS_ENABLED,

[Severity: Medium]
Can redirecting one of these WDOG NMI interrupts to another CPU trigger a
hardirq storm?

realtek_intc_chip sets .irq_set_affinity =3D irq_chip_redirect_set_affinity
and .irq_pre_redirect =3D realtek_intc_mask_irq.  When a WDOG NMI IRQ has
affinity on a different CPU than its parent GIC SPI,
demux_redirect_remote() calls realtek_intc_mask_irq(), which returns early
without masking or clearing the ISR bit for IRQ_ALWAYS_ENABLED entries.

demux_redirect_remote() then returns true so realtek_intc_dispatch() skips
clearing the ISR bit and realtek_intc_handler() EOIs the level-triggered
parent SPI while the WDOG NMI bit is still asserted.  The parent SPI
immediately re-fires in a tight hardirq loop contending on desc->lock
until the target CPU handles it, or loops forever if desc->action is NULL.

[ ... ]

> +static DEFINE_NOIRQ_DEV_PM_OPS(realtek_intc_rtd1319d_pm_ops, realtek_int=
c_suspend,
> +				realtek_intc_resume);

[Severity: Medium]
Can realtek_intc_suspend() race with an active IRQF_NO_SUSPEND or wakeup
child interrupt during suspend_noirq and leave it permanently masked after
resume?

dpm_suspend_noirq() runs while secondary CPUs and IRQs are still enabled,
and suspend_device_irqs() leaves chained parents, IRQF_NO_SUSPEND IRQs,
and wakeup IRQs active in hardware.  realtek_intc_suspend() reads
scpu_int_en into saved_en[] and overwrites it without synchronizing
against realtek_intc_mask_irq() and realtek_intc_unmask_irq():

CPU0                                CPU1
realtek_intc_suspend()              handle_level_irq()
                                      realtek_intc_mask_irq()
  regmap_read(..., &saved_en[i])
  (captures bit =3D 0)
                                      handle_irq_event()
                                      realtek_intc_unmask_irq()
  realtek_intc_update_enable(
    ..., saved_en[i] & wake)        <-- clears bit back to 0

On resume, realtek_intc_resume() restores saved_en[] with the bit cleared
while genirq believes the interrupt is unmasked, leaving it permanently
masked in hardware.  Using syscore_ops or tracking enable state under a
lock shared with mask/unmask would prevent this race.

> +static int rtd1319d_intc_probe(struct platform_device *pdev)
> +{
> +	const struct realtek_intc_desc *desc;
> +
> +	desc =3D of_device_get_match_data(&pdev->dev);
> +	if (!desc)
> +		return -EINVAL;
> +
> +	return realtek_intc_probe(pdev, desc);
> +}

[Severity: High]
Does realtek_intc_probe() fail to compile because
devm_irq_domain_create_linear() does not exist?

In irq-realtek-intc-common.c (from commit "irqchip/realtek-intc-common:
Add basic support for Realtek DHC SoCs"), realtek_intc_probe() calls
devm_irq_domain_create_linear() and checks !data->domain.
include/linux/irqdomain.h only provides devm_irq_domain_instantiate()
(which takes struct irq_domain_info and returns an ERR_PTR checked with
IS_ERR()) or the non-devm irq_domain_create_linear().

[Severity: Low]
Can realtek_intc_xlate() overflow 32-bit multiplication on a malformed
2-cell interrupt specifier?

In irq-realtek-intc-common.c, realtek_intc_xlate() checks intspec[1] >=3D 32
but computes *out_hwirq =3D (intspec[0] * 32) + intspec[1] in 32-bit
unsigned arithmetic without checking intspec[0] against
data->desc->bank_num.  A nonzero multiple of 0x08000000 wraps to 0 and
silently aliases onto bank 0 instead of returning -EINVAL.

> +static struct platform_driver realtek_intc_rtd1319d_driver =3D {
> +	.probe =3D rtd1319d_intc_probe,
> +	.remove =3D realtek_intc_remove,
> +	.driver =3D {
> +		.name =3D "realtek_intc_rtd1319d",
> +		.of_match_table =3D realtek_intc_rtd1319d_dt_matches,
> +		.pm =3D pm_sleep_ptr(&realtek_intc_rtd1319d_pm_ops),
> +	},
> +};
> +module_platform_driver(realtek_intc_rtd1319d_driver);

[Severity: Medium]
Can unbinding or unloading this driver race with an in-flight chained
parent handler and trigger a NULL pointer dereference or use-after-free?

All RTD1319D and RTD1325 subsets use chained parent handlers
(shared_irq_mask is 0).  In realtek_intc_remove() and partial probe
rollback, realtek_intc_teardown_irqs() calls
irq_set_chained_handler_and_data(parent_irq, NULL, NULL), which clears
handler_data and replaces handle_irq without waiting for active hardirq
handlers on other CPUs:

CPU0                              CPU1
realtek_intc_remove()             realtek_intc_handler()
  realtek_intc_teardown_irqs()
    irq_set_chained_handler_and_data(
      parent_irq, NULL, NULL)
                                    irq_desc_get_handler_data() -> NULL
                                    realtek_intc_dispatch(NULL)
                                      subset_data->bank_info  <-- NULL deref

If CPU1 already read subset_data before it was cleared, devres teardown
frees data, destroys the regmap, and unmaps MMIO while CPU1 is still in
realtek_intc_dispatch().  Detaching via irq_set_chained_handler(parent_irq,
NULL), calling synchronize_irq(parent_irq), and then clearing handler_data
avoids both races.

[Severity: High]
Does unbinding or unloading this driver leak mapped child IRQs and cause a
use-after-free?

realtek_intc_rtd1319d_driver is tristate with .remove =3D realtek_intc_remo=
ve
and does not set suppress_bind_attrs.  realtek_intc_remove() detaches the
parent IRQs but never disposes child mappings with irq_dispose_mapping()
before devres calls irq_domain_remove() and frees data, the regmap, and
the MMIO mapping.

irq_domain_remove() frees struct irq_domain without clearing linear
mappings or child irq_data->domain and irq_data->chip_data, so every
mapped child irq_desc is leaked and any later operation on a child virq
such as free_irq() or disable_irq() dereferences freed memory.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220154408.2351=
892-1-eleanor.lin@realtek.com?part=3D4
