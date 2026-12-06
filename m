Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796591311;
	b=wV1zYuS5Lgtk7wmG9xHMQ7AT+at+marxdc2qb09dO+3qQ5Vd+9+vJB2Nr1urVAyJOudz
	 VOJmeYxxc72+fBtmTohjfbFYekPcsY/P3ilqHpqD19AP1dTU747bJx3tJKu9B1F5o3fiY
	 sRO6OCPZ+wceP5ydDOoEqfbP+6ZSkeoduVqSy4dUjOhgJ2BT5aJgMvezD4EDew5EzbawZ
	 9t3DO64Hq1j33wWQscns2u8CS7g9DA1lROtQ9crqyBOR0AknOjiYnMO0n5s+nskJGBa9u
	 wm9ySeWLenxNXv/dzPNcUmTkMV5+6aq3twXYGG9CEzEQPqLixHRBg2QRWAiLUNNU5Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796591311;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=BghqLpNW4nWZZvxYDZOYxmlY+KZxmGWp5w1wnSh2MMw=;
	b=lXuubj4mjxWJrQTcfpuh9+aNX5xZN+wCFUx7Uv0pQQZD/5Y1AZkSrLi1yWu5EM9n3+i5
	 /D6vsBF0XcOLOCryvsip7Z44hLOkyL2D/Ca64ixbaVrXmUFvq9F9iXmajyh9HsISu4BIM
	 0MYJ6n8gwzA+43iTC9jcUMRD77PfLs9hGkRRFx3avwNCagC2CoQ2tO0VAIbeknW8jd6CY
	 guUOQlB/sENsQSpAauT3wD39sm8AlEkXU2jEs7OSzffxUjWyAMdEtc4xXLQ2UhJu38JF2
	 Z5tuuumbv1SOT46lZWIFvIVTSgcdHUWc3bPjBDTYTsHwglue8CXzu/rm7oI/XAYQAsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XrZZg3Zg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7735606A324
	for <mfd@lists.linux.dev>; Sun,  6 Dec 2026 21:08:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XrZZg3Zg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87F451F00A1E
	for <mfd@lists.linux.dev>; Sun,  6 Dec 2026 21:08:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796591311;
	bh=BghqLpNW4nWZZvxYDZOYxmlY+KZxmGWp5w1wnSh2MMw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=XrZZg3Zghk+wk032ovGtnBu2wLB1s9z+u7LDzs0HzKuXPgS92mpadRImjWnANMaoi
	 gaGfVHuI4W1rQG8+n2y5IhgyDu73yjNWlgz+ck9vXYIyA4Cn+qDYSO43uNcGVXJkY0
	 JsRb0eOJuSRgAuyE9CocBtgQVe1YBg+gFo0idV9EDSKj2PXY10Kvg0KCYcvn+kS56B
	 vxYQ/eEh1IdnIw8kPH67Rar997OSN3T3Eqwhlf4vWXY5Pmj8M03E5gmTv5INc6a07c
	 OOWec1UHR7c4VWBewmZqnfNPsndd/aOwBy+sGktR4WwmC0KfEwRRcUmHFcsQUd1W24
	 DxQGu4bGnnH5g==
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5be3ed646a5so3067431e87.1
        for <mfd@lists.linux.dev>; Sun, 06 Dec 2026 13:08:31 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGCVn3n2uIQhnz1SqoE+EHUPE+Pi9YrBd1V4BLO7xevm5g7LVXl9kqObFw79c27m1SIPdg=@lists.linux.dev
X-Gm-Message-State: AB4q+uG8kbC0aSYpEQYeZTgO8q6px7YuCr5fkRcNBr1iPZQnn8yBXfVR
	efpeuHonoKXT+RfbY6E5WStCplFRMNQAh1BYBfLMjsTXiXzxx8pNV+6amLaSkh3fOEyxupnSiEV
	rfOcxwO9/LzAgxTV/vqMvpIP2uGCSSX0=
X-Received: by 2002:a05:6512:3e1c:b0:5c3:99ae:a5b5 with SMTP id
 2adb3069b0e04-5c399aea81dmr564390e87.17.1796591310328; Sun, 06 Dec 2026
 13:08:30 -0800 (PST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261206193528.136838-1-wafgo01@gmail.com> <20261206193528.136838-3-wafgo01@gmail.com>
In-Reply-To: <20261206193528.136838-3-wafgo01@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Sun, 6 Dec 2026 22:08:18 +0100
X-Gmail-Original-Message-ID: <CAD++jL=SyhddG5aX7J9JmtZsT4VNBGP7tcHYgTEzhAqpwfxxuQ@mail.gmail.com>
X-Gm-Features: Aa3M54ryIqhp8JvwdfQte17KVaYPOh4e8mTfprbDoNj7nQX3yc2tjqEaZXaNjVg
Message-ID: <CAD++jL=SyhddG5aX7J9JmtZsT4VNBGP7tcHYgTEzhAqpwfxxuQ@mail.gmail.com>
Subject: Re: [PATCH v2 2/4] ARM: dts: broadcom: bcm47622: Add TWD, reboot and MDIO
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

On Sun, Dec 6, 2026 at 8:35=E2=80=AFPM Wadim Mueller <wafgo01@gmail.com> wr=
ote:

> Add timer/watchdog block, reboot via its soft reset bit and the MDIO
> controller.
>
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
(...)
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
> +
> +                       reboot {
> +                               compatible =3D "syscon-reboot";
> +                               offset =3D <0x8c>;
> +                               mask =3D <0x1>;
> +                               value =3D <0x1>;
> +                               priority =3D <128>;
> +                       };

Skip this reboot hack, use the patch mentioned:
https://lore.kernel.org/linux-watchdog/20261015-genexis-xg6846-watchdog-res=
et-v1-1-9577d65223d5@kernel.org/

Yours,
Linus Walleij
