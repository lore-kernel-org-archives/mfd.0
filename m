Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796586871;
	b=enN44+q/EJ4oeoAsogVCUcMEX+0LkdP4ji6OMjFJBvq8gM3epYCZTM8DxwVvYuFNh/Ow
	 q+yvlP5xZNJFA+yJBIyE33G8vvE6stDak4nxJJo8waDnE1K7C5EJtLXTbsqYJEMt3gKvB
	 J1Qjm6YJuD+pcxLULdS14fr4g4FmWbk/d1wlx2NSR0jLLtJnqyXhpKBGaNRSgKDePnK6R
	 ANVRVlcf6LlRXHMzZXiDPXGWI96NlEZ1vuWf6emB3aMJ/05S4jOraNEGRyg0f7wQ+L6q8
	 xBehqy0T4uB2x7GUDw5SJgf4TDEPOv3NCRwWIl5W5GvjKkX7bXVoRisBNRr5+O4VWnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796586871;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=V5Y4xxnKa9br5p7whhYmx3NF71GO0wJ9HH40djbY02Q=;
	b=gM4c5NgeGfSCbHn9ndIRlRu1DZccC7rpctxpF83yrxANOnVGXTq6wyOmZbTk0RSyye0/
	 w/WP3eKuHtILBxESBrUz8yEMdIyRtta0JSQsFFDGmw4y8iDQ0kqXNr8q35L25JHo7wr/O
	 jIQQ4QV60eqW0KowjlO9+//asp6/CtHk2GvVxTm92YsoBVfvoU5Bg0sqJJ3ORpQn1v+bq
	 FLha614dc1tqRQA+5xps4ssKySlp0nA4Hx93L3DiPHoIAGmA1qbqWSWI8DmEjjMWQFyZg
	 oAzhm5KgEJWh+FktE/HMViKfNye0MZoe2Q2TjU5kOa+jGgU5tofW1o4BdndIwqwm8uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RpoJJ7di;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12C35606A31F;
	Sun,  6 Dec 2026 19:54:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RpoJJ7di
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91B8B1F00A07;
	Sun,  6 Dec 2026 19:54:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796586870;
	bh=V5Y4xxnKa9br5p7whhYmx3NF71GO0wJ9HH40djbY02Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RpoJJ7di4K+slOAovpmlTX/uJJtfWu1o7Z3313RD5ERoeyc4IuJB4pvLFs6XUflnB
	 yKKcnSb9qySaXVImiqgSUb/deggOOqCH6j0eUXWzJX3DpulIFMj5me72Yx8taJ2+00
	 lbjchpUYzFZAWI/p81IqCfmtJJ1wN6agKH5s5kYYz0G7nkSeQA/SoDOrrOuWH+AcwY
	 fLeDoZ2n9Q4xPawt3Uyl0ZFDCDfxNUld3m96skP430+lj+XO4j6EEjkF/wx37O0+jf
	 CdM1Mn7o+S7zFw5F4tvyvxA7m+uQcq/ZwQBTmmhgr3aBn/SODEXMUGyutysOyYxUzZ
	 MbwKkTA/A3oZw==
Message-ID: <sashiko-outbox-252821@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/4] ARM: dts: broadcom: Add ASUS RT-AX56U
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wadim Mueller" <wafgo01@gmail.com>
Cc: devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261206193528.136838-5-wafgo01@gmail.com>
References: <20261206193528.136838-1-wafgo01@gmail.com>
 <20261206193528.136838-5-wafgo01@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 19:54:30 +0000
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
- [Medium] ARM: dts: broadcom: missing reserved-memory for CFE stub on
  RT-AX56U
--

commit ed32c99875c0db09253c8838f134f0e36d97a8fa
Author: Wadim Mueller <wafgo01@gmail.com>

ARM: dts: broadcom: Add ASUS RT-AX56U

This commit adds a devicetree for the ASUS RT-AX56U board (BCM6755)
using brcm,bca-smp for secondary CPU bring-up under CFE, and registers
it in the Broadcom ARM Makefile.

> diff --git a/arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts b/arch/=
arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts
> new file mode 100644
> index 0000000000000..cad20ec1bf5b8
> --- /dev/null
> +++ b/arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts
> @@ -0,0 +1,132 @@

[ ... ]

> +	memory@0 {
> +		device_type =3D "memory";
> +		reg =3D <0x0 0x20000000>;
> +	};
> +};
> +
> +&{/psci} {
> +	status =3D "disabled";
> +};
> +
> +&CA7_0 {
> +	enable-method =3D "brcm,bca-smp";
> +};
> +
> +&CA7_1 {
> +	enable-method =3D "brcm,bca-smp";
> +	cpu-release-addr =3D <0xff800568>;
> +};
> +
> +&CA7_2 {
> +	enable-method =3D "brcm,bca-smp";
> +	cpu-release-addr =3D <0xff800568>;
> +};
> +
> +&CA7_3 {
> +	enable-method =3D "brcm,bca-smp";
> +	cpu-release-addr =3D <0xff800568>;
> +};

[Severity: Medium]
Does this board need a reserved-memory node at 0x0 to protect CFE's
secondary-CPU wakeup stub?

arm_mm_memblock_reserve() only reserves swapper_pg_dir (0x4000..0x8000
non-LPAE), leaving physical 0x00000000..0x00003fff free in memblock.
Before smp_init() wakes CA7_1..CA7_3, memblock_free_all() ->
__free_pages_prepare() zeroes those pages under init_on_free=3D1.

If stock BCM6755 CFE places its secondary-CPU holding pen at physical
0x0 without injecting an FDT reservation, overwriting that region
corrupts the stub and hangs or crashes secondary CPU bring-up.

The other BCMBCA CFE board using brcm,bca-smp and mailbox 0xff800568
(bcm6846-genexis-xg6846b.dts) reserves 0x00000000..0x00008000 without
no-map; see 21f853182146 ("ARM: dts: broadcom: Use CFE CPU bring-up on
the XG6846B").

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206193528.1368=
38-1-wafgo01@gmail.com?part=3D4
