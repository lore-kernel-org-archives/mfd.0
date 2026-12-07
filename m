Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652510;
	b=2QxVFq3rSa8D+SxFRcV5g1BVG6mdZ4kSin/VzBhsHNMPG0kFzvMTnsyUAiWSWONM3jFB
	 ZMmmNtL6nP3DiKTvTtSMJ30y7kx/KDD72kC9xdoelpyYQ2HZdf3YktzWXXT6M4/MqcsEA
	 G0NqZuQkbPMlH55P46mMGnR1KRlQd90TvNT1OlLr2qMzjbBWL8zaCh5fKJbcW9uO+kB9A
	 bm64kA9YpsW+hfOh+My+McPhwZJZpf8Y86hlOHKgotnFqp3lfnSLwfR3+OvChQtalR/+5
	 ji/fKqVODiyWPAYNVLIFnaB9Yu1jKlFtElsWFvGzSkF4LEgfECAZalH/6u0PSGQzXSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652510;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=MyTiXExyPgUnggVwd2JraiCU0tyYkVzRMX9sRjyKZBg=;
	b=zTQ5OrR68KYe4OOM/I0QMLffwhkjq3PIphR/gfSf/soTgbO3KiNd6t+Dnngr4y/ED9RG
	 hPR+xmtXZK3O7G76x0IT8W0Br0GYdKpqw2CCjchDA19Fs7FslPArW82VfutYnVJwzdv5o
	 B9eKCJi20uepBkxstwvAlo7xxslveRqahRn7sR/m0bXXagkBTUkQRLrQJA+EaoRJ+xuy4
	 lQH/sk2FNIvfAG2rKAoajUqH24TNzpqhtVENrmMg5Qs/drvWOqLEcwW+orXTNjh6SWZ7p
	 oGOnXyzAifA1Ymms8FDmFlqGvccwhrFZ2El3fPlAxla15u7izv//h+5NdVWWseMkOyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YGsTZvQ2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD982606A326;
	Mon,  7 Dec 2026 14:08:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YGsTZvQ2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F9E01F00A07;
	Mon,  7 Dec 2026 14:08:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796652510;
	bh=MyTiXExyPgUnggVwd2JraiCU0tyYkVzRMX9sRjyKZBg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YGsTZvQ2uQMc+eVdq4V7u9g4rhqp0zEoz+Pvr6nYc2jte057NDGQ14fpb6e5y66eR
	 mxMVH0Pm/lVC75hyQz3zm+JcMjX4kq/ViXOYPGX9P7GTInM1sqxaWcTHPNpiVEhICe
	 g5dK6aMqnmdV9lu46QBoX4AccGndgDBcYJChZnLmKUOfMz3G/N2eHkDqlYIx0SbnkU
	 pLGEEfsObVnaztyasqi9t/3f6laR2mx69mwWeumYN4wbGB2yxtEQa2oC5VRQLmggrY
	 EHGN7SKK48gJYwkfzs9qnQyn7SgMtZd0twebCv7ijSgoRholME2Q01bHRVbdXI0e7B
	 8006NJ0G1R82g==
Message-ID: <sashiko-outbox-254204@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 4/5] counter: Add rockchip-pwm-capture driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Damon Ding" <damon.ding@rock-chips.com>
Cc: devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261207123026.2491912-5-damon.ding@rock-chips.com>
References: <20261207123026.2491912-1-damon.ding@rock-chips.com>
 <20261207123026.2491912-5-damon.ding@rock-chips.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 14:08:29 +0000
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [High] counter: rockchip-pwm-capture: unsynchronized pc->enabled and
  clock refcounts
- [Medium] counter: ROCKCHIP_PWM_CAPTURE and MFD_ROCKCHIP_PWM_V4 omit
  select REGMAP
- [Medium] counter: rockchip-pwm-capture: capture IRQ enabled before
  pc->enabled is set
- [Medium] counter: rockchip-pwm-capture: remove() runs before
  counter_unregister()
- [Medium] counter: rockchip-pwm-capture: IRQ outlives
  counter_unregister() causing UAF
- [Medium] counter: rockchip-pwm-capture: IRQ handler returns IRQ_NONE
  after handling IRQ
- [Medium] counter: rockchip-pwm-capture: missing function_read creates
  mode-0000 sysfs
- [Medium] counter: rockchip-pwm-capture: probe() omits counter->parent
  initialization
- [Medium] counter: rockchip-pwm-capture: missing watch_validate accepts
  bogus watches
- [Medium] counter: rockchip-pwm-capture: unconditional IRQs in
  rkpwmc_enable_write()
- [Medium] counter: rockchip: missing PWMV4_CTRL_UPDATE_EN in
  rkpwmc_enable_write()
- [Low] counter: rockchip-pwm-capture: probe() adopts running capture
  without INT_EN
--

commit b207c1abd79e82077b5645fc6e0ce4ec4c6f6b6a
Author: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>

counter: Add rockchip-pwm-capture driver

This commit adds a Generic Counter driver for the capture function of
Rockchip's PWMv4 controllers, exposing high and low polarity cycle
counts and state-change events via the shared PWMv4 MFD core.

> diff --git a/drivers/counter/Kconfig b/drivers/counter/Kconfig
> index d30d22dfe5774..c070e5da3345e 100644
> --- a/drivers/counter/Kconfig
> +++ b/drivers/counter/Kconfig
> @@ -90,6 +90,13 @@ config MICROCHIP_TCB_CAPTURE
>  	  To compile this driver as a module, choose M here: the
>  	  module will be called microchip-tcb-capture.
> =20
> +config ROCKCHIP_PWM_CAPTURE
> +	tristate "Rockchip PWM Counter Capture driver"
> +	depends on MFD_ROCKCHIP_PWM_V4
> +	help
> +	  Generic counter framework driver for the PWM capture functionality
> +	  of Rockchip's PWMv4 controllers.

[Severity: Medium]
Should ROCKCHIP_PWM_CAPTURE select REGMAP, and MFD_ROCKCHIP_PWM_V4 select
REGMAP_MMIO?

Neither COUNTER nor MFD_ROCKCHIP_PWM_V4 selects REGMAP_MMIO or REGMAP.  In
minimal or randconfig builds where nothing else enables regmap,
rockchip-pwm-v4.c fails to link on __devm_regmap_init_mmio_clk, and
rockchip-pwm-capture.c compiles regmap_read() and regmap_write() against
the disabled stubs that trigger WARN_ONCE() and return -EINVAL on every
register access.

> diff --git a/drivers/counter/rockchip-pwm-capture.c b/drivers/counter/roc=
kchip-pwm-capture.c
> new file mode 100644
> index 0000000000000..dc46cc16d05ba
> --- /dev/null
> +++ b/drivers/counter/rockchip-pwm-capture.c

[ ... ]

> +static int rkpwmc_enable_write(struct counter_device *counter,
> +			       struct counter_count *count,
> +			       u8 enable)
> +{
> +	struct rockchip_pwm_capture *pc =3D counter_priv(counter);
> +	struct rockchip_pwm_v4 *v4 =3D pc->v4;
> +	int ret;
> +
> +	if (enable =3D=3D pc->enabled)
> +		return 0;
> +
> +	if (enable) {
> +		/*
> +		 * Capture interrupts require the APB clock to stay enabled, so
> +		 * keep a reference for as long as capture is running.
> +		 */
> +		ret =3D clk_enable(v4->pclk);
> +		if (ret)
> +			return ret;
> +
> +		ret =3D clk_enable(v4->core);
> +		if (ret)
> +			goto err_disable_pclk;
> +
> +		ret =3D clk_rate_exclusive_get(v4->core);
> +		if (ret)
> +			goto err_disable_core;

[Severity: High]
Can concurrent writes to count0/enable and count1/enable race on
pc->enabled and corrupt the clock and exclusive-rate refcounts?

Both COUNT_LPC and COUNT_HPC attach rkpwmc_ext to the same pc->enabled
flag, and counter_comp_u8_store() invokes rkpwmc_enable_write() with no
lock held.  Because clk_rate_exclusive_get() and clk_rate_exclusive_put()
can sleep, two concurrent writers can both pass the enable =3D=3D pc->enabl=
ed
check and double-acquire or double-release v4->pclk, v4->core, and the
exclusive rate lock, leaking references or underflowing refcounts on shared
clocks.

Serializing enable, disable, and remove transitions with a mutex (without
taking it in the hardirq-reachable read callbacks) would prevent this.

> +		regmap_write(v4->map, PWMV4_REG_ENABLE, PWMV4_EN(false));
> +		regmap_write(v4->map, PWMV4_REG_CTRL, PWMV4_CTRL_CAP_FLAGS);

[Severity: Medium]
Does PWMV4_REG_CTRL need PWMV4_CTRL_UPDATE_EN written to PWMV4_REG_ENABLE
for PWMV4_CTRL_CAP_FLAGS to take effect?

In commit "pwm: rockchip: Add support for PWMv4", rockchip_pwm_v4_write_wf()
unconditionally writes PWMV4_CTRL_UPDATE_EN to PWMV4_REG_ENABLE right after
PWMV4_REG_CTRL, even when enabling from a disabled state.  If the hardware
requires that trigger to latch PWMV4_MODE_CAPTURE, capture mode will
silently fail to activate and produce no measurements or interrupts.

> +		regmap_write(v4->map, PWMV4_REG_INT_EN,
> +			     PWMV4_INT_LPC_W(true) | PWMV4_INT_HPC_W(true));

[Severity: Medium]
Is it necessary to unmask PWMV4_INT_LPC and PWMV4_INT_HPC whenever
capture is enabled, even with no event watchers attached?

Because rkpwmc_irq_handler() keeps no software state and only calls
counter_push_event(), every PWM edge triggers two wasted hardirqs when
userspace is only polling sysfs counts.  Since v4->map is initialized with
devm_regmap_init_mmio_clk(), each regmap_read() and regmap_write() in the
handler also calls clk_enable()/clk_disable(), contending on the regmap
spinlock and the global clock enable_lock spinlock on high-frequency
waveforms.

Implementing counter_ops.events_configure would unmask only actively
watched channels, assuming the hardware still latches PWMV4_REG_LPC and
PWMV4_REG_HPC while interrupts are masked.

> +		regmap_write(v4->map, PWMV4_REG_ENABLE,
> +			     PWMV4_EN(true) | PWMV4_CLK_EN(true));
> +
> +		pc->enabled =3D true;

[Severity: Medium]
Can an early capture interrupt read pc->enabled as false and push a 0
count to userspace?

Stale bits in PWMV4_REG_INTSTS are not cleared before unmasking
PWMV4_REG_INT_EN, and pc->enabled is set only after enabling interrupts
and capture:

CPU0                              <hardirq>
rkpwmc_enable_write()
  regmap_write(..., INT_EN, ...)
  regmap_write(..., ENABLE, ...)
                                  rkpwmc_irq_handler()
                                    counter_push_event()
                                      rkpwmc_count_read()
                                        if (!pc->enabled)  <-- returns 0
  pc->enabled =3D true;

rkpwmc_enable_read() and rkpwmc_count_read() also perform unsynchronized
plain reads of pc->enabled, and the disable path turns off the hardware
and clocks before clearing pc->enabled without synchronizing with
in-flight interrupts or readers.

[ ... ]

> +static const struct counter_ops rkpwmc_ops =3D {
> +	.action_read =3D rkpwmc_action_read,
> +	.count_read =3D rkpwmc_count_read,
> +};

[Severity: Medium]
Does omitting .function_read leave count0/function and count1/function
unreadable in sysfs?

counter_count_attrs_create() unconditionally registers a function attribute
for each count, so with both .function_read and .function_write NULL those
files are created with mode 0000, and COUNTER_COMPONENT_FUNCTION watches
fail with -EOPNOTSUPP.  Adding a .function_read callback returning
COUNTER_FUNCTION_INCREASE fixes both.

[Severity: Medium]
Should rkpwmc_ops implement .watch_validate to reject unsupported events
and channels?

Without it, counter_add_watch() silently accepts arbitrary 8-bit event
types and channels >=3D 2 instead of returning -EINVAL, so userspace waiting
on an unsupported event blocks indefinitely.  Enabling many bogus
(event, channel) entries also allocates slab memory that
counter_push_event() linearly scans under spin_lock_irqsave() on every
capture interrupt.

[ ... ]

> +	if (clr)
> +		regmap_write(pc->v4->map, PWMV4_REG_INTSTS, clr);
> +
> +	/* If other interrupt status bits are set, they're not for this driver =
*/
> +	if (intsts !=3D clr)
> +		return IRQ_NONE;
> +
> +	return IRQ_HANDLED;

[Severity: Medium]
Why does rkpwmc_irq_handler() return IRQ_NONE after handling and clearing
capture interrupts when other bits in PWMV4_REG_INTSTS are set?

The IRQ core always invokes every handler on a shared line and ORs their
return values, so returning IRQ_HANDLED does not suppress other handlers.
Returning IRQ_NONE here causes note_interrupt() to count handled interrupts
as unhandled and permanently disable the IRQ line once the spurious
threshold is hit, especially since rockchip_pwm_v4_probe() allows only one
active function child per channel.

[ ... ]

> +	counter->name =3D pdev->name;
> +	counter->signals =3D rkpwmc_signals;
> +	counter->num_signals =3D ARRAY_SIZE(rkpwmc_signals);
> +	counter->ops =3D &rkpwmc_ops;
> +	counter->counts =3D rkpwmc_counts;
> +	counter->num_counts =3D ARRAY_SIZE(rkpwmc_counts);

[Severity: Medium]
Should rockchip_pwm_capture_probe() set counter->parent =3D dev?

counter_add() populates counter->dev.parent and counter->dev.of_node from
counter->parent.  Leaving it NULL registers the counter as an orphan under
/sys/devices/counterX with no parent device symlink or OF linkage, which
prevents userspace and udev from mapping /dev/counterN to a specific PWMv4
channel.

[ ... ]

> +	if (running) {
> +		ret =3D clk_enable(v4->pclk);
> +		if (ret)
> +			return ret;
> +
> +		ret =3D clk_enable(v4->core);
> +		if (ret) {
> +			clk_disable(v4->pclk);
> +			return ret;
> +		}
> +
> +		ret =3D clk_rate_exclusive_get(v4->core);
> +		if (ret) {
> +			clk_disable(v4->core);
> +			clk_disable(v4->pclk);
> +			return ret;
> +		}
> +
> +		pc->enabled =3D true;
> +	}

[Severity: Low]
If firmware left capture running with LPC/HPC interrupts masked in
PWMV4_REG_INT_EN, will adopting it here leave events silently broken?

rkpwmc_hw_is_enabled() only checks PWMV4_REG_ENABLE and PWMV4_REG_CTRL, and
setting pc->enabled =3D true causes later sysfs writes of 1 to enable to
return early as a no-op without unmasking PWMV4_REG_INT_EN.

Separately, the err_disable_pclk label in rkpwmc_enable_write() writes
PWMV4_REG_ENABLE even though both error jumps occur before any capture
register has been modified.

> +	ret =3D devm_request_irq(dev, v4->irq, rkpwmc_irq_handler, IRQF_SHARED,=
 pdev->name, pc);
> +	if (ret)
> +		goto err_release_clks;
> +
> +	ret =3D devm_counter_add(dev, counter);

[Severity: Medium]
Can rkpwmc_irq_handler() cause a use-after-free on counter->events_list
during unbind because devm_request_irq() is registered before
devm_counter_add()?

Because devres unwinds in LIFO order, counter_unregister() runs before
free_irq() and wakes chrdev readers while the shared IRQ handler is still
active:

CPU0                              CPU1
devres_release_all(dev)
  counter_unregister(counter)
    counter->ops =3D NULL;
    wake_up(&counter->events_wait)
                                  counter_chrdev_release()
                                    counter_events_list_free(...)
                                    <hardirq>
                                      rkpwmc_irq_handler()
                                        counter_push_event()
                                          list_for_each_entry(...)
                                            <-- use-after-free
  free_irq(v4->irq, pc)

Binding devm_request_irq() to &counter->dev, or freeing the IRQ before
counter_unregister(), ensures the handler is torn down before counter->ops
is cleared.

[ ... ]

> +static void rockchip_pwm_capture_remove(struct platform_device *pdev)
> +{
> +	struct rockchip_pwm_capture *pc =3D platform_get_drvdata(pdev);
> +	struct rockchip_pwm_v4 *v4 =3D pc->v4;
> +
> +	if (pc->enabled) {
> +		regmap_write(v4->map, PWMV4_REG_INT_EN,
> +			     PWMV4_INT_LPC_W(false) | PWMV4_INT_HPC_W(false));
> +		regmap_write(v4->map, PWMV4_REG_ENABLE, PWMV4_EN(false) | PWMV4_CLK_EN=
(false));
> +
> +		clk_rate_exclusive_put(v4->core);
> +		clk_disable(v4->core);
> +		clk_disable(v4->pclk);
> +		pc->enabled =3D false;
> +	}
> +}

[Severity: Medium]
Can userspace re-enable capture via sysfs after
rockchip_pwm_capture_remove() has already run?

Because the counter is registered with devm_counter_add(),
__device_release_driver() invokes rockchip_pwm_capture_remove() before
devres_release_all() calls counter_unregister().  A sysfs write to
count0/enable in that window leaves capture running and leaks the
v4->pclk, v4->core, and exclusive-rate references, while a concurrent
disable races on pc->enabled and double-releases them.

Moving this teardown into a devm action registered before
devm_request_irq() and devm_counter_add(), or calling counter_unregister()
explicitly in remove() first, ensures sysfs is gone before stopping
capture.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207123026.2491=
912-1-damon.ding@rock-chips.com?part=3D4
