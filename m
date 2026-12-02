Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204930;
	b=d7/c6mAPEG3n31M8ZwI8LxMHlmTltWGLeJ/kxEGwtn4GtgJUFvs7CO3Yk/Nncd0r6+oI
	 8RBGNdj276X9TK4L7IC2W5ElTNdc4SB/RA6UaCUnNPl6KwSjDwvO8gkOEYuNFJPPdxfYe
	 CBqamd2BFhkZZUXw1g9V1ubiGFy7+hwY1bfvnqNWMy3EJq+9lAU7UeR72MOcdBrjxa0NP
	 0fLr7TvcIPl9ZqqW++EFQR7+ZTR4eEn7UwSf8jQh+ll3+Csia/4ill0ibi4DreZSfpQMj
	 R0TFNwXoTUVOXkwb8CuMUFZV+j8r09g5zwM2qKpHwjGxCM9spMSHHGU4eC32UWIAzeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204930;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=t/lIAe1v89AjPxId6XusV2rxulXAKIoe9U7GpmBVipM=;
	b=lWOlKptdqQh+DLC/LAOl28H0ZlB/9QWNk3nmRAgdV9ASvu6fj2obgGEfYvZjNc42hGrk
	 Dfke9W6Px8qUxwp5OQW4VgxDRWGDDrqhwuIUjmmtAaOscb6DDU4Oeq11pPfJg5tfEdQgC
	 8wbd+hGRm5+1NeFRmP0lvdDizzG9mnc7UfeuxWKm3CYzYwou9lFhK8sbf8+27bQVOGm7e
	 bClrrxMtncpO/3yuPuMSMiGHuMDxAmAGimQKzO8fbaIgCaX3tf8Pjo7l9hsQUidKs/xyU
	 9B6/1MFG4t1cF6BnMJdx7RiFVVuM2ChjZqj3R+PbYYetkt+9j6vB+6U9uJODvTjb23w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="e1+ANCL/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D47B0606A31A
	for <mfd@lists.linux.dev>; Wed,  2 Dec 2026 09:48:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e1+ANCL/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51EB61F00893;
	Wed,  2 Dec 2026 09:48:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796204930;
	bh=t/lIAe1v89AjPxId6XusV2rxulXAKIoe9U7GpmBVipM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=e1+ANCL/XGPUTWwnlXS1g9XgBDvjL3SdE/fpylEQVNLaoL5ES/56ldSPXuWOuInf5
	 iMlZNutZ5X/kjknlMjrW+B2bGPacTVOG6cgOWhhYAgaZYNYOVCxgAvm6jQ/VlokTNQ
	 eA2TiTGfP5GYyisqZUBCKkP1KMmIRGquVC1n5TQBSzu+ihBP0prZ/YEcX3h1vLcIvS
	 1tYlXXfqETkVFyg4AFaYxgwg/CfDM2u8I5ADGozhVEsa3943mFtBEEYKW2DV78nT/Z
	 tY0Y54x2/RAyr8VlugA7LHIOmnqIbNO/91z+YUBNvCtU9Lr2IQ7tz2/TjWx5qaRooM
	 Td7+wX7RrLlag==
Message-ID: <sashiko-outbox-245359@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] i2c: add subsys_i2c_driver() macro
Reply-To: sashiko-reviews@lists.linux.dev
To: "Peng Fan" <peng.fan@linux.dev>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261202-add-i2c-subsys-mfd-v2-1-56f2cb2ac752@nxp.com>
References: <20261202-add-i2c-subsys-mfd-v2-1-56f2cb2ac752@nxp.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 09:48:49 +0000
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list

> From: Peng Fan <peng.fan@nxp.com>
>=20
> Add subsys_i2c_driver() so that I2C drivers registered at the
> subsys_initcall() level can avoid the open-coded init/exit boilerplate.
> It replaces subsys_initcall() plus module_exit() and is a parallel of
> module_i2c_driver() with the init call promoted to subsys_initcall() when
> built in.
>=20
> Signed-off-by: Peng Fan <peng.fan@nxp.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202-add-i2c-su=
bsys-mfd-v2-1-56f2cb2ac752@nxp.com?part=3D1
