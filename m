Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577395;
	b=5prg3ECWJJ+flnELaz8q5wJ/xyCABm9HB5OhdkkKG8GlYAzWesXTBJAFyvyXBHZtuYpT
	 8U8goiCQgUPlmvEm4e2JnXBpDrZRFWaSLf7Kq2dpJWLyxyrGLgEDA973XIzCo2XbKhxLs
	 f8rmmZzdj/XwRRGm3Xav0txtCGECAbB/YSeYlftU/4hFbsWgWu/BFjYjoiQskxH7sfO9A
	 dqPhzXzBozukuufXgCg6PBJPqa5AG+QKplDwaBBloPNhZIKGgjQXLgMiVm+JaEF5nhGRF
	 rfOWA1q7EtjLkrNo4c5NJ0Pq+uuIqZ6f8hkiMK7juhOg2z7okH3t2GQrnMWRdGV//Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577395;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vtfYHynCuBurMIJXfHBTf4yv4GNC8qXp0pvf45hMab8=;
	b=YYiPp8OOHECnRBXPCQlLIdHrywpw2RKsYhcI2ciNPPtU4RFRoty5+GQDD+z8flOT8Qx8
	 ehrLgx3hfCD/Okarbwfja7lB1KSRiqPNWUPs/nwFeI4XIdq0N0uc2oMIFmPjfzE5jUrFM
	 hjk49SzsG5QS6ib5lASiQYWsuH+Ocvy7Ky18ZakdPdp3mBcc6YUi0WfTcTpEm7P1MDgpW
	 cZRwm6kyyeXtV7Ii1vum+teLOJg5utz4dFZV1HOUqgTC1Vj6u9nhJz4oSSjSizoNwl7um
	 GOEHtR5AGF381AVB8sGX1uBrA4Diezmrq3ewhPylm3Ho9L0xMkzKicv+ung7b993PtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HSZbtztO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77304606A32D
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 07:03:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HSZbtztO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6A051F000DA;
	Fri, 18 Dec 2026 07:03:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797577395;
	bh=vtfYHynCuBurMIJXfHBTf4yv4GNC8qXp0pvf45hMab8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HSZbtztO3dWgk4ujRPWQZmDJKH4u6ofciZtlKmCSYMO4FsHGbxQVicYxT5snkTzlQ
	 QR7Cg4HOJt0d0kAoIHflxygTkofu8KBxVjWKqYabzNTV1GRee9SsurKJYtcZH89UNZ
	 ENfi97iOBAt+iAjsp+L2muvIOirrLHIFvFr2dkgqidYOwpuKpIsWhk1sQJs/TEk1EU
	 TlvpQy7gE1eYvvpYcQbiHFksQWKjYpmMRFcH/yNtLFhjtH1bWiD6+gxbVgixJFL+A3
	 sXeJ89DJ0JBf3eDZVlr0Zd8Pr28RRKqqj0CtjMkzpm1UCjffF96S7/o9wFvEG5YUld
	 REBZn8Ci6k6tg==
Message-ID: <sashiko-outbox-276865@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v24 08/11] mfd: p3h2x4x: Add driver for NXP P3H2x4x i3c
 hub and on-die regulator
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lakshay Piplani" <lakshay.piplani@nxp.com>, linux-i3c@lists.infradead.org, mfd@lists.linux.dev
Cc: Frank.Li@kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>, lee@kernel.org
In-Reply-To: <20261218065004.3915317-9-lakshay.piplani@nxp.com>
References: <20261218065004.3915317-1-lakshay.piplani@nxp.com>
 <20261218065004.3915317-9-lakshay.piplani@nxp.com>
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
Date: Fri, 18 Dec 2026 07:03:14 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] mfd: p3h2840: overly broad I3C hub match in p3h2x4x_i3c_ids
- [Medium] mfd: p3h2840: Wildcard p3h2x4x_i2c_id_table entry breaks
  non-OF I2C matching
- [Low] mfd: p3h2840: Generic I3C_MANUF_ID_NXP macro defined in MFD
  device header
--

commit d25230d2ae3e5ed1e65d6b885c3197a8a5fd57f5
Author: Aman Kumar Pandey <aman.kumarpandey@nxp.com>

mfd: p3h2x4x: Add driver for NXP P3H2x4x i3c hub and on-die regulator

This commit adds the core MFD driver for the NXP P3H2x4x family of I3C
hubs over I3C and I2C, reading the target-port count from DEV_CAPAB and
registering the regulator and I3C hub child devices.

> diff --git a/drivers/mfd/p3h2840.c b/drivers/mfd/p3h2840.c
> new file mode 100644
> index 0000000000000..78e2a636b44ca
> --- /dev/null
> +++ b/drivers/mfd/p3h2840.c
> @@ -0,0 +1,148 @@

[ ... ]

> +static const struct i3c_device_id p3h2x4x_i3c_ids[] =3D {
> +	I3C_CLASS(I3C_DCR_HUB, NULL),
> +	{ /* sentinel */ },
> +};
> +MODULE_DEVICE_TABLE(i3c, p3h2x4x_i3c_ids);

[Severity: Medium]
As reported by Lee Jones on v11 [1], is I3C_CLASS(I3C_DCR_HUB, NULL) too
broad for p3h2x4x_i3c_ids[]?

Matching only on the generic hub DCR exports a wildcard modalias
(i3c:dcrC2manuf*part*ext*) and probes this driver on non-NXP hubs.
Returning -ENODEV in p3h2x4x_device_probe_i3c() still incurs probe setup
and becomes -EPROBE_DEFER when fw_devlink_best_effort returns -EAGAIN.

Also, neither p3h2x4x_i3c_ids[] nor p3h2x4x_device_probe_i3c() checks the
part ID, so any other NXP I3C hub with DCR 0xC2 will bind and receive
P3H2x4x-specific register accesses.

Could p3h2x4x_i3c_ids[] use I3C_DEVICE() with NXP's manufacturer ID and
the supported P3H2x4x part IDs instead?

> +
> +static const struct i2c_device_id p3h2x4x_i2c_id_table[] =3D {
> +	{ .name =3D "p3h2x4x" },
> +	{ /* sentinel */ }
> +};
> +MODULE_DEVICE_TABLE(i2c, p3h2x4x_i2c_id_table);

[Severity: Medium]
Will listing only the wildcard name "p3h2x4x" in p3h2x4x_i2c_id_table[]
break non-OF I2C matching and module autoloading for the concrete parts?

When an I2C device is instantiated as p3h2840, p3h2440, p3h2441, or
p3h2841 without an OF node (or with CONFIG_OF disabled), i2c_match_id()
fails to match and i2c_device_uevent() emits MODALIAS=3Di2c:<part_name>,
which does not match the exported i2c:p3h2x4x alias.

Should p3h2x4x_i2c_id_table[] list the four concrete part names instead?

[ ... ]

> diff --git a/include/linux/mfd/p3h2840.h b/include/linux/mfd/p3h2840.h
> new file mode 100644
> index 0000000000000..eb4792de5440e
> --- /dev/null
> +++ b/include/linux/mfd/p3h2840.h
> @@ -0,0 +1,41 @@

[ ... ]

> +#define I3C_MANUF_ID_NXP					0x011b

[Severity: Low]
Should I3C_MANUF_ID_NXP be defined in include/linux/i3c/device.h (or kept
local to drivers/mfd/p3h2840.c with a P3H2X4X_ prefix) instead of this
global MFD header?

Defining a generic I3C_ namespace macro in a device-specific header risks
redefinition warnings if include/linux/i3c/device.h later adds it, and
p3h2x4x_device_probe_i3c() is its only user.

[1] https://lore.kernel.org/r/20260618124805.GJ1672911@google.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218065004.3915=
317-1-lakshay.piplani@nxp.com?part=3D8
