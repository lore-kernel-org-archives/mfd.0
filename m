Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795944479;
	b=W/AHXRRHq2sjisVhiLza2FSCYYYALphZ2hsWezKXSdCLI4kOhwPDWfy5CJ7+mj7Lf2PU
	 qq/eT8CXcGhH1Eiz/9LM+T6/9qJddr3Mha71pWS2/Scdd02OTvGNjfB7H4sMP8zRKEJvC
	 kTiPvyVVpyIANy5It3vbA+6c3T2ibFI7lRNJvwoXeB1CBpzXkX0NsvexP+VyenfRT+v8L
	 jktRASP+WMBWhkvkjysF+ex0Tlv0SYU/3Fa1HcFH8LKdWpioROAGrWyFpO8vLXFXjPwY/
	 1Tqp7+qsUGW39QvDgXPQnBXGeN23xm/C99RZlpzvQanKXD7p4hsoQ0Ue/kvDbmNp7qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795944479;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=DWug2AI6X1m4UV2cyxX+qfRTWJVePMz6wE1lhHuY7Ns=;
	b=F60fcNEBg/D2FEe7L53XeTyDddkvcRU3XEVSrojI4dbGPacapAXYxse/ZxA2jrLl0DR0
	 xD2I/XwdmIzSMrpBe0HrURxdb+aExXKgOl1ZrT3uIwNQk4wWqB+ljjG/3SwegbwGOzSmE
	 IusFLbX2iv5zPizD5XsQRf2nmO9sQa7GpWcZ7Kjhu2Gco7OCb9f2gCyANbycHoffTK7x3
	 zeWKBgTx9PvECTBeSIHYHGD+0o58n+/+IysNBefBjLfGC63l2ve4N5EOR3Q20Bh+OER/X
	 DyhPKK9EFiADBM/4rr+IC0lf2cvrh059npXv9GnNEjXHBfUSyFTzqpF7BMCXby77TUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C1lxhUCS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0557B606A31C
	for <mfd@lists.linux.dev>; Sun, 29 Nov 2026 09:27:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C1lxhUCS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74F6B1F000C1;
	Sun, 29 Nov 2026 09:27:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795944478;
	bh=DWug2AI6X1m4UV2cyxX+qfRTWJVePMz6wE1lhHuY7Ns=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=C1lxhUCSCAB0deXDajO2L01sjKuBtECRGDy8k3fiyM6SFrTWwwEPUoPkH1IOR8we+
	 P0u1N+Iu+vtpsbP2MJcy17m5x78ffVfVCzSMigJEXVz9kTD6IYN8Dn8XEd9NKL2zIR
	 4ZrwgdFEN8dnhutu9/K1y4ppLs59oLls72MB615Aly04A0WXZ9WUpvr+P4KqocZJhF
	 ZAXxu8L1UOCsBWkSiNwBkPYAcwk2xErU/MfwgE0FBlNEE8uLbtIu6zpIYSgVsxH72p
	 Pi/13MxlPXIzt1uOXduHsf4DxLvcz40w2+8ukQxOJUZa/hFEX4SDStDbwGcXMdWd00
	 5v/TRidOj5++A==
Message-ID: <sashiko-outbox-239458@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v23 1/5] i3c: hub: Fix downstream address reservations
 on parent bus
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lakshay Piplani" <lakshay.piplani@nxp.com>, linux-i3c@lists.infradead.org, mfd@lists.linux.dev
Cc: Frank.Li@kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>, lee@kernel.org
In-Reply-To: <20261129090506.101213-2-lakshay.piplani@nxp.com>
References: <20261129090506.101213-1-lakshay.piplani@nxp.com>
 <20261129090506.101213-2-lakshay.piplani@nxp.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 09:27:58 +0000
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] i3c: hub: downstream ENTDAA devices miss boardinfo and SETNEWDA
  on parent
- [Medium] i3c: hub: missing address reservation propagation across
  stacked hubs
- [Medium] i3c: hub: missing DT desired-address and error reservation
  for SETAASA
- [Medium] i3c: hub: premature parent_desc.info update in
  i3c_hub_reattach_i3c_dev()
--

commit 811648d9836d42759991dbf59e7ab462b264a3bb
Author: Lakshay Piplani <lakshay.piplani@nxp.com>

i3c: hub: Fix downstream address reservations on parent bus

This commit tracks parent bus address reservations per downstream I3C
device using I3C_ADDR_SLOT_RSVD and marks DT-assigned downstream addresses
as desired on the parent bus with a new i3c_bus_set_addr_slot_desired()
helper.

> diff --git a/drivers/i3c/hub.c b/drivers/i3c/hub.c
> index 5390287680844..c05881895be05 100644
> --- a/drivers/i3c/hub.c
> +++ b/drivers/i3c/hub.c
[ ... ]
> @@ -164,26 +234,70 @@ static int i3c_hub_attach_i3c_dev(struct i3c_dev_de=
sc *dev)
>  	data->parent_desc.common.master =3D parent;
>  	data->parent_desc.info =3D dev->info;
> =20
> +	/*
> +	 * An existing dynamic address stays in use; otherwise the core is about
> +	 * to apply init_dyn_addr, which for SETAASA is the static address.
> +	 */
> +	addr =3D dev->info.dyn_addr;
> +	if (!addr && dev->boardinfo)
> +		addr =3D dev->boardinfo->init_dyn_addr;

[Severity: Medium]
In a stacked hub topology, does this skip reserving init_dyn_addr on
ancestor buses before SETDASA or SETAASA is sent?

When i3c_master_early_i3c_dev_add() attaches a static-address device on a
child hub, dev->info.dyn_addr is still 0 and the target address comes from
dev->boardinfo->init_dyn_addr.  Because data->parent_desc.boardinfo is
left NULL, the parent hub's i3c_hub_attach_i3c_dev(&data->parent_desc)
computes addr =3D=3D 0 and does not claim the address on the physical root =
bus
before the command goes on the wire.  Similarly,
i3c_hub_reserve_parent_addrslots_from_dt() only marks desired addresses on
the immediate hubc->parent->bus rather than propagating them up to the
root parent bus where DAA runs.

> +
>  	i3c_bus_maintenance_lock(&parent->bus);
> +	if (addr) {
> +		ret =3D i3c_hub_claim_parent_addr(parent, addr);
> +		if (ret) {
> +			i3c_bus_maintenance_unlock(&parent->bus);
> +			dev_err(&controller->dev,
> +				"address 0x%02x is already in use on the parent bus\n",
> +				addr);
> +			goto err_free_data;
> +		}
> +	}
> +
>  	ret =3D i3c_master_attach_i3c_dev_controller_locked(&data->parent_desc);
> -	i3c_bus_maintenance_unlock(&parent->bus);
>  	if (ret) {
> -		mutex_destroy(&data->parent_desc.ibi_lock);
> -		kfree(data);
> -		return ret;
> +		/* Nothing was sent yet, so the address is still unused. */
> +		if (addr)
> +			i3c_hub_release_parent_addr(parent, addr);
> +		i3c_bus_maintenance_unlock(&parent->bus);
> +		goto err_free_data;
>  	}

[Severity: Medium]
If attaching or reattaching a SETAASA device fails during
i3c_master_early_i3c_dev_add(), is it safe to release addr on parent->bus?

i3c_master_bus_init() still broadcasts SETAASA on the virtual controller's
port, so the target hardware will adopt its static address as its dynamic
address on the shared physical bus.  i3c_master_early_i3c_dev_add() marks
boardinfo->static_addr as I3C_ADDR_SLOT_RSVD on the virtual controller's
master->bus for that reason, but releasing it here (or in
i3c_hub_detach_i3c_dev() when reattach fails) leaves the slot free on
parent->bus for parent DAA to hand to another device.

Also, in i3c_hub_reserve_parent_addrslots_from_dt(), SETAASA devices in DT
typically omit assigned-address because i3c_master_add_i3c_boardinfo()
sets init_dyn_addr from static_addr (reg[0]), so skipping child nodes
without assigned-address leaves SETAASA static addresses unmarked on
parent->bus before earlier ports run DAA.

[ ... ]
> @@ -209,6 +323,32 @@ static int i3c_hub_reattach_i3c_dev(struct i3c_dev_d=
esc *dev,
>  	 */
>  	i3c_bus_maintenance_lock(&parent->bus);
>  	data->parent_desc.info =3D dev->info;
> +
> +	new_addr =3D dev->info.dyn_addr;
> +	if (new_addr !=3D data->parent_addr) {
> +		if (new_addr)
> +			claim_ret =3D i3c_hub_claim_parent_addr(parent, new_addr);
> +
> +		if (claim_ret) {
> +			/*
> +			 * The device already answers at new_addr, which is in
> +			 * use on the parent bus. Keep the reservation of the
> +			 * old address and report the conflict.
> +			 */
> +			dev_err(&parent->dev,
> +				"downstream device %llx moved to in-use parent address 0x%02x (%d)\n=
",
> +				dev->info.pid, new_addr, claim_ret);
> +			i3c_bus_maintenance_unlock(&parent->bus);
> +
> +			return claim_ret;
> +		}
> +
> +		/* Release the old address after reserving the new one. */
> +		if (data->parent_addr)
> +			i3c_hub_release_parent_addr(parent, data->parent_addr);
> +		data->parent_addr =3D new_addr;
> +	}
> +
>  	ret =3D i3c_master_reattach_i3c_dev_controller_locked(&data->parent_des=
c,
>  							    old_dyn_addr);
>  	i3c_bus_maintenance_unlock(&parent->bus);

[Severity: Medium]
Does updating data->parent_desc.info before i3c_hub_claim_parent_addr()
corrupt the parent controller's device state when claiming new_addr fails?

When i3c_hub_claim_parent_addr() returns -EBUSY, the parent controller is
never reattached to new_addr, yet data->parent_desc.info.dyn_addr has
already been overwritten with new_addr.  When the caller unwinds via
i3c_hub_detach_i3c_dev(), i3c_master_detach_i3c_dev_controller_locked()
passes data->parent_desc with new_addr to parent->ops->detach_i3c_dev(),
which in drivers keyed by dev->info.dyn_addr (such as
adi_i3c_master_detach_i3c_dev()) detaches the existing parent-bus device
at new_addr in hardware instead of the failed device's old address.
Likewise, if i3c_master_reattach_i3c_dev_controller_locked() fails,
data->parent_desc.info and data->parent_addr are not rolled back.

[ ... ]
> @@ -780,6 +937,13 @@ EXPORT_SYMBOL_GPL(i3c_hub_init);
>   * would also require tracking ownership of these reservations and relea=
sing
>   * them when a hub is removed.
>   *
> + * Downstream devices with static addresses are configured by their
> + * virtual controllers using the corresponding Device Tree entries.
> + * ENTDAA discovery and boardinfo matching are handled by the parent
> + * controller to simplify address management. For ENTDAA-only devices,
> + * marking an address as desired keeps it unavailable during the first
> + * pass of the parent address allocator.
> + *
>   * Return: 0 on success, or a negative error code.
>   */
>  int i3c_hub_reserve_parent_addrslots_from_dt(struct i3c_hub_controller *=
hubc,
> @@ -816,9 +980,8 @@ int i3c_hub_reserve_parent_addrslots_from_dt(struct i=
3c_hub_controller *hubc,
>  		status =3D i3c_bus_get_addr_slot_status(&parent->bus,
>  						      assigned_addr);
>  		if (status =3D=3D I3C_ADDR_SLOT_FREE)
> -			i3c_bus_set_addr_slot_status(&parent->bus,
> -						     assigned_addr,
> -						     I3C_ADDR_SLOT_I3C_DEV);
> +			i3c_bus_set_addr_slot_desired(&parent->bus,
> +						      assigned_addr);
>  		i3c_bus_maintenance_unlock(&parent->bus);
>  	}
>  	return 0;

[Severity: High]
How does the parent controller match boardinfo or assign assigned_addr for
downstream ENTDAA devices?

fwnode_populate_i3c_bus() populates the target-port DT child nodes onto
the virtual hub controller's boardinfo.i3c list, not parent->boardinfo.i3c.
When i3c_hub_do_daa() calls i3c_master_do_daa(parent), the parent address
allocator skips assigned_addr during pass 1 because it is marked
I3C_ADDR_SLOT_EXT_DESIRED and hands the device a temporary address, after
which __i3c_master_add_i3c_dev_locked(parent, ...) looks up boardinfo via
i3c_master_attach_boardinfo():

drivers/i3c/master.c:i3c_master_attach_boardinfo() {
	struct i3c_master_controller *master =3D i3cdev->common.master;
	struct i3c_dev_boardinfo *i3cboardinfo;

	list_for_each_entry(i3cboardinfo, &master->boardinfo.i3c, node) {
    ...
}

Because master is parent, i3c_master_attach_boardinfo() never sees the
virtual controller's boardinfo list.  newdev->boardinfo remains NULL, so
__i3c_master_add_i3c_dev_locked() never issues SETNEWDA to switch the
device to assigned_addr and registers the device on the parent bus without
its DT node.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129090506.1012=
13-1-lakshay.piplani@nxp.com?part=3D1
