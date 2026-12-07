Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650973;
	b=1PQSM9A5GjDXJyS9YQ/lgbOPBUq6wb9GIpQGAL6iMA+voRmEIDugS5qzYaoLOh4HwE4H
	 MbpF82A3oNDm2pmSRarQBCcP4ocjL/hPTCqxUvDr49iHP/MMhtq0tE9dQWtk6flguFQev
	 Bml7zTiOh2/03dBcdOlsAqmm9pju4KRQhbVLbZNDiKkzgionM7fWDYsSJAkqOpA6bUyP5
	 vXuRHlDJ0VRGmnfrDMluSDIHyoj9JKG3ZII1XPncQK1STg+JS+jJZCNYuTwOqaxXS2/FP
	 187ptOgoFqEaEk33AAWXE6NxrJm0LdUNs5pF7PlhdTRLCEngtjjAMJqCXSiMgkpv55A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650973;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=O4Om7I9mrGc6WnuTGAcEetPcFfcIF6ds0sDu9vWZJTs=;
	b=fqS7NcWSmZaFS3utg1kHXwTrARa80vEIEgUwuW3IxhUsrwC5aw9IA3oVAv0DVSXBHQ3g
	 5s1yyBYnM3oNEAYMYITtKTUwdJfStFEJkfLY70NDynhU/5SR/3tDpktw62lIQzyc2I5/B
	 U7GgyE0hfbA/Z5663Loar27mxMmavT1zd65KTxwINLjsHLTQg6lArYYc2FG+Me0qy9JlG
	 Kd1ZuvaP69A6jmqQbYZt+GS6FwzxN5ifW+o1xchNFh+kkVXTgGtezOPq58Z3LUYyGsxR3
	 0HzgPaXlyfGPRBirIYW7MQT8a21kfskJEXWY2vmyKrT6ikBx8XRKnuMGhWnLDTfxp+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bl0cRjY4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3332C606A336;
	Mon,  7 Dec 2026 13:42:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bl0cRjY4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72B8C1F00A07;
	Mon,  7 Dec 2026 13:42:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796650972;
	bh=O4Om7I9mrGc6WnuTGAcEetPcFfcIF6ds0sDu9vWZJTs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Bl0cRjY4rAfV3ONERFolGVKJDFpDWq6sjuxHOPgMBZbbMMXqjCrD+fdOfKuNjcaL3
	 5EkmVa8HDOf0o9pM+qf5XjUohZZjrADWzdWcOX1CuY0wKRkEmHGv11Evj4MbFydHa4
	 GFCOA4JYGJZlt9dV2eW/iiXCtCHFjl+ukvC19vimgsPSaiF3W7EVwuFiTXcBDz0C5+
	 r0cZJlm11bD7KElqs+u0fMYntSrQywZf/hL+6/VBaGoHR4YYgEE7d/5qT+uOoxCN+9
	 a9HOh7cQXWtYb3QRwRU0mRcC3l6DINRq8MH/cVzkMpjVJiun+OwUSpZMvHXGHlhVQi
	 4PzxnJ0QbjzdA==
Message-ID: <sashiko-outbox-254162@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 3/5] pwm: rockchip: Add support for PWMv4
Reply-To: sashiko-reviews@lists.linux.dev
To: "Damon Ding" <damon.ding@rock-chips.com>
Cc: devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261207123026.2491912-4-damon.ding@rock-chips.com>
References: <20261207123026.2491912-1-damon.ding@rock-chips.com>
 <20261207123026.2491912-4-damon.ding@rock-chips.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 13:42:52 +0000
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [High] pwm: rockchip: raw 64-bit division in
  rockchip_pwm_v4_round_wf_fromhw()
- [High] pwm: rockchip: 64-bit divisor truncated in
  rockchip_pwm_v4_write_wf()
- [High] pwm: rockchip: sub-tick period rounds to 0 in
  rockchip_pwm_v4_round_wf_tohw()
- [Medium] pwm: rockchip: invalid offset =3D=3D period in
  rockchip_pwm_v4_round_params()
- [Medium] pwm: rockchip: clock ownership mismatch in
  rockchip_pwm_v4_write_wf()
- [Medium] pwm: rockchip: regmap error leaks clock in
  rockchip_pwm_v4_write_wf()
- [Medium] pwm: rockchip: unclocked mux write in
  rockchip_pwm_v4_write_wf()
- [Medium] pwm: rockchip: unbounded fsleep() under locks in
  rockchip_pwm_v4_write_wf()
- [Medium] pwm: rockchip: PWMv4 ignores PWMV4_REG_CLK_CTRL divider and
  global bits
- [Low] pwm: rockchip: missing zero rate check in
  rockchip_pwm_v4_round_wf_tohw()
- [Low] pwm: rockchip: unaligned packed member pointers in
  rockchip_pwm_v4_read_wf()
--

commit eb8b179476b8d436693f5607d941a2a9891d42c3
Author: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>

pwm: rockchip: Add support for PWMv4

This commit adds RK3576 PWMv4 output support to the existing pwm-rockchip
driver using the PWM waveform API and the parent MFD device's regmap and
clocks.

> diff --git a/drivers/pwm/pwm-rockchip.c b/drivers/pwm/pwm-rockchip.c
> index 050ca8aad0cad..89057b5c3bb75 100644
> --- a/drivers/pwm/pwm-rockchip.c
> +++ b/drivers/pwm/pwm-rockchip.c

[ ... ]

> @@ -236,6 +250,235 @@ static const struct pwm_ops rockchip_pwm_ops =3D {
>  	.apply =3D rockchip_pwm_apply,
>  };

[ ... ]

> +static void rockchip_pwm_v4_round_params(unsigned long rate, const struc=
t pwm_waveform *wf,
> +					 struct rockchip_pwm_v4_wf *wfhw)
> +{
> +	wfhw->period =3D rockchip_pwm_v4_ns_to_ticks(rate, wf->period_length_ns=
);
> +
> +	wfhw->duty =3D rockchip_pwm_v4_ns_to_ticks(rate, wf->duty_length_ns);
> +	if (wfhw->duty > wfhw->period)
> +		wfhw->duty =3D wfhw->period;
> +
> +	wfhw->offset =3D rockchip_pwm_v4_ns_to_ticks(rate, wf->duty_offset_ns);
> +	if (wfhw->offset > wfhw->period - wfhw->duty)
> +		wfhw->offset =3D wfhw->period - wfhw->duty;
> +}

[Severity: Medium]
Can this leave wfhw->offset equal to wfhw->period when wfhw->duty rounds
to 0?

For a valid input like period_length_ns =3D 100, duty_length_ns =3D 0, and
duty_offset_ns =3D 90 at 24 MHz, both period and offset round to 2 ticks,
so rockchip_pwm_v4_round_wf_fromhw() produces a non-zero duty_offset_ns
equal to period_length_ns.  pwm_wf_valid() rejects that waveform, so
passing the rounded result to pwm_set_waveform_might_sleep() fails with
-EINVAL.  Clamping offset to 0 when duty =3D=3D 0 (or strictly less than
period) avoids emitting an invalid waveform.

> +
> +static int rockchip_pwm_v4_round_wf_tohw(struct pwm_chip *chip, struct p=
wm_device *pwm,
> +					 const struct pwm_waveform *wf, void *_wfhw)
> +{
> +	struct rockchip_pwm_chip *pc =3D to_rockchip_pwm_chip(chip);
> +	struct rockchip_pwm_v4 *v4 =3D pc->v4;
> +	struct rockchip_pwm_v4_wf *wfhw =3D _wfhw;
> +	unsigned long rate;
> +
> +	rate =3D clk_get_rate(v4->core);
> +
> +	/*
> +	 * It's unlikely this code path is ever taken, as current hardware does
> +	 * not expose a clock that comes anywhere close to 1GHz. However, in
> +	 * order to avoid even a theoretical overflow in parameter rounding,
> +	 * error out if this ever happens to be the case.
> +	 */
> +	if (rate > NSEC_PER_SEC)
> +		return -ERANGE;

[Severity: Low]
Should this also reject rate =3D=3D 0 when wf->period_length_ns > 0?  If
clk_get_rate(v4->core) returns 0, wfhw->rate is set to 0 and enable
requests silently turn into disable operations instead of returning an
error.  Checking wf->period_length_ns =3D=3D 0 before validating rate would
also avoid failing disable requests on an out-of-range rate.

> +
> +	rockchip_pwm_v4_round_params(rate, wf, wfhw);
> +
> +	if (wf->period_length_ns > 0)
> +		wfhw->rate =3D rate;
> +	else
> +		wfhw->rate =3D 0;
> +
> +	return 0;
> +}

[Severity: High]
What happens when a positive wf->period_length_ns is shorter than one
clock tick?

rockchip_pwm_v4_ns_to_ticks() rounds period down to 0, yet this still
sets wfhw->rate =3D rate and returns 0 instead of rounding up to 1 tick
and returning 1.  pwm_gpio_set() queries the shortest period by passing
period_length_ns =3D 1, gets period_length_ns =3D 0 back, and disables the
PWM instead of driving the GPIO output.  In __pwm_apply(), returning 0
also prevents the core from rejecting sub-tick periods with -EINVAL and
instead enables the channel with PWMV4_REG_PERIOD =3D 0.

> +
> +static int rockchip_pwm_v4_round_wf_fromhw(struct pwm_chip *chip, struct=
 pwm_device *pwm,
> +					   const void *_wfhw, struct pwm_waveform *wf)
> +{
> +	const struct rockchip_pwm_v4_wf *wfhw =3D _wfhw;
> +	unsigned long rate =3D wfhw->rate;
> +
> +	if (rate) {
> +		wf->period_length_ns =3D DIV_ROUND_UP((u64)wfhw->period * NSEC_PER_SEC=
, rate);
> +		wf->duty_length_ns =3D DIV_ROUND_UP((u64)wfhw->duty * NSEC_PER_SEC, ra=
te);
> +		wf->duty_offset_ns =3D DIV_ROUND_UP((u64)wfhw->offset * NSEC_PER_SEC, =
rate);

[Severity: High]
Will these DIV_ROUND_UP() calls fail to link on 32-bit architectures?

DIV_ROUND_UP() expands to plain C division, so dividing a u64 by a
runtime rate emits undefined references to __aeabi_uldivmod or __udivdi3
on 32-bit builds, breaking existing 32-bit Rockchip SoCs and 32-bit
COMPILE_TEST builds.  Using DIV64_U64_ROUND_UP() avoids the 64-bit
division link failure without truncating rate.

[ ... ]

> +static int rockchip_pwm_v4_read_wf(struct pwm_chip *chip, struct pwm_dev=
ice *pwm,
> +				   void *_wfhw)
> +{
> +	struct rockchip_pwm_chip *pc =3D to_rockchip_pwm_chip(chip);
> +	struct rockchip_pwm_v4 *v4 =3D pc->v4;
> +	struct rockchip_pwm_v4_wf *wfhw =3D _wfhw;
> +	u32 val;
> +	int ret;
> +
> +	ret =3D regmap_read(v4->map, PWMV4_REG_PERIOD, &wfhw->period);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D regmap_read(v4->map, PWMV4_REG_DUTY, &wfhw->duty);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D regmap_read(v4->map, PWMV4_REG_OFFSET, &wfhw->offset);

[Severity: Low]
Can passing &wfhw->period, &wfhw->duty, and &wfhw->offset to
regmap_read() cause unaligned accesses?

struct rockchip_pwm_v4_wf is marked __packed and core.c allocates its
backing buffer as an unaligned char wfhw[PWM_WFHWSIZE] array on the
stack, so passing packed member addresses as unsigned int * triggers
CONFIG_UBSAN_ALIGNMENT warnings if the stack buffer is not 4-byte
aligned.  Reading into the local u32 val and assigning each field avoids
taking addresses of packed members.

[ ... ]

> +static int rockchip_pwm_v4_write_wf(struct pwm_chip *chip, struct pwm_de=
vice *pwm,
> +				    const void *_wfhw)
> +{
> +	struct rockchip_pwm_chip *pc =3D to_rockchip_pwm_chip(chip);
> +	struct rockchip_pwm_v4 *v4 =3D pc->v4;
> +	const struct rockchip_pwm_v4_wf *wfhw =3D _wfhw;
> +	unsigned long delay_us =3D 0;
> +	unsigned long rate;
> +	bool was_enabled;
> +	u32 period;
> +	u32 enable;
> +	int ret;
> +
> +	ret =3D regmap_read(v4->map, PWMV4_REG_ENABLE, &enable);
> +	if (ret)
> +		return ret;
> +
> +	was_enabled =3D rockchip_pwm_v4_is_enabled(enable);
> +
> +	if (wfhw->rate && !was_enabled) {

[Severity: Medium]
Can this cause unbalanced clock enable and rate-exclusivity accounting
if firmware leaves a channel enabled in a non-continuous mode?

rockchip_pwm_probe_v4() only enables v4->core and sets pc->rate_exclusive
when rockchip_pwm_v4_on_and_continuous() sees both enable bits and
PWMV4_MODE_CONT, whereas rockchip_pwm_v4_write_wf() gates acquisition
and release solely on was_enabled.  A subsequent disable then calls
clk_rate_exclusive_put() and clk_disable() without a matching acquire,
triggering CCF warnings and enable_count underflow, while an enable
leaves v4->core gated off.  Gating acquire and release on
pc->rate_exclusive instead keeps the accounting balanced.

> +		ret =3D clk_enable(v4->core);
> +		if (ret)
> +			return ret;
> +
> +		ret =3D clk_set_rate_exclusive(v4->core, wfhw->rate);
> +		if (ret) {
> +			clk_disable(v4->core);
> +			return ret;
> +		}

[Severity: Medium]
Is it safe to call clk_set_rate_exclusive(v4->core, wfhw->rate) while
v4->pclk is disabled?

The parent MFD driver registers v4->core as a raw MMIO clk_mux over
PWMV4_REG_CLK_CTRL without CLK_SET_RATE_NO_REPARENT, and
rockchip_pwm_v4_set_clk_src() explicitly enables pclk before touching
the mux.  If a shared parent clock changes rate between
round_wf_tohw() and write_wf(), clk_set_rate_exclusive() can reparent
v4->core and write PWMV4_REG_CLK_CTRL with pclk gated off, risking an
APB bus hang or SError; write_wf() also does not verify that the
resulting rate still matches wfhw->rate.

[ ... ]

> +	if (wfhw->rate) {
> +		regmap_write(v4->map, PWMV4_REG_PERIOD, wfhw->period);
> +		regmap_write(v4->map, PWMV4_REG_DUTY, wfhw->duty);
> +		regmap_write(v4->map, PWMV4_REG_OFFSET, wfhw->offset);
> +	}
> +	regmap_write(v4->map, PWMV4_REG_CTRL, PWMV4_CTRL_CONT_FLAGS);
> +	regmap_write(v4->map, PWMV4_REG_ENABLE, PWMV4_CTRL_UPDATE_EN);
> +	regmap_write(v4->map, PWMV4_REG_ENABLE, enable);

[Severity: Medium]
Should this initialize PWMV4_REG_CLK_CTRL rather than assuming a 1:1
local clock?

Neither the parent MFD driver nor this driver resets the hardware or
clears PWMV4_CLK_PRESCALE_F, PWMV4_CLK_SCALE_F, or PWMV4_CLK_GLOBAL in
PWMV4_REG_CLK_CTRL.  If a bootloader or kexec leaves those bits set,
rockchip_pwm_v4_read_wf() reports the wrong rate, write_wf() generates
wrong output timing, and the disable sleep below can gate v4->core
before the active period finishes.

> +
> +	if (!wfhw->rate && was_enabled) {
> +		ret =3D regmap_read(v4->map, PWMV4_REG_PERIOD, &period);
> +		if (ret)
> +			return ret;

[Severity: Medium]
Does returning early here leak the v4->core enable count and exclusive
rate lock?

PWMV4_REG_ENABLE has already been cleared above, so if regmap_read()
fails (v4->map enables pclk on each access), v4->core stays enabled and
rate-exclusive permanently.  The six regmap_write() calls above also
discard their return values, so a write failure during enable returns 0
without rolling back clk_enable() and clk_set_rate_exclusive().

> +
> +		rate =3D clk_get_rate(v4->core);
> +		if (period && rate)
> +			delay_us =3D DIV_ROUND_UP_ULL((u64)period * NSEC_PER_SEC,
> +						    (u64)rate * NSEC_PER_USEC);

[Severity: High]
Does DIV_ROUND_UP_ULL() truncate the 64-bit divisor here?

do_div() casts its divisor to uint32_t even on 64-bit kernels, so
(u64)rate * NSEC_PER_USEC overflows 32 bits for every clock rate above
4.29 MHz, including RK3576's 24 MHz, 50 MHz, and 100 MHz PWM clocks.
At 100 MHz this inflates the fsleep() duration by ~82x under
pwmchip_lock (and global pwm_lock on /dev/pwmchip* ioctls), and at
rates where ((u64)rate * 1000) % 2^32 =3D=3D 0 it causes a divide-by-zero.
Simplifying to DIV64_U64_ROUND_UP((u64)period * USEC_PER_SEC, rate)
avoids both problems.

[ ... ]

> +		if (delay_us)
> +			fsleep(delay_us);

[Severity: Medium]
Can fsleep(delay_us) stall the PWM subsystem for minutes or hours under
pwm_lock?

With a 32-bit period register and the 24 MHz or 400 kHz clock sources,
a single period can reach ~179 seconds or ~3 hours, turning fsleep()
into an unbounded uninterruptible msleep() while holding
chip->nonatomic_lock and (via /dev/pwmchip* ioctls) the global pwm_lock,
which can trigger hung-task warnings.  On 32-bit builds, unsigned long
delay_us also overflows for valid 400 kHz periods above ~4,295 seconds.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207123026.2491=
912-1-damon.ding@rock-chips.com?part=3D3
