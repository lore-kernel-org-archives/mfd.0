Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577617;
	b=hPvCpG1Swr+toOJGUeI4uGNUUJw3JgmNkRIiY2EJay2Nh69tGCxzmMa7tu0/73ccoQuZ
	 aMIBd1XEy3XlTaPP4tlkFXTVPlqbSbf9sQqkEb1h7S0XkZLRauLAxzAViFkZKp2pPvybS
	 SJ7LIleDidAnAoAXy0TodwL1CXRLqnAhSLBYxBFvxxQvzTP8Oqa9dxMem9XnsS+UevHeT
	 nC9Wl2jU6eDgchUt4QQTLsTLjbq4nD26Gnq6J4v+mYaYZ1mY2O45XTzb3qTgy0k9p+Kz9
	 Vm6a/ruWd+O2rVmG+aLaES2g7HPfgPf/4H48TIv0qfBMcJo7TRoeQE8VQxVaEjOqbFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577617;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZxTOkKTCXBIcWIBiS0bI5ZaaodY8dBxHwOe4oSkeg1s=;
	b=X+XU0PNWPnjhznCk8zGnBG1uyOuxoawrzfSD5qfXXscMBwhBj/xcp3wopg4MSMdew1M4
	 tV4VgJol6z+Ow2ZZg0wO/bTQ7uRU/8XlIYzkEE/xQXl9tPQWEboClUo7FTl4V3r7pQ7Ce
	 wPadxcv+TBzJfzln5D1aSIzdByANsV9R6nXzbLBaIiuv+xufv6fg7Cr9TPa1rFryZCH79
	 oUA1+dyOY4l3jYe4CynmKjzeS90nzBr0rovoBRDsdYTYYBlcCaQ8CmVhv7pVG8QmZdVIQ
	 CDsPhuHCj9tsHfg3snsTiXELIqyFhMMGF4turEMZC6MNNoMWM1x1cNkNqUmCREXN4rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="cNY5K/Wv";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B76BF606A32D
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 07:06:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cNY5K/Wv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16CE21F000D9;
	Fri, 18 Dec 2026 07:06:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797577617;
	bh=ZxTOkKTCXBIcWIBiS0bI5ZaaodY8dBxHwOe4oSkeg1s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cNY5K/Wvyclcp4ih3KkdDkAPNB69TzCx54c+dsmTBA8kczaty6D5XTXBkpUCj1H4l
	 UMe9NYBlJQF8G2dXMU5O4UvAE4FojA+n+ut9nDCiCdNGYTnNXtjfln5tT0x3AOlLKW
	 aOYohs18Xy37MKpZ+Ty8897A4VHf81Tv5ZBusXUPk1o9BuGQCCkfAtePlG4x4WiTSP
	 jgYp8+E8oGITOUgiYHj62D6CKFMYX9R2y8ZN3FROeaz+AJHtzLX8BIkjwGr608bCSU
	 oJfmO2UyMKTCeaay7fsiRYACCJpuW2JemZlUpRYfS8EHf+Hizapo0f/9F457hf5zAG
	 qKz0+RnAE6j0Q==
Message-ID: <sashiko-outbox-276868@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v24 06/11] i3c: hub: Fix downstream address reservations
 on parent bus
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lakshay Piplani" <lakshay.piplani@nxp.com>, linux-i3c@lists.infradead.org, mfd@lists.linux.dev
Cc: Frank.Li@kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>, lee@kernel.org
In-Reply-To: <20261218065004.3915317-7-lakshay.piplani@nxp.com>
References: <20261218065004.3915317-1-lakshay.piplani@nxp.com>
 <20261218065004.3915317-7-lakshay.piplani@nxp.com>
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
Date: Fri, 18 Dec 2026 07:06:56 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] i3c: hub: stacked hubs fail SETDASA/SETAASA reattach with
  -EBUSY
- [Medium] i3c: hub: unreserved static_addr for downstream ENTDAA
  devices
- [Low] i3c: hub: i3c_hub_parse_dt_dev() misses reserved static_addr
  check
--

commit 10fa9f694597429d113014fd33cc5e2b57110c93
Author: Lakshay Piplani <lakshay.piplani@nxp.com>

i3c: hub: Fix downstream address reservations on parent bus

This commit tracks hub-owned parent bus address reservations from Device
Tree, adds i3c_bus_set_addr_slot_desired() for ENTDAA preferences, and
tracks the last programmed parent dynamic address across reattach failures.

> diff --git a/drivers/i3c/hub.c b/drivers/i3c/hub.c
> index 5390287680844..d7b88ef8b654c 100644
> --- a/drivers/i3c/hub.c
> +++ b/drivers/i3c/hub.c

[ ... ]

> @@ -202,20 +537,58 @@ static int i3c_hub_reattach_i3c_dev(struct i3c_dev_=
desc *dev,
>  	if (WARN_ON_ONCE(data->parent_desc.ibi))
>  		return -EBUSY;
> =20
> -	/*
> -	 * Re-sync device information after the address change and reattach
> -	 * under the parent bus lock so both updates are applied as one
> -	 * operation with respect to parent controller state.
> -	 */
> +	new_addr =3D dev->info.dyn_addr;
> +
>  	i3c_bus_maintenance_lock(&parent->bus);
> +
> +	if (new_addr && (!data->resv || new_addr !=3D data->resv->addr ||
> +			 data->resv->owner !=3D data)) {
> +		i3c_bus_maintenance_unlock(&parent->bus);
> +		dev_err(&parent->dev,
> +			"downstream device %llx reattached to parent address 0x%02x this hub =
does not hold for it\n",
> +			dev->info.pid, new_addr);
> +
> +		return -EBUSY;
> +	}

[Severity: Medium]
Does this regression break SETDASA and SETAASA targets behind stacked hubs?

drivers/i3c/hub.c supports stacked hubs via i3c_hub_controller_depth() and
per-depth lockdep classes.  During early attach of a target behind a child
hub, i3c_hub_attach_i3c_dev() forwards data->parent_desc to the parent hub
with dyn_addr =3D=3D 0 and boardinfo =3D=3D NULL.  The parent hub leaves its
data->resv NULL, so when i3c_hub_reattach_i3c_dev() runs with the assigned
address, this check hits !data->resv and unconditionally fails with -EBUSY.

In addition, i3c_hub_reserve_parent_addrslots_from_dt() and
i3c_hub_commit_parent_addrslots() only update the immediate parent virtual
controller bus instead of propagating reservations up to the physical root
controller where i3c_hub_do_daa() allocates dynamic addresses.  If stacked
hubs are intentionally unsupported for now, should nested hub registration
be rejected or this limitation noted in the commit message?

[ ... ]

> +	/*
> +	 * @assigned_addr is only written when the property exists, so an
> +	 * explicit 0 is rejected rather than read as "no address requested".
> +	 * The range is tested first because the reserved-address predicate
> +	 * takes a narrower type. This refuses what the parent controller
> +	 * refuses (see i3c_master_add_entdaa_boardinfo_locked()), before the
> +	 * caller reserves or marks anything.
> +	 */
> +	if (assigned_addr !=3D U32_MAX &&
> +	    (assigned_addr > I3C_MAX_ADDR ||
> +	     i3c_bus_addr_is_reserved(assigned_addr)))
> +		return -EINVAL;

[Severity: Low]
Should i3c_hub_parse_dt_dev() also check boardinfo.static_addr with
i3c_bus_addr_is_reserved()?

i3c_master_parse_i3c_boardinfo() only checks reg[0] > I3C_MAX_ADDR, whereas
i3c_master_add_entdaa_boardinfo_locked() rejects a non-zero reserved
static_addr with -EINVAL.  Without that check here, a SETDASA node with a
valid assigned-address and a protocol-reserved static address sets a bit in
hub->desired_pending and reserves init_dyn_addr on parent->bus before
failing later in i3c_hub_create_addr_resv() with -EBUSY instead of -EINVAL.

[ ... ]

> +		/*
> +		 * ENTDAA: the address is a preference, not a commitment, so
> +		 * the slot stays free and nothing is reserved here.
> +		 */
> +		if (dt_dev.mode =3D=3D I3C_HUB_DT_ENTDAA)
>  			continue;
> =20
> -		ret =3D of_property_read_u32(child, "assigned-address", &assigned_addr=
);
> +		ret =3D i3c_hub_reserve_dt_addr(hub, parent, child,
> +					      dt_dev.init_dyn_addr);
>  		if (ret)
> -			continue;
> +			break;
> +
> +		/* Transient, so reserved but not recorded as desired. */
> +		if (dt_dev.mode =3D=3D I3C_HUB_DT_SETDASA &&
> +		    dt_dev.static_addr !=3D dt_dev.init_dyn_addr) {
> +			ret =3D i3c_hub_reserve_dt_addr(hub, parent, child,
> +						      dt_dev.static_addr);
> +			if (ret)
> +				break;
> +		}

[Severity: Medium]
Should this early continue still reserve a non-zero dt_dev.static_addr for
ENTDAA devices?

A downstream I3C device described in Device Tree with a non-zero static
address and PID, but no assigned-address or SETAASA, is classified as
I3C_HUB_DT_ENTDAA with dt_dev.static_addr non-zero.  Skipping reservation
leaves that static address I3C_ADDR_SLOT_FREE on the parent bus, so another
port's reservation or parent DAA can assign it to a different device,
causing two targets to answer at the same 7-bit address before ENTDAA runs
on the later port or after a target reset.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218065004.3915=
317-1-lakshay.piplani@nxp.com?part=3D6
