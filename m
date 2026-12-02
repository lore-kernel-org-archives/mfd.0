Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796227315;
	b=nrKDYm3LO8/J8WgCep8bFHtcOfS7Y/BjrS3GgVIzmLZuCs2HZDRUIwzwHhMCK8ulnM6B
	 iFFz7QYW0qGKN+SPYI2bdsdhQrh7mZIivlaWQNJ6O7XCqRGJcYRm7+JrltyrYRgfkfV+D
	 rtbLVKcY+/GDdw4l5ZrRIveU1KSXZZZA2El7PLxpb8F9QILblY0+aPWTd874wpRgIGFKs
	 p98AkqCuWsLBQC5YwKclIRGhoIHEOYz/RtcQ39XF/klf1DmW4UlSGK9xdcpZGDIngkv0g
	 uKOs15Vg4CyF2MBCaOjwmv7Cxynw4pIMCRpsJVJJi+fJhAvw6iuZ/Q0dn25eSQ6ynDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227315;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=3OvPEfzaXUefkwPwVgoIjOjiH0vZ+Cq6UmgkUCTXGkw=;
	b=qVXhcS82AegptdVj8OO87CfB18Yybf4wci7LlmOITs2TU9MrUWf6jTFQdAWkM3nGNDIU
	 Dti2Wb5LDRC9xqJWjaLRtUcZ23A0ZBeet8q1oYwSmkWND9C/2qsjZcYNxprVVrbLUCWro
	 4DGgYD9Qnm8U6f5yIdmEq8nvmoMJKkcKSzTNyaLw0uVSmJwTmwAoWSOGzxeVmwgRTPikr
	 Jt7qA9klXnLZFZniAuIy/KG8uIjqyMdi8WdFbe5xCtfctijZJmtCbNsrNol/MZjbpqpeW
	 rs1bWKbC9EXlHzK3h2ejNOENAQMVJUrzfqfxlAyktOXHD3wD3jyAX4MkrwZKhcJfHiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dzld9k8M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA2CB606A31A
	for <mfd@lists.linux.dev>; Wed,  2 Dec 2026 16:01:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dzld9k8M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64CB01F000C1;
	Wed,  2 Dec 2026 16:01:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796227314;
	bh=3OvPEfzaXUefkwPwVgoIjOjiH0vZ+Cq6UmgkUCTXGkw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dzld9k8MYuhRo2ZvjQuRwpo1pbPOTYC+4s3is690jaE6RJ3dyItRevrZt/qtowTMH
	 PTLVzwotyvZ+r1muhZU9qeorNtUVpmtaBMHbU7Bm75bpdCsRydsAZMgaiCIkHm6oDs
	 Hwph2Xn1z1lwF5vm+CBpt3cOuchNVk5OCexw/JAM9RqM/iwRwMTLbwGCzqewhLEoT7
	 twR8AMRIZpBjbuXMZnPka9zgEDJPItF0WqFWiqcwCxCgGxWjACTCNr9zwPyWeaWqb/
	 kWoCOvaX0Vw3YQuc6SQMr9BtmGs9oK8RLL9VSR+wbeWMUzUinBYpY+0WE8ioY5kcKJ
	 UhuB8zjZTCDlw==
Message-ID: <sashiko-outbox-246185@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] mfd: tc3589x: Fix resource leaks on probe failure
 and unbind
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wanhui Fu" <fuwh1120@163.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261202155548.241950-1-fuwh1120@163.com>
References: <20261202155548.241950-1-fuwh1120@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 16:01:53 +0000
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list

> tc3589x_irq_init() creates an IRQ domain that is never removed on
> subsequent probe failures or driver unbind. The parent IRQ is also
> left registered if child device registration fails or the driver is
> unbound. IRQ mappings created for the MFD children must be disposed
> of before removing the domain.
>=20
> Register a cleanup action with devm_add_action_or_reset() immediately
> after creating the IRQ domain. Use devm_request_threaded_irq() for
> the parent IRQ and devm_mfd_add_devices() for the child devices.
>=20
> This ensures that devres unregisters the child devices and frees the
> parent IRQ before disposing of the IRQ mappings and removing the
> domain.
>=20
> Fixes: 09c730a488c3 ("input/tc3589x: add tc3589x keypad support")
> Fixes: 15e27b108824 ("mfd: Provide the tc3589x with its own IRQ domain")
> Fixes: 1383e00f79a7 ("mfd: tc3589x: Use devm_*() functions")
> Link: https://lore.kernel.org/all/tencent_B020C4282210FCEB4C140D22B8A5E7C=
4C307@qq.com/
> Link: https://lore.kernel.org/all/20260921104730.354304-1-lgs201920130244=
@gmail.com/
> Signed-off-by: Wanhui Fu <fuwh1120@163.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202155548.2419=
50-1-fuwh1120@163.com?part=3D1
