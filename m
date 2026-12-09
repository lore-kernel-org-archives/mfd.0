Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796780331;
	b=aV6jAhqPGdWtXTMmO6Y7eRKKAruwLOsqURzPcqt9ubickASTmqfBT+Mw4VOURR8z0vSh
	 kVCBsDe80eXaytTNaHKsCTuQrcgZveZed3ETBXDFK2LiIvL6X524v/MHqi0W2xWvK5tps
	 gvj2KVtoAh475FUqUM6GbegEkNImkI7Qor3rOnA+48Nx+EXvfDMgiLLa/ozvNYO0gLiGq
	 cLA/Mrr9C/oZwIfDZ0QLY1R1CVH6HPEP5x1rlsLnWLbJ+GBQF6wkvUs8AAPf4i+o+/WuU
	 fp7U9eGj+x6IAbZN9pKtsJg3i+U0RquNkuSsiS0V7eBgxzsQaPU3ZOkY6JVl/ECK9KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796780331;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mFtrAGqQ/H9s+woJjuuASdpoxb9kwcdh12YbjTwlA50=;
	b=Fwn5aml9B3jj5Y8Pw11/rLvGaQv85X5/FK8d6Hz/xw7XjwWlzbzBgMPUghXp9fBYSITo
	 Vp+H7lcikEe67gqBnVSGZvhuy6GJriS5k1BzSIu2VnFo6zjZ9D6LRsisWVWJ976kzY81Y
	 Wu4A6gDAISVHvBCoxCY82TdZxDMuB2KjW3O36aW1SSDiSHkElAaQIexQ+n76WaGQoImvF
	 3967KDZDVp7E81zNZGy5d7H2EizjmQfL2csHnSCbnQahXjJ6v1Z1Nt3KBoQmKowMte4Bk
	 Y2yd23a12q2ni6qRO2r0jJW2lEFKjrWc09vIDnzwp2dSa4WGY5fuv7KgE0jK9Nnd/5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BDbLrdzE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A668606A31D;
	Wed,  9 Dec 2026 01:38:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BDbLrdzE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AFE91F0092B;
	Wed,  9 Dec 2026 01:38:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796780330;
	bh=mFtrAGqQ/H9s+woJjuuASdpoxb9kwcdh12YbjTwlA50=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BDbLrdzEL9wQ6fapxQ7iUK2pO323TJnmSmTVjl7Ajk3bdFid1NeYkrtWMPvhgEtla
	 7s+qPYmR6eomArp6ClzsEPDOR7MpLDF05gpnnCfjuYuGZ/n5QfL7eMk3+GOwagxRSR
	 hoEP1YRgMkQF/V8zPSmB3Oh6jfk9xtAHd90t2wRT+9SxNaTz+5BG+tPVP2nbpUwHW4
	 ymFqOSx2mU+aLBOZwQeNoEpPuuV9OnLIfgLaS/+vaygVoMRsTEeAsJKAz9cYYT/O+o
	 d/iCu5q/6AxXPSOO6CUW+jl0y4wlg8r4le30e9mgSPcLnPS41eO+nn/+UqJu/xKcpq
	 Ph3/4fl8SgV7Q==
Message-ID: <sashiko-outbox-257811@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 03/10] power: supply: Add Qualcomm Gen3 fuel gauge
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Heidelberg" <david@ixit.cz>
Cc: devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261209-qcom-ported-fuel-gauge-v1-3-44e9c345ec53@ixit.cz>
References: <20261209-qcom-ported-fuel-gauge-v1-0-44e9c345ec53@ixit.cz>
 <20261209-qcom-ported-fuel-gauge-v1-3-44e9c345ec53@ixit.cz>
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
Date: Wed, 09 Dec 2026 01:38:50 +0000

Thank you for your contribution! Sashiko AI review found 13 potential
issues to consider:
- [Medium] power: supply: qcom_fg_get_batt_id() gets raw ADC counts
  instead of ohms
- [Medium] power: supply: lazy IRQ disable defeats FG_SRAM_ATOMIC on
  soc-update IRQ
- [Medium] power: supply: qcom_fg_batt_missing_irq() races and leaves
  stale state
- [Medium] power: supply: qcom_fg_get_batt_id() clobbers BMD config and
  lacks guard
- [Medium] power: supply: qcom_fg_clear_dma_errors() never clears
  DMA_CLEAR_LOG bit
- [Medium] power: supply: qcom_fg_ima_clear_seq() leaves STATIC_CLK_EN
  permanently set
- [Medium] power: supply: qcom_fg_ima_clear_seq() leaks IMA clear bits
  on error
- [Medium] power: supply: qcom_fg_cap_learning_done() truncates
  CC_SOC_SW delta
- [Medium] power: supply: qcom_fg_ima_write_words() skips IACS_RDY
  before checks
- [Medium] power: supply: qcom_fg_charge_full_update() checks msoc_raw
  instead of bsoc
- [Low] power: supply: unlocked state reads and TOCTOU in
  qcom_fg_get_status()
- [Low] power: supply: qcom_fg_cap_learning_update() skips CC_SOC_SW
  priming
- [Low] power: supply: qcom_fg_gen3: qcom_fg_ima_rw() retries non-EAGAIN
  errors
--

commit e0a06ae36be8345cf3551a673427a20332fe4531
Author: David Heidelberg <david@ixit.cz>

power: supply: Add Qualcomm Gen3 fuel gauge driver

This commit adds the qcom_fg_gen3 driver for Qualcomm 3rd generation SPMI
PMIC fuel gauges (PMI8998 and PM660), implementing MEMIF DMA and IMA SRAM
access, battery property reporting, capacity learning, hold-soc-while-full
handling, and debugfs diagnostics.

> diff --git a/drivers/power/supply/qcom_fg_gen3.c b/drivers/power/supply/q=
com_fg_gen3.c
> new file mode 100644
> index 0000000000000..3f56cdf6ff69c
> --- /dev/null
> +++ b/drivers/power/supply/qcom_fg_gen3.c

[ ... ]

> +static int qcom_fg_clear_dma_errors(struct qcom_fg_gen3 *fg)
> +{
> +	u8 dma_sts;
> +	bool err;
> +	int ret;
> +
> +	ret =3D qcom_fg_read(fg, fg->mem_if_base, MEM_IF_DMA_STS, &dma_sts, 1);
> +	if (ret)
> +		return ret;
> +
> +	err =3D dma_sts & (MEM_IF_DMA_WRITE_ERR_BIT | MEM_IF_DMA_READ_ERR_BIT);
> +	return qcom_fg_masked_write(fg, fg->mem_if_base, MEM_IF_DMA_CTL,
> +				    MEM_IF_DMA_CLEAR_LOG_BIT,
> +				    err ? MEM_IF_DMA_CLEAR_LOG_BIT : 0);
> +}

[Severity: Medium]
Should MEM_IF_DMA_CLEAR_LOG_BIT be cleared back to 0 after asserting it?

When a DMA read or write error is latched in MEM_IF_DMA_STS, this sets
MEM_IF_DMA_CLEAR_LOG_BIT to 1 and returns, and qcom_fg_dma_init() only
updates MEM_IF_ADDR_KIND_BIT afterward.  Because MEM_IF_DMA_CLEAR_LOG_BIT
is a latched control bit, the DMA error log stays held in clear until an
unrelated call runs with dma_sts =3D=3D 0.

[ ... ]

> +static int qcom_fg_ima_clear_seq(struct qcom_fg_gen3 *fg)
> +{
> +	u8 val, hw_sts =3D 0, exp_sts =3D 0;
> +	int ret, tries =3D FG_IMA_IACS_RETRIES;
> +
> +	ret =3D qcom_fg_masked_write(fg, fg->mem_if_base, MEM_IF_IMA_CFG,
> +				   MEM_IF_IACS_CLR_BIT | MEM_IF_STATIC_CLK_EN_BIT,
> +				   MEM_IF_IACS_CLR_BIT | MEM_IF_STATIC_CLK_EN_BIT);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D qcom_fg_ima_config_mode(fg, false, false);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D qcom_fg_masked_write(fg, fg->mem_if_base, MEM_IF_MEM_INTF_CFG,
> +				   MEM_IF_MEM_ACCESS_REQ_BIT | MEM_IF_IACS_SLCT_BIT,
> +				   MEM_IF_MEM_ACCESS_REQ_BIT | MEM_IF_IACS_SLCT_BIT);
> +	if (ret)
> +		return ret;
> +
> +	usleep_range(35, 45);
> +
> +	while (tries--) {
> +		val =3D 0;
> +		ret =3D qcom_fg_write(fg, fg->mem_if_base, MEM_IF_ADDR_MSB, &val, 1);
> +		if (ret)
> +			return ret;

[Severity: Medium]
Can an early SPMI error here leave MEM_IF_IACS_CLR_BIT and
MEM_IF_MEM_ACCESS_REQ_BIT stuck asserted?

Every error return after setting MEM_IF_IMA_CFG and MEM_IF_MEM_INTF_CFG
bypasses the teardown at the end of qcom_fg_ima_clear_seq().  No other
function clears MEM_IF_IACS_CLR_BIT, and callers like qcom_fg_ima_init()
and qcom_fg_mem_xcp_irq() have no release path for MEM_IF_MEM_INTF_CFG, so
a transient bus error wedges subsequent IMA transfers with -EBUSY.
Jumping to a shared cleanup path on error would avoid this.

[ ... ]

> +	ret =3D qcom_fg_masked_write(fg, fg->mem_if_base, MEM_IF_IMA_CFG,
> +				   MEM_IF_IACS_CLR_BIT, 0);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Should MEM_IF_STATIC_CLK_EN_BIT also be cleared here?

qcom_fg_ima_clear_seq() asserts MEM_IF_STATIC_CLK_EN_BIT alongside
MEM_IF_IACS_CLR_BIT, and nothing else in the driver ever clears it.
Leaving it set after any IMA exception recovery defeats clock gating on
the MEM_IF block and increases PMIC quiescent power draw indefinitely,
including during suspend.

[ ... ]

> +		/*
> +		 * Writing WR_DATA3 kicks the Gen3 IMA SRAM commit. Emit a dummy
> +		 * write when byte 3 is masked off by byte_en.
> +		 */
> +		if (!(byte_en & BIT(3))) {
> +			ret =3D qcom_fg_write(fg, fg->mem_if_base,
> +					    MEM_IF_WR_DATA3, &dummy, 1);
> +			if (ret)
> +				return ret;
> +		}
> +
> +		ret =3D qcom_fg_clear_ima_errors(fg, false);
> +		if (ret)
> +			return ret;
> +
> +		ptr +=3D chunk;
> +		rem -=3D chunk;
> +		offset =3D 0;
> +
> +		if (fg->use_ima_single_mode && rem > 0) {
> +			word++;
> +			ret =3D qcom_fg_ima_set_addr(fg, word);
> +			if (ret)
> +				return ret;
> +		}
> +
> +		ret =3D qcom_fg_check_iacs_ready(fg);
> +		if (ret)
> +			return ret;

[Severity: Medium]
Should qcom_fg_check_iacs_ready() run before qcom_fg_clear_ima_errors()
and qcom_fg_ima_set_addr()?

Writing MEM_IF_WR_DATA3 initiates the asynchronous SRAM write commit, so
inspecting IMA exception status before IACS_RDY can miss write-commit
exceptions until a ~1.5 s IACS_RDY timeout.  On multi-word writes in
single-word mode, calling qcom_fg_ima_set_addr() before IACS_RDY also
overwrites MEM_IF_ADDR_LSB/MSB while the previous commit is still in
flight.

[ ... ]

> +release:
> +		rel_ret =3D qcom_fg_masked_write(fg, fg->mem_if_base,
> +					       MEM_IF_MEM_INTF_CFG,
> +					       MEM_IF_MEM_ACCESS_REQ_BIT |
> +					       MEM_IF_IACS_SLCT_BIT, 0);
> +		if (rel_ret)
> +			return rel_ret;
> +		if (!ret)
> +			return 0;
> +	}

[Severity: Low]
Should this retry loop return immediately when ret !=3D -EAGAIN?

Right now any non-zero error where rel_ret =3D=3D 0 is retried
FG_IMA_RETRY_COUNT (3) times while holding fg->sram_lock and
pm_stay_awake().  That triples a ~1.5 s -EBUSY timeout from
qcom_fg_check_iacs_ready() to ~4.5 s per SRAM transaction, stalling
concurrent sysfs reads and multi-read paths such as
qcom_fg_msoc_delta_irq().

[ ... ]

> +	if (atomic) {
> +		reinit_completion(&fg->soc_update_comp);
> +		enable_irq(fg->irqs[FG_IRQ_SOC_UPDATE]);
> +		if (!wait_for_completion_timeout(&fg->soc_update_comp,
> +						 msecs_to_jiffies(3000))) {
> +			dev_warn(fg->dev, "Timed out waiting for SOC_UPDATE\n");
> +			ret =3D -ETIMEDOUT;
> +			goto out_irq;
> +		}
> +	}
> +
> +	if (fg->use_dma)
> +		ret =3D qcom_fg_dma_rw(fg, word, offset, tmp_buf, len, true);
> +	else
> +		ret =3D qcom_fg_ima_rw(fg, word, offset, tmp_buf, len, true, atomic);
> +
> +out_irq:
> +	if (atomic)
> +		disable_irq(fg->irqs[FG_IRQ_SOC_UPDATE]);

[Severity: Medium]
Will lazy IRQ disable defeat FG_SRAM_ATOMIC synchronization on soc-update
after the first atomic write on PM660?

pmic_arb_irqchip in drivers/spmi/spmi-pmic-arb.c omits .irq_disable, and
qcom_fg_request_irqs() does not set IRQ_DISABLE_UNLAZY on soc-update or
bsoc-delta.  After disable_irq(), the next periodic SOC_UPDATE edge wakes
the CPU and latches IRQS_PENDING in handle_edge_irq(), so the next
enable_irq() immediately replays a stale interrupt and wakes
wait_for_completion_timeout() before any new hardware cycle boundary.

Setting IRQ_DISABLE_UNLAZY on both soc-update and bsoc-delta (and
disabling soc-update right after wait_for_completion_timeout() succeeds)
fixes both the broken synchronization and the spurious wakeup after each
disable.

[ ... ]

> +	/* Disable BMD during BATT_ID ADC conversion to avoid false missing IRQ=
 */
> +	ret =3D qcom_fg_masked_write(fg, fg->batt_info_base,
> +				   BATT_INFO_BATT_MISS_CFG,
> +				   BATT_INFO_BM_FROM_BATT_ID_BIT, 0);
> +	if (ret)
> +		goto unlock;
> +
> +	ret =3D iio_read_channel_processed(fg->batt_id_chan, ohms);

[Severity: Medium]
Does iio_read_channel_processed() return ohms on qcom-spmi-rradc channel
0 (RR_ADC_BATT_ID)?

In drivers/iio/adc/qcom-spmi-rradc.c, rradc_iio_chans[0] only sets
BIT(IIO_CHAN_INFO_RAW) with no PROCESSED, SCALE, or OFFSET info, so
iio_read_channel_processed() falls back to raw 10-bit ADC counts
(0..1023) without accounting for the active pull-up current range.  Note
that rradc_read_raw() also has a pre-existing bug under
IIO_CHAN_INFO_PROCESSED where *val =3D chan->scale_fn(chip, adc_code, val)
overwrites the ohm result stored by rradc_post_process_batt_id() with its
0 return code, so both need fixing in qcom-spmi-rradc.c for processed
reads to work.

> +	msleep(FG_BMD_EN_DELAY_MS);
> +
> +	re_ret =3D qcom_fg_masked_write(fg, fg->batt_info_base,
> +				      BATT_INFO_BATT_MISS_CFG,
> +				      BATT_INFO_BM_FROM_BATT_ID_BIT,
> +				      BATT_INFO_BM_FROM_BATT_ID_BIT);

[Severity: Medium]
Should qcom_fg_get_batt_id() save and restore
BATT_INFO_BM_FROM_BATT_ID_BIT instead of setting it unconditionally to 1?

On boards whose bootloader configures thermistor-only battery-missing
detection (BATT_INFO_BM_FROM_BATT_ID_BIT =3D=3D 0), the first
qcom_fg_status_change_work() run permanently enables BATT_ID-based BMD
and can trigger false battery-missing interrupts.

qcom_fg_get_batt_id() also does not check fg->battery_missing, so reading
debugfs batt_id_ohms via qcom_fg_batt_id_show() while the battery is
absent toggles BMD for 200 ms and can cache a bogus open-circuit reading.

[ ... ]

> +	cc_soc_delta_pct =3D div64_s64(((s64)cc_soc_sw - (s64)fg->cl.init_cc_so=
c_sw) *
> +				     FG_FULL_CAPACITY, FG_CC_SOC_30BIT);
> +	if (cc_soc_delta_pct < FG_CL_MIN_DELTA_PCT) {
> +		dev_dbg(fg->dev, "Capacity learning skipped: cc_soc_delta=3D%lld%%\n",
> +			cc_soc_delta_pct);
> +		return -ERANGE;
> +	}
> +
> +	delta_cc_uah =3D div64_s64(fg->cl.learned_cc_uah * cc_soc_delta_pct,
> +				 FG_FULL_CAPACITY);

[Severity: Medium]
Does computing delta_cc_uah from the integer-truncated cc_soc_delta_pct
bias learned capacity downward?

Truncating the 30-bit CC_SOC_SW delta to a whole percentage drops up to
~1% (~40 mAh on a 4000 mAh pack) strictly downward on every deep charge
cycle.  Because FG_CL_MAX_INC_DECIPCT caps upward recovery at +0.5% while
downward steps allow -10%, healthy packs drift down in battery-backed
SRAM over repeated cycles.  Scaling fg->cl.learned_cc_uah directly by
((s64)cc_soc_sw - (s64)fg->cl.init_cc_soc_sw) over FG_CC_SOC_30BIT
preserves full precision.

[ ... ]

> +		if (charge_done) {
> +			qcom_fg_cap_learning_done(fg);
> +			fg->cl.active =3D false;
> +			fg->cl.init_cc_uah =3D 0;
> +		}

[Severity: Low]
Should prime_cc be set when qcom_fg_cap_learning_done() returns -ERANGE?

If an active learning cycle reaches charge_done with a coulomb-counter
delta below 50%, qcom_fg_cap_learning_done() returns -ERANGE before
priming CC_SOC_SW to FG_CC_SOC_30BIT.  Because fg->cl.last_chg_status was
already updated to POWER_SUPPLY_STATUS_FULL, CC_SOC_SW and CHARGE_COUNTER
stay unaligned with 100% until the next charger status transition.

[ ... ]

> +	} else if (fg->charge_full &&
> +		   (msoc_raw <=3D recharge_soc_raw || !fg->charge_done)) {
> +		if (fg->recharge_volt_mv > 0) {
> +			ret =3D qcom_fg_set_recharge_voltage(fg, fg->recharge_volt_mv,
> +							   FG_SRAM_DEFAULT);
> +			if (ret)
> +				goto out;
> +		}
> +
> +		if (fg->charge_done)
> +			goto out;
> +
> +		ret =3D qcom_fg_configure_full_soc(fg, (u32)bsoc >> 16,
> +						 FG_SRAM_DEFAULT);

[Severity: Medium]
Should this check ((u32)bsoc >> 24) <=3D recharge_soc_raw instead of
msoc_raw <=3D recharge_soc_raw?

FG_IRQ_BSOC_DELTA is enabled exclusively while fg->charge_done is true
and invokes qcom_fg_charge_full_update(), yet bsoc is never inspected
while fg->charge_done is true.  Because qcom_fg_configure_full_soc()
latches FULL_SOC below 0xFFFF on full-SOC release and nothing resets it,
msoc_raw stays clamped at 255 on later cycles whenever BATT_SOC exceeds
FULL_SOC, leaving the recharge voltage threshold stuck at
FG_AUTO_RECHG_VOLT_LOW_MV (3700 mV) during self-discharge.

[ ... ]

> +	if (fg->chg_status !=3D POWER_SUPPLY_STATUS_UNKNOWN) {
> +		*val =3D fg->chg_status;
> +		return 0;
> +	}

[Severity: Low]
Can a concurrent update to fg->chg_status between the check and the
assignment bypass the current-based fallback?

If qcom_fg_status_change_work() writes POWER_SUPPLY_STATUS_UNKNOWN
between the two unlocked loads, qcom_fg_get_status() returns
POWER_SUPPLY_STATUS_UNKNOWN instead of falling back to battery current.

Similarly, plain unlocked reads of fg->charge_full, fg->battery_missing,
fg->batt_id_ohms, and fg->cutoff_volt_mv race with mutex-protected
writers; using READ_ONCE()/WRITE_ONCE() or holding the protecting mutex
would avoid the TOCTOU and data races.

[ ... ]

> +	mutex_lock(&fg->charge_full_lock);
> +	fg->charge_full =3D false;
> +	fg->last_recharge_volt_mv =3D -EINVAL;
> +	if (missing)
> +		qcom_fg_set_bsoc_irq(fg, false);
> +	mutex_unlock(&fg->charge_full_lock);
> +
> +	mutex_lock(&fg->batt_id_lock);
> +	fg->batt_id_ohms =3D -EINVAL;
> +	mutex_unlock(&fg->batt_id_lock);
> +
> +	mutex_lock(&fg->cl.lock);
> +	fg->cl.active =3D false;
> +	fg->cl.init_cc_uah =3D 0;
> +	fg->cl.final_cc_uah =3D 0;
> +	fg->cl.learned_cc_uah =3D 0;
> +	fg->cl.last_chg_status =3D POWER_SUPPLY_STATUS_UNKNOWN;
> +	fg->cl.last_input_present =3D false;
> +	mutex_unlock(&fg->cl.lock);
> +
> +	mutex_lock(&fg->sram_lock);
> +	fg->battery_missing =3D missing;
> +	if (!missing) {
> +		ret =3D qcom_fg_memif_init(fg);
> +		if (ret)
> +			dev_warn(fg->dev, "Failed to initialize MEMIF: %d\n", ret);
> +	}
> +	mutex_unlock(&fg->sram_lock);
> +
> +	if (!missing && !ret) {
> +		ret =3D qcom_fg_hw_init(fg);
> +		if (ret)
> +			dev_warn(fg->dev, "Failed to initialize FG hardware: %d\n",
> +				 ret);
> +	}

[Severity: Medium]
Can qcom_fg_batt_missing_irq() race with qcom_fg_charge_full_update() and
leave bsoc-delta enabled while the battery is missing?

CPU0                              CPU1
qcom_fg_batt_missing_irq()        qcom_fg_charge_full_update()
  lock(&charge_full_lock)           if (fg->battery_missing) // false
  fg->charge_full =3D false
  qcom_fg_set_bsoc_irq(fg, false)
  unlock(&charge_full_lock)
                                    lock(&charge_full_lock)
                                    qcom_fg_set_bsoc_irq(..., charge_done)
                                      <-- re-enables IRQ from stale state
  ...
  lock(&sram_lock)
  fg->battery_missing =3D true
  unlock(&sram_lock)

Because fg->battery_missing is set to true only after resetting the other
locks' state, and fg->charge_done and fg->chg_status are never cleared,
concurrent qcom_fg_charge_full_update() can re-enable bsoc-delta (and
qcom_fg_status_change_work() can call qcom_fg_get_batt_id() on an absent
battery).

On battery re-insertion (!missing), clearing fg->battery_missing before
qcom_fg_hw_init() exposes uninitialized SRAM thresholds and zeroed
capacity-learning state to concurrent paths, and status_change_work is
never scheduled to refresh chg_status, charge_done, and batt_id_ohms.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-qcom-porte=
d-fuel-gauge-v1-0-44e9c345ec53@ixit.cz?part=3D3
