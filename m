Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782293;
	b=HA7dgDirGg/AKh1D34yqWnaQydUTn5irrwGcMahatxGJKBuiwYy6a71X/qtHd9HyLjR+
	 TuVpAvnByleA6P/NYP4+g+RN2rzKpM0tt5vKb8SVUsE/jFbPHo9fzEjh45MAd/lztgPzJ
	 gBqySEKJ0eJbEpxX34GdIvyX7D6cY1KUaPzAQwvrkZtcZ6eLhkggFuSqRig7aDeb8cLqm
	 HiAlJB63SnGZk4XkSTqqJk0ep+4LwPuvfnYIfB9Y7Pur2xydvS6zQ8bfYiydZG+Solzgq
	 ovXaU+ZOx8LyDBMnn32+118xt3l3ZIsAFkepAL/IXXUG9AzeVjuejFqpoKCUkx/t89A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782293;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FynttRSLy26avnLw3MhKGoKtmgeZuZtE1l3hVsUqtTg=;
	b=fnZwLIiL6GgKcQK451J+jBmeivnTy7FEz4vdmdZ+VLNXyzNx9dyQL8ZZwxxxioaFxpjT
	 SqS/VcOI8hvNZ1sQPDCRUgbSz1tIEduvcbjXc6rzPkLVk/rsjFeYVP0rqd2W3jyUXw35P
	 K2hrU0MNANr8H10cv4Wib80lH2SU7B95Uaf6YPIYQNJ1MPnDPJ6AUXx8GigTleWkHdUyE
	 xFDt3E330fPJ760s2O61F1wo77ynfxcABiV6DbnfeltDwsoe1GlWHqatPCJefeoyQqqqu
	 LtsdcgGyRbYtJO+iToDz6BTDgb9b/fX+HLyuBpOoDOqfkjIL5oThJ/EL1W8OGaXqPgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KZ9X4Zgr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1357606A682;
	Sun, 20 Dec 2026 15:58:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KZ9X4Zgr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FC0C1F000E7;
	Sun, 20 Dec 2026 15:58:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797782293;
	bh=FynttRSLy26avnLw3MhKGoKtmgeZuZtE1l3hVsUqtTg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KZ9X4ZgrYc40JzFt4q4dDWK5UBzrln87Ba0xZnLVR1qjMGPCovXHLKBj80/A6pYSl
	 rbAxn5/qBq8+r59RdJCEAeRHS7RZaSbtYHZPiTHukjj0UIhlUjUQR8HJ7SZHUb7hQb
	 In2RmuiwB3wh1RLG8EhvXr8puMgnVT+ydZCOwWU9R8tuIM2gNya5ZBICupYCaf6cmt
	 eq6VhJgMDtpW2Wf1WjqRPQBOm3gbmWRwCQ6jsrw8VHeCddDmOzvWQ8o43mzTw21qWo
	 ZE3QrVOssLGIOgMiJHzrFUVwwDk/5Y68a1/2hPTH9RFAWLlrcjxwJodQC2HMRLjBsU
	 5CY8c/MvIBEuw==
Message-ID: <sashiko-outbox-280497@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 5/6] irqchip/realtek-rtd1619b: Add driver for Realtek
 DHC RTD1619B SoC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yu-Chun Lin" <eleanor.lin@realtek.com>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261220154408.2351892-6-eleanor.lin@realtek.com>
References: <20261220154408.2351892-1-eleanor.lin@realtek.com>
 <20261220154408.2351892-6-eleanor.lin@realtek.com>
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
Date: Sun, 20 Dec 2026 15:58:12 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] irqchip/realtek: realtek_intc_probe() calls nonexistent
  devm_irq_domain API
- [High] irqchip/realtek: SMP irq_pre_redirect leaves watchdog NMI
  unmasked/unacked
- [High] irqchip/realtek: missing irq_dispose_mapping() on remove and
  probe error
- [Medium] irqchip/realtek: missing sync in realtek_intc_teardown_irqs()
  causes UAF
- [Medium] irqchip/realtek: non-atomic save/mask race in
  realtek_intc_suspend()
- [Low] irqchip/realtek: REALTEK_RTD1619B_INTC missing HAS_IOMEM
  dependency
- [Low] irqchip/realtek: unused node variable in realtek_intc_probe()
  without OF
- [Low] irqchip/realtek: missing bounds check and overflow in
  realtek_intc_xlate()
- [Low] irqchip/realtek: RTD1619B duplicates RTD1319D ISO tables and
  driver code
--

commit f47137540f707934093de6d8ede4035d68bbcbbb
Author: James Tai <james.tai@realtek.com>

irqchip/realtek-rtd1619b: Add driver for Realtek DHC RTD1619B SoC

This commit adds the interrupt controller driver for the Realtek DHC
RTD1619B SoC, defining its ISO and MISC interrupt bank tables and
registering a platform driver backed by the shared Realtek DHC helper.

> diff --git a/drivers/irqchip/Kconfig b/drivers/irqchip/Kconfig
> index 465de2c6d7cd4..071a4d199d06d 100644
> --- a/drivers/irqchip/Kconfig
> +++ b/drivers/irqchip/Kconfig
> @@ -309,6 +309,17 @@ config REALTEK_RTD1319D_INTC
> =20
>  	  If unsure, say N.
> =20
> +config REALTEK_RTD1619B_INTC
> +	tristate "Realtek RTD1619B interrupt controller"
> +	depends on ARCH_REALTEK || COMPILE_TEST
> +	select REALTEK_DHC_INTC

[Severity: Low]
Is REALTEK_RTD1619B_INTC missing a dependency on HAS_IOMEM?

Selecting REALTEK_DHC_INTC compiles irq-realtek-intc-common.c, which
unconditionally calls devm_ioremap() in realtek_intc_probe().  Because
REGMAP_MMIO does not depend on HAS_IOMEM and lib/devres.c is only built
when CONFIG_HAS_IOMEM is enabled, COMPILE_TEST builds on targets without
IOMEM (such as ARCH=3Dum) will fail to link with an undefined reference to
devm_ioremap().

[Severity: Low]
Should REALTEK_RTD1619B_INTC also depend on OF, or should
realtek_intc_probe() drop its local node variable?

When CONFIG_COMPILE_TEST=3Dy and CONFIG_OF=3Dn, of_fwnode_handle(node)
expands to NULL without evaluating node, leaving struct device_node
*node =3D dev->of_node unused in realtek_intc_probe() and failing the
build under CONFIG_WERROR=3Dy.

[ ... ]

> diff --git a/drivers/irqchip/irq-realtek-rtd1619b.c b/drivers/irqchip/irq=
-realtek-rtd1619b.c
> new file mode 100644
> index 0000000000000..c0a0b88be5567
> --- /dev/null
> +++ b/drivers/irqchip/irq-realtek-rtd1619b.c

[ ... ]

> +static const u32 rtd1619b_iso_isr_to_scpu_int_en_mask[32] =3D {
> +	[RTD1619B_ISO_ISR_SPI1_SHIFT]		=3D BIT(1),

[Severity: Low]
This isn't a bug, but the entire ISO bank definition (masks, offsets,
shift enum, enable table, and descriptors) is identical to
drivers/irqchip/irq-realtek-rtd1319d.c, and the MISC bank differs only
by omitting five DRTC entries.  The probe, PM ops, and platform_driver
boilerplate are also duplicated verbatim from irq-realtek-rtd1319d.c,
which already supports multiple SoCs.  Could the RTD1619B compatibles
reuse the existing ISO descriptor and driver instead of adding another
Kconfig symbol and module?

[ ... ]

> +	[RTD1619B_ISO_ISR_WDOG1_NMI_SHIFT]	=3D IRQ_ALWAYS_ENABLED,
> +	[RTD1619B_ISO_ISR_WDOG2_NMI_SHIFT]	=3D IRQ_ALWAYS_ENABLED,
> +	[RTD1619B_ISO_ISR_WDOG3_NMI_SHIFT]	=3D IRQ_ALWAYS_ENABLED,
> +	[RTD1619B_ISO_ISR_WDOG4_NMI_SHIFT]	=3D IRQ_ALWAYS_ENABLED,
> +};

[Severity: High]
Can SMP demux redirection cause an interrupt storm on these four
IRQ_ALWAYS_ENABLED watchdog NMIs?

Under CONFIG_SMP, realtek_intc_chip registers realtek_intc_mask_irq() as
irq_pre_redirect and irq_chip_redirect_set_affinity() as
irq_set_affinity.  When a watchdog NMI fires on a CPU outside
effective_affinity, demux_redirect_remote() calls
realtek_intc_mask_irq() -> realtek_intc_irq_set_enable(), which returns
early for IRQ_ALWAYS_ENABLED without masking or clearing the ISR bit,
and then defers handle_level_irq() and irq_ack to the target CPU.

Until the target CPU runs irq_redirect_work(), the unmasked and unacked
ISR bit re-triggers the level-triggered parent GIC SPI in a storm.
Worse, if desc->action is NULL while effective_affinity excludes the
local CPU, demux_redirect_remote() queues no work yet still returns
true, leaving the ISR bit asserted forever and causing a hard lockup.

[ ... ]

> +static const struct realtek_intc_desc rtd1619b_intc_iso_desc =3D {
> +	.banks    =3D rtd1619b_intc_iso_info,
> +	.bank_num =3D ARRAY_SIZE(rtd1619b_intc_iso_info),
> +};

[Severity: Low]
Can a malformed DT interrupt specifier overflow or bypass bounds checks
in realtek_intc_xlate()?

For single-bank controllers like rtd1619b_intc_iso_desc and
rtd1619b_intc_misc_desc (bank_num =3D 1), realtek_intc_xlate() never
validates intspec[0] against desc->bank_num (2-cell) or 32 *
desc->bank_num (1-cell):

drivers/irqchip/irq-realtek-intc-common.c:realtek_intc_xlate() {
    ...
	} else if (intsize < 2) {
		*out_hwirq =3D intspec[0];
	} else {
		if (intspec[1] >=3D 32)
			return -EINVAL;

		*out_hwirq =3D (intspec[0] * 32) + intspec[1];
	}
    ...
}

In the 2-cell branch, intspec[0] * 32 is evaluated in 32-bit unsigned
arithmetic, so intspec[0] >=3D 0x08000000 wraps around and silently
aliases onto bank 0 instead of failing with -EINVAL.  Non-wrapping
out-of-range values pass translation and trigger WARN() in
irq_domain_associate_locked().

[ ... ]

> +static DEFINE_NOIRQ_DEV_PM_OPS(realtek_intc_rtd1619b_pm_ops, realtek_int=
c_suspend,
> +			       realtek_intc_resume);

[Severity: Medium]
Can realtek_intc_suspend() race with concurrent mask/unmask operations
and corrupt scpu_int_en across suspend/resume?

dpm_suspend_noirq() runs while local IRQs are enabled and secondary CPUs
are online.  realtek_intc_suspend() snapshots scpu_int_en into
data->saved_en[i] via regmap_read(), releases the regmap lock, and then
writes data->saved_en[i] & wake in a second loop:

CPU0                                CPU1
realtek_intc_suspend()
  regmap_read(..., &saved_en[i])
                                    <hardirq> (wakeup IRQ)
                                      handle_level_irq()
                                        irq_pm_handle_wakeup()
                                          realtek_intc_mask_irq()
  realtek_intc_update_enable(...,
    saved_en[i] & wake)  <-- re-enables disabled wakeup IRQ

The stale snapshot re-enables a wakeup-armed level IRQ that
irq_pm_handle_wakeup() just disabled.  Conversely, if an IRQF_NO_SUSPEND
or redirected level IRQ is temporarily masked during regmap_read(),
realtek_intc_suspend() saves 0 and realtek_intc_resume() restores 0,
permanently leaving that interrupt masked in hardware.

> +
> +static int rtd1619b_intc_probe(struct platform_device *pdev)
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

In drivers/irqchip/irq-realtek-intc-common.c:

drivers/irqchip/irq-realtek-intc-common.c:realtek_intc_probe() {
    ...
	data->domain =3D devm_irq_domain_create_linear(dev, of_fwnode_handle(node),
						     32 * desc->bank_num,
						     &realtek_intc_domain_ops, data);
	if (!data->domain)
		return -ENOMEM;
    ...
}

The kernel provides devm_irq_domain_instantiate() rather than
devm_irq_domain_create_linear(), and it returns an ERR_PTR on failure
that must be checked with IS_ERR().  Enabling CONFIG_REALTEK_RTD1619B_INTC
breaks the build unconditionally.

> +
> +static struct platform_driver realtek_intc_rtd1619b_driver =3D {
> +	.probe =3D rtd1619b_intc_probe,
> +	.remove =3D realtek_intc_remove,
> +	.driver =3D {
> +		.name =3D "realtek_intc_rtd1619b",
> +		.of_match_table =3D realtek_intc_rtd1619b_dt_matches,
> +		.pm =3D pm_sleep_ptr(&realtek_intc_rtd1619b_pm_ops),
> +	},
> +};

[Severity: High]
Does unbinding or unloading this driver leak mapped irq_descs and leave
dangling domain and chip_data pointers?

Because realtek_intc_rtd1619b_driver sets .remove =3D realtek_intc_remove
without .suppress_bind_attrs =3D true, sysfs unbind and module removal are
reachable.  realtek_intc_remove() only calls realtek_intc_teardown_irqs()
and never calls irq_dispose_mapping() for mapped hwirqs in data->domain
before devres invokes irq_domain_remove(), which does not dispose linear
revmap entries.

The same omission occurs on the irq_domain_cleanup error path in
realtek_intc_probe() if a subset fails after data->domain is published.
This leaks irq_desc entries and leads to a use-after-free if any
consumer or IRQ core path later accesses irq_data.domain,
irq_data.chip_data, or the unloaded module's desc.

[Severity: Medium]
Can realtek_intc_teardown_irqs() race with an active chained handler or
pending redirect irq_work and trigger a NULL pointer dereference or
use-after-free?

On remove or probe error unwind, realtek_intc_teardown_irqs() calls
irq_set_chained_handler_and_data(parent_irq, NULL, NULL) without
synchronizing against in-flight realtek_intc_handler() executions or
pending child redirect irq_work:

CPU0                                CPU1
<hardirq>
realtek_intc_handler(desc)
                                    realtek_intc_remove()
                                      realtek_intc_teardown_irqs()
                                        irq_set_chained_handler_and_data(
                                          parent_irq, NULL, NULL)
  subset_data =3D
    irq_desc_get_handler_data(desc) <-- NULL pointer dereference

Because irq_set_chained_handler_and_data() clears handler_data without
waiting for desc->handle_irq() to finish, CPU0 can read NULL and crash
in realtek_intc_dispatch().  If CPU0 already read subset_data (or queued
SMP redirect irq_work), devres can free data, regmap, the MMIO mapping,
and data->domain while CPU0 or the target CPU is still using them.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220154408.2351=
892-1-eleanor.lin@realtek.com?part=3D5
