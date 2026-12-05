Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796486486;
	b=ci4EAnYQQl0GtheZbdrcwa5BTGp+3OMXqTSlJcUgy/71ZFzjN+LHkWycf/kDF3XOjmvu
	 t+oMxiKsWIvDWZrownnscoP6Cu8tP5q0IEVbWyvgrrkNMJjNvdYN6rBNxmUDYnYACcuYX
	 sYw6InP3m+xT0k9TRUwR+q1Rm0SoQ1y3JlsgwXChsp6ZCEzww0vbf1ZkXvKTxTTSVfPpd
	 2lW4JkWApIavOr9iTbkDRlClufrSYqIjlilBveweWhjmlvGXUFHPzZY4BcXuzLhLNhEK/
	 4hETAHExe8kvUCtGOaN2gljxMS1E1cTUG7IyvEXN5E/an/QiJvKRZjrqzjBU/xcOlAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796486486;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Orjo46o1WP3gDssWFPbKskbobi1hjwTCQdSOsWAuszI=;
	b=eoqd2CCKPovrKm8cjYWy+iDMsJwiZLeai9l/b4w5L0mJIlVkFFv2FBJihUBRhrvZqIx7
	 9XB5vy9C/cgyE3Fgv41CQguyvfegncT9oOpjNrgMMo31CZAt/emVFx8/dBjROzKYpClTU
	 QcX81rqzyfOljUytTFa+Ubf36LjOb6l7zxcFhcQHl6SyhSPFRuuzNa/BQKMiEESCtBEdO
	 dxVk7KTSo+DBmuhLW3KrYj38eHjUkYaDO1yQlGi/laboxDTfQb659uorWrGRQeRLgm7dP
	 k5RFELkqB09SdMk/YFslAWnIxX9WOs0VFjieuOW6XX+vN4HxLyoMFckwZaEslu1rr5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="U/MASX/v";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6F05606A31F
	for <mfd@lists.linux.dev>; Sat,  5 Dec 2026 16:01:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U/MASX/v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BD1A1F00A14;
	Sat,  5 Dec 2026 16:01:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796486486;
	bh=Orjo46o1WP3gDssWFPbKskbobi1hjwTCQdSOsWAuszI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=U/MASX/vTWiWaa3iWbc7Q0erbIrPcuAX9c/BN2N+1ukeLSjJB0WQ0qgRxPv/2ufaA
	 4Y3ZcIZZ81LbAqN1iKeJoFDKP6M+bHXWjeopFo8FagpBo5ONGph79PGSy6pYT5mxEw
	 wfds9IWlzeZApwpwSG3bDTIaoIkU+THh9UazmtxOipyRdFl63Uso38MjGvIZ59wUmV
	 X3DWwMGOuSV4zoHktysKKtArCUKGwqjtspcdCchLpkpUZYyQwRJD0IA4qdsZcFVuZ2
	 gzuriyXU++hwnDWW45PqAUyJy+Z7CuBIgHOnQPryZQH0ss26pqO7bygfZqmqs+hEcq
	 BbRtSFgowqs7A==
Message-ID: <sashiko-outbox-251722@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/7] mfd: axp20x: Add support for the AXP2101
Reply-To: sashiko-reviews@lists.linux.dev
To: "Olivier Louvignes" <olivier@mgcrea.io>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261205153625.21329-3-olivier@mgcrea.io>
References: <20261205153625.21329-1-olivier@mgcrea.io>
 <20261205153625.21329-3-olivier@mgcrea.io>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 16:01:25 +0000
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
- [High] mfd: axp20x: axp2101_cells causes NULL deref in child supply
  probes
--

commit 604a700c88e3e9ee6f1abdc0134b583430769798
Author: Olivier Louvignes <olivier@mgcrea.io>

mfd: axp20x: Add support for the AXP2101

This commit adds AXP2101 PMIC support to the axp20x MFD core, including
its regmap tables, interrupt chip, power-off sequence, and MFD cells for
regulators and USB/battery power supplies.

> diff --git a/drivers/mfd/axp20x.c b/drivers/mfd/axp20x.c
> index 4d770e7187160..96828e1e97838 100644
> --- a/drivers/mfd/axp20x.c
> +++ b/drivers/mfd/axp20x.c

[ ... ]

> @@ -1222,6 +1308,21 @@ static const struct mfd_cell axp813_cells[] =3D {
>  	},
>  };
> =20
> +static const struct resource axp2101_usb_power_supply_resources[] =3D {
> +	DEFINE_RES_IRQ_NAMED(AXP2101_IRQ_VBUS_PLUGIN, "VBUS_PLUGIN"),
> +	DEFINE_RES_IRQ_NAMED(AXP2101_IRQ_VBUS_REMOVAL, "VBUS_REMOVAL"),
> +};
> +
> +/* No driver handles its fuel gauge yet. */
> +static const struct mfd_cell axp2101_cells[] =3D {
> +	MFD_CELL_NAME("axp20x-regulator"),
> +	MFD_CELL_OF("axp20x-usb-power-supply",
> +		    axp2101_usb_power_supply_resources, NULL, 0, 0,
> +		    "x-powers,axp2101-usb-power-supply"),
> +	MFD_CELL_OF("axp20x-battery-power-supply",
> +		    NULL, NULL, 0, 0, "x-powers,axp2101-battery-power-supply"),
> +};

[Severity: High]
Can registering these power-supply cells trigger a NULL pointer dereference
in axp20x_usb_power_probe() and axp20x_power_probe()?

Both drivers match the cell names via platform_match()'s name fallback when
of_driver_match_device() fails, and then dereference
of_device_get_match_data(dev) without checking for NULL.

This triggers on an AXP2101 with interrupts at this commit, before the
supply drivers add the AXP2101 compatibles (breaking git bisect or
cross-tree merges).  Even after they add support, omitting either optional
DT subnode leaves dev->of_node NULL and hits the same oops.

Adding NULL checks on of_device_get_match_data() in both probe functions
before registering these cells would prevent the crash.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205153625.2132=
9-1-olivier@mgcrea.io?part=3D2
