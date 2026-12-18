Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577451;
	b=oH6Su4857QyMV2OPoayxDATMXLzOkdb10PPf6rTnz3clRLSwgydbXBAOl+pB1xMZCjyq
	 VgDXk6vgxuLHRtqhOrHnoxE3QpIob0N9C1TkM9J215he64PmH9tJAsY+1Sq5mVKGm+6yd
	 FhNv3T1D1rIzBeKFKxmqvWuvNLSqNXaBlTyCo9XSxM8aLnrXjiJSJs5ZVbUKoR6ZJAxrh
	 r4EAU0Ug5COXV+StpS0DdvLKiExddXDfKCf3XJVtDPNC2yckzljaJ2CNl/HwLhcf4hXo+
	 BwPdKXgvE6kjotBCVBw8Frh85Xq61uzVZwAxgzbFUTc1VjAoKqYJ6N+MbyYgDfnkj2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577451;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rHj+jgL01HZz8m4xa8ih4NSGumgCabQ2HrrLfX7Zl8c=;
	b=UwdRejvMSZheX96a1dbfn6Ona6pjM1EYOGQgVa3p/fvQr1+m+SxQ5MMAe2woY2hW5fco
	 w1FZjSG+Sd4+X4KgtO2lRh0ftHp4K/ypu+4ANVPd9OnofwtwQsXTdf0p8IgznkJtrjYu8
	 6bk6SPCG/0Ce58T4DoLktwXYEUh24U1rLY/mZR2SddZdOLliBInK3xaNZxBDbo40MW0zp
	 krNcCyKGK25NVsYoLpe08KgeliPs7ha7CymhpoO8YAMCqrv4fl0x4hlFBsnC6SlLdfR47
	 /BCN0BI4U1lEdqY3UqaoBb5alIRiQc2xfggAic5/FNexRiTKk7UYVjis4uWGOaiYpVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jwR5p03T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DB03606A337
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 07:04:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jwR5p03T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B63691F000E8;
	Fri, 18 Dec 2026 07:04:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797577451;
	bh=rHj+jgL01HZz8m4xa8ih4NSGumgCabQ2HrrLfX7Zl8c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jwR5p03TztrSImfWbvJctliLbm/g5cbhg2khrfgu9poliUDf9c1mfqqGMZdxt2sES
	 vrLKcGzEiQiRc8e4fOn27rzY6R2aaAHdEj1YKbTxeK0f0jd7EN/7vH0CWGx64P+8uU
	 kTCeoeXZLm54gV15boD5qfspAZMUN+5aUS+W0NnxwJyOLg+fICLc7ynq8WkHeoUE2A
	 LAihZ3g6c9OYlPXH6shFlHEcXpKZf3YDn392apzwcr6lK8MkwZTHyUcmXFsfqUfHM0
	 +B8Ax0hb5d5N/tn0Uh/7J2aPmGOqPwcRoRKR/+hWn2yr4GTFkfCMD2WW79B1WmxorA
	 qvBb2oCnQCd3A==
Message-ID: <sashiko-outbox-276866@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v24 07/11] i3c: hub: Describe downstream ENTDAA devices
 to the parent
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lakshay Piplani" <lakshay.piplani@nxp.com>, linux-i3c@lists.infradead.org, mfd@lists.linux.dev
Cc: Frank.Li@kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>, lee@kernel.org
In-Reply-To: <20261218065004.3915317-8-lakshay.piplani@nxp.com>
References: <20261218065004.3915317-1-lakshay.piplani@nxp.com>
 <20261218065004.3915317-8-lakshay.piplani@nxp.com>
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
Date: Fri, 18 Dec 2026 07:04:10 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] i3c: hub: ENTDAA boardinfo added to virtual parent on
  cascaded hubs
- [Low] i3c: hub: rediscovery preferred-address claim contradicts I3C
  core
--

commit 538a648e8a49324dfddfcd92e09e7e7f94763d17
Author: Lakshay Piplani <lakshay.piplani@nxp.com>

i3c: hub: Describe downstream ENTDAA devices to the parent

This commit registers downstream ENTDAA device boardinfo on the parent
controller during i3c_hub_reserve_parent_addrslots_from_dt() so the parent
can match the device's PID, apply its requested assigned-address, and
associate its firmware node on discovery.

> diff --git a/drivers/i3c/hub.c b/drivers/i3c/hub.c
> index d7b88ef8b654c..dbed88456624b 100644
> --- a/drivers/i3c/hub.c
> +++ b/drivers/i3c/hub.c
> @@ -1350,6 +1350,23 @@ static int i3c_hub_reserve_dt_addr(struct i3c_hub =
*hub,

[ ... ]

> + * Limitation: a device the parent discovered before the hub was probed =
is
> + * already registered without this description. Rediscovering it restore=
s PID
> + * matching and the preferred address, but not the firmware node, since =
only
> + * i3c_master_register_new_i3c_devs() associates one, when it creates the
> + * device. Probing the hub before the downstream buses are reachable, the
> + * normal case, avoids this.

[Severity: Low]
Does rediscovering a pre-existing device actually restore the
firmware-preferred assigned-address?

In __i3c_master_add_i3c_dev_locked(), i3c_master_attach_i3c_dev() allocates
newdev->info.dyn_addr from free slots before olddev is detached, so
old_dyn_addr always differs from newdev->info.dyn_addr:

drivers/i3c/master.c:__i3c_master_add_i3c_dev_locked() {
    ...
	if (old_dyn_addr && old_dyn_addr !=3D newdev->info.dyn_addr)
		expected_dyn_addr =3D old_dyn_addr;
	else if (newdev->boardinfo && newdev->boardinfo->init_dyn_addr)
		expected_dyn_addr =3D newdev->boardinfo->init_dyn_addr;
    ...
}

Because the first branch always wins on rediscovery, SETNEWDA restores the
pre-probe dynamic address rather than boardinfo->init_dyn_addr.  The commit
message makes the same claim.

[ ... ]

> @@ -1401,10 +1418,23 @@ int i3c_hub_reserve_parent_addrslots_from_dt(stru=
ct i3c_hub_controller *hubc,
> =20
>  		/*
>  		 * ENTDAA: the address is a preference, not a commitment, so
> -		 * the slot stays free and nothing is reserved here.
> +		 * the slot stays free. Hand the parent the description it
> +		 * needs to recognize the device it will discover.
>  		 */
> -		if (dt_dev.mode =3D=3D I3C_HUB_DT_ENTDAA)
> +		if (dt_dev.mode =3D=3D I3C_HUB_DT_ENTDAA) {
> +			struct fwnode_handle *fwnode =3D of_fwnode_handle(child);
> +
> +			ret =3D i3c_master_add_entdaa_boardinfo_locked(parent,
> +								     fwnode);
> +			if (ret) {
> +				dev_err(&parent->dev,
> +					"%pOF: cannot describe downstream ENTDAA device (%d)\n",
> +					child, ret);
> +				break;
> +			}
> +
>  			continue;
> +		}

[Severity: Medium]
Does passing hubc->parent to i3c_master_add_entdaa_boardinfo_locked() work
when hubs are cascaded?

When a child hub sits behind another hub's virtual target-port controller
(controller->ops =3D=3D &i3c_hub_master_ops), hubc->parent is that intermed=
iate
virtual controller rather than the physical root controller.
i3c_hub_do_daa() forwards discovery up to the physical root controller, and
i3c_master_attach_boardinfo() only searches boardinfo.i3c on that root
controller.

As a result, downstream ENTDAA devices behind a nested hub will not get PID
matching, their requested assigned-address via SETNEWDA, firmware node
association, or duplicate-PID checking against the root controller.
Walking up past i3c_hub_master_ops controllers to the physical root
controller and taking its bus maintenance lock would describe them where
discovery runs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218065004.3915=
317-1-lakshay.piplani@nxp.com?part=3D7
