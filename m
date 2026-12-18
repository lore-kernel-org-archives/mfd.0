Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577809;
	b=hSy6BIVTnJZykQ1OEYX8Ss8B9cNP+l/6RoGc4DJC2NxN+COoLqItLDQc5nIdRhxWndJj
	 RGDRW6Gr1uoyvKKhMKeqq6jj7RHmztLZH1N7TPCokfKgQR1XBoaAO2hTen2QIT7v/j3Lf
	 uz0xkP+jtATHyiLxHXC0Khy3yDAnK58UtPUXZv4SRRCps4AYyVo4v5Z8g8KxzO91r3VEg
	 QrQsdIrXF1cIH/tQaK2/y4s8fIKZGpAJCgocWx2t+QprmJe9Ql/2UL8rNG5rfU0BXbxb5
	 Jl+VM1H/WTj4WeTU1fUIPZVZx4/MRokVe6mKk8jYZCjlvGOlj56ubE2UKreHecwxO0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577809;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Te7stkarWl3SeAjQS54SoIK/UpmtwC4lpmkVN0orOVI=;
	b=A15D43/OcgLLnPeefJrHyEKFqgeg0qXfbnrH7bXL2wUaWXW8pBJp/FIbT8GXOKYNqlP1
	 ifswvdMSHz+EdtzacbAsDyzJle2+fUi6485uHpnRampIL8I0vKt6h67Qs71HsT7PcXeYC
	 stWOCdhHAzM8klZItvl9Bcr+paqmA+1PibZ77lc/kBvvTOm5I2Wzf5Hjsbh8r6rhvqI9v
	 DwTyKKE0zk2vx2IlznB9iLzA7QdG5TZbguGgv8t3xjtTTD/bBnqhvhoX5+Gy/WkeIVe7r
	 GMxemYnmuvUCxpMoze80fPAJ0oMsEvCGucX/gLihuRTpzX5mk8qEimm0qcIfSA59Qmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hb3jpFBw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4F35606A32D
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 07:10:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hb3jpFBw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D6CE1F000D9;
	Fri, 18 Dec 2026 07:10:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797577809;
	bh=Te7stkarWl3SeAjQS54SoIK/UpmtwC4lpmkVN0orOVI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hb3jpFBw228gZe3NcbiyZs6qAkqrSH8Ecfm+wVstd0590s1UtfUS6zmwgM+Ngfzye
	 m+yEnYheDEAsoxbmh+vGJVF7qyg6Pno4bI33Nf8uCswONGrhDk3M14W9UY5w8YgdpC
	 vxIWSmorbj4hAoFDlL0W1CCmPDKHNnXb8BT6bzHAWw76SR6Sb4rT3o9WV3RcP1oVmK
	 a74T8FS4RG/hMyxn6IPwdHT27pyJ1qKUZtXU7riCRvk3sipVhbdiVTDtC+tdO+XjFE
	 0YuAdxHNyniBYTrqroxd6vPbBOLKJlwdlTqcuSqx1Y+4O47Z6FxQILbRRJ+sUvb4RJ
	 zrNygClfnUmeA==
Message-ID: <sashiko-outbox-276876@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v24 03/11] i3c: master: Track device address slot
 ownership
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lakshay Piplani" <lakshay.piplani@nxp.com>, linux-i3c@lists.infradead.org, mfd@lists.linux.dev
Cc: Frank.Li@kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>, lee@kernel.org
In-Reply-To: <20261218065004.3915317-4-lakshay.piplani@nxp.com>
References: <20261218065004.3915317-1-lakshay.piplani@nxp.com>
 <20261218065004.3915317-4-lakshay.piplani@nxp.com>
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
Date: Fri, 18 Dec 2026 07:10:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] i3c: master: dead taken_static_addr check in
  i3c_master_get_i3c_addrs()
--

commit 2ff25cdcb97e9b6255557e73e3f1a70c5b8be19b
Author: Lakshay Piplani <lakshay.piplani@nxp.com>

i3c: master: Track device address slot ownership

This commit records which static and dynamic address slots an I3C device
actually acquires in i3c_master_get_i3c_addrs() and releases only those
slots on detach or reattach.

> diff --git a/drivers/i3c/master.c b/drivers/i3c/master.c
> index 1be196661b927..ec2fb8c1925e6 100644
> --- a/drivers/i3c/master.c
> +++ b/drivers/i3c/master.c

[ ... ]

> @@ -1918,12 +1942,17 @@ static int i3c_master_get_i3c_addrs(struct i3c_de=
v_desc *dev)
>  		 * equal, allow this case to pass.
>  		 */
>  		if (status !=3D I3C_ADDR_SLOT_FREE &&
> -		    dev->info.static_addr !=3D dev->boardinfo->init_dyn_addr)
> +		    (!dev->boardinfo ||
> +		     dev->info.static_addr !=3D dev->boardinfo->init_dyn_addr))
>  			return -EBUSY;
> =20
>  		i3c_bus_set_addr_slot_status(&master->bus,
>  					     dev->info.static_addr,
>  					     I3C_ADDR_SLOT_I3C_DEV);
> +
> +		/* Only a slot that was free is recorded as taken by this device. */
> +		if (status =3D=3D I3C_ADDR_SLOT_FREE)
> +			dev->taken_static_addr =3D dev->info.static_addr;
>  	}

[Severity: Low]
Can status ever be anything other than I3C_ADDR_SLOT_FREE here?

i3c_master_bus_init() pre-reserves init_dyn_addr with
I3C_ADDR_SLOT_EXT_DESIRED while leaving the base I3C_ADDR_SLOT_STATUS_MASK
bits set to I3C_ADDR_SLOT_FREE, so i3c_bus_get_addr_slot_status() returns
I3C_ADDR_SLOT_FREE and dev->taken_static_addr is still recorded.

That contradicts the commit message's claim that the pre-reserved
init_dyn_addr case attaches without claiming ownership, and makes the
false branch of this check unreachable across all callers.

In addition, i3c_bus_set_addr_slot_status() sits outside the check, so if
a non-free slot ever did pass the return above, its status would still be
overwritten to I3C_ADDR_SLOT_I3C_DEV without recording taken_static_addr.

Either removing the obsolete bypass and guard, or moving
i3c_bus_set_addr_slot_status() inside the check, and updating the commit
message would keep the code and description consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218065004.3915=
317-1-lakshay.piplani@nxp.com?part=3D3
