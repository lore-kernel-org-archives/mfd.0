Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807084;
	b=bkfMxol2sywVFcsu+MrMhc44v9Zlm3xxkupZv/6YMN9y7iFzX+DsLvGbmzLX/RbgWKr1
	 HGodmyKrAGYZ/C9W4oJ0cUBFai/JUKshmEuDqtck1vC9L5o09TjFhL0kfwIxVNzz5T7Eh
	 /1QIlqBFiVV1MwOjX8qA1QNh/AdNdUnkMAjIplOZSzt+3BmWRwOOxCzeokh+rgXajWhFR
	 F0M1Db5U9qri8eFvRrJilh5Udchk1t1I+fa9SDVWfAWcXbIVW5jUkOCWWvom6ge6l8z+3
	 CQ/NTQ8q4tAuvz+yoU/RyLG720wDUr04IfPn0U27awZTtxjTs7Gv0k0If2BZ9STXNTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807084;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=t+5qL1NB8VeJGC+Uqew5VO/B36iJ7sL75bNFcK0u66I=;
	b=qGl4D9oaiRuw6283+/8gF5phFBjdyTLrra0PFVOU5wkC7g0EMBtGWjb7VJ6WuRwXa0Yk
	 zhzJKi+rAKn2829++bDHOOFVOfyJOiZNRFOnctOE5GQI8Me3Zo2UOb5GiLibNGA7rEzu/
	 SHmuRdWyUTyXVbBOz1pz8AVIHrWVNx53IqxjAgE01OmRgxc9I1lr9YGIMTQfLfYa6h7zs
	 B9qmLgRFyVkat3Ps5ENWHf7Gj5BZGhTAGOB35V1DZNoyMMa3tsElnuoKApRXqwTU3XZH9
	 zRIBnYy1F47JzGXn74WKOtarNZZhahOlZJXBdOBt/WOmbM+ysfXq5kxLAl9dOFjYZ1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M689SUq7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 017E3606A339;
	Wed,  9 Dec 2026 09:04:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M689SUq7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 891101F0092B;
	Wed,  9 Dec 2026 09:04:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796807083;
	bh=t+5qL1NB8VeJGC+Uqew5VO/B36iJ7sL75bNFcK0u66I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=M689SUq7wT1oAdSPhjpunFrtbHw6ZAhNG3TR8biSUZPWRCqTB6jBF8PyoA/mSJM5d
	 copb3Ln3m8bior1dg7YhSGXu7cowmkC7uyNatMvmCHgRvJfaoVCU9eX++JiacV3cJj
	 5ril/FCuqkUH2zOFnp7tnCnX7yVrLAlZqrFq6dkXYpJrBdQaexfyx+9qyKWXx8PdbA
	 5F+eOFJ1lHCqJwz4MRPC+GZ/TcEowIOzdaW7OSb0pm+BnN5TxiLrJejhzNWgbfFna1
	 JbUjtLFWY9QSIl6zRsVxd7DiBzuGpoBnJSRlar+FjjM4i3H/9nxvIKSfZl4maF7HA6
	 N0bIi+ig/Fe1w==
Message-ID: <sashiko-outbox-258327@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/4] ARM: dts: broadcom: Add ASUS RT-AX56U
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wadim Mueller" <wafgo01@gmail.com>
Cc: devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261209080629.24676-5-wafgo01@gmail.com>
References: <20261209080629.24676-1-wafgo01@gmail.com>
 <20261209080629.24676-5-wafgo01@gmail.com>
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
Date: Wed, 09 Dec 2026 09:04:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ARM: dts: broadcom: reboot hangs with no restart handler on
  RT-AX56U
--

commit 36cdca4e006acc3bd687e8c2464b77c56b6a10b2
Author: Wadim Mueller <wafgo01@gmail.com>

ARM: dts: broadcom: Add ASUS RT-AX56U

This commit adds the initial devicetree for the Broadcom BCM6755-based
ASUS RT-AX56U router and hooks it up in the broadcom Makefile.

> diff --git a/arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts b/arch/=
arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts
> new file mode 100644
> index 0000000000000..23e2788be9395
> --- /dev/null
> +++ b/arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts
> @@ -0,0 +1,143 @@

[ ... ]

> +&{/psci} {
> +	status =3D "disabled";
> +};

[Severity: High]
Does disabling /psci leave this board without any restart handler?

When /psci is disabled, psci_dt_init() skips registering the PSCI restart
handler.  Neither bcm47622.dtsi nor this file defines a syscon-reboot node
for &twd, and bcm7038_wdt_ops in drivers/watchdog/bcm7038_wdt.c has no
.restart callback, so the watchdog does not register one either.

With no handler on restart_handler_list, machine_restart() prints
"Reboot failed -- System halted" and hangs forever, contradicting the
commit message claim that reboot works.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209080629.2467=
6-1-wafgo01@gmail.com?part=3D4
