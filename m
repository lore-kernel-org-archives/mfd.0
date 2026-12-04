Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397956;
	b=y/fn73EZaRuQuTleFjwah1nqk2VlCS0kXUPnNmAdGmFUrj2mQME4kpE7OA/TxbrlvSpc
	 WmBFoTknWaQ9bo/OJsaya8TniZ8gaw7IFb38/5Kwxj+degcdOnejAYabwdid0rO3td91L
	 C0a85axWiFcz02rVeImSEySLyWDXjFplSS5PqUgZy7+wHtYSInU2lJ1FUe/D4eEsXNd7I
	 taW+UtUwbW9ja6EOlMnMB7sGWDVwG3fdQsLCwf600iME/o9Jv1TIpefuUMgePZsjDa/1R
	 NhWhFCTmnqzGcURXH72XQPiaVXenhZKy1Pl9Z440FMrT7mjOGuXw8z4rpqEueLnHdyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397956;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=FncdVnN5duiOjeUcZSN3aEop7Akd41XdWPo8aCJ15Q8=;
	b=T73j8jiG+r1dmoAoXYX7SfrgoJ1DoNUQnnnmPwIaTyroFNgackyTUoBKQJ48F6exuNkg
	 +kkiuriz1FmLyi/Bx69gYf4KMM66FZF8IKmh4LYzk79xlM0Wn+op2MVv/7b6cQQSKr+Ub
	 eiSRVcJq6epI+KSmwcEyJAPWIX5swztqQ4XQLsJHOTJ/nvxw1PIFhVdbzyk1K6OG9C/Pm
	 kOCMUQXAlrp2C0qJ7tLV3xv+t5GtonD/7XCYCWJP/bAombjtDiKa/UFJWlen1PrPpBCgF
	 PCd4mp/iyuqE9j7ChAtar5+ubdAewIG6972d6werasSK0S1yQB/vSzq/Zo+yiFmA4XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I+YDDUsR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3F26606A32C;
	Fri,  4 Dec 2026 15:25:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I+YDDUsR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 435C91F000CE;
	Fri,  4 Dec 2026 15:25:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796397956;
	bh=FncdVnN5duiOjeUcZSN3aEop7Akd41XdWPo8aCJ15Q8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I+YDDUsRofDF3Bem8uGxiSI0UUx8DuYQ9wVjfWHccGVGNhrSTloO4f+/Noq1wj2+7
	 RBS6zcMMElHAmpIwycRqmStWDeLELxgKcBMhZYyq+f/MxoJ8FpRVkA18bIAOdA6Nps
	 OFn/bU96JGvkO4aXIjZAfn25kkWBpzwlD7qRYaZXoe9uOyjyNi/DFBI2tjMm1SixCr
	 /w11fNQY9i79C7GuuggmcpVOdomNJLVhKgxRRItUsQ/OwK5M+emqmS8ABGEzH5vo/M
	 Psv9ZVM2jO5OFWMJX45C6QD1Be7vmG0WnVes+AxdqS8et2ZEmVMz2SFK+f0bBuShvf
	 TNpIYBbawz6+w==
Message-ID: <sashiko-outbox-250098@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 6/6] ARM: dts: broadcom: Add ASUS RT-AX56U
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wadim Mueller" <wafgo01@gmail.com>
Cc: devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261204151052.393800-7-wafgo01@gmail.com>
References: <20261204151052.393800-1-wafgo01@gmail.com>
 <20261204151052.393800-7-wafgo01@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 15:25:55 +0000
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ARM: dts: broadcom: hardcoded unit MAC address in RT-AX56U
  sysport0
- [Medium] ARM: bcm: platsmp-bcmbca built without CONFIG_SMP guard
- [Low] ARM: dts: broadcom: out-of-order bcm6755-asus-rt-ax56u.dtb in
  Makefile
--

commit 38342c49f98df9059411c981ef7adb44ecad8aff
Author: Wadim Mueller <wafgo01@gmail.com>

ARM: dts: broadcom: Add ASUS RT-AX56U

This commit adds the devicetree for the ASUS RT-AX56U (BCM6755) router,
enabling serial, secondary CPUs via brcm,bca-smp, the WAN port on
sysport0, and read-only NAND partitions.

> diff --git a/arch/arm/boot/dts/broadcom/Makefile b/arch/arm/boot/dts/broa=
dcom/Makefile
> index 2552e11b5e312..c41ea0b501525 100644
> --- a/arch/arm/boot/dts/broadcom/Makefile
> +++ b/arch/arm/boot/dts/broadcom/Makefile
> @@ -40,6 +40,7 @@ dtb-$(CONFIG_ARCH_BCM2835) +=3D \
>  dtb-$(CONFIG_ARCH_BCMBCA) +=3D \
>  	bcm6846-genexis-xg6846b.dtb \
>  	bcm947622.dtb \
> +	bcm6755-asus-rt-ax56u.dtb \
>  	bcm963138.dtb \
>  	bcm963138dvt.dtb \
>  	bcm963148.dtb \

[Severity: Low]
Should bcm6755-asus-rt-ax56u.dtb be placed before
bcm6846-genexis-xg6846b.dtb to keep dtb-$(CONFIG_ARCH_BCMBCA) sorted
alphabetically?

> diff --git a/arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts b/arch/=
arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts
> new file mode 100644
> index 0000000000000..999270e941778
> --- /dev/null
> +++ b/arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts

[ ... ]

> +&CA7_1 {
> +	enable-method =3D "brcm,bca-smp";
> +};

[Severity: Medium]
Does the brcm,bca-smp support added earlier in this series in commit
"ARM: bcm: Add brcm,bca-smp enable-method" break uniprocessor builds
when CONFIG_ARCH_BCMBCA_CORTEXA7=3Dy and CONFIG_SMP=3Dn?

Neither ARCH_BCMBCA nor ARCH_BCMBCA_CORTEXA7 depends on or selects SMP,
and arch/arm/mach-bcm/Makefile builds platsmp-bcmbca.o and
headsmp-bcmbca.o unconditionally under CONFIG_ARCH_BCMBCA_CORTEXA7:

arch/arm/mach-bcm/Makefile:
	obj-$(CONFIG_SMP)		+=3D bcm63xx_smp.o bcm63xx_pmb.o
	obj-$(CONFIG_ARCH_BCMBCA_CORTEXA7)	+=3D platsmp-bcmbca.o headsmp-bcmbca.o

With CONFIG_SMP=3Dn, platsmp-bcmbca.c fails to compile without
struct smp_operations and CPU_METHOD_OF_DECLARE, and headsmp-bcmbca.S
fails to link against secondary_startup.  Gating these objects on both
CONFIG_ARCH_BCMBCA_CORTEXA7 and CONFIG_SMP avoids the build failure.

[ ... ]

> +/* WAN, internal GPHY */
> +&sysport0 {
> +	phy-handle =3D <&wan_phy>;
> +	phy-mode =3D "internal";
> +	local-mac-address =3D [7c 10 c9 e2 3a b0];
> +	status =3D "okay";
> +};

[Severity: Medium]
Should local-mac-address be removed from sysport0 instead of hardcoding
a single unit's factory MAC address?

7c:10:c9:e2:3a:b0 is a globally unique unicast address, so every
RT-AX56U booting this DTB will use the same WAN MAC address, causing
L2 collisions when two units share a segment.  of_get_mac_address()
accepts it directly, bypassing bcmbca_sysport_probe()'s random fallback.

Dropping local-mac-address lets bcmbca_sysport_probe() fall back to
eth_hw_addr_random(), or an nvmem-cells reference can read the
per-board address from flash.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204151052.3938=
00-1-wafgo01@gmail.com?part=3D6
