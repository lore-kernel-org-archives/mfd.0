Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895840;
	b=UmL0Ybwgpc/oZAmcRiDI61WEMLbQWJpc6uEJxrJfYDHbXAgG6p/FC1bIugb/GDh9SU7d
	 JVZVaIbA8txPdob6eIc8ZUR5vzhSie1Bmpgud7FiA5Sc0z9/TNiRBYSc7+TlOeqotNaXY
	 l0oga1CGCsjn7x061gxEwCnA/TYRejYI8yVMeQ6/rFlLFL5U+l/dzS0d7VC9iLArNlwHo
	 fSqyQXT0K8PVAsw3CuYW6m7WcwXbNp3iINyBJpNZ45Gd+LnRMc9OyTMo5PUBcSTIA6v5p
	 lp+5xccGvu0oQw/Inhnrnd1S2FPHQaE7OVpq4/5XJMgpC/cBjqUcbDwoZ086AoLrJkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895840;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CRVsHiikiKpRvqtbxfsLDaUygBNNNKi0yDzPK/vvKuY=;
	b=htJCsGrn8DMqM934PfhkQNQcTqw5/aYekDC+SdJ9sTK+LzE1U8vop9Vy0rejX6/hvJFT
	 RRSJeUCEXLo6WpXF5u7p9GERSVv2ZYyVd7W2ypPmFx3YzW1kuFEuypsTZS1chbVGpJTf2
	 A1KoQgJmCidHgc77A87+3blHFe3uM2s7Fx+qh1MJ8nE19pMTgpJRrZT+H/sKfgHGZDkHQ
	 BklFyiP3V3O7mdkHsPwFajDaxHQY9l156F62LfepdG3GrUIaul2/KedBLZtsvnaMTSs+i
	 ooPtH2Bc/W/64TRVtajfuyU8LACSbo47u8rRbUP7inm2bexEkl6M2r0QY+IH0DAFvPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jz6zt+1J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2972606A31A
	for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 09:44:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jz6zt+1J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5446B1F0092B;
	Thu, 10 Dec 2026 09:44:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796895840;
	bh=CRVsHiikiKpRvqtbxfsLDaUygBNNNKi0yDzPK/vvKuY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Jz6zt+1JNgeeoHx2vFAkTQWNlPQjyRopXoDIwNpUoJV0eu+G4OQCgCExeDVxL4ngw
	 aa3R4+s/wRpnRk0b+5XU7CQIWejaVRVquun8I5+2fRVFUt3vTdONySPY9Wsxk4iDZ9
	 vpLkkwKpW98VDUbEitbHAJRAqFgcigNJ4RvFM0nOfpCV//pEU0UKBiu0SHsU426iyn
	 8JMYxw0HvJ1r0FjRkY6K6OSJpCSeyti6tHW8Sm5r/HpJZ01ixy5+8LlxwgBJaNOisQ
	 kU7ifS8Vb1+Pf3VDr5oVlS77rX5VYDC67JECo1WhbpG+Leg+z22rlTSl8fZPxnqkyR
	 NSDoSfGsQCIYg==
Message-ID: <sashiko-outbox-260712@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 13/13] mfd: nct6694: Add Host Interface (HIF) eSPI
 transport driver
Reply-To: sashiko-reviews@lists.linux.dev
To: a0282524688@gmail.com
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261210091813.2572606-14-a0282524688@gmail.com>
References: <20261210091813.2572606-1-a0282524688@gmail.com>
 <20261210091813.2572606-14-a0282524688@gmail.com>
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
Date: Thu, 10 Dec 2026 09:43:59 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] mfd: nct6694: 10 ms poll timeout in nct6694_hif_xfer_msg()
  breaks slow I2C
- [Medium] mfd: nct6694: invalid SIRQ setup in nct6694_hif_irq_init()
- [Medium] mfd: nct6694: SIRQ routed before masking IRQ in
  nct6694_hif_irq_init()
- [Medium] mfd: nct6694-hif: threaded-only IRQF_ONESHOT breaks shared
  ISA SIRQs and doubles wakeups
- [Medium] mfd: nct6694-hif: report MMIO accesses serialize behind msg
  regmap mutex
- [Low] mfd: nct6694: CAN_NCT6694 depends on USB despite HIF transport
- [Low] mfd: nct6694: duplicate error handler nct6694_hif_err_handling()
--

commit a0eda8b41277103628ce2de42716ecbf73862d8d
Author: Ming Yu <a0282524688@gmail.com>

mfd: nct6694: Add Host Interface (HIF) eSPI transport driver

This commit adds the eSPI Host Interface (HIF) transport driver for the
Nuvoton NCT6694, configuring the Super-I/O shared memory window and SIRQ
and implementing a regmap_bus for firmware commands alongside a separate
MMIO regmap for report accesses.

> diff --git a/drivers/mfd/Kconfig b/drivers/mfd/Kconfig
> index 8b969dc37312a..82ba54d74319c 100644
> --- a/drivers/mfd/Kconfig
> +++ b/drivers/mfd/Kconfig
> @@ -1194,6 +1194,19 @@ config MFD_NCT6694
>  	  Additional drivers must be enabled to utilize the specific
>  	  functionalities of the device.
> =20
> +config MFD_NCT6694_HIF
> +	tristate "Nuvoton NCT6694 HIF (eSPI) interface support"
> +	depends on MFD_NCT6694 && HAS_IOPORT && ACPI
> +	select REGMAP_MMIO

[Severity: Low]
Can CAN_NCT6694 be selected when MFD_NCT6694_HIF is enabled without
CONFIG_USB?

nct6694_hif_devs[] registers two nct6694-canfd cells, and nct6694_canfd.c
uses only the MFD regmap interface with no USB calls.  However,
CAN_NCT6694 lives inside "menu \"CAN USB interfaces\"" in
drivers/net/can/usb/Kconfig, which has "depends on USB", so CAN-FD
support cannot be built on USB-less HIF configurations.

> diff --git a/drivers/mfd/nct6694-hif.c b/drivers/mfd/nct6694-hif.c
> new file mode 100644
> index 0000000000000..9e07cf3442f46
> --- /dev/null
> +++ b/drivers/mfd/nct6694-hif.c
> @@ -0,0 +1,543 @@

[ ... ]

> +#define NCT6694_POLL_INTERVAL_US	10
> +#define NCT6694_POLL_TIMEOUT_US		10000

[Severity: High]
Is a 10 ms poll timeout long enough for synchronous I2C commands?

nct6694_hif_devs[] registers six nct6694-i2c adapters, and i2c-nct6694.c
allows up to 64-byte synchronous transfers at baud rates down to 25 kHz.
A 64-byte transaction at 25 kHz takes at least 23.4 ms on the wire
(11.7 ms at 50 kHz), and modest clock stretching can also push 100 kHz
transfers past 10 ms.

When readb_poll_timeout() in nct6694_hif_xfer_msg() aborts with -ETIMEDOUT
while firmware is still running the transfer, hctrl remains non-zero and
stalls subsequent HIF commands while holding ddata->regmap->mutex.  The
sibling USB transport uses a 1000 ms timeout (NCT6694_URB_TIMEOUT) for the
same firmware commands.

[ ... ]

> +static int nct6694_hif_err_handling(struct nct6694 *ddata, unsigned char=
 err_status)
> +{
> +	switch (err_status) {
> +	case NCT6694_NO_ERROR:
> +		return 0;

[Severity: Low]
Can nct6694_hif_err_handling() share an implementation with
nct6694_usb_err_handling() in nct6694-core.c?

The two functions are identical, and both transport modules already depend
on nct6694-core.c.  Exporting a single helper from the core avoids keeping
the firmware status decoding in sync across two files.

[ ... ]

> +static int nct6694_hif_regmap_read(void *context, const void *reg_buf,
> +				   size_t reg_size, void *val_buf,
> +				   size_t val_size)
> +{
> +	struct nct6694 *ddata =3D context;
> +	struct nct6694_hif_data *hif_data =3D to_nct6694_hif_data(ddata);
> +	u32 reg =3D get_unaligned_be32(reg_buf);
> +	u8 hctrl =3D FIELD_GET(NCT6694_REG_HCTRL, reg);
> +	const struct nct6694_cmd_header cmd_hd =3D {
> +		.mod =3D FIELD_GET(NCT6694_REG_MOD, reg),
> +		.offset =3D cpu_to_le16(FIELD_GET(NCT6694_REG_OFFSET, reg)),
> +		.len =3D cpu_to_le16(val_size),
> +	};
> +
> +	if (val_size > NCT6694_MAX_DATA_LEN)
> +		return -EINVAL;
> +
> +	if (cmd_hd.mod =3D=3D NCT6694_RPT_MOD)
> +		return regmap_bulk_read(hif_data->rpt_regmap,
> +					FIELD_GET(NCT6694_REG_OFFSET, reg),
> +					val_buf, val_size);

[Severity: Medium]
Does dispatching NCT6694_RPT_MOD inside the regmap_bus callbacks serialize
fast MMIO report accesses behind firmware polling?

regmap_raw_read() and regmap_raw_write() take ddata->regmap->mutex before
calling the bus callbacks.  Because gpio-nct6694.c uses NCT6694_RPT_MOD
for GPIO operations and its IRQ handler, fast MMIO accesses block behind
millisecond-scale I2C or CAN-FD polls in nct6694_hif_xfer_msg().

rpt_regmap is an independent MMIO region with its own fast_io spinlock and
is already read without ddata->regmap->mutex in nct6694_hif_irq_handler().
Storing an optional rpt_regmap in struct nct6694 and dispatching
NCT6694_RPT_MOD directly in nct6694_{read,write}_msg() would avoid this.

[ ... ]

> +static int nct6694_hif_irq_init(struct nct6694_hif_data *hif_data, int i=
rq)
> +{
> +	struct nct6694_sio_data *sio_data =3D hif_data->sio_data;
> +	struct irq_data *irq_data;
> +	irq_hw_number_t hwirq;
> +	int ret;
> +
> +	/* The chip is programmed with the SIRQ line, not the Linux irq number =
*/
> +	irq_data =3D irq_get_irq_data(irq);
> +	if (!irq_data)
> +		return -EINVAL;
> +
> +	hwirq =3D irqd_to_hwirq(irq_data);
> +	if (hwirq > SIO_SHM_IRQ_NR_MAX)
> +		return -ERANGE;

[Severity: Medium]
Can irqd_to_hwirq() program 0 or the wrong SIRQ line into
SIO_REG_SHM_IRQ_NR?

On legacy 8259A PIC x86 systems (such as noapic or !CONFIG_X86_IO_APIC),
acpi_register_gsi_pic() returns the ISA IRQ without an irq_domain and
init_ISA_irqs() leaves irq_data->hwirq at 0.  Because 0 is not rejected,
SIO_REG_SHM_IRQ_NR is programmed with 0, which silently disables SHM
interrupts.

On multi-IO-APIC systems, mp_irqdomain_alloc() stores the per-IO-APIC pin
index rather than the global GSI in irq_data->hwirq.  A GSI >=3D 24 on a
secondary IO-APIC with local pin 1..15 passes this check and routes SHM
interrupts to the wrong ISA SIRQ line.

[ ... ]

> +	superio_outb(sio_data, SIO_REG_SHM_IRQ_NR, hwirq);
> +
> +	superio_exit(sio_data);
> +
> +	if (!devm_request_region(hif_data->core.dev,
> +				 hif_data->shm_base + NCT6694_SHM_COFS_STS,
> +				 NCT6694_SHM_COFS_LEN, "nct6694-hif"))
> +		return -EBUSY;
> +
> +	/* Keep the device quiet until the IRQ domain is ready */
> +	nct6694_hif_irq_disable(hif_data);
> +	outb(NCT6694_SHM_COFS_STS_COFS4W, hif_data->shm_base + NCT6694_SHM_COFS=
_STS);

[Severity: Medium]
Should SIO_REG_SHM_IRQ_NR be programmed only after claiming the COFS ports
and masking the interrupt?

Routing the SHM interrupt before masking COFS4W_IE and clearing stale
COFS4W status opens a spurious-IRQ window on a shared SIRQ line if
firmware or kexec left them set.  If devm_request_region() then returns
-EBUSY, probe aborts with SIO_REG_SHM_IRQ_NR already modified in hardware.

Exiting Super-I/O after reading shm_base, claiming the COFS region, and
masking and clearing COFS4W before writing SIO_REG_SHM_IRQ_NR avoids both.

[ ... ]

> +	ret =3D devm_request_threaded_irq(dev, irq, NULL, nct6694_hif_irq_handl=
er,
> +					IRQF_ONESHOT | IRQF_SHARED,
> +					dev_name(dev), hif_data);

[Severity: Medium]
Why is nct6694_hif_irq_handler() registered as a threaded-only
IRQF_ONESHOT handler when it never sleeps?

The handler only performs inb()/outb(), a regmap_bulk_read() on the
fast_io MMIO rpt_regmap, and generic_handle_domain_irq_safe().  Using
IRQF_ONESHOT | IRQF_SHARED causes __setup_irq() to fail with -EBUSY if the
ISA SIRQ is shared with any non-ONESHOT hardirq driver.

In addition, child drivers (nct6694-canfd and nct6694-gpio) already run
threaded IRQ handlers on the domain virq, so running the parent dispatcher
in a thread doubles kthread wakeups per interrupt.  Requesting the IRQ
with devm_request_irq() and IRQF_SHARED avoids both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210091813.2572=
606-2-a0282524688@gmail.com?part=3D13
