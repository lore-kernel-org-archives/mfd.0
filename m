Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366904;
	b=b0w1XubLoKfouNYc5LyFMRxa40U6/Miuc0c2xYeZV3hlYJaNmQI7f3zpi8U6DkN/zbBr
	 k2m8axXCRBPVvz9g9DsoaXXMx0I5l4EmTvYW1uPfTLlMpuFbcDZ6sq0Ls/l6gIu8hB2td
	 mP4UwxzkFRXFGqkYN44i5cBZzXADCYOBXARhFXcNKkDT0Ws1+07AYjnsDgf2o6PYLABPD
	 fUXpoe2jIxR9BwNtmyfAH66sGB+6jgCsfGjcLbedgcQFOxXfUcP1tfP6NQ24O0iacT5lG
	 4F2TDdg7fDh5rWnaoEp0KvpdHUVPYaJp2cu+h367G5HIAsmaN1tYZpbBvMu8g6RpeEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366904;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0E0AO2+QhT3CzU/p9yUgCfpUDAw+jFHEmIEKnfOWMpo=;
	b=msCc7l/MOY+pFKQzMa3ZROJRH6mkxFQv90WpedRs6FM9O/Xpp7qjqNhOinWMfV/y16Me
	 j+SWZFB+Tbnc90EIdBskHZVCTWoHWBcHShth0nxpj1XBSwzi9VCMr2iMoWN6ynd6yJa8T
	 L3Wg16SgLdnrvFCW2PS+KHG2m8l7Kx2fYU8T5lvjZZApdpCUwV7sV1uqZsySqFQq0L504
	 /fE41aszcKQjsZExj7BNxm0LRLKBTHK/Rt5vjXv0MXRNtn++ZyG8McmWUWb5eym2twqHx
	 9G6mcUudkAnjThdTwTpYbkDaLiVCmsVlhHa9qitA9ZXwRYVfrHNvJbUm5r6ZXibBE1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=crkUfzbH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF9AC606A33F
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 20:35:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=crkUfzbH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 282051F00936;
	Tue, 15 Dec 2026 20:35:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797366904;
	bh=0E0AO2+QhT3CzU/p9yUgCfpUDAw+jFHEmIEKnfOWMpo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=crkUfzbHMaDDJeVKKzejKfqas/aw2pZD8N+jlgqQkCvviwlsiuVYxwZgq3IKJvOli
	 HM3ghDjkR/aiv6++1/n2t2cIXoqnloiC1U/KImvOPYOJ1jx7iFMVYR0GRCTsKy/OsW
	 AbndlP2AM2x3c2HKIhPmD3boI8VHcz1AJAfsS8uq9D9Pmt8SdzcfeCRdVUkFWB8OaY
	 VNF6bxu5qpVgYJF0TWL9TNsQJPuFgVCkh0y+UOEy7wvolzmwhusKY0roo7ySjIrFPh
	 5jSWCYaKC3XMuNwjTfMz1ycDz3tCnyKrD7nPSc73Eg6AuPuXccMtbe/Kwpn6avMpWl
	 0JGSFIvt5n+8w==
Message-ID: <sashiko-outbox-271441@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] mfd: core: Remove software node after unregistering
 platform device
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cesar Cibrian" <cesarcibrian.ai@gmail.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261215202713.162354-1-cesarcibrian.ai@gmail.com>
References: <20261215202713.162354-1-cesarcibrian.ai@gmail.com>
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
Date: Tue, 15 Dec 2026 20:35:02 +0000

> mfd_add_device() attaches cell->swnode before calling
> platform_device_add(), but mfd_remove_devices_fn() calls
> device_remove_software_node() before platform_device_unregister().
>=20
> If the child driver propagates dev_fwnode() to a sub-device (for
> example, i2c-designware sharing its fwnode with the i2c_adapter
> device on Intel LPSS), removing the software node first clears
> fwnode->secondary while the sub-device is still registered. When
> platform_device_unregister() subsequently tears down the child,
> software_node_notify_remove() sees dev_to_swnode() =3D=3D NULL on the
> sub-device and skips cleanup, leaking a swnode reference and
> leaving a stale sysfs symlink that triggers a warning on rebind:
>=20
> sysfs: cannot create duplicate filename '/kernel/software_nodes/node0/i2c=
-0'
>=20
> Move device_remove_software_node() after platform_device_unregister()
> so the secondary software node link stays intact until the child
> driver and any sub-devices have been torn down, while still detaching
> cell->swnode synchronously before mfd_remove_devices() returns rather
> than deferring to platform_device_release().
>=20
> With DEV_FLAG_SWNODE_ADDED, set_primary_fwnode(dev, NULL) called from
> acpi_unbind_one() moves the secondary node attached by this device
> onto dev->fwnode and clears the shared fn->secondary, so the
> subsequent device_remove_software_node() drops the reference taken in
> mfd_add_device(). Without ACPI, dev->fwnode is not detached on unbind,
> so device_remove_software_node() clears the secondary node directly.
>=20
> Fixes: 42e59982917a ("mfd: core: Add support for software nodes")
> Signed-off-by: Cesar Cibrian <cesarcibrian.ai@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215202713.1623=
54-1-cesarcibrian.ai@gmail.com?part=3D1
