Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795943734;
	b=Dl1Gr6c+4lsBRnPLlCsxWtHdPuhQypg6kB2s++a3UW05wA7P0uCwPx03JDNaAOqm8Aw7
	 wsZnmQm3kpx2qflKnUzWqpkTbl15NEwvonmLwYEVQx7Dz/NQxQSx1un+l4atX/DPvSRs6
	 5vGwyB04d3d7gdsVYG1F2AfHezkhB8dBfA8ymURqB+a/cM6TvZ5A91+WmtQ7j7adPTm/r
	 MyQK3jfD4DIAnbv7C8HBBfOxLl9ybR3jcUctxJzrIPAxit8233WWttmrMXB6o07uqyIh4
	 qP/09vmpIktJCrXroblCnmRsBt46uvneKzYQCjDXfQmleGsPaF0yVttkzbIQZahC8Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795943734;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=fvT86wZPfiTTGnWSlWea7aV6b09crISNzu8mFZH91xc=;
	b=UiqIhgcHLe8ThbXzbSuKnCm0U1jiDQ2B5Pe7VSpsYOvnwkL2nrqPpXE9miHQx54S5FJi
	 yE+BnyKsFxo6glFzBIeGlNBIcPDOS4GW0uPODlW4XjgngHyx5V+BFFR/pRPPEic78qO5t
	 vOMQJLwY0zgM1OSGOzugaSI4cRkYdOMbOpqT2EcybanHxncxYKSKDo0NOWE3WQuyTL+5U
	 ATWwB1jn+7W5LaaO1EqrMxlhG3U8SJiHdN/TB5MQ/TTjzEdCEJh1m2KoYUTFe8doVwlEm
	 zb0JFdeKM7NoK96U+CnE9Y+Cueakf37ZoryfpZHY2Cd0eiftgBzLUnS4ggpYV1+y80g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ikv/hzus";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C4F5606A31C
	for <mfd@lists.linux.dev>; Sun, 29 Nov 2026 09:15:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ikv/hzus
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A5CF1F00896;
	Sun, 29 Nov 2026 09:15:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795943733;
	bh=fvT86wZPfiTTGnWSlWea7aV6b09crISNzu8mFZH91xc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ikv/hzushxY5y18LPnQUh/IOe00Nloh47M197tcMpP4nkXxjrafyscEz58/i06faP
	 QHwLJ5UHA3sKLD4a7IOCjt+IANOCI3mapIBy1l943qJbm61iCWacT2iF0/n4R/H8Oc
	 dEAkIVy3NwLhS3zEJ42PsEwdaPcU1nfmJg4v6pvhocZeH6UHy34e0Xi4NbS7AH8qGu
	 ejNDwSx3oyLv6AgYJKmwdObPPkf5sS66X4/3FoUYIN8SpSWV9h0dYKgUNk2+Fo6NoS
	 4vLKucmtXx3l/VvY94G3+X3yW9+JdD5mLfeYBtX0DG2+6q7jRFaDJXdaDbeMBvhFJt
	 4bLZzULLZ0XMQ==
Message-ID: <sashiko-outbox-239440@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v23 4/5] i3c: hub: p3h2x4x: Add support for NXP P3H2x4x
 I3C hub functionality
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lakshay Piplani" <lakshay.piplani@nxp.com>, linux-i3c@lists.infradead.org, mfd@lists.linux.dev
Cc: Frank.Li@kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>, lee@kernel.org
In-Reply-To: <20261129090506.101213-5-lakshay.piplani@nxp.com>
References: <20261129090506.101213-1-lakshay.piplani@nxp.com>
 <20261129090506.101213-5-lakshay.piplani@nxp.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 09:15:33 +0000
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] i3c: hub: NULL cur_master dereference via sysfs after
  p3h2x4x_tp_i3c_algo()
--

commit 9821222e48afd6bb8dc8fb08586bcdb11b5cbe63
Author: Aman Kumar Pandey <aman.kumarpandey@nxp.com>

i3c: hub: p3h2x4x: Add support for NXP P3H2x4x I3C hub functionality

This commit adds the I3C hub driver for the NXP P3H2x4x multiport hub
family, registering virtual I3C controllers and I2C/SMBus adapters for
downstream target ports.

> diff --git a/drivers/i3c/hub/p3h2840_i3c_hub_i3c.c b/drivers/i3c/hub/p3h2=
840_i3c_hub_i3c.c
> new file mode 100644
> index 0000000000000..ef93c577a68ca
> --- /dev/null
> +++ b/drivers/i3c/hub/p3h2840_i3c_hub_i3c.c
[ ... ]
> +int p3h2x4x_tp_i3c_algo(struct p3h2x4x_i3c_hub_dev *p3h2x4x_hub)
> +{
[ ... ]
> +		/*
> +		 * The routing lock must be released here: registration runs
> +		 * CCCs and DAA through the hub callbacks, which take it again.
> +		 */
> +		ret =3D i3c_master_register_fwnode(controller,
> +						 p3h2x4x_hub->dev,
> +						 of_fwnode_handle(p3h2x4x_hub->tp_bus[tp].of_node),
> +						 &i3c_hub_master_ops,
> +						 false);

[Severity: High]
Does registering the virtual controller with i3c_hub_master_ops leave
controller->bus.cur_master NULL and allow a NULL pointer dereference via
sysfs?

Physical I3C controller drivers call i3c_master_set_info(), which sets
both master->this and master->bus.cur_master, whereas
i3c_hub_master_bus_init() only assigns controller->this:

drivers/i3c/hub.c:i3c_hub_master_bus_init() {
	...
	controller->this =3D hub->hub_dev->desc;
	return 0;
}

When userspace reads the current_master or hotjoin sysfs attribute on the
registered virtual bus, current_master_show() and hotjoin_show()
dereference i3cbus->cur_master without checking for NULL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129090506.1012=
13-1-lakshay.piplani@nxp.com?part=3D4
