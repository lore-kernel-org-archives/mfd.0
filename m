Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363927;
	b=c1dMErPoggBaBaBLA5CDjLOT4XJem9crNZWfHYAdc6bYw+JS+jC7+j3zk9TRagRQnve5
	 mnwkQcemwN6CNeSsIxLGUYA/WXPnd1eEL4u1/ATGbs49e1n30i6D9N89YKhFjZ0Bmfgso
	 /6F5XZ7MkQPmecpDgq4XE/ftDlxHoO32a8kxYQvC9GdU8xKRd4F2aiy6/MMZ6OPERxo8n
	 pQemBYDy0ioNPkXIYpiAF5F3k7Ud4u9uBCQSFxsWHNcDzu5TXJwCnn1CDL5FfzNyWQJPv
	 pVRf/ucCeV4CgQ4+QW9d6XzofKPwhOr9+l+hHiTp8XWD3dLOiRX1SSjwsZoPA38hyeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363927;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=xBtkN4lBBaTQy73Ucd08cSU2PcBxvJOjUydQCuhXKas=;
	b=huf9OjypuNQUijV9NMLA7ko8IzeMZTzhP4Do26l+hV+edAI1LGpxshg682Vw32Y6symG
	 9HsKG4N2lFoTHdcwLz5Yzh1wtExIXSd/gLm8dXpYdjoyyeQi/feCuifYUQEpGDNLtrMNj
	 th8IPSif8NxR+sTaIgeSsUcM50LTIZMrxjddV0s023jagm8GP8csFBV1XMMz+ALITDraD
	 wX7Njw9lxU1DYZLMdCajbxGodmX5liIJmVD+1Gjr0ydI5QnbdQwxN64WlbZ5eKrRaQh8G
	 9Tmm5JRIqWF++8DfiV6/HcptnPYJFdA79/PDuZymXvid0+L3TX9ysz823qw59fz5Gmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LcKbH0Hp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C76B606A322;
	Fri,  4 Dec 2026 05:58:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LcKbH0Hp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FB8A1F000C2;
	Fri,  4 Dec 2026 05:58:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796363926;
	bh=xBtkN4lBBaTQy73Ucd08cSU2PcBxvJOjUydQCuhXKas=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LcKbH0HpDULMhOSBgp/4EbeaowgczBgZAUOCCMOCpFfAcCZtjUp6R+l5D7gjgPuEk
	 15eFwrpiDe8lISxS0GyeW9RfOmZwOpEvVwO+DNNOVdp5yjxXWEhbMjAKsIoCgzrLWp
	 M40k/Df9sakI3AUCW4ozJ7+KfTZYO5OabZVEHqbuFG7b1AY8yBtCaJmhHRwVWCthKP
	 VPNJKN3uoWUGZ6DDVBYsekxxNWP1n0Xh69/eXw+PK7yXpYabIYOCmQDPnQVi/fjWdn
	 XXxf9di0okM4A6eUzo7knNHEQQGd9VqlT760WgGj16CNpIH+sOp4R+dymNAeYmdqEw
	 y89dWNtAEN5iA==
Message-ID: <sashiko-outbox-249166@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 4/8] regulator: pm8008: Add mode voting support for
 PM8010
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jishnu Prakash" <jishnu.prakash@oss.qualcomm.com>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261204-pm8010_i2c_support-v6-4-55c4146e1bd4@oss.qualcomm.com>
References: <20261204-pm8010_i2c_support-v6-0-55c4146e1bd4@oss.qualcomm.com>
 <20261204-pm8010_i2c_support-v6-4-55c4146e1bd4@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 05:58:46 +0000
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
- [Low] regulator: pm8008: commit message claims status register not
  used in code
--

commit 38c86ad34b2f2031770605ee797e212b97c702bd
Author: Dhruvin Rajpura <drajpura@qti.qualcomm.com>

regulator: pm8008: Add mode voting support for PM8010

This commit adds set_mode, get_mode, get_optimum_mode, and of_map_mode
support for the PM8010 LDO1 and LDO2 regulators.

> Implement set_mode/get_mode/get_optimum_mode support for PM8010 LDOs
> using the mode control and status registers to allow clients to vote
> for LDO modes.

[Severity: Low]
Does the driver actually use a mode status register?  Both
pm8010_regulator_set_mode() and pm8010_regulator_get_mode() only access
LDO_MODE_CTL1_REG (0x45), and no status register is defined or read.
Should the commit message be updated to mention only the mode control
register?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-pm8010_i2c=
_support-v6-0-55c4146e1bd4@oss.qualcomm.com?part=3D4
