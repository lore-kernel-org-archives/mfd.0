Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412464;
	b=AtyxR+S/hb+5E7e4Plv/4HYmw+7L/CFnUcL4ztPr+Urftw6FSw5k+EZSqxfXQk09IIFf
	 PAqtiHzodWI3/VuQ9ferurX/j/vXNDKG4PI8jnjUbwB1NtTRH7THSgEH6L8YImjF0/cXF
	 FOGXgKwQoUdrL+55L+mxfon5GabU8c7FGY0ffNrqrmvt/lg4UsPZOFUg6rQxsaZo3crNl
	 vZ3+IyjDkhslVUQavSzwVb17foRYM1OCbHSx/4Kk+/d5OTf1+TY/nHmVxHEv/kLGyv0c6
	 iNrAiWdWr09sDbuo9GuNZRKAF0zcFdwRxGC6M0xLfq1CX7KJ2GOgCZaBC0MxHVZM0UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412464;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jONNeRFQdZ4LGN5+/CrC9tbG2tN+xscaTd0jyD1wf6I=;
	b=wcfmdcVZ2b9Yo+Hw56+DjFQHt64D+CfiX7DNVWGS/PjKeFlEkhM/09H8BCE5CUFDWsvv
	 dX3w2v9+8iSoCEPKG3F/Z5lJStE6/Dp/YLWvNEOfFbfc6ufmMNNRbmlQ9scw+0dKj277H
	 rD+p0nHlTRU1o76UC/sLRMg4MiPU3QHViEPv3WZgIPpELcs1VzYac4tGzQ0EZnwW0+CuV
	 s0PC/P6Laq+GDSoK0+Foagk9qUNf7VuPLk/oEbjpX/i4H37Tfv9CptW75ijNp2k82BLje
	 XzqOelE7dvvZU/SxW5z+FgspyqeYlMAAs9MjuM/wOrgUTJ3HMK0wA/Za930v0oq9aPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=al81tpMV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19DB3606A320
	for <mfd@lists.linux.dev>; Wed, 16 Dec 2026 09:14:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=al81tpMV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8108D1F01567;
	Wed, 16 Dec 2026 09:14:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797412463;
	bh=jONNeRFQdZ4LGN5+/CrC9tbG2tN+xscaTd0jyD1wf6I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=al81tpMV2+mhVYYO1erZM4A4KZ/WK/WePx8sFjr4L3lcdOk0r2wigKg2CFQXdLFn4
	 qA4yyjmpldNDWRPvicSDR4a1cDRH9x8E6LA7MqUiqyhgybSp2VUT2D/x9vllkC5X+e
	 YjWVd7/7AUirekhWdDFrAnUCM7a1d20exQ6ucxpRyUthnfkUamIC5B9PeIRvzjQ2XW
	 ldmf6DDIiTEPWRAyeBIi14EZoYFej+5qF6Q9gVKla21FsEUbODK/FoijuOsIa58Ysb
	 aHMO6w+nZyqSXXPtErzqcE0TLtbvhn5wxy+GREtMZjjNqvJSWGVRWIrF7dCJ1ADu4J
	 J8eTsrINvRzUQ==
Message-ID: <sashiko-outbox-272631@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mfd: MFD_AAEON_MCU should depend on ARCH_MXC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Geert Uytterhoeven" <geert@kernel.org>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <a7f340c144fedd36e5cc13cf24d7096cc4404b3f.1797412161.git.geert+renesas@glider.be>
References: <a7f340c144fedd36e5cc13cf24d7096cc4404b3f.1797412161.git.geert+renesas@glider.be>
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
Date: Wed, 16 Dec 2026 09:14:23 +0000

> From: Geert Uytterhoeven <geert+renesas@glider.be>
>=20
> The Aaeon SRG-IMX8P onboard microcontroller (MCU) is currently only
> found in i.MX8M-based Standard RISC Gateways.  Hence add a dependency on
> ARCH_MXC, to prevent asking the user about this functionality when
> configuring a kernel without NXP i.MX SoC support.
>=20
> Fixes: 001731afc45c1d8b ("mfd: aaeon: Add SRG-IMX8P MCU driver")
> Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/a7f340c144fedd36e5c=
c13cf24d7096cc4404b3f.1797412161.git.geert+renesas@glider.be?part=3D1
