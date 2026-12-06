Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796519428;
	b=gAqHu88G10rgVnpni2+zct3RijZ1OG8NtaiG/vzb/8BjAJcPlsLOw1UwTTPXVvQ/g69e
	 zrii/aDS+sNnYl7kFG+y1KpH03HbQL4K1Ncylme9Zk+b+oLR9vZYfqPzszLvzyPoLsXJ3
	 t4JzJnYSRiSJfDluj5zMNVVbQbuVr5zrG+wNWJCSngLNePdhc2W/30RxPaK1HCA8Cl8f3
	 c1xgwGyH5YHH+qFaRGqQLyHXLFDSAtM0J56VsEV5+tHhi4QRJ5ktw79OSdRj9Nka8O5Og
	 5dFDYms/Mq4I7lTR4uJsnHfc8cR8d3clIQbORsc0fJBskuCPdL6Mu+4XmYeUku5rgJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796519428;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=LD0cwVXcWVroYiwpUM5MRrwUEqQ1XJUgV8+ItLmHrw0=;
	b=jHHDf75JQz0e6N5tfejp0mqrooeYIEJyt9pia/9Q/6B0dM38t4hrpMaF1WAOI5nGZ7wt
	 CD7OfUsKl18oTjztPz8WmYLPmcEnnbFHpI3lHIfVjGEurzFlO3gwhquKi0V1TD8L32L6m
	 iYGxx8PHCQ5Wm353qh2UfDxkD/DXRFb6iMnLQcEdfNpsYFBRXbXZ6/7rI7WfRtxn+SIVV
	 KRvMzDNu768BobbfyAcgkUZHO1/i43WR+u7tXupCdrzXZk3UKeFF/A3ai2I3lricfZv8j
	 LEkLJztoSPXbj08Mipf/WHpqVZDmOMl0FMNs0CQM7PCdKyKIebThRTGY8R05oWVIgwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=opKwEHCy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F1F1606A31F
	for <mfd@lists.linux.dev>; Sun,  6 Dec 2026 01:10:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=opKwEHCy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31A9D1F0093B;
	Sun,  6 Dec 2026 01:10:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796519428;
	bh=LD0cwVXcWVroYiwpUM5MRrwUEqQ1XJUgV8+ItLmHrw0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=opKwEHCy0JiULOeVz70Xy6omc2zRGaiL0PjtfMCecj8Hi2eDS2vaByFKn9/Ke4fQe
	 JWm4Zhsox+ANa/Yf8bWy6jwn/PYAk6aI8pJh7geXDMmMbcCERgiPeykc6SNmKtol7W
	 8Xy6buqbWsMiLgf65c2FeM0BAiKvHVnAXv+QwWi7Fu9dRgNojhVbz5qqm7Ohp+KtwF
	 e+ivF2osoofFg7o9K3sRjDFBdVj5msYEkRUJ7v6Qky3GQl+uY7MxhR5mui564OG5Ln
	 V1rdMY19dvC4HOtCui/a3mKY6q6tZjy7Kd/a3FtmIuBlsfo+Y/Jv1VypH/kboEFnss
	 O6Xg5FIBbxb6Q==
Message-ID: <sashiko-outbox-252022@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] mfd: core: Remove software node after unregistering
 platform device
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cesar Cibrian" <cesarcibrian.ai@gmail.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261206005755.27703-1-cesarcibrian.ai@gmail.com>
References: <20261206005755.27703-1-cesarcibrian.ai@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 01:10:27 +0000
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list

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
> [ ... ]
> shared ACPI primary node with a dangling fn->secondary
> (use-after-free on rebind).
>=20
> Fixes: 42e59982917a ("mfd: core: Add support for software nodes")
> Signed-off-by: Cesar Cibrian <cesarcibrian.ai@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206005755.2770=
3-1-cesarcibrian.ai@gmail.com?part=3D1
