Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798913358;
	b=OS0M9jA6RVtjEhmNMTQ9Qjdg3ptbDxm0BhdcaBZ538x0IzbDr3MZKWd4n2+eKVe5ccNn
	 dUYNSsNOQIzAwemNYr3EstFm9yFoyktVwqadA9SaK7br8obJqhgmLWoK2v0rZIhGmkzPb
	 ZWLY+6DYbOae0DL/Zsy/sa87043V/6zoCdoJcJLZ5upAlVVFdyI+xC+JwG0KuWY7XDCCa
	 bQP5FRxJ6XXuSGFV6r8rxaZg1LD2WnAhuoYOBd9V/W/KjWSfl79q8rMOzrYOzvjh9QSBz
	 GV1LZotMnPSFvakh2WD+qeC+ryqbdtVc5ay+y2GuRcxLiCztCMu4QTLPXC7CPZfHt4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798913358;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=TR8qtFbCFPqjzps3Usm2qNhWalkXMoiOF7NPESCgJTk=;
	b=mf2QSqiM1tQGbFk4B00lLq8MWwu6wYUUtyLjdSCyNeGcIIPWla5ORY/w1o5DseW1G3z1
	 o9dcc96k1qpRPUkGAhPWuprlFnX2GP1qq/rDhP/ogZURMf1jZ4PHcHY5CWKulXfUiKUDB
	 F++NXk4R6gJVLPKkuEwk15pfu2K01Zjy1AtzLqX//sBb/kwT8I5lmrHdsdvPs+6sMlYRU
	 K0rpfgddswfLkGf0u5YVVIPGwSOQHvXeR0uo54whcCZ2Kn8GopiQ3wd5NcJbHOW0xrOPU
	 zWVsjRX0sjkbIpJe0bX00Um8cMAxOij5XlReALA80b9Xw5iTwZucOjSzedrC35s/wAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QCuIjOwC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E0D4606A685
	for <mfd@lists.linux.dev>; Sat,  2 Jan 2027 18:09:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QCuIjOwC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF1161F00A00
	for <mfd@lists.linux.dev>; Sat,  2 Jan 2027 18:09:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798913357;
	bh=TR8qtFbCFPqjzps3Usm2qNhWalkXMoiOF7NPESCgJTk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=QCuIjOwC8moqvWAd/4NVShGJqwhjocyHld9DU7v0a3Li/5D0l/7a4K7472NyVQBad
	 EsZvXgV3GWWytlJmhUgUp668KhEYhGaGUi1TlGf1ol6vj20A+sguhJckasVcIIjFIv
	 iXG9Z2JrJFl5jydgssdrBqnz1xwD3xQyTGMPazYd35NGS4VqsKJvAmjSX9vQtYT0fe
	 fom9gA1TBMHoEXUbRo+eTXrYIcj/+sts3yw7zbk3rtPr6e+ioImExcuFO3PaP53i/G
	 AAxJ1/c9fC4cUo38QmrDidDVO4xmesjYTAYy5iLeAIlUQE3EJ6H/mKZDUQMfM/kRJy
	 puuibZPxvRJcw==
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3c344338b16so90147521fa.0
        for <mfd@lists.linux.dev>; Sat, 02 Jan 2027 10:09:17 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGJP80ekQjcTsJGMdC75ZteGSOA9gPv91SecR7XffDBlqXgB7M3Ktzf9TFWxBOe4Q1a4WM=@lists.linux.dev
X-Gm-Message-State: AB4q+uEofjwB/ATAM/0ny8qtKt4BR2WYmj/H2VjOgqZiNV7dJI0BN4Zm
	pXGgAFnRXRK/k/+GtcsWCk7DocC4r5TCjK7I05Wfzh2xnNncX680zxhWgHm0AK010Yttz0sBQvk
	DAhpg6aGEOXZfyC8U7Yg/Om9rsc8tSXQ=
X-Received: by 2002:a05:651c:305a:b0:3cc:c3e5:6c3c with SMTP id
 38308e7fff4ca-3ccc3f4b731mr25405641fa.7.1798913356660; Sat, 02 Jan 2027
 10:09:16 -0800 (PST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20270102140417.1204477-1-hjf3108@gmail.com> <20270102140417.1204477-5-hjf3108@gmail.com>
In-Reply-To: <20270102140417.1204477-5-hjf3108@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 2 Jan 2027 19:09:03 +0100
X-Gmail-Original-Message-ID: <CAD++jLmGVynzbOqPPR+L-YPs0zwnUPV3PKgckYVCy98q_TiWfw@mail.gmail.com>
X-Gm-Features: Aa3M54oIyLoQteb4T5fzRNkor6euuFhdStxKsvjnKfpUS_2qDDXfiUipQ_aDpj0
Message-ID: <CAD++jLmGVynzbOqPPR+L-YPs0zwnUPV3PKgckYVCy98q_TiWfw@mail.gmail.com>
Subject: Re: [PATCH v2 4/7] reset: bcmbca-pmb: Add BCM47622 support
To: Ho Jie Feng <hjf3108@gmail.com>
Cc: Lee Jones <lee@kernel.org>, Florian Fainelli <florian.fainelli@broadcom.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	William Zhang <william.zhang@broadcom.com>, Anand Gore <anand.gore@broadcom.com>, 
	Kursad Oney <kursad.oney@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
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

> Add the PVTMON acquisition reset of the BCM47622.
>
> Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

> +static const struct bcmbca_pmb_reset_group bcm47622_pmb_reset_groups[] =
=3D {
> +       [BCM47622_RESET_PVTMON] =3D {
> +               .name =3D "PVTMON",
> +               .blocks =3D &bcm47622_pvtmon_reset,
> +               .num_blocks =3D 1,
> +               .assert_hold_us =3D 1000,
> +       },
> +};

Only this?

Actually I added the reset driver pretty much only to get the XRDP ethernet
going but your SoC may be different and use a different Ethernet altogether=
.

Yours,
Linus Walleij
