Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994979;
	b=SdewDOuAl5yRKW1ztsmGfT+fL4lcp4CEnkIBCGumL0lZYZN9edws6SJ7nlN/3j5RdSwZ
	 EW/hSUwjTbkSv/WYT4KT/MJDQ/3e5+mKMcCk07wv20B/qY2p3TdtYPyfeYqDRqpFmnDS3
	 af941SU+B4eh8G8NxyWyvmG0LAIz6+j1JhQAHnZ84Fajht4toSf9Ib1yjlo0p2XjdCwKZ
	 eikLTOtcPWXySM2uXkB2cESiNuzUIqwDW7/r/IT8Ak7pyD6OhUKz7n6JKt1Rw7NHecgl2
	 55bE8IlJ8gfiS0IZxFXt+UpejPwq/UVM8hWmj7O1CPA+sSqTGvmMLGUZr/GWUWsiarw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994979;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=iqcQducD5lnwxJYXS+m1SrPqpC2sNdQXaq6PKmTK3xA=;
	b=M1r8TrZ0qWBZNjUa+YE2+EdtglCohS9Q9UXx8ciDyTevjdrfr2l3v6ctupDeVQxkY8vn
	 rUrvTfc0tTQiC7/Dn7tYv1VnQ1Eh2iXorOlgs9bO1UBNLE4YHzG1iTj4BXJHCIWvL0TnT
	 FHd9DBZq6mxrV3K2Tg0P/B9awKVtgH/2v2MAdVKznpmZNZ4lnFE+D8duWNQGTjuqIhLXR
	 B5kiOiQ8c8jomK7dfXDdnQmYyvLBQF2oZGO6K5pqRZ52fe42s+P8nPIkv5AKOszggUIEP
	 lFspARb1KmWk+oZjscYrXYkzQAllTtsvqAgeS+nNnEz+QuzdqFlC+3hdgLPpv1o49yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gsUIJDZr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60A22606A329
	for <mfd@lists.linux.dev>; Fri, 11 Dec 2026 13:16:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gsUIJDZr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DC851F00A11
	for <mfd@lists.linux.dev>; Fri, 11 Dec 2026 13:16:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796994979;
	bh=iqcQducD5lnwxJYXS+m1SrPqpC2sNdQXaq6PKmTK3xA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=gsUIJDZrH+QOR0UsSbAB6f6IFOtQyM0yCGHYa1ZiIW8MHgFSx6CpXXJBodK7sNBBb
	 fsIy3k+mYxiDksmnj5u+Vp2jKMFhnomF+2b1TGu+oWvNKSIbgHBjgAOrAtjS7YW2OU
	 xe+vDjwMIh+PMuaIZYb2rnqHjvxjKnmqzK2rd1ff8dm6PwVy/yrhJ1AMYJaW7SKaeo
	 6DKDwhF+9lSYxMuxYt4UdLK0Ve/2PsXdcjqCOJ8SdPSgxx92xH1ZI/CK1e/sEAM6tq
	 SyURYLvD3gOx/XBgsm4GRjSeAX97QFlm747y1SE27YiAlkJvA95L8+JPKm6HUOGeYc
	 IMa9xRuBJiJKw==
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c3a2d1c96dso624174e87.2
        for <mfd@lists.linux.dev>; Fri, 11 Dec 2026 05:16:19 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHVsibICPXrpjpP/sNjOklcRyBltq3zHY4Y+T8vqbseNtz0AXbNOZ3SzqGx2aioysl7tUg=@lists.linux.dev
X-Gm-Message-State: AB4q+uH4ejSlbsZyXef1Fmt06KgUGw3k0VJXGFDr7WJHo00MaVV3osVw
	UzPaz8V0pSh879K5ayMrKibGoy7QJj3gbzurWE7ZeE3SpIMocEftTNRHNzrJb1EDuxDwNjT+H2r
	/nR/jjE2KpwbCkbwLaOGseL6a67bl9g8=
X-Received: by 2002:a05:6512:b94:b0:5c3:99f8:fb6d with SMTP id
 2adb3069b0e04-5c50552ac61mr614256e87.22.1796994977707; Fri, 11 Dec 2026
 05:16:17 -0800 (PST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261122-xg6846b-bcmbca-xrdp-reset-v6-0-bf2104a25095@kernel.org>
 <20261211090722.GH49569@kernel.org> <CAPx+jO_QBusehuKJ8WJHxBZwHLW-ev+41SQkUTToF-UsbfTBgQ@mail.gmail.com>
In-Reply-To: <CAPx+jO_QBusehuKJ8WJHxBZwHLW-ev+41SQkUTToF-UsbfTBgQ@mail.gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 14:16:04 +0100
X-Gmail-Original-Message-ID: <CAD++jLkAAPt5Zjc8FjaFrKwVXmo-GfsK_5gJpT0PeUPwMqs5DA@mail.gmail.com>
X-Gm-Features: Aa3M54qLbrNjaDvMPBa0nmDK9QxNSyGb3gx6oOv3nIPKmMgGdqQMVXgKNBSMvVg
Message-ID: <CAD++jLkAAPt5Zjc8FjaFrKwVXmo-GfsK_5gJpT0PeUPwMqs5DA@mail.gmail.com>
Subject: Re: [GIT PULL] Immutable branch between MFD, Clk, HWMON, PM Domain
 and Reset due for the v7.5 merge window
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	William Zhang <william.zhang@broadcom.com>, Anand Gore <anand.gore@broadcom.com>, 
	Kursad Oney <kursad.oney@broadcom.com>, Florian Fainelli <florian.fainelli@broadcom.com>, 
	Rafal Milecki <rafal@milecki.pl>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Guenter Roeck <linux@roeck-us.net>, Philipp Zabel <p.zabel@pengutronix.de>, 
	Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>, Ulf Hansson <ulfh@kernel.org>, 
	Benjamin Larsson <benjamin.larsson@genexis.eu>, mfd@lists.linux.dev, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-clk@vger.kernel.org, linux-hwmon@vger.kernel.org, 
	linux-pm@vger.kernel.org, Brian Masney <masneyb@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 12:29=E2=80=AFPM Ulf Hansson
<ulf.hansson@oss.qualcomm.com> wrote:

> Alright, so it looks like you decided to pick up the bcm pmdomain
> changes as well. I still don't have anything queued for that, so this
> should be fine as is.
>
> Rather than pulling this, I will just defer to queue anything for the
> bcm pmdomain until the next release cycle, to make sure we prevent
> conflicts.

The driver is pretty simplistic so I don't foresee any urgent fixes
for it this year.

Maybe this was the first MFD driver with a power domain cell?

I'm kind of used to Lee's large-ish immutable branches since there
are often GPIO and pin control in the MFDs. If I see conflicts or
new development I just take a deep breath and pull it all in and
put some fixes on top.

The only problem is that all the other commits from that branch
end up in my shortlog in the pull request to Torvalds, but I usually
just write that in my pull request letter and that's fine.

Yours,
Linus Walleij
