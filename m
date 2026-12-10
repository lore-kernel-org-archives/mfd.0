Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895526;
	b=wm7aWVWG3ots/QMVwixj2JLppKDympSNn05XKGbZQt5oa10GfoFRlJTSJI5lEXJOttCl
	 fvST2oVzzdK5u68+rqpmfYz9fAyoYax5piHHnf7O389AqS2NPbQs3oYFOmHKyogDlH8Y4
	 FgU/e+TO/b8dE/1UsN6XZYQdbOlvywisrLwvIMns9Np7LKZ+ZpYrWB2Jn3ebiQiphVN4X
	 EpGL2iXbR/IwFLuV9vdmJWtWtHh5aqjXUqqGKba3OsDFSk0/g+y+MxjHcB8AlkfGMrX9F
	 opgq4gIPwcpryXXuJAiCLLJKJdVc4IfmeD7tz72AFHxSmo0YohjcvBWrYshgUUEoa4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895526;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RMHMgNZubz0KoETo/36dJZxMSpGjsUNFDABZAH7NvkE=;
	b=cE/+knQnFr/aMBXpHc6rRY2k6ZlW37Bq/NoAkBjFBNsklvv7gzFBkcUPnOjPV8DvZlca
	 qfKlbA0zTLP0MfSaj64HsjCJhp6gO++gXXNRWoN1ZXG5Dy6KIArNu4LATg3XbRd5MIQCi
	 JUEKP8oW0L9DN695e4KFMQs6SlyrU2tMxDhz/kUSiTld7soQI4uCBcMTvkJDrLqD77KiU
	 Sza+nqgwWH144u/tT1YzSigXwhTvm7MO01a6Aph0D4LhIehpz2h0a8fSMdHw8ou35hWBA
	 RmI6Gk2S3iJkN6DO3OPabFRNgtujhwdSBJQpOecU8nfgMjPgQV022O7MLx7Qc/Kdd9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T1r2w525;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F62D606A325
	for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 09:38:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T1r2w525
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 601641F0092B;
	Thu, 10 Dec 2026 09:38:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796895526;
	bh=RMHMgNZubz0KoETo/36dJZxMSpGjsUNFDABZAH7NvkE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=T1r2w525cByQookcz+cATiCtITJCU+X5sdZdLHO5P6wW2/QEI072KVipaibO9jrq6
	 wKEQkL5Y3xlxkJFjjmI1khpGgNJl3S1fGR3dlT5zTanT9iD/t+gZNIfQX9L1goRGIv
	 1avXSPSwxn0jdcyLcr817qMGAUnBrzRU2SJQGynTinvO3mrc5E4thB6amW2P14WhMF
	 Ll3Co5CBjpxcoJkaxs6vocPCA6/3Phn8/hx77fypEYDpWwxfzTEy7aMtVgAU9PxHo4
	 qht+oJHjFl/BjVpbKrzaePeTKRUJDl2XOERlxfS33u/KDmzOAT7EK/Wbt9L+KgnAQt
	 fuzDxEA7/NyOg==
Message-ID: <sashiko-outbox-260697@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 11/13] mfd: nct6694: Introduce regmap-based
 transport abstraction
Reply-To: sashiko-reviews@lists.linux.dev
To: a0282524688@gmail.com
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261210091813.2572606-12-a0282524688@gmail.com>
References: <20261210091813.2572606-1-a0282524688@gmail.com>
 <20261210091813.2572606-12-a0282524688@gmail.com>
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
Date: Thu, 10 Dec 2026 09:38:45 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] mfd: nct6694: unnecessary allocations and copies in regmap
  bulk transfers
- [Low] mfd: nct6694: nct6694_usb_regmap_read() accepts invalid HCTRL
  via debugfs
- [Low] mfd: nct6694: devm_regmap_init() allows USB I/O after
  disconnect()
--

commit 06e1c0285d8f884a9f57c85687dfca3effa549e0
Author: Ming Yu <a0282524688@gmail.com>

mfd: nct6694: Introduce regmap-based transport abstraction

This commit wraps the NCT6694 USB transport behind a regmap bus so
sub-device drivers can access it through regmap bulk helpers, and adds
nct6694_write_read_msg() for request/response commands such as I2C
deliver.

> diff --git a/drivers/mfd/nct6694-usb.c b/drivers/mfd/nct6694-usb.c
> index 8f9c7b7d94718..e8299ef71931d 100644
> --- a/drivers/mfd/nct6694-usb.c
> +++ b/drivers/mfd/nct6694-usb.c

[ ... ]

> +static int nct6694_usb_regmap_read(void *context, const void *reg_buf,
> +				   size_t reg_size, void *val_buf,
> +				   size_t val_size)
> +{
> +	struct nct6694 *ddata =3D context;
> +	u32 reg =3D get_unaligned_be32(reg_buf);
> +	const struct nct6694_cmd_header cmd_hd =3D {
> +		.mod =3D FIELD_GET(NCT6694_REG_MOD, reg),
> +		.offset =3D cpu_to_le16(FIELD_GET(NCT6694_REG_OFFSET, reg)),
> +		.len =3D cpu_to_le16(val_size),
> +	};
> +
> +	if (val_size > NCT6694_MAX_DATA_LEN)
> +		return -EINVAL;
> +
> +	if (FIELD_GET(NCT6694_REG_HCTRL, reg) =3D=3D NCT6694_HCTRL_SET)
> +		return nct6694_usb_write_msg(ddata, &cmd_hd, val_buf, val_buf);
> +
> +	return nct6694_usb_read_msg(ddata, &cmd_hd, val_buf);
> +}

[ ... ]

> +static const struct regmap_config nct6694_usb_regmap_config =3D {
> +	.reg_bits =3D 32,
> +	.val_bits =3D 8,
> +};

[Severity: Low]
Can reading the regmap debugfs registers file send a malformed USB command
for NCT6694_HWMON_CONTROL?

With max_register, readable_reg, and rd_table unset in
nct6694_usb_regmap_config, regmap_readable(map, 0) returns true and
regmap_debugfs_init() creates the registers debugfs file.  Reading it calls
regmap_read(map, 0, &val), which passes reg =3D 0 (hctrl =3D 0, mod =3D 0,
offset =3D 0) and val_size =3D 1 into nct6694_usb_regmap_read().

Because nct6694_usb_regmap_read() only checks for NCT6694_HCTRL_SET, it
falls through to nct6694_usb_read_msg(), which overwrites hctrl with
NCT6694_HCTRL_GET and issues a 1-byte GET for NCT6694_HWMON_CONTROL.  That
command expects a 64-byte payload, so a root debugfs read can trigger a USB
bulk-IN overflow or stall other sub-device I/O for NCT6694_URB_TIMEOUT
under the regmap mutex.

Validating that hctrl is NCT6694_HCTRL_GET or NCT6694_HCTRL_SET in
nct6694_usb_regmap_read(), or providing a readable_reg callback that
rejects register 0, would prevent this.

[ ... ]

> @@ -329,9 +352,12 @@ static int nct6694_usb_probe(struct usb_interface *i=
face,
>  	ddata->dev =3D dev;
>  	usb_data->usb_dev =3D usb_dev;
> =20
> -	ret =3D devm_mutex_init(dev, &usb_data->access_lock);
> -	if (ret)
> +	ddata->regmap =3D devm_regmap_init(dev, &nct6694_usb_regmap_bus, ddata,
> +					 &nct6694_usb_regmap_config);
> +	if (IS_ERR(ddata->regmap)) {
> +		ret =3D PTR_ERR(ddata->regmap);
>  		goto err_free_urb;
> +	}

[Severity: Low]
Can devm_regmap_init() allow USB I/O to be submitted after
nct6694_usb_disconnect() returns?

Because the regmap is devm-managed, regmap_exit() and
debugfs_remove_recursive() do not run until device_unbind_cleanup() after
usb_unbind_interface() returns.  During a software unbind,
usb_unbind_interface() re-enables altsetting 0 endpoints before devres
teardown runs:

CPU0                                CPU1
usb_unbind_interface()
  nct6694_usb_disconnect()
  usb_enable_interface(..., false)
                                    regmap_map_read_file()
                                      regmap_read(map, 0, &val)
                                        nct6694_usb_regmap_read()
                                          usb_bulk_msg() <-- live URB
device_unbind_cleanup()
  devres_release_all()
    regmap_exit()
      debugfs_remove_recursive()

A concurrent debugfs read in that window submits live bulk URBs after
disconnect() has returned, violating the USB disconnect contract and
stalling debugfs_remove_recursive() under the device locks for up to three
NCT6694_URB_TIMEOUT intervals.

Allocating the regmap with regmap_init() and calling regmap_exit() in
nct6694_usb_disconnect() would drain any regmap debugfs I/O before
disconnect() returns.

> diff --git a/include/linux/mfd/nct6694.h b/include/linux/mfd/nct6694.h
> index 26e9034daa538..92949f182e2ff 100644
> --- a/include/linux/mfd/nct6694.h
> +++ b/include/linux/mfd/nct6694.h

[ ... ]

>  static inline int nct6694_read_msg(struct nct6694 *ddata,
>  				   const struct nct6694_cmd_header *cmd_hd,
>  				   void *buf)
>  {
> -	return nct6694_usb_read_msg(ddata, cmd_hd, buf);
> +	return regmap_bulk_read(ddata->regmap,
> +				nct6694_cmd_to_reg(cmd_hd, NCT6694_HCTRL_GET),
> +				buf, le16_to_cpu(cmd_hd->len));
>  }
> =20
>  static inline int nct6694_write_msg(struct nct6694 *ddata,
>  				    const struct nct6694_cmd_header *cmd_hd,
>  				    void *buf)
>  {
> -	return nct6694_usb_write_msg(ddata, cmd_hd, buf);
> +	return regmap_bulk_write(ddata->regmap,
> +				 nct6694_cmd_to_reg(cmd_hd, NCT6694_HCTRL_SET),
> +				 buf, le16_to_cpu(cmd_hd->len));
> +}
> +
> +/*
> + * Some commands, such as the I2C deliver, send a request and read the r=
eply
> + * back in the same firmware message. Express this as a read of a SET re=
gister:
> + * @buf holds the request on entry and the reply on return. This relies =
on the
> + * regmap being uncached and byte sized, so that @buf reaches the bus as=
 is.
> + */
> +static inline int nct6694_write_read_msg(struct nct6694 *ddata,
> +					 const struct nct6694_cmd_header *cmd_hd,
> +					 void *buf)
> +{
> +	return regmap_bulk_read(ddata->regmap,
> +				nct6694_cmd_to_reg(cmd_hd, NCT6694_HCTRL_SET),
> +				buf, le16_to_cpu(cmd_hd->len));
>  }

[Severity: Medium]
Does using regmap_bulk_write() and regmap_bulk_read() without
.gather_write on nct6694_usb_regmap_bus add unnecessary heap allocations,
copies, and per-byte indirect calls to every transfer?

With val_bits =3D 8, regmap_bulk_write() duplicates the payload via
kmemdup_array() and loops val_count times calling
map->format.parse_inplace() (regmap_parse_inplace_noop()) before calling
regmap_raw_write().  Because nct6694_usb_regmap_bus does not implement
.gather_write, _regmap_raw_write_impl() then allocates a second buffer with
kzalloc() to linearise the 4-byte register header and payload, only for
nct6694_usb_regmap_write() to split them apart again.

Every write now performs two GFP_KERNEL allocations (introducing a new
-ENOMEM failure path on writes such as GPIO IRQ clearing and watchdog
pings) and two extra full-payload copies, while every read and write runs
val_count no-op indirect calls (72 per CAN-FD frame, 144 per I2C message).

Using regmap_raw_write() and regmap_raw_read() here and implementing
.gather_write on nct6694_usb_regmap_bus (while retaining .write) would
eliminate both allocations, both redundant copies, and the per-byte loops.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210091813.2572=
606-2-a0282524688@gmail.com?part=3D11
