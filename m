Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798309497;
	b=sLskZM/aCc/zAD6fpNNNvthItQDCzLZaiL8triDNZEwFhEp9LiHxvXpCVvG0tI+XDLKO
	 cH2uh1pVkPBs3piR6JsyIcDqacCq9UEnUwHnh4f8MVNciljfFzagj0GWXTZ4fRXQjDDWV
	 bbiCzls4+3xPAtxyn2uBqtOFG3+om7xm3qIayPcOOEPipTQ/XbYooM5ONDJvCl1USsZOH
	 dOqpakslztmPiXFTNaTSCZKzzSbhyKoslRpkNp4Wyy9LX/yozKsYC1SQQaXpA0VEHU9sy
	 EdmXSxJSxGbRwyfu72I1F5rKHNwIo/v5D92i3IQp2H0p+7uvpgjHbKNwPKJjm63sMhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798309497;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jUXl8SOxjp3d6v8Mnjm2tBKod3ApEVeLUpCbPWmt8XU=;
	b=0dd4tRFYZ6AKJkdTjVVb/v1jeGcj38R2Fz0wd/Xphm6ffwv57RUHlDTvjHiKGnCY/1C9
	 p65tktMSt7lb21BwyOFZvs5x1hs3jo5AggDMa5QGaty7y5B0T7F/dgvabp1eX48tZCIpB
	 HvKuR+btp4k0olim9bP+x6F2JoSfFniLjV1KZ6XH7xFeawWfLbF2Jyy1Bvz+nvqaLIpna
	 pKHcaY0B4ydGqXBKe3sbTcB0ciJAApHpLUimm/DsX6lhOssi0gBqEvQYfm5i9+opOiOY5
	 63UyZDB6mTQM9Z57dtvfftpDySPhvmwKVpSSFe4TMG0wY2V3RAsISghpQVGomhFJRTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hzX10hwf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B247F606A324;
	Sat, 26 Dec 2026 18:24:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hzX10hwf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 279E51F000D9;
	Sat, 26 Dec 2026 18:24:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798309497;
	bh=jUXl8SOxjp3d6v8Mnjm2tBKod3ApEVeLUpCbPWmt8XU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hzX10hwfEIHAXunChLqcfidI2DyvcHBY0GyI/+xpRy5W71+Hd9OmH+4X7PEorcxAV
	 QhkVORc+ZyVwIHQZh1jR01aUv3RhJdVX0Zpc92Ylcux2xut4hfog/UtTwcSyGhc93g
	 sPTAJzNSRWuRcgtYQuiJpUPjepRsXhFQVQmB5SfM3VgxjKmgxKhAGInewqSlfng+Z9
	 DpVSY7a3yTUYF4HMRL3zvrPrbfSpdjOlA7NBuayAqdvL5FLOj6JKXdv5203f8HjfUS
	 5ahp0wZpw5lGPZxSnlw0fqsqp5xtMkOSbof1rolK1BsPfGvHS23+EhGD3C8hDjnosC
	 CAmfP8Y4QwuuQ==
Message-ID: <sashiko-outbox-289164@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mfd: qcom-pm8xxx: Mask stale bootloader and unmapped
 sub-IRQs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bin Kong" <0x200kb@gmail.com>
Cc: mfd@lists.linux.dev, linux-arm-msm@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261227-lumia-13-pm8xxx-unmapped-irq-v1-1-eb05c64f3d73@gmail.com>
References: <20261227-lumia-13-pm8xxx-unmapped-irq-v1-1-eb05c64f3d73@gmail.com>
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
Date: Sat, 26 Dec 2026 18:24:56 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] mfd: qcom-pm8xxx: ignored pm8xxx_config_irq() error in
  pm8xxx_probe()
- [Medium] mfd: qcom-pm8xxx: ignored mask error in
  pm8xxx_irq_block_handler()
- [Medium] mfd: qcom-pm8xxx: TOCTOU race masking unmapped IRQ in block
  handler
- [Low] mfd: qcom-pm8xxx: unmasked upper root bits bypass IRQ_NONE check
- [Low] mfd: qcom-pm8xxx: irqdomain published before masking IRQs in
  pm8xxx_probe()
It also noticed 1 related pre-existing issue this patch does not
introduce:
- [High] mfd: qcom-pm8xxx: wrong IRQ_NONE return for master 0 in
  pm8821_irq_handler() [1]
--

commit bd3e87a6f6bbfccccc96ed34f631e04559257341
Author: Bin Kong <0x200kb@gmail.com>

mfd: qcom-pm8xxx: Mask stale bootloader and unmapped sub-IRQs

This commit masks and clears all PM8xxx hardware IRQ lines during
pm8xxx_probe() before requesting the parent IRQ, masks and clears unmapped
sub-IRQs in pm8xxx_irq_block_handler(), and returns IRQ_NONE from
pm8xxx_irq_handler() when no master bits are asserted.

> diff --git a/drivers/mfd/qcom-pm8xxx.c b/drivers/mfd/qcom-pm8xxx.c
> index f2c931339206f..0ce7cae138eeb 100644
> --- a/drivers/mfd/qcom-pm8xxx.c
> +++ b/drivers/mfd/qcom-pm8xxx.c
> @@ -141,7 +141,13 @@ static int pm8xxx_irq_block_handler(struct pm_irq_ch=
ip *chip, int block)
>  	for (i =3D 0; i < 8; i++) {
>  		if (bits & (1 << i)) {
>  			pmirq =3D block * 8 + i;
> -			generic_handle_domain_irq(chip->irqdomain, pmirq);
> +			if (generic_handle_domain_irq(chip->irqdomain, pmirq) < 0) {
> +				u8 cfg =3D (i << PM_IRQF_BITS_SHIFT) |
> +					 PM_IRQF_MASK_ALL | PM_IRQF_CLR;
> +				pr_warn_ratelimited("masking unmapped pmirq %d (block %d bit %d)\n",
> +						    pmirq, block, i);
> +				pm8xxx_config_irq(chip, block, cfg);
> +			}
>  		}
>  	}
>  	return 0;

[Severity: Medium]
Can this race with a concurrent child driver mapping and enabling pmirq,
leaving the sub-IRQ permanently masked in hardware?

CPU0 (hardirq)                    CPU1
pm8xxx_irq_block_handler()
  generic_handle_domain_irq()
    -> -EINVAL (unmapped)
  pr_warn_ratelimited(...)
                                  irq_create_mapping()
                                  request_irq()
                                    pm8xxx_irq_set_type()
                                    pm8xxx_irq_unmask()
  pm8xxx_config_irq(...)          <-- overwrites trigger/mask

pr_warn_ratelimited() widens the window before pm8xxx_config_irq() acquires
chip->pm_irq_lock, so the delayed write with PM_IRQF_MASK_ALL | PM_IRQF_CLR
clobbers CPU1's hardware configuration while genirq believes the interrupt
is active.

Re-checking irq_resolve_mapping(chip->irqdomain, pmirq) under
chip->pm_irq_lock before writing the mask registers (and moving
pr_warn_ratelimited() after unlocking) would close the race.

[Severity: Medium]
What happens if pm8xxx_config_irq() fails to mask the unmapped sub-IRQ?

The error return is discarded and pm8xxx_irq_block_handler() still returns
0, while pm8xxx_irq_handler() ignores errors from
pm8xxx_irq_master_handler() and unconditionally returns IRQ_HANDLED.  If the
SSBI write fails with -EPERM or -ETIMEDOUT, the level-triggered sub-IRQ
stays active in hardware while returning IRQ_HANDLED prevents genirq's
spurious-interrupt detector from shutting down the storm.

> @@ -185,6 +191,8 @@ static irqreturn_t pm8xxx_irq_handler(int irq, void *=
data)
> =20
>  	/* on pm8xxx series masters start from bit 1 of the root */
>  	masters =3D root >> 1;
> +	if (!masters)
> +		return IRQ_NONE;
> =20
>  	/* Read allowed masters for blocks. */
>  	for (i =3D 0; i < chip->num_masters; i++)

[Severity: Low]
Should masters be masked to chip->num_masters bits before checking
if (!masters)?

On PM8xxx devices chip->num_masters is 4, so the dispatch loop only inspects
bits 0..3 of masters.  If any upper bit of SSBI_REG_ADDR_IRQ_ROOT is set
while bits 0..3 of masters are clear, pm8xxx_irq_handler() invokes no master
handlers yet still returns IRQ_HANDLED instead of IRQ_NONE.

[Severity: High]
This problem wasn't introduced by this patch, but the sibling
pm8821_irq_handler() has a related IRQ_NONE bug [1] when only
master 0 has pending interrupts:

drivers/mfd/qcom-pm8xxx.c:pm8821_irq_handler() {
    ...
	/* bits 1 through 7 marks the first 7 blocks in master 0 */
	if (master & GENMASK(7, 1))
		pm8821_irq_master_handler(chip, 0, master);

	/* bit 0 marks if master 1 contains any bits */
	if (!(master & BIT(0)))
		return IRQ_NONE;
    ...
}

Every master-0-only interrupt is dispatched, yet reported to genirq as
unhandled.  Once note_interrupt() reaches the spurious interrupt threshold,
genirq disables the PM8821 parent IRQ line and permanently stops interrupt
delivery for the PMIC and its child devices.

> @@ -564,6 +572,23 @@ static int pm8xxx_probe(struct platform_device *pdev)
>  	if (!chip->irqdomain)
>  		return -ENODEV;
> =20
> +	/*
> +	 * Boot firmware may leave PM8xxx hardware IRQs unmasked. Mask and
> +	 * clear all lines before registering the level-triggered parent IRQ
> +	 * so an unmapped sub-IRQ cannot trigger an interrupt storm.
> +	 */
> +	if (data->irq_handler =3D=3D pm8xxx_irq_handler) {
> +		unsigned int block, bit;
> +
> +		for (block =3D 0; block < chip->num_blocks; block++) {
> +			for (bit =3D 0; bit < 8; bit++) {
> +				u8 cfg =3D (bit << PM_IRQF_BITS_SHIFT) |
> +					 PM_IRQF_MASK_ALL | PM_IRQF_CLR;
> +				pm8xxx_config_irq(chip, block, cfg);
> +			}
> +		}
> +	}
> +
>  	rc =3D devm_request_irq(&pdev->dev, irq, data->irq_handler, IRQF_NO_THR=
EAD,
>  			      dev_name(&pdev->dev), chip);
>  	if (rc)

[Severity: Low]
Should the hardware IRQ masking loop run before irq_domain_create_linear()?

irq_domain_create_linear() publishes chip->irqdomain to the global
irq_domain_list before this 256-iteration loop runs.  If an external
consumer maps and unmasks a sub-IRQ before the loop finishes, the loop
overwrites that line with PM_IRQF_MASK_ALL | PM_IRQF_CLR and leaves it
disabled in hardware.

The loop only uses chip->num_blocks, chip->regmap, and chip->pm_irq_lock, so
moving it ahead of irq_domain_create_linear() avoids publishing the domain
prematurely.

[Severity: Medium]
Should pm8xxx_probe() check the return value of pm8xxx_config_irq() and
abort on failure?

Earlier SSBI reads of REG_HWREV abort probe on error, whereas ignoring
errors here lets all 256 iterations run under
raw_spin_lock_irqsave(&chip->pm_irq_lock), where each failed SSBI write can
busy-wait up to 100 us in ssbi_pa_transfer() and print an un-ratelimited
pr_err().  Probe then still calls devm_request_irq() with stale bootloader
IRQs potentially left unmasked, risking the interrupt storm this patch is
meant to prevent.

[1] https://sashiko.dev/#/bug/linux-79b59b7a-85ac-4879-8655-3f86cf67043f

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-lumia-13-p=
m8xxx-unmapped-irq-v1-1-eb05c64f3d73@gmail.com?part=3D1
