Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943168;
	b=Ws18/7PTfQwl6ujtpx5WcujP0AyN7p2kvwEzDQI9/xYRY9CTTuKCwhKp0HwmDDrSp24R
	 Dv9hmBjGn7A0sPzXmJv+WHirFdPYiojegEpb3VInHUkqcmkqu69531JGzVHbZN0FXZBBR
	 rbuqaVF/qWhkBm5WLnoGNID2KqGM2nNWNeFrpPU1eP/AxUw1ZfpIHNaDG7MCuzEpaxCpH
	 C8qENkdAb0yh0nRD9/YNMJJ53OQkF/pTPa0fHEMIKChaMl0eybF1DMHmZUdR3GcHt3UCb
	 pWhkKciagM6+1gkEr3v+r7vTnnA+OOmVtU70nlW9aM9zcGhAlCwdxKnkFoOV+4YPWDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943168;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4kimT4wBZ2L/cd8YtwrEjwIbNOUOCCSFWNRNPgArtcM=;
	b=DL8ZSkwpfrwIsaphU2lSFqOIfCSZe/8kK8E5IQaumeWhX/a2cH30b/+n8acCDmx7C5R3
	 wn7fe0Nd5cS9bOfv3pBZ/tLepCXpImRIReTscosJNdbXyEKPMPTQ0oVsYXPkymiyAGoER
	 /td2mKEI8KfqUuQAWUDfrN/06gBhrOxfACO5oVQlpCGylR2A12pnuKnVLixunk9J0EkO6
	 HSLTrPmHAbd5hrrCPR3OYt2Di5HSERykZ2xjbT2XrN2BhOP5BGBdW1LPoFSS9lIkT8e7r
	 yFe6U7gZMZ7dYffDhEWul+esso40JY0UKPmvcBUf3LbqVLvGIj1A9psoga/MYmNJ04Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JdnxL245;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FE55606A325
	for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 22:52:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JdnxL245
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B870B1F00A14
	for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 22:52:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796943167;
	bh=4kimT4wBZ2L/cd8YtwrEjwIbNOUOCCSFWNRNPgArtcM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=JdnxL2459eez89g1Bu300uP3mm4KYbaijbI7+BUzA6ooARCF1KhpDFrYawzaJr13+
	 X6MChU/yzDaB9ufD3kqRikNGoW4+BGGd6S+OkPg/3BtslSHiTE7LoxEGyblLK4nQyx
	 SmvFAceCLJVtka8xMNh1/+xOCofZbqDF0ncw2Tk+sHrZhhKizmIvR+zMaZRzRmpsEl
	 2psET3ywPUvZPPYE0skFyFL5AZh2XM1MBjI1moqAlsmPV28l6HM3uWkL/8lhPH7Y8F
	 YyJTFd+i5YdPvhNLjyxaSHMrSL5nvoxib6yNdXP78N0s9pXALx1u6CYpHx6gpqo4ow
	 cktUkOEUyTHPw==
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c3a8c2268eso10993e87.0
        for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 14:52:47 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHqcHqnWl+uoPadMVYa2+2ZsegYJHUYGtrrQojSakuqBz40YBE3z9Sg1a7o89YIxfxfbSc=@lists.linux.dev
X-Gm-Message-State: AB4q+uEb5pPuSMY7rwqpAHYWfY/WxsJo7/cxCAGL8zDTUjUQMmcByTOc
	c/Ym9gzDr01p6l18pg8PHKFP++YWor68R3cPpylNY/iUe/GymCAU3gJYh0oD2ml+O52LI7aYaxJ
	sSbsWnl9cAag50UL1IpEG/vuBs1sqMh8=
X-Received: by 2002:a05:6512:224b:b0:5c3:17b3:3772 with SMTP id
 2adb3069b0e04-5c5055696f7mr144872e87.63.1796943166544; Thu, 10 Dec 2026
 14:52:46 -0800 (PST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261209080629.24676-1-wafgo01@gmail.com> <20261209080629.24676-3-wafgo01@gmail.com>
In-Reply-To: <20261209080629.24676-3-wafgo01@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 23:52:34 +0100
X-Gmail-Original-Message-ID: <CAD++jLkM7FfaDj2SMDYO=_Q2DJBTyhjBmpZ3cVnYwTJtSVJgwA@mail.gmail.com>
X-Gm-Features: Aa3M54oqKC2CWJfs4XwuK0FraitRp3nsQ5x7uxDkHAZopd2juwZBwmq8ldEl9Vo
Message-ID: <CAD++jLkM7FfaDj2SMDYO=_Q2DJBTyhjBmpZ3cVnYwTJtSVJgwA@mail.gmail.com>
Subject: Re: [PATCH v3 2/4] ARM: dts: broadcom: bcm47622: Add TWD and MDIO
To: Wadim Mueller <wafgo01@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, 
	Florian Fainelli <florian.fainelli@broadcom.com>, William Zhang <william.zhang@broadcom.com>, 
	Anand Gore <anand.gore@broadcom.com>, Kursad Oney <kursad.oney@broadcom.com>, 
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Jie Feng <hjf3108@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, 
	Ray Jui <ray.jui@broadcom.com>, Scott Branden <scott.branden@broadcom.com>, 
	Russell King <linux@armlinux.org.uk>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org, 
	mfd@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Wadim,

thanks for your patch!

On Wed, Dec 9, 2026 at 9:06=E2=80=AFAM Wadim Mueller <wafgo01@gmail.com> wr=
ote:

>         axi@81000000 {
>                 compatible =3D "simple-bus";
>                 #address-cells =3D <1>;
> @@ -126,6 +134,19 @@ bus@ff800000 {
>                 #size-cells =3D <1>;
>                 ranges =3D <0 0xff800000 0x800000>;
>
> +               twd: timer-mfd@400 {
> +                       compatible =3D "brcm,bcm47622-twd", "simple-mfd",=
 "syscon";
> +                       reg =3D <0x400 0x100>;
> +                       ranges =3D <0x0 0x400 0x100>;
> +                       #address-cells =3D <1>;
> +                       #size-cells =3D <1>;
> +
> +                       watchdog@80 {
> +                               compatible =3D "brcm,bcm6345-wdt";
> +                               reg =3D <0x80 0xc>;
> +                       };
> +               };

Is the watchdog really inside the timer like that?

Other BCMBCA platforms do this:

                watchdog@480 {
                        compatible =3D "brcm,bcm6345-wdt";
                        reg =3D <0x480 0x10>;
                };

There are indeed a timer at 0x400 as well but no-one
bothered to register it yet.

The Broadcom people should confirm whether the watchdog
and timer are really related or separate units, because if this
is better all other device trees should look like this as well.

Yours,
Linus Walleij
