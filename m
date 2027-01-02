Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798913126;
	b=SsGwkQ8LNUrJPtyv5Q5IJJKXqJz+ZJnPBmMwW9OOuf0DZzBaAcZT8zAZaBdt1MyPSO7y
	 I/PI7Qz7kI+JDmyD7Sav+yJeqgj5aiB2H3ejeX3jWkwdw5g4Da3S8jPU6lh1/cosAS/J5
	 JsrUzlcDIdL2bIcphtcGnlYPkDAUPBBUgebqmjVM63IunnJhoiMUgAPKCFeP7hDcGRM9J
	 wTdhc6R/n/Rm2Ypn2dZ27gDLhAzTEYLnWaegxq29ZjB9c8rwge1S2qlu7br4pRIIfvMdF
	 aiCTZaYvgmjWqipE2zwi6/urZt48pUgm1VwTYuvWWn91eetgtQ+Fta1hfJQemfM/Crw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798913126;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UPKMtY2soONwADbhvDFc29mnRU4C9TxwVK8BpBz8uyY=;
	b=utMBYDyN6zOp9ln71zsTZACxoXIvsndBzOlmqTYub9SIjxKoy3dlwRh8z2yWoGZmWl0z
	 NT6lEGw+iwrwmNe5woyaqLLnrndYwD/I6UW7943zbTJVI5CglpXlyWyvmjvy8yWAIURBr
	 jJFLFnl8GK1KlimLrKPioGjRKdjldgChCexYWjr/za3j3M1qlS1FklkyHTQpIivsBSTmU
	 A7xD2Ex/9rKE6W6Cabw15YiSyLco5XFEo4O0EAgb+UP6j7nrGH3bHvJ2HiQ4xre0abD68
	 C7DwwV9Rx9cQpE8LrPvuirx/TtMgG3Z+hrQtLxMKLpLkUoicLA59URtdQFLTakoC9Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SkX3xApQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1442606A31F
	for <mfd@lists.linux.dev>; Sat,  2 Jan 2027 18:05:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SkX3xApQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BD731F000D8
	for <mfd@lists.linux.dev>; Sat,  2 Jan 2027 18:05:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798913125;
	bh=UPKMtY2soONwADbhvDFc29mnRU4C9TxwVK8BpBz8uyY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=SkX3xApQVHwD4g9pVJADaZrBgX1HSqB3mO55GQGJZV+pmQ38vRBfYO4DvZiNvO696
	 /COz0+7vzUPvewMe4S80hB5Quj7bt2+mS0rwf0ph1IM0nh+Vp9td9C2R8SgPNPDExM
	 7lY95ZBbnW68B0wU/T9cN6+Z6itR+QLOTTLZvCoWwQ8LOUW7Zd9GdPTDRMYC05QZYP
	 T3/zwHTdprjpM2Pj/DUiocTWtJff00DpSjM2TmNuouAw+EjBpq8tazeBnhlZTOPtFg
	 r5AUI59a1Oa8gunimBwmR5ZWt9yfftK/6bcQrinhGd/jSOrs1Cb52lwkA3DVxhiIKn
	 gKpWCwr2PwG3A==
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3c3a4fd22deso74949141fa.3
        for <mfd@lists.linux.dev>; Sat, 02 Jan 2027 10:05:25 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGPOMMFNeu2QmQXfWBZEmclXVSHQB+sr49h4dcUtyrFcCwdi0kk2FjC1F5xtv5dYYq+xKY=@lists.linux.dev
X-Gm-Message-State: AB4q+uEwewl5uxFlvRqEyVHbJG95P1n7BWP9tqd1jm+tYIY8g1HiFJeW
	oZKlEdvbRiX2TAutPeaSmjlofpu1PYXXKc1GiWYVu0bL9U1eHfl+k/Kt9yW5UYkekdvsnyJFCit
	kLJ9siW1246BEawyIyoGfQIBpzWCShIw=
X-Received: by 2002:a05:651c:a1a6:b0:3cb:81c1:4f55 with SMTP id
 38308e7fff4ca-3cb81c17741mr39629721fa.13.1798913124249; Sat, 02 Jan 2027
 10:05:24 -0800 (PST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20270102140417.1204477-1-hjf3108@gmail.com> <20270102140417.1204477-2-hjf3108@gmail.com>
In-Reply-To: <20270102140417.1204477-2-hjf3108@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 2 Jan 2027 19:05:10 +0100
X-Gmail-Original-Message-ID: <CAD++jL=Ewd5pK0wP3uSo+8Epzfh9+Zm1TycCEm2vU47hkaHLew@mail.gmail.com>
X-Gm-Features: Aa3M54oqOiFjWUYaWoK6j9rxZ38dGEXd-ymxTDKR4IKbxXuteolkvJCE9pqV4Uc
Message-ID: <CAD++jL=Ewd5pK0wP3uSo+8Epzfh9+Zm1TycCEm2vU47hkaHLew@mail.gmail.com>
Subject: Re: [PATCH v2 1/7] dt-bindings: mfd: brcm,bcm6846-pmc: Add BCM47622
To: Ho Jie Feng <hjf3108@gmail.com>
Cc: Lee Jones <lee@kernel.org>, "Rob Herring (Arm)" <robh@kernel.org>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, William Zhang <william.zhang@broadcom.com>, 
	Anand Gore <anand.gore@broadcom.com>, Kursad Oney <kursad.oney@broadcom.com>, 
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Guenter Roeck <linux@roeck-us.net>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Ulf Hansson <ulfh@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, mfd@lists.linux.dev, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-hwmon@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Jan 2, 2027 at 3:05=E2=80=AFPM Ho Jie Feng <hjf3108@gmail.com> wrot=
e:

> The BCM47622 has the same PMC3 Power Management Bus as the BCM6846.
>
> Add its compatibles, and BCM47622 specific data.
>
> Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
> Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
