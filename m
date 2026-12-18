Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577943;
	b=QAkp/akpXH2Ez1aUQLZysFE0aF2vXVIOUbAZwBtLW+4C5ZXfBDfx72VzYC1Tv1jMHi8w
	 5A/GyTDql3Zy40I1rTm19XGkFlh+BeYy/KUmWkLuQAeviIHXVVjdHOnmFfffUCM6PmiU3
	 cFW5evP8bYdkw4X/hsv+v2Ze0PLo+nLbKF8Y7SeC4RK1Jl5KEfn2Gw42Jcb/uhZx90Tqv
	 N08aut8xHMCjicFFmS6jiKfzHbay7T7AA63Q6+aJODObxKHcf0vvV0IJtEhdkpWFzk28B
	 PFdfYfH8q7GiVXj2mkWZ19m7DY2B+r/FEGKSVRgsk7rR/oaDCgcTK5STldl8Yg2CssQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577943;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Njd5ZNDNz29gvuZrzt3T66GGvweplkVnS5atUu61Evc=;
	b=xbycmTGash7XErWprXIANr/H9D19KrYeOgxqXesZIkC5Vk9GGO+lSxhdMYEtDlrws8E+
	 X1sacrWT5CMceIxSd2dsjLQQj/9WU+aP/9vxBuLkrVXL7Kr9DM/vly2kYbWD/cKxthmmY
	 3W6twsTUUYxP8eZe7w3O7lI+9YF7OPQ38XmTSdLaWHyu/MW7ecwj4gQ5MmKtjWe8eCHM4
	 K4W6bEP7ODfhWiNLJmYpXYILK2Y374j67yM/09XYZpBKnkXoFQtuSbmcxlBaVy/1RdEOY
	 U8CxnxeobFmXb1u4xV+wzy/nNLA3pVDsM+rceQhlubKyE1uJU6QHSL8bNxUoBbF+LeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="G/CKSWax";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C24CB606A333
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 07:12:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G/CKSWax
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C5B41F000D9;
	Fri, 18 Dec 2026 07:12:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797577943;
	bh=Njd5ZNDNz29gvuZrzt3T66GGvweplkVnS5atUu61Evc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=G/CKSWaxPjeEcoz9k4IJDof5DFUzItDMjVnqxxM5JDH3TyBUZR0jHySjEfHplgWgf
	 Naj2JFZXdirDSIBh5ZDvQw784/njyHD5t4PDy9ApZe5WreBN7PmOlI3jSLPXKJpLpO
	 GKBpPPhQeLcW2R5+fZ/V7rtHpK/N3J1WzwkSeqAjycpGPcUXhgvGZ2R+X6lofFtLJG
	 t+v9eJzJb6KXTV1OpTQNzxrhrXbaU3Nu2TtaaxMLURTyRj3a6aMnbXeQQtry8eTWsU
	 P0wPRZvKT9TMsVh7pz781EoTLFo+7Cn06z9vscJwf0rlzlPqOb7rzWsxC1KSLVmnJZ
	 +YJRmKooDJrWg==
Message-ID: <sashiko-outbox-276883@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v24 10/11] i3c: hub: p3h2x4x: Add support for NXP
 P3H2x4x I3C hub functionality
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lakshay Piplani" <lakshay.piplani@nxp.com>, linux-i3c@lists.infradead.org, mfd@lists.linux.dev
Cc: Frank.Li@kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>, lee@kernel.org
In-Reply-To: <20261218065004.3915317-11-lakshay.piplani@nxp.com>
References: <20261218065004.3915317-1-lakshay.piplani@nxp.com>
 <20261218065004.3915317-11-lakshay.piplani@nxp.com>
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
Date: Fri, 18 Dec 2026 07:12:22 +0000

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [Medium] i3c: hub: p3h2x4x: SMBus adapters registered before
  configuring agent register
- [Medium] i3c: hub: p3h2x4x: p3h2x4x_tp_i2c_xfer() truncates 10-bit and
  >0x7f addresses
- [Medium] i3c: hub: p3h2x4x: etx_mutex held across SMBus poll
  serializes all ports
- [Medium] i3c: hub: p3h2x4x: tight 6-20 us SMBus poll over 50 ms
  recovery window
- [Medium] i3c: hub: p3h2x4x: SMBus quirks exceed 84-byte combined
  payload buffer
- [Low] i3c: hub: Kconfig hides P3H2X4X_I3C_HUB in I2C-only builds
- [Low] i3c: hub: int pointers passed to of_property_read_u32()
- [Low] i3c: hub: p3h2x4x: use const i2c_algorithm and non-deprecated
  .xfer
- [Low] i3c: hub: p3h2x4x: i3c target ports enabled in hardware on
  I2C-probed hubs
- [Low] i3c: hub: p3h2x4x: duplicate DT walk and dead warn in
  target-port parsing
--

commit f2a3b1869a390088de96d1c633cc3ef1aa765a70
Author: Aman Kumar Pandey <aman.kumarpandey@nxp.com>

i3c: hub: p3h2x4x: Add support for NXP P3H2x4x I3C hub functionality

This commit adds the NXP P3H2x4x I3C hub platform driver, which configures
target ports from Device Tree and exposes downstream I3C virtual master
controllers and SMBus I2C adapters.

> diff --git a/drivers/i3c/Kconfig b/drivers/i3c/Kconfig
> index 7536f3740c945..81d5ebd8025c8 100644
> --- a/drivers/i3c/Kconfig
> +++ b/drivers/i3c/Kconfig
> @@ -35,6 +35,7 @@ config I3C_HUB
> =20
>  	  Say Y here if your platform includes an I3C hub device
> =20
> +source "drivers/i3c/hub/Kconfig"
>  endif # I3C

[Severity: Low]
Does sourcing drivers/i3c/hub/Kconfig inside "if I3C" prevent building
P3H2X4X_I3C_HUB in I2C-only configurations?

CONFIG_MFD_P3H2X4X depends on I3C_OR_I2C so the hub can be probed over I2C
with downstream SMBus ports when CONFIG_I3C is disabled, and
p3h2x4x_i3c_hub_probe() guards I3C port registration on p3h2x4x->i3cdev.
Because drivers/i3c/hub/Kconfig is nested under "if I3C",
CONFIG_P3H2X4X_I3C_HUB unconditionally selects I3C_HUB, and
drivers/i3c/Makefile gates hub/ on CONFIG_I3C_HUB, the platform child
cannot be enabled without pulling in CONFIG_I3C and CONFIG_I3C_HUB.

[ ... ]

> diff --git a/drivers/i3c/hub/p3h2840_i3c_hub_common.c b/drivers/i3c/hub/p=
3h2840_i3c_hub_common.c
> new file mode 100644
> index 0000000000000..3ea53eee66feb
> --- /dev/null
> +++ b/drivers/i3c/hub/p3h2840_i3c_hub_common.c

[ ... ]

> +	if (target_port & ~smbus) {
> +		ret =3D regmap_write(hub->regmap, P3H2X4X_CP_MUX_SET,
> +				   P3H2X4X_CONTROLLER_PORT_MUX_REQ);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	return regmap_update_bits(hub->regmap, P3H2X4X_TP_ENABLE, tp_mask, targ=
et_port);
> +}

[Severity: Low]
Should I3C target ports be rejected or skipped with a warning when the hub
is probed over I2C?

When the MFD parent probes via p3h2x4x_device_probe_i2c(), p3h2x4x->i3cdev
is NULL, so p3h2x4x_i3c_hub_probe() skips p3h2x4x_tp_i3c_algo() without
warning.  If the Device Tree contains i3c child nodes under an I2C-attached
hub, p3h2x4x_configure_tp() still enables their pull-ups, requests
P3H2X4X_CONTROLLER_PORT_MUX_REQ, and sets their bits in P3H2X4X_TP_ENABLE
even though no virtual I3C controller is registered.

[ ... ]

> +static void p3h2x4x_get_target_port_dt_conf(struct device *dev,
> +					    const struct device_node *node)
> +{
> +	struct p3h2x4x_i3c_hub_dev *p3h2x4x_i3c_hub =3D dev_get_drvdata(dev);
> +	struct p3h2x4x *p3h2x4x =3D dev_get_drvdata(dev->parent);
> +	u64 tp_port;
> +
> +	for_each_available_child_of_node_scoped(node, dev_node) {
> +		if (!p3h2x4x_is_target_port_node(dev_node))
> +			continue;
> +
> +		if (of_property_read_reg(dev_node, 0, &tp_port, NULL))
> +			continue;
> +
> +		if (tp_port < p3h2x4x->num_target_ports) {
> +			if (p3h2x4x_i3c_hub->tp_bus[tp_port].of_node) {
> +				dev_warn(dev, "Duplicate target port %llu in DT\n", tp_port);
> +				continue;
> +			}
> +
> +			p3h2x4x_i3c_hub->tp_bus[tp_port].of_node =3D of_node_get(dev_node);
> +			p3h2x4x_i3c_hub->tp_bus[tp_port].tp_mask =3D P3H2X4X_SET_BIT(tp_port);
> +			p3h2x4x_i3c_hub->tp_bus[tp_port].p3h2x4x_i3c_hub =3D p3h2x4x_i3c_hub;
> +			p3h2x4x_i3c_hub->tp_bus[tp_port].tp_port =3D tp_port;
> +		}
> +	}
> +}

[Severity: Low]
Can p3h2x4x_get_target_port_dt_conf() be merged into
p3h2x4x_parse_tp_dt_settings()?

p3h2x4x_parse_tp_dt_settings() already walks the same child nodes right
before this call and fails probe on missing reg properties, out-of-range
port indices, or duplicate ports, making the checks and the duplicate-port
dev_warn() here unreachable.

[ ... ]

> +static int p3h2x4x_get_hub_dt_conf(struct device *dev,
> +				   const struct device_node *node)
> +{
> +	struct p3h2x4x_i3c_hub_dev *p3h2x4x_i3c_hub =3D dev_get_drvdata(dev);
> +
> +	of_property_read_u32(node, "nxp,tp0145-pullup-ohms",
> +			     &p3h2x4x_i3c_hub->hub_config.tp0145_pullup);
> +	of_property_read_u32(node, "nxp,tp2367-pullup-ohms",
> +			     &p3h2x4x_i3c_hub->hub_config.tp2367_pullup);
> +	of_property_read_u32(node, "nxp,cp0-io-strength-ohms",
> +			     &p3h2x4x_i3c_hub->hub_config.cp0_io_strength);
> +	of_property_read_u32(node, "nxp,cp1-io-strength-ohms",
> +			     &p3h2x4x_i3c_hub->hub_config.cp1_io_strength);
> +	of_property_read_u32(node, "nxp,tp0145-io-strength-ohms",
> +			     &p3h2x4x_i3c_hub->hub_config.tp0145_io_strength);
> +	of_property_read_u32(node, "nxp,tp2367-io-strength-ohms",
> +			     &p3h2x4x_i3c_hub->hub_config.tp2367_io_strength);

[Severity: Low]
Should these six fields in struct hub_configuration be u32 rather than
int?

They are currently declared as signed int, so passing their addresses to
of_property_read_u32() causes a pointer-signedness mismatch (and a value
with bit 31 set would be sign-extended in find_closest()).  Changing the
fields, lookup tables, and helper parameters to u32 avoids the mismatch.

[ ... ]

> diff --git a/drivers/i3c/hub/p3h2840_i3c_hub_smbus.c b/drivers/i3c/hub/p3=
h2840_i3c_hub_smbus.c
> new file mode 100644
> index 0000000000000..611290f02f437
> --- /dev/null
> +++ b/drivers/i3c/hub/p3h2840_i3c_hub_smbus.c

[ ... ]

> +	xfer_us =3D P3H2X4X_SMBUS_400kHz_TRANSFER_TIMEOUT(data_length);
> +	sleep_us =3D clamp(xfer_us / P3H2X4X_SMBUS_POLL_COUNT,
> +			 P3H2X4X_SMBUS_POLL_INTERVAL_MIN_US,
> +			 P3H2X4X_SMBUS_POLL_INTERVAL_MAX_US);
> +
> +	/*
> +	 * Floor the deadline at the SDA-stuck recovery window so an in-spec
> +	 * bus recovery (agent holding SCL low up to 35 ms) plus status
> +	 * posting and read-back completes before we return a timeout.
> +	 */
> +	timeout_us =3D max(xfer_us, P3H2X4X_SMBUS_SCL_LOW_RECOVERY_US);
> +
> +	ret =3D regmap_read_poll_timeout(hub->regmap, target_port_status,
> +				       status_read,
> +				       status_read & P3H2X4X_SMBUS_TRANSACTION_FINISH_FLAG,
> +				       sleep_us,
> +				       timeout_us);

[Severity: Medium]
Can polling at sleep_us =3D 20 us across the 50 ms recovery window saturate
the shared upstream I3C or I2C bus?

For 0 to 4 byte SMBus transfers, sleep_us clamps to 20 us, which
regmap_read_poll_timeout() turns into usleep_range(6, 20) on every
iteration.  During a 35 ms SDA-stuck recovery or a 50 ms timeout, that
issues over a thousand upstream regmap_read() transactions, starving
sibling devices; regmap_read_poll_timeout() also passes
sleep_before_op =3D false, issuing an immediate read before a single
downstream byte can complete.  Backing off the poll interval after xfer_us
would avoid saturating the upstream bus.

[ ... ]

> +static int p3h2x4x_tp_i2c_xfer_msg(struct p3h2x4x_i3c_hub_dev *p3h2x4x_i=
3c_hub,
> +				   struct i2c_msg *xfers,
> +				   u8 target_port,
> +				   int nxfers_i, u8 rw)
> +{
> +	u8 controller_buffer_page =3D P3H2X4X_CONTROLLER_BUFFER_PAGE + 4 * targ=
et_port;
> +	u8 target_port_status =3D P3H2X4X_TP0_SMBUS_AGNT_STS + target_port;
> +	u8 desc[P3H2X4X_SMBUS_DESCRIPTOR_SIZE] =3D { 0 };
> +	u8 transaction_type =3D P3H2X4X_SMBUS_400kHz;
> +	int write_length, read_length;
> +	u8 addr =3D xfers[nxfers_i].addr;
> +	u8 rw_address =3D 2 * addr;

[Severity: Medium]
Can this silently truncate 10-bit or out-of-range (> 0x7f) I2C addresses
onto unintended 7-bit targets?

i2c-dev allows userspace to submit I2C_M_TEN or arbitrary 16-bit addresses
via I2C_TENBIT/I2C_SLAVE or I2C_RDWR without the I2C core rejecting them,
and p3h2x4x_tp_i2c_xfer() only checks for I2C_M_RECV_LEN.  Narrowing
xfers[nxfers_i].addr to u8 and multiplying by 2 discards bits 15:7, so a
10-bit address like 0x150 or an invalid 0x80 silently addresses 0x50 or
0x00 (General Call) instead of returning -EOPNOTSUPP or -EINVAL.

[ ... ]

> +	guard(mutex)(&p3h2x4x_i3c_hub->etx_mutex);
> +	guard(mutex)(&bus->port_mutex);

[Severity: Medium]
Does holding the hub-wide etx_mutex across the entire transfer serialize
all SMBus target ports and stall sibling ports during a 50 ms poll?

Each target port has its own buffer page, trigger bit, and unpaged status
register, so only selecting P3H2X4X_PAGE_PTR and accessing the paged
buffer registers needs hub-wide serialization.  Holding etx_mutex while
p3h2x4x_read_smbus_transaction_status() polls blocks every other port on
the hub whenever one port stretches SCL or hits bus recovery, and makes
bus->port_mutex redundant since it is only ever taken under etx_mutex.

[ ... ]

> +static const struct i2c_adapter_quirks p3h2x4x_tp_i2c_quirks =3D {
> +	.flags =3D I2C_AQ_COMB_WRITE_THEN_READ,
> +	.max_read_len  =3D P3H2X4X_SMBUS_MAX_MSG_LEN,
> +	.max_write_len =3D P3H2X4X_SMBUS_MAX_MSG_LEN,
> +	.max_comb_1st_msg_len =3D P3H2X4X_SMBUS_MAX_MSG_LEN,
> +	.max_comb_2nd_msg_len =3D P3H2X4X_SMBUS_MAX_MSG_LEN,
> +};

[Severity: Medium]
Can advertising 83-byte limits here cause regmap-i2c clients with
multi-byte register addresses to fail with -EOPNOTSUPP?

regmap_get_i2c_bus() sets max_raw_read directly to quirks->max_read_len
(83) without reserving space for the register address, so
regmap_raw_read() on a 16-bit or 32-bit register client submits a combined
2+83 or 4+83 transfer.  i2c_check_for_quirks() accepts it, but
p3h2x4x_tp_i2c_xfer() then rejects it with -EOPNOTSUPP because the sum
exceeds the 84-byte P3H2X4X_SMBUS_PAYLOAD_SIZE buffer.  Bounding
max_comb_1st_msg_len (for example to 4 bytes) and capping max_read_len and
max_comb_2nd_msg_len so the combined length fits in 84 bytes would avoid
this.

[ ... ]

> +static struct i2c_algorithm p3h2x4x_tp_i2c_algorithm =3D {
> +	.master_xfer    =3D p3h2x4x_tp_i2c_xfer,
> +	.functionality  =3D p3h2x4x_tp_smbus_funcs,
> +};

[Severity: Low]
Can p3h2x4x_tp_i2c_algorithm be declared const and initialize .xfer
instead of the deprecated .master_xfer?

[ ... ]

> +		/* Register adapter */
> +		ret =3D i2c_add_adapter(smbus_adapter);
> +		if (ret) {
> +			scoped_guard(mutex, &hub->etx_mutex) {
> +				hub->tp_bus[tp].is_registered =3D false;
> +				hub->tp_bus[tp].tp_smbus_adapter =3D NULL;
> +			}
> +			p3h2x4x_unregister_smbus_adapters(hub);
> +			return ret;
> +		}
> +	}
> +
> +	/*
> +	 * Configure the SMBus Target Agents to hold SDA low when both of a
> +	 * port's received-data buffers are full. This provides flow control
> +	 * for MCTP: it prevents MCTP transmitters on the target ports from
> +	 * timing out when the upstream controller does not service the agent
> +	 * buffers in time and the port only receives write messages.
> +	 */
> +	ret =3D regmap_update_bits(hub->regmap, P3H2X4X_ONCHIP_TD_AND_SMBUS_AGN=
T_CONF,
> +				 P3H2X4X_TARGET_AGENT_DFT_IBI_CONF_MASK,
> +				 P3H2X4X_TARGET_AGENT_DFT_IBI_CONF);

[Severity: Medium]
Should P3H2X4X_ONCHIP_TD_AND_SMBUS_AGNT_CONF be configured before the
i2c_add_adapter() loop?

i2c_add_adapter() publishes the adapter to userspace and synchronously
probes downstream DT I2C clients via of_i2c_register_devices() before
returning, so probe-time transfers or concurrent callers can run before
loopback is disabled and SDA-low flow control is enabled.  Moving this
regmap_update_bits() call ahead of the loop also avoids tearing down
already-probed adapters if the write fails.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218065004.3915=
317-1-lakshay.piplani@nxp.com?part=3D10
