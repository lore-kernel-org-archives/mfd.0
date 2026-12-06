Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796590986;
	b=bzd4BbtQpwpEZvK4vtkYkx3CdSePj98v2RZqQyzP0buumI7HGBlQ8B7vn6zqc62ENBTu
	 VUtssX4NSezOBcpO8xCLtQDOLwt2xU3T3YIdzpEa8z4jfnC8oz+bI/bKIwMn4MQfALMRV
	 bEjVR5lW0BvejyBHnbPa+FMYXGOrC0KH+buvaOLb/ljmfbmMN9aucf6R03Bv9u5lwk536
	 n5dKPVenO8ENNIXuOCHwSo5QPnYtaIfsphX7ChUVlxjFVJleckGBZX0pLhuUCg40GjVXm
	 7v/28iPM6Iq+PUQ2QSjc1EVekIFszrRJKV28M63+z8omGw2xz+fvn02wbtOL2mOWy4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796590986;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=QMkd2Btx4ue+A2cNPgAtBxDSxsKrI5IxxfdWSw+fpAM=;
	b=v2kNw9yNXwsu2JVXU01qE5V0LrUK2q5163m3nx97j+vZIwiXNXQLD0ig9E78SOBL9LVt
	 Miv0HbTTYKT/7kKiOH4DNTXWqAE9vL71kqt3yY2IzSa6tAXGaRyrdM2VbOTvnk34UPevK
	 UC/w22OvEXaM1RaDgp7s9v9BnHvZR6QTAR4VVYALf7Z3MyqsYO82eTV5QBSFhXixts+SA
	 WbXz7eJ0Pr8RqaYXB21dw0RcbZtjjMPUKfw7LvqSaionkdv0FzxaB8eMORXBIzujRET1X
	 9hSKLNXu/X+Kzj9pfe4E6tw7kz6+4XThADBsMO/xyA9YaTTMKga4JYYpJbAA5xiLTvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fS2BMr3n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58643606A322
	for <mfd@lists.linux.dev>; Sun,  6 Dec 2026 21:03:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fS2BMr3n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5EC71F00A1A
	for <mfd@lists.linux.dev>; Sun,  6 Dec 2026 21:03:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796590985;
	bh=QMkd2Btx4ue+A2cNPgAtBxDSxsKrI5IxxfdWSw+fpAM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=fS2BMr3n+42Ky/Gr/soUH9AEhBR2Qc7C3LBMsmffcnJ+g0xnRMgpK+SnWLw4yIqLO
	 Ftz6NLgZWPdYh/S+7w/sVjvuresUgMi/IrNMveJKy4OOhA4B7NHc/O4yNlW89sJ7yh
	 bH5S7cAU5O0pDGDD/fEGnK0sQjFNdSvKdg82Uhuf26+7Fqnq/c+Ux6pd+x1SsWeqUN
	 2ir7iGL6XKtytbldS4kxLe+CAdecTFMvnDFunN9o93Z0MwjFVO2FpkRV0paCjb94VK
	 1Q5ocT9htsPm7ETSXIn5XO22/SniHtM9bl0xAwQ/DYEzmCRO2X6DXbiW1w4ARwiL2+
	 BakuHhXekofvg==
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c39c3bb0d3so310377e87.2
        for <mfd@lists.linux.dev>; Sun, 06 Dec 2026 13:03:05 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGb9MbeHB9yTaBNLr3MClWTWD/G7mPJJ+2E1otUx8I4oEwlwpyvMwm1a3482Yz9ZFWxWf0=@lists.linux.dev
X-Gm-Message-State: AB4q+uFVbWkfAy+h9ULZqrJ9G2dLWYpmEd2fS7pMdBC2btte2W9fWV8A
	/gbI8jIBtr/qrTepLkbkzqG/QYX7rNGkFSKGGhzdz2scLlMVDdeU+HwJt69fz17Ft769D5VOswH
	qZiRq5NrV88ud/AIucAeGU3inLkL9YMo=
X-Received: by 2002:a05:6512:3e1c:b0:5c3:5bd9:4b70 with SMTP id
 2adb3069b0e04-5c3861a0274mr2008002e87.62.1796590984553; Sun, 06 Dec 2026
 13:03:04 -0800 (PST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261206193528.136838-1-wafgo01@gmail.com> <20261206193528.136838-2-wafgo01@gmail.com>
In-Reply-To: <20261206193528.136838-2-wafgo01@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Sun, 6 Dec 2026 22:02:52 +0100
X-Gmail-Original-Message-ID: <CAD++jLmh_8hYnM+3xvJ4_4ee-Ga8SkuT9S7OYb5tHvEE_R2fkw@mail.gmail.com>
X-Gm-Features: Aa3M54r-PENbrp4vfo-VmUiM4UJbZETRNLviTDwEy4MYcVCi-px_5utThD4MJes
Message-ID: <CAD++jLmh_8hYnM+3xvJ4_4ee-Ga8SkuT9S7OYb5tHvEE_R2fkw@mail.gmail.com>
Subject: Re: [PATCH v2 1/4] dt-bindings: mfd: brcm,twd: Add BCM47622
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

On Sun, Dec 6, 2026 at 8:35=E2=80=AFPM Wadim Mueller <wafgo01@gmail.com> wr=
ote:

> BCM47622 has the same timer/watchdog block as BCM4908 but a larger
> register window (0x100 instead of 0x4c), so it cannot fall back to
> brcm,bcm4908-twd.
>
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>

Looks reasonable to me!
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
