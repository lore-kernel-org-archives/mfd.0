Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782493;
	b=vE0KBkQ3LsOoDSrOvgAyksP7dwT5RRgT9iE5gdkMloY7hLl0zgxBBStkTL7hybCN/ZfB
	 JnFRP/I76K72O4IOR8LlD7Mqgj1o/O3VI+GxBATIA4BiTUSoVUWvc06XAQtoStCtRsfld
	 0zRnJWnWWmWvqtIy05wxrR4ZjbG5jcUB27GAgvD42PnVJMSNOvzMe/ocX9YdWY6GQkev/
	 67mwuVz3wEoIVL60uty+CgWToA/UTZQqk8cwptrXXpsWn/HNK0Lddi5Baf/qW8DFpGxNs
	 QGa+d7+4E+IiJ681SUAtneMHj2FyO0FarwfsAgQgOwdEQ9ATY40M/wKgts9ikEiNUmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782493;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hoX2fIHrouTieItKx2nb+ERMxLbDtimG3aioub6DtD8=;
	b=u7AwWh6C0a1dByN0pWsXNvvQpEQDINyLYS/mhNa4flMXM5MLwJq1HzWwmir1mwHUEpxY
	 B+d8EN4IykzHHm9L/iM7nM+aPLGbcRaHAaYnFHqZ/cDqiurf1yG+88HDuq4UJ0k5vCDUz
	 jcT0huhfN1m3DZ/E9ZDlwrRM01HPEw9wiHJaDtPFeW5QK5cig0b8za3uovsLVmuSOfmV+
	 z9QcRxdGLjKwFpNrwEQ0XdzU5eC4PDJsexTN3TRavrFRXdoeZBDp/G2zJ92UcfYsiGSDd
	 UCONaXX3tRvsNzNtBgU4KGlfdKKHLxDfpQLea3pkDCkPlN7YWvX/DiL8SWQGbw+KQ8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IzbJ0AVj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5857B606A31A;
	Sun, 20 Dec 2026 16:01:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IzbJ0AVj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A44F1F000D9;
	Sun, 20 Dec 2026 16:01:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797782492;
	bh=hoX2fIHrouTieItKx2nb+ERMxLbDtimG3aioub6DtD8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IzbJ0AVjZFaUJXvI/dNm7TSpSqpPUp1Pn3k6U3CzB6LGlp68NAL9jWXdyiOzkj1oP
	 eE9uM6hXKoGhy9S2kWsNUu2H5n5XVeiL8X5c1kuFe5lA2YfK63jYZqUw0/PtTwZk9k
	 DU1VvnYzFGTnLW3xdWNJQUWHBFzpx4mxIYnilkWKnrRyi7hD+TrkoieKLo3AjxEopo
	 EM8xMyfCw2TImmyAABe1tH+dxpar3QcwGBeDlZHWnNZM+Au9Vy5RFUlResV2GJaRCn
	 1tPEGXAjpW5JGsWOf2Br7I/jt/2YfSm1GW1IkxzTt/vl6Jdm8JSdaIebV7GvoCnHti
	 KMlgfkrAG41DA==
Message-ID: <sashiko-outbox-280500@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/6] irqchip/realtek-intc-common: Add basic support
 for Realtek DHC SoCs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yu-Chun Lin" <eleanor.lin@realtek.com>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261220154408.2351892-3-eleanor.lin@realtek.com>
References: <20261220154408.2351892-1-eleanor.lin@realtek.com>
 <20261220154408.2351892-3-eleanor.lin@realtek.com>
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
Date: Sun, 20 Dec 2026 16:01:32 +0000

Thank you for your contribution! Sashiko AI review found 13 potential
issues to consider:
- [High] irqchip/realtek-intc: undefined guard_chained_irq() in
  realtek_intc_handler()
- [High] irqchip/realtek-intc: undefined devm_irq_domain_create_linear()
  in probe
- [High] irqchip: missing irq_dispose_mapping() before domain removal
- [High] irqchip: SMP irq_pre_redirect fails to silence
  IRQ_ALWAYS_ENABLED lines
- [High] irqchip: handle_level_irq() with no-op mask on
  IRQ_ALWAYS_ENABLED lines
- [High] irqchip: unmasked hardware IRQs in realtek_intc_probe() and
  dispatch()
- [Medium] irqchip/realtek-intc: realtek_intc_set_wake() fails to
  propagate parent wake
- [Medium] irqchip/realtek-intc: realtek_intc_resume() re-enables masked
  wakeup IRQs
- [Medium] irqchip: unsynchronized chained IRQ teardown in
  realtek_intc_teardown_irqs()
- [Medium] irqchip: unlocked TOCTOU race in realtek_intc_suspend() and
  resume()
- [Medium] irqchip: pre-handler irq_ack leaves latched level ISR
  uncleared on unmask
- [Medium] irqchip: hardware interrupts left enabled in
  realtek_intc_remove()
- [Low] irqchip/realtek-intc: u32 overflow and unchecked bank in
  realtek_intc_xlate()
--

commit 70bcdb7d1a886d62b573862f94f959e63f81fda7
Author: James Tai <james.tai@realtek.com>

irqchip/realtek-intc-common: Add basic support for Realtek DHC SoCs

This commit introduces a common interrupt controller driver for Realtek
DHC SoCs, supporting single- and multi-bank register layouts, chained and
shared parent interrupts, SMP affinity redirection, and wakeup gating
across suspend/resume.

> diff --git a/drivers/irqchip/irq-realtek-intc-common.c b/drivers/irqchip/=
irq-realtek-intc-common.c
> new file mode 100644
> index 0000000000000..22b7ddbbf8171
> --- /dev/null
> +++ b/drivers/irqchip/irq-realtek-intc-common.c

[ ... ]

> +static void realtek_intc_handler(struct irq_desc *desc)
> +{
> +	struct realtek_intc_subset_data *subset_data =3D irq_desc_get_handler_d=
ata(desc);
> +	struct irq_chip *chip =3D irq_desc_get_chip(desc);
> +
> +	guard_chained_irq(chip, desc);
> +	realtek_intc_dispatch(subset_data);
> +}

[Severity: High]
Does guard_chained_irq() exist in the tree?

include/linux/irqchip/chained_irq.h only defines chained_irq_enter() and
chained_irq_exit(), so building with CONFIG_REALTEK_DHC_INTC enabled
fails to compile.

[ ... ]

> +static void realtek_intc_irq_set_enable(struct irq_data *data, bool enab=
le)
> +{
> +	struct realtek_intc_data *intc_data =3D irq_data_get_irq_chip_data(data=
);
> +	const struct realtek_intc_info *bank_info;
> +	unsigned int bank_idx, bit_idx;
> +	u32 mask;
> +
> +	bank_idx =3D data->hwirq / 32;
> +	bit_idx  =3D data->hwirq % 32;
> +
> +	bank_info =3D &intc_data->desc->banks[bank_idx];
> +
> +	mask =3D bank_info->isr_to_scpu_int_en_mask[bit_idx];
> +	if (!mask || mask =3D=3D IRQ_ALWAYS_ENABLED)
> +		return;
> +
> +	realtek_intc_update_enable(intc_data, bank_info, mask, enable ? mask : =
0);
> +}

[Severity: High]
Can an IRQ_ALWAYS_ENABLED interrupt lock up the CPU when masked under
handle_level_irq()?

realtek_intc_domain_map() assigns handle_level_irq to every interrupt,
which relies on irq_mask() to silence an asserted level line during
disable_irq() or while an IRQF_ONESHOT or forced-threaded handler runs.
Because realtek_intc_irq_set_enable() returns early for
IRQ_ALWAYS_ENABLED, the asserted source immediately re-triggers the
parent GIC line after EOI in an endless hardirq storm.

[ ... ]

> +static int realtek_intc_set_wake(struct irq_data *data, unsigned int on)
> +{
> +	struct realtek_intc_data *intc_data =3D irq_data_get_irq_chip_data(data=
);
> +	const struct realtek_intc_info *bank_info;
> +	unsigned int bank_idx, bit_idx;
> +	u32 mask;
> +
> +	bank_idx =3D data->hwirq / 32;
> +	bit_idx  =3D data->hwirq % 32;
> +	bank_info =3D &intc_data->desc->banks[bank_idx];
> +
> +	mask =3D bank_info->isr_to_scpu_int_en_mask[bit_idx];
> +	if (!mask)
> +		return -EINVAL;
> +
> +	if (mask =3D=3D IRQ_ALWAYS_ENABLED)
> +		return 0;
> +
> +	if (on)
> +		atomic_or(mask, &intc_data->wake_active[bank_idx]);
> +	else
> +		atomic_andnot(mask, &intc_data->wake_active[bank_idx]);
> +
> +	return 0;
> +}

[Severity: Medium]
Should realtek_intc_set_wake() propagate irq_set_irq_wake() to the
subset's parent_irq?

Shared parent IRQs are requested via devm_request_irq() without
IRQF_NO_SUSPEND.  Without wakeup set on the parent IRQ,
suspend_device_irq() disables it and masks the parent GIC SPI via
IRQCHIP_MASK_ON_SUSPEND, silently dropping child wakeup events during
s2idle and suspend-abort checks.

> +static const struct irq_chip realtek_intc_chip =3D {
> +	.name			=3D "realtek-intc",
> +	.irq_ack		=3D realtek_intc_irq_clear_data,
> +#ifdef CONFIG_SMP
> +	.irq_pre_redirect	=3D realtek_intc_mask_irq,
> +	.irq_set_affinity	=3D irq_chip_redirect_set_affinity,
> +#endif
> +	.irq_mask		=3D realtek_intc_mask_irq,
> +	.irq_unmask		=3D realtek_intc_unmask_irq,
> +	.irq_set_wake		=3D realtek_intc_set_wake,
> +};

[Severity: High]
What happens on CONFIG_SMP when an IRQ_ALWAYS_ENABLED line is redirected
through irq_pre_redirect?

demux_redirect_remote() calls irq_pre_redirect() and returns true,
causing realtek_intc_dispatch() to skip realtek_intc_irq_clear().  Since
realtek_intc_mask_irq() is a no-op for IRQ_ALWAYS_ENABLED and does not
clear isr_offset, the level-triggered parent GIC line stays asserted and
re-fires in a hardirq storm until the target CPU runs irq_redirect_work().

Worse, if an IRQ_ALWAYS_ENABLED line fires while mapped with
desc->action =3D=3D NULL (for example before request_irq() or after
free_irq()), demux_redirect_remote() skips irq_work_queue_on() yet still
returns true, so neither irq_ack() nor realtek_intc_irq_clear() ever
runs, causing a permanent livelock.

> +static int realtek_intc_domain_map(struct irq_domain *d, unsigned int ir=
q, irq_hw_number_t hw)
> +{
> +	struct realtek_intc_data *data =3D d->host_data;
> +
> +	irq_set_chip_and_handler(irq, &realtek_intc_chip, handle_level_irq);
> +	irq_set_chip_data(irq, data);
> +
> +	return 0;
> +}

[Severity: Medium]
Does handle_level_irq() with a pre-handler irq_ack() cause spurious
duplicate interrupts on unmask?

handle_level_irq() calls mask_ack_irq() -> realtek_intc_irq_clear_data()
before handle_irq_event() or an IRQF_ONESHOT thread has deasserted the
peripheral line, so the latched W1C bit in isr_offset remains set or
immediately re-latches.  When realtek_intc_unmask_irq() later re-enables
scpu_int_en_offset without clearing isr_offset, the stale latched bit
triggers a second spurious interrupt.

> +static int realtek_intc_xlate(struct irq_domain *d, struct device_node *=
ctrlr,
> +			      const u32 *intspec, unsigned int intsize,
> +			      unsigned long *out_hwirq, unsigned int *out_type)
> +{
> +	if (intsize < 1) {
> +		return -EINVAL;
> +	} else if (intsize < 2) {
> +		*out_hwirq =3D intspec[0];
> +	} else {
> +		if (intspec[1] >=3D 32)
> +			return -EINVAL;
> +
> +		*out_hwirq =3D (intspec[0] * 32) + intspec[1];
> +	}
> +
> +	*out_type =3D IRQ_TYPE_NONE;
> +
> +	return 0;
> +}

[Severity: Low]
Can intspec[0] * 32 overflow 32-bit unsigned arithmetic in
realtek_intc_xlate()?

Neither the 1-cell nor 2-cell path validates intspec[0] against
data->desc->bank_num.  A malformed DT specifier with intspec[0] >=3D
0x08000000 wraps in u32 to a small hwirq and silently bypasses
irq_domain_associate_locked(), while non-overflowed out-of-range values
trigger a WARN() there instead of returning -EINVAL.

[ ... ]

> +int realtek_intc_suspend(struct device *dev)
> +{
> +	struct realtek_intc_data *data =3D dev_get_drvdata(dev);
> +	const struct realtek_intc_desc *desc =3D data->desc;
> +	unsigned int i =3D 0;
> +	int ret;
> +
> +	for (; i < desc->bank_num; i++) {
> +		const struct realtek_intc_info *info =3D &desc->banks[i];
> +
> +		ret =3D regmap_read(data->base, info->scpu_int_en_offset, &data->saved=
_en[i]);
> +		if (ret) {
> +			dev_err(dev, "Failed to suspend bank %u (ret =3D %d)\n", i, ret);
> +			return ret;
> +		}
> +	}
> +
> +	for (i =3D 0; i < desc->bank_num; i++) {
> +		const struct realtek_intc_info *info =3D &desc->banks[i];
> +		u32 mask =3D realtek_intc_enable_mask(info);
> +		u32 wake =3D atomic_read(&data->wake_active[i]);
> +
> +		ret =3D realtek_intc_update_enable(data, info, mask,
> +						 data->saved_en[i] & wake);
> +		if (ret)
> +			dev_warn(dev, "Failed to gate bank %u (ret =3D %d)\n", i, ret);
> +	}
> +
> +	return 0;
> +}

[Severity: Medium]
Can realtek_intc_suspend() race with concurrent mask/unmask callbacks on
an IRQF_NO_SUSPEND interrupt and leave it permanently masked after resume?

dpm_suspend_noirq() runs with secondary CPUs online and IRQF_NO_SUSPEND
interrupts still active.  Because realtek_intc_suspend() snapshots
scpu_int_en_offset and writes the gated mask in separate unlocked steps:

CPU0                              CPU1
realtek_intc_suspend()
                                  handle_level_irq() (IRQF_NO_SUSPEND)
                                    mask_ack_irq() -> clears bit X
  regmap_read(..., &saved_en[i])
  (snapshots bit X =3D 0)
                                    handle_irq_event()
                                    cond_unmask_irq() -> sets bit X
  realtek_intc_update_enable()
  (writes saved_en[i] & wake)     <-- clears bit X in hardware

realtek_intc_resume() later restores saved_en[i] with bit X cleared, and
resume_device_irqs() does not unmask IRQF_NO_SUSPEND interrupts, leaving
bit X permanently masked in hardware.  Similarly, realtek_intc_resume()
can clobber concurrent IRQF_NO_SUSPEND or IRQF_EARLY_RESUME mask state by
overwriting the entire bank mask.

> +int realtek_intc_resume(struct device *dev)
> +{
> +	struct realtek_intc_data *data =3D dev_get_drvdata(dev);
> +	const struct realtek_intc_desc *desc =3D data->desc;
> +	unsigned int i =3D 0;
> +	int ret;
> +
> +	for (; i < desc->bank_num; i++) {
> +		const struct realtek_intc_info *info =3D &desc->banks[i];
> +		u32 mask =3D realtek_intc_enable_mask(info);
> +
> +		ret =3D realtek_intc_update_enable(data, info, mask, data->saved_en[i]=
);
> +		if (ret) {
> +			dev_err(dev, "Failed to resume bank %u (ret =3D %d)\n", i, ret);
> +			return ret;
> +		}
> +	}
> +
> +	return 0;
> +}

[Severity: Medium]
Does realtek_intc_resume() unmask wakeup interrupts in hardware while
genirq still has IRQD_IRQ_MASKED set?

dpm_noirq_resume_devices() calls realtek_intc_resume() before
resume_device_irqs().  If a level-triggered wakeup interrupt already
fired during s2idle or right after arch_suspend_enable_irqs(),
handle_level_irq() and irq_pm_handle_wakeup() left it masked in hardware
with both IRQD_IRQ_MASKED and IRQD_IRQ_DISABLED set.

Unconditionally restoring saved_en[i] re-enables that bit while the
waking device has not yet resumed to deassert its line.  On !CONFIG_SMP,
mask_irq() sees IRQD_IRQ_MASKED is already set and skips
realtek_intc_mask_irq(), causing an infinite hardirq storm.

[ ... ]

> +static void realtek_intc_teardown_irqs(struct realtek_intc_data *data,
> +				       struct device *dev,
> +				       unsigned int count)
> +{
> +	for (unsigned int i =3D 0; i < count; i++) {
> +		if (data->desc->shared_irq_mask & BIT(i)) {
> +			devm_free_irq(dev, data->subset_data[i].parent_irq,
> +				      &data->subset_data[i]);
> +		} else {
> +			irq_set_chained_handler_and_data(data->subset_data[i].parent_irq,
> +							 NULL, NULL);
> +		}
> +	}
> +}

[Severity: Medium]
Can realtek_intc_teardown_irqs() cause a NULL pointer dereference or
use-after-free on an in-flight chained handler?

irq_set_chained_handler_and_data() clears desc->irq_common_data.handler_data
before replacing the flow handler and does not wait for concurrent
hardirq execution on other CPUs:

CPU0                              CPU1
realtek_intc_teardown_irqs()
  irq_set_chained_handler_and_data(irq, NULL, NULL)
    desc->...handler_data =3D NULL
                                  realtek_intc_handler(desc)
                                    subset_data =3D NULL
                                    realtek_intc_dispatch(NULL)
                                      subset_data->bank_info  <-- NULL deref

If CPU1 already read subset_data before it was cleared, returning from
realtek_intc_remove() or a failed probe lets devres_release_all() free
data, data->base, and data->domain while realtek_intc_dispatch() is still
using them.

[ ... ]

> +	data->domain =3D devm_irq_domain_create_linear(dev, of_fwnode_handle(no=
de),
> +						     32 * desc->bank_num,
> +						     &realtek_intc_domain_ops, data);
> +	if (!data->domain)
> +		return -ENOMEM;

[Severity: High]
Does devm_irq_domain_create_linear() exist?

include/linux/irqdomain.h only provides non-devm
irq_domain_create_linear() or devm_irq_domain_instantiate() (which takes
struct irq_domain_info and returns an ERR_PTR, so the error check must
use IS_ERR()/PTR_ERR() rather than !data->domain).  This breaks
compilation whenever CONFIG_REALTEK_DHC_INTC is enabled.

> +	for (unsigned int i =3D 0; i < desc->bank_num; i++) {
> +		const struct realtek_intc_info *info =3D &desc->banks[i];
> +
> +		for (unsigned int j =3D 0; j < info->subset_num; j++) {
> +			ret =3D realtek_intc_subset(pdev, data, i, j, parent_irq);
> +			if (ret < 0) {
> +				dev_err(dev, "failed to init bank %u subset %u: %d\n",
> +					i, j, ret);
> +				goto irq_domain_cleanup;
> +			}
> +
> +			parent_irq++;
> +		}
> +	}

[Severity: High]
Should realtek_intc_probe() mask managed bits in scpu_int_en_offset
before registering parent IRQ handlers?

If firmware, kexec, or a previous bind left a level-triggered interrupt
enabled and asserted, an unmapped hwirq hits realtek_intc_dispatch(),
which clears isr_offset without masking scpu_int_en_offset and sets
handled =3D true.  The asserted level source immediately re-fires in an
endless hardirq storm, and returning IRQ_HANDLED on shared parent IRQs
prevents note_interrupt() from disabling the stuck line.

Even for a mapped-but-unrequested hwirq on !CONFIG_SMP,
desc_set_defaults() initializes IRQD_IRQ_MASKED, so mask_irq() skips
realtek_intc_mask_irq() and leaves the hardware bit unmasked.

[ ... ]

> +void realtek_intc_remove(struct platform_device *pdev)
> +{
> +	struct realtek_intc_data *data =3D platform_get_drvdata(pdev);
> +	const struct realtek_intc_desc *desc =3D data->desc;
> +	struct device *dev =3D &pdev->dev;
> +	unsigned int count =3D 0;
> +
> +	for (unsigned int i =3D 0; i < desc->bank_num; i++)
> +		count +=3D desc->banks[i].subset_num;
> +
> +	realtek_intc_teardown_irqs(data, dev, count);
> +}

[Severity: High]
Does realtek_intc_remove() (and the probe error path) leak mapped
irq_desc structures and leave dangling pointers when data->domain is
removed?

devm_irq_domain_remove() -> irq_domain_remove() does not dispose linear
revmap mappings.  Without iterating hwirqs and calling
irq_dispose_mapping(irq_find_mapping(data->domain, hwirq)) beforehand,
every mapped struct irq_desc is leaked with dangling domain, chip_data,
and chip pointers, and pending SMP irq_redirect_work is never flushed by
synchronize_irq(), causing a use-after-free once devres frees data,
data->base, and data->domain.

[Severity: Medium]
Should realtek_intc_remove() mask managed interrupt enable bits in
scpu_int_en_offset?

On controllers with shared parent IRQs, devm_free_irq() leaves the shared
parent GIC SPI enabled for its remaining sharers.  Any child bit left
enabled in scpu_int_en_offset continues asserting that line with no
handler to clear it, triggering genirq's spurious-IRQ shutdown and
breaking other devices sharing the parent IRQ.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220154408.2351=
892-1-eleanor.lin@realtek.com?part=3D2
