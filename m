Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796163880;
	b=rV/k2arKyUpymgUAkg2nC1Iwfxz7ut5DxhRrRikozXiraXI7Guf1NDykhz24OXRRKzTG
	 5LrA8Pt1LDp4FVI+CB6g/CKIlz/u3OpPt/J688e/4A51PbzELElIOXNnlETjKXT3huVf8
	 bnk3xgOryMK3Vi1kKYrWZB5Y34zpxLNhcW0+FvYUlGm8DMJo3pIMYoLxGARwlHk7AosZa
	 ZxZCT0fxj+hS+mdEBqvK7qlrSOYPMsSI1tmvg+WFhVjiB3iNu/x3VthCt0bJxNAwy3MJs
	 tO6481Zac3W+pHjl+Wr9LX+0YuMNLQ5YSpgwzIehxTaDyfIAmJgG7VG8kOUH7X2ZyFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796163880;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=n7bSo3gX6IXKvF8gMghHLn/DlY0Ld/anC9YVjjwYGUE=;
	b=1ui7nUKtmI9UyhOjQBX3Ihu2AHj2R/1W1tZQnyeTB7Tcz6yv1ZMTHpEhHFJ681byx9mq
	 Ht3Fu7CJTICTJh3Lg6jeVaFCjebvgKuI2fidTR9OfTyxrCmg/lHon5IxBqvl1TL5p4oXm
	 qzYEc8cznw1G4ppz/YQ/ptHytvecXirET0Q/vvh8AOmlxyL1XfRONZUQxcKelgDA4/WMo
	 sQIxCBnShwadEsPd0QlsoDSCiijoK8y0U21ou+cWAVRQEcdum0yYXHTKscD2AnVm//QEf
	 UU7JEGMwXFYRFzqkK8oNK+VQPWko28wru/0PtKnD16dJgrghUhsZbucpYL+GRXay5ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AY116eSm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA809606A325
	for <mfd@lists.linux.dev>; Tue,  1 Dec 2026 22:24:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AY116eSm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCF9B1F0092F
	for <mfd@lists.linux.dev>; Tue,  1 Dec 2026 22:24:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796163879;
	bh=n7bSo3gX6IXKvF8gMghHLn/DlY0Ld/anC9YVjjwYGUE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=AY116eSm58sK3r31PfqNXObphJagSfk6z73gwD0W+rDWmTEognDRK2Stz8YZEMYfT
	 FqgiDnEJ6b8Eo/mli12EUkNsPEPvSCqpt/PeSLi0hS0iqXOE7QDWeAGyzajwckzolB
	 Cg4LaGzQWHWTWDkT2FuUjr33Uj/ln+MKyyBqBkckbXMhXx5l4JipZbTjelZmOBcbTE
	 zL6lceRgkOmOR/FwIpIPDCKCzFEasfGdAExfKTZMniqqL7c5x/xm8KkblVopphxy6+
	 QUCVGA6CZoqOKHwwjYAHmyrqoYXnv3cOCe0is5uS9Zdy4fJwH8f6GqFg5oYolah0pl
	 v7gdE8dvMGlTg==
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c26207ee6eso6607886e87.0
        for <mfd@lists.linux.dev>; Tue, 01 Dec 2026 14:24:39 -0800 (PST)
X-Gm-Message-State: APuU4Z8l9nsoBl553of5Qa0Hk4sqK5jxDuKlDXjvngZzAObRHbARzV2R
	HE/F+6ckbt3IY2GyFTomjQj3Zusm412GSh4JfG5TmCE4htSBewpWHh8pqjxCsynWyT9kjOQtXGQ
	m5RLGc+Emp/gtnHPBelw8Vk1fQhtP7Rk=
X-Received: by 2002:a05:6512:1322:b0:5bf:d063:619 with SMTP id
 2adb3069b0e04-5c1bc800ae5mr12099697e87.28.1796163878531; Tue, 01 Dec 2026
 14:24:38 -0800 (PST)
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
In-Reply-To: <20261122-xg6846b-bcmbca-xrdp-reset-v6-0-bf2104a25095@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 23:24:25 +0100
X-Gmail-Original-Message-ID: <CAD++jL=x6expey+mOKbrx-SwX4sR7i5KmFHajgtLSjQGnaExUQ@mail.gmail.com>
X-Gm-Features: Aa3M54qBpoL6n1tgnpNQoH87XU3HOQUmV_8zUJoSWiyu7QuCz1qADuypEyraWpw
Message-ID: <CAD++jL=x6expey+mOKbrx-SwX4sR7i5KmFHajgtLSjQGnaExUQ@mail.gmail.com>
Subject: Re: [PATCH v6 0/6] BCMBCA PMB power, clock, reset and hardware
 monitoring support
To: Linus Walleij <linusw@kernel.org>, Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	William Zhang <william.zhang@broadcom.com>, Anand Gore <anand.gore@broadcom.com>, 
	Kursad Oney <kursad.oney@broadcom.com>, Florian Fainelli <florian.fainelli@broadcom.com>, 
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Guenter Roeck <linux@roeck-us.net>, Philipp Zabel <p.zabel@pengutronix.de>, 
	Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>, Ulf Hansson <ulfh@kernel.org>, 
	Benjamin Larsson <benjamin.larsson@genexis.eu>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org, 
	linux-hwmon@vger.kernel.org, linux-pm@vger.kernel.org, 
	Brian Masney <masneyb@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Lee,

On Sun, Nov 22, 2026 at 9:32=E2=80=AFPM Linus Walleij <linusw@kernel.org> w=
rote:


> MERGE STRATEGY:
>
> Through an MFD immutable branch once everyone ACKs the subdrivers,
> it will take time I guess. Queue the bindings and drivers in MFD.

I think we have ACKs on all patches with Ulfs coming in, and
just a non-issue Sashiko rambling on patch 1, so I think this
is good to go, if you agree.

Yours,
Linus Walleij
