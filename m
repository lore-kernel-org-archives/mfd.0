Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578253;
	b=rsRuh6jbG3Yi3RQB7+S8yZQtOdeHOmdNAIRKyC0EX3s5/DcOKw/T4/7rpQvY5lfeRZOy
	 00gfphi27P2bBKZ2Ll+YZvQVZH5Nwtv+eHmWNLMscYMPd+0oTvNxwyk0q4qk5npAppe6Y
	 Zhk5Fy06ZMpdloXzGfYfvantQaMfdRh2d9Cdho0TDEAKxnsbkSuLsqA6jk6sL/RpmLKec
	 ZqJpIMfP9o+2t2hz9exhECcs9dSfF0whfQw/0NG71TvDNUFMXd7BFCNJtnOlIHDvb97hQ
	 bZFBGCWbw+sUXT07ooxSVIcIUwUWX/y1K0JVWnKq0362qZXo/LAAqCs7hTuc+3t8LzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578253;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Z0tr+moWyGpMSJkogw7eoxIftzJ+3A9AEUuM3j5Md5c=;
	b=H+yzqm+hGflrxWt2UlgXm1gSaORxqi8EHkGGfC8Qk3TYNljLCgS6K3pKfm+5iEf3PZgO
	 Ofyz6HRIK9OnFiq75SdDH4km/QbqTKMU3tGRfooATlkAST/Z+tYJQgcQ/7oxpp3pYJCVr
	 7EFQVghouG0a82i6UgWpdmop+F3BD98C3ApGVOhHUqJ09tErw5mVekSPnbqi+BTWxKf6Y
	 QCRiYGGv8toGSdQ0dL5NuVP+I3UnhFTzeSitP34Uhg6zf8Qe7LnxcqtThjHKkvFjGvv4h
	 b3XrGlYqgivZ/7jX15rRiMFxWCORlYMf4kzjXLWLiANHODxARWF3EpfzJxuCfRNMwkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Je5pCU/5";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 889B7606A32D
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 07:17:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Je5pCU/5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC3F91F000D9;
	Fri, 18 Dec 2026 07:17:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797578253;
	bh=Z0tr+moWyGpMSJkogw7eoxIftzJ+3A9AEUuM3j5Md5c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Je5pCU/5qLth5rXiAoTvK4L5k5ygO3X4JqU13j0Zh5827jmEiJpnBYMfXUBiMR2JN
	 BnKpieNB4Y+5HQ5vypT8OnArQNA6nc+mKmDlPhcCRaU8Vfhb7w3As9QBDDrKU0ZY1b
	 FmHSdAx+0+3LXMLRHtUJYkgEL31r90nqh70KEJXW/RPRnjYPUqzB2k055RJtEgLyyr
	 4pl32q3lB/JC4rdrRlWQhZiGtt2aGOohFCUhmjsi1q7V5H7/EDz4YPax0T/7beq9k3
	 n4ybsw1lwRO0Iqo6161LgNAe3mMFd54PGinZ0fTZcWY+XlcB9JRwDSYrqWGfkwdGjE
	 m1KcmDSAJN5rg==
Message-ID: <sashiko-outbox-276894@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v24 11/11] i3c: hub: p3h2x4x: Add SMBus slave mode
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lakshay Piplani" <lakshay.piplani@nxp.com>, linux-i3c@lists.infradead.org, mfd@lists.linux.dev
Cc: Frank.Li@kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>, lee@kernel.org
In-Reply-To: <20261218065004.3915317-12-lakshay.piplani@nxp.com>
References: <20261218065004.3915317-1-lakshay.piplani@nxp.com>
 <20261218065004.3915317-12-lakshay.piplani@nxp.com>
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
Date: Fri, 18 Dec 2026 07:17:32 +0000

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [High] i3c: hub: deadlock on parent i3c_bus.lock in
  p3h2x4x_ibi_handler()
- [Medium] i3c: hub: IBI enabled before SMBus IBI mask and target
  flow-control setup
- [Medium] i3c: hub: probe unconditionally enables IBI, blocking parent
  runtime PM
- [Medium] i3c: hub: p3h2x4x: hub-wide etx_mutex stalls IBI RX behind
  SMBus polling
- [Medium] i3c: hub: p3h2x4x: fixed RCV_BUF_0 before RCV_BUF_1 order
  reorders packets
- [Medium] i3c: hub: p3h2x4x: unserviced RX buffers can wedge downstream
  SDA low
- [Low] i3c: hub: p3h2x4x: use of deprecated .reg_slave/.unreg_slave
  callbacks
- [Low] i3c: hub: p3h2x4x: %u format used for int i in
  p3h2x4x_ibi_handler()
- [Low] i3c: hub: p3h2x4x: shared is_registered bypasses SMBus guard in
  IBI handler
- [Low] i3c: hub: p3h2x4x: un-ratelimited dev_err() in SMBus IBI RX path
- [Low] i3c: hub: p3h2x4x_read_smbus_agent_rx_buf() ignores address R/W
  bit
- [Low] i3c: hub: p3h2x4x: p3h2x4x_read_smbus_agent_rx_buf() ignores
  slave errors
--

commit 1981372adc83ae0c731ad25443adf4bf9df6dd29
Author: Lakshay Piplani <lakshay.piplani@nxp.com>

i3c: hub: p3h2x4x: Add SMBus slave mode support

This commit adds SMBus slave mode support for the P3H2x4x hub SMBus
target ports behind CONFIG_I2C_SLAVE.  It requests an upstream I3C IBI
to drain the target receive buffers and forwards received payloads to
registered I2C slave clients via i2c_slave_event().

> diff --git a/drivers/i3c/hub/p3h2840_i3c_hub_i3c.c b/drivers/i3c/hub/p3h2=
840_i3c_hub_i3c.c
> index 3648bd74c4d82..d9134281222e2 100644
> --- a/drivers/i3c/hub/p3h2840_i3c_hub_i3c.c
> +++ b/drivers/i3c/hub/p3h2840_i3c_hub_i3c.c

[ ... ]

> @@ -79,6 +87,16 @@ static void p3h2x4x_disconnect_i3c_ports(void *data)
>  	i3c_hub_release_parent_addrslots(hub->hub, ret =3D=3D 0);
>  }
> =20
> +#if IS_ENABLED(CONFIG_I2C_SLAVE)
> +static void p3h2x4x_free_ibi(void *data)
> +{
> +	struct i3c_device *i3cdev =3D data;
> +
> +	i3c_device_disable_ibi(i3cdev);
> +	i3c_device_free_ibi(i3cdev);
> +}
> +#endif

[Severity: High]
Can synchronous regmap I/O inside p3h2x4x_ibi_handler() deadlock on the
parent i3c_bus.lock?

For an I3C-attached hub, regmap reads and writes go through
i3c_device_do_xfers(), which acquires down_read(&parent->bus.lock).
p3h2x4x_ibi_handler() runs on dev->ibi->wq, which the I3C core flushes
and destroys while holding parent->bus.lock:

CPU0                              dev->ibi->wq
----                              ----
__i3c_master_add_i3c_dev_locked()
  down_write(&parent->bus.lock)
                                  p3h2x4x_ibi_handler()
                                    regmap_read() -> i3c_device_do_xfers()
                                      down_read(&parent->bus.lock)
  i3c_dev_free_ibi_locked()
    destroy_workqueue(ibi->wq)    <-- deadlock

 *** DEADLOCK ***

The same lock inversion can wedge driver unbind in p3h2x4x_free_ibi(),
where i3c_device_disable_ibi() and i3c_device_free_ibi() wait on
dev->ibi->wq under down_read(&parent->bus.lock) while a concurrent
maintenance writer queues on down_write(&parent->bus.lock).  Deferring
the regmap I/O to a driver-owned workqueue cancelled before
p3h2x4x_free_ibi() would avoid taking parent->bus.lock from dev->ibi->wq.

[ ... ]

> @@ -208,5 +226,38 @@ int p3h2x4x_tp_i3c_algo(struct p3h2x4x_i3c_hub_dev *=
p3h2x4x_hub)
>  		p3h2x4x_hub->tp_bus[tp].is_registered =3D true;
>  	}
> =20
> +#if IS_ENABLED(CONFIG_I2C_SLAVE)
> +	p3h2x4x_hub->slave_rx_buffer =3D devm_kzalloc(p3h2x4x_hub->dev,
> +						    P3H2X4X_SMBUS_TARGET_PAYLOAD_SIZE,
> +						    GFP_KERNEL);
> +	if (!p3h2x4x_hub->slave_rx_buffer)
> +		return -ENOMEM;
> +
> +	ret =3D i3c_device_request_ibi(p3h2x4x_hub->i3cdev, &p3h2x4x_ibireq);

[Severity: Medium]
Should IBI setup be skipped when no SMBus ports are configured and
enabled on demand when a slave is registered?

Unconditionally calling i3c_device_enable_ibi() at probe holds a runtime
PM reference via i3c_bus_rpm_get() for the entire driver lifetime on
masters with rpm_allowed set and rpm_ibi_allowed clear (such as
amd-pt-i3c-hci), permanently blocking runtime suspend.  It also allocates
a dedicated WQ_MEM_RECLAIM | WQ_HIGHPRI workqueue, six IBI slots, and
slave_rx_buffer even on pure-I3C or SMBus master-only setups.

> +	if (ret) {
> +		dev_warn(p3h2x4x_hub->dev,
> +			 "IBI not available, SMBus slave mode disabled\n");
> +		p3h2x4x_hub->ibi_ready =3D false;
> +	} else {
> +		ret =3D i3c_device_enable_ibi(p3h2x4x_hub->i3cdev);

[Severity: Medium]
Is IBI enabled here before SMBus agent IBI masking and target
flow-control setup have run?

p3h2x4x_i3c_hub_probe() calls p3h2x4x_tp_i3c_algo() before
p3h2x4x_tp_smbus_algo(), so upstream IBIs can fire before
P3H2X4X_TP_SMBUS_AGNT_IBI_CONFIG is cleared if any port bits were left
set from reset defaults or a previous unbind.  In addition,
p3h2x4x_tp_smbus_algo() calls i2c_add_adapter() before updating
P3H2X4X_ONCHIP_TD_AND_SMBUS_AGNT_CONF, allowing DT slave clients to
register and receive traffic before buffer-full SDA-low flow control is
enabled and loopback is cleared.

Clearing P3H2X4X_TP_SMBUS_AGNT_IBI_CONFIG before enabling IBI and
programming P3H2X4X_ONCHIP_TD_AND_SMBUS_AGNT_CONF before registering the
SMBus adapters would close both windows.

> diff --git a/drivers/i3c/hub/p3h2840_i3c_hub_smbus.c b/drivers/i3c/hub/p3=
h2840_i3c_hub_smbus.c
> index 611290f02f437..6877a7e28a24c 100644
> --- a/drivers/i3c/hub/p3h2840_i3c_hub_smbus.c
> +++ b/drivers/i3c/hub/p3h2840_i3c_hub_smbus.c

[ ... ]

> +	/* notify slave driver about received data */
> +	if ((client->addr & 0x7f) =3D=3D (slave_address >> 1)) {
> +		addr =3D slave_address >> 1;

[Severity: Low]
Should this check verify that the R/W bit in slave_address is clear
before delivering I2C_SLAVE_WRITE_REQUESTED?

Shifting slave_address right by 1 discards bit 0.  If the hardware ever
latches a read-addressed frame into P3H2X4X_TARGET_BUFF_ADDRESS, the
driver would dispatch a spurious write event to the slave backend,
violating Documentation/i2c/slave-interface.rst; checking
!(slave_address & BIT(0)) prevents that.

> +		i2c_slave_event(client,
> +				I2C_SLAVE_WRITE_REQUESTED, &addr);
> +		for (i =3D 0; i < packet_len; i++) {
> +			temp =3D slave_rx_buffer[i];
> +			i2c_slave_event(client,
> +					I2C_SLAVE_WRITE_RECEIVED, &temp);
> +		}
> +		i2c_slave_event(client, I2C_SLAVE_STOP, &temp);
> +	}

[Severity: Low]
Should non-zero returns from i2c_slave_event() skip the remaining
I2C_SLAVE_WRITE_RECEIVED events and jump to I2C_SLAVE_STOP?

Per Documentation/i2c/slave-interface.rst, further data bytes must not be
delivered after I2C_SLAVE_WRITE_REQUESTED or I2C_SLAVE_WRITE_RECEIVED
returns an errno.  For example, ssif_bmc_cb() returns -EBUSY on
I2C_SLAVE_WRITE_REQUESTED while busy, and continuing to push write and
stop events overwrites its unread request buffer.

[ ... ]

> +	payload_byte_two =3D data[1];
> +	guard(mutex)(&p3h2x4x_i3c_hub->etx_mutex);

[Severity: Medium]
Can taking the hub-wide etx_mutex here stall SMBus slave reception behind
unrelated master transfers?

p3h2x4x_tp_i2c_xfer() holds etx_mutex across multi-message transfers and
up to 50 ms of status polling in p3h2x4x_read_smbus_transaction_status().
Because p3h2x4x_ibi_handler() runs on a single ordered workqueue with six
IBI slots, blocking on etx_mutex delays draining the two-entry target RX
buffers on all ports, risking downstream timeouts or buffer overflows.
p3h2x4x_read_smbus_agent_rx_buf() also invokes i2c_slave_event() while
still holding etx_mutex and before releasing the hardware buffer via
flag_clear.

> +
> +	for (i =3D 0; i < p3h2x4x->num_target_ports; ++i) {
> +		if (!((payload_byte_two >> i) & 0x01))
> +			continue;
> +
> +		if (!p3h2x4x_i3c_hub->tp_bus[i].is_registered) {

[Severity: Low]
Does checking tp_bus[i].is_registered let I3C-mode ports bypass this
unregistered-SMBus-port guard?

p3h2x4x_tp_i3c_algo() sets is_registered =3D true for I3C ports as well, so
a stale or spurious IBI bit for an I3C port would fall through to paged
SMBus register reads instead of taking this path.  Checking
tp_bus[i].tp_smbus_adapter (or mode =3D=3D P3H2X4X_TP_MODE_SMBUS) would mat=
ch
only SMBus ports.

> +			dev_dbg(&i3cdev->dev, "IBI for unregistered SMBus port %u\n", i);

[Severity: Low]
This isn't a runtime bug, but i is declared as int while the format
specifier is %u (unlike %d used later in the same loop), which triggers
-Wformat-signedness warnings.

[ ... ]

> +		/* Service the receive flags independently of the overflow flag. */
> +		if (target_port_status & P3H2X4X_TARGET_BUF_0_RECEIVE)
> +			p3h2x4x_read_smbus_agent_rx_buf(i3cdev, RCV_BUF_0, i);
> +
> +		if (target_port_status & P3H2X4X_TARGET_BUF_1_RECEIVE)
> +			p3h2x4x_read_smbus_agent_rx_buf(i3cdev, RCV_BUF_1, i);

[Severity: Medium]
Can always servicing RCV_BUF_0 before RCV_BUF_1 deliver SMBus slave
packets out of order?

If Packet 1 fills BUF_0 and Packet 2 arrives in BUF_1 while IBI 1 is
reading BUF_0, IBI 1 clears BUF_0_RECEIVE and exits without seeing BUF_1.
If Packet 3 then fills the newly freed BUF_0 before IBI 2 reads
target_port_status, IBI 2 sees both receive flags set and delivers
Packet 3 ahead of Packet 2, breaking sequenced protocols like
multi-packet MCTP over SMBus.

> +
> +		if (target_port_status & P3H2X4X_TARGET_BUF_OVRFL) {
> +			/*
> +			 * The helpers handle receive-flag acknowledgment. Clear only
> +			 * overflow here, as a released buffer may already have refilled.
> +			 */
> +			regmap_write(p3h2x4x_i3c_hub->regmap,
> +				     P3H2X4X_TP0_SMBUS_AGNT_STS + i,
> +				     P3H2X4X_TARGET_BUF_OVRFL);
> +			dev_err(&i3cdev->dev,
> +				"SMBus receive buffer overflow on port %d\n", i);
> +		}

[Severity: Low]
Should this overflow log (and the per-packet dev_err() calls in
p3h2x4x_read_smbus_agent_rx_buf() and p3h2x4x_ibi_handler()) be
ratelimited?

Overflow happens when RX traffic already outpaces buffer draining, so
un-ratelimited dev_err() calls under etx_mutex on the ordered IBI worker
can flood the console and worsen packet loss.

[ ... ]

> +		ret =3D regmap_clear_bits(hub->regmap,
> +					P3H2X4X_TP_SMBUS_AGNT_IBI_CONFIG,
> +					bus->tp_mask);

[Severity: Medium]
Can masking the port IBI without clearing pending receive flags or
managing TARGET_AGENT_BUF_FULL_SDA_LOW_EN wedge the downstream SMBus
segment with SDA held low?

p3h2x4x_tp_smbus_algo() globally enables TARGET_AGENT_BUF_FULL_SDA_LOW_EN
in P3H2X4X_ONCHIP_TD_AND_SMBUS_AGNT_CONF, and target RX buffers keep
filling while the port IBI is masked.  If both buffers fill right before
p3h2x4x_tp_i2c_unreg_slave() masks the IBI, or while no slave is
registered, nothing clears BUF_RECEIVED_FLAG_MASK and the hub holds SDA
low indefinitely, blocking both downstream peers and master transfers on
that port.

[ ... ]

> @@ -249,6 +562,10 @@ static const struct i2c_adapter_quirks p3h2x4x_tp_i2=
c_quirks =3D {
>   */
>  static struct i2c_algorithm p3h2x4x_tp_i2c_algorithm =3D {
>  	.master_xfer    =3D p3h2x4x_tp_i2c_xfer,
> +#if IS_ENABLED(CONFIG_I2C_SLAVE)
> +	.reg_slave =3D p3h2x4x_tp_i2c_reg_slave,
> +	.unreg_slave =3D p3h2x4x_tp_i2c_unreg_slave,
> +#endif
>  	.functionality  =3D p3h2x4x_tp_smbus_funcs,
>  };

[Severity: Low]
Should these use .reg_target and .unreg_target instead of the deprecated
.reg_slave and .unreg_slave aliases in struct i2c_algorithm?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218065004.3915=
317-1-lakshay.piplani@nxp.com?part=3D11
