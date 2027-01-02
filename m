Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798913447;
	b=cOCe1U8f/qvq6/qPx7QdYh72enVZrWZ/NuorpFEhjcBOQZq7pSihjp61Jm+oW9sCOWNg
	 Gac2yYfAwxoThSFayi/AK1MAoFVk82SCwR11uRTSP7g2NcS6axnuLDYT8TKKZvcZmuh4X
	 +ZGT/xgfbmdQ7PHX8Pxb9WVDiynEKjZBodwudHxTSY0IYhag3Cv2ECxPPJKokOljrtfIl
	 8WO82b3pGnWEdN8mmoX9VYnzpSulbd0c9wAYL9ngLM7tMdVz7xrRX+ra9bFJJY6YP9vzb
	 y0nK/UvSo6jMboZwV4+UfI8vl+Wl6ywbsXGKMBozG/EOJt+ZJA6M3/vD+/nhrtZuBFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798913447;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=lT5g7XOtFK/0mMBRTcsEG9lPvb/B8gyGMl/Xz0lUDkg=;
	b=5A2/PvAsIWHZhDEoMFDVSB8ya1ns6InN0aEm+i2Azcxwp4UXmQxKZvnBfoMbMqzQAsZR
	 n8pgozNsXAY6yjn1dkBPl9ynNNs3HkustS+zBUtA3szgGJG8W/6VAZ1oOrfB5MpNwiYzQ
	 ZzgfbCh/9YJdA+Iv1+mTqK6CJA9CwYiIQyZs4Pt9CXLbB98dnjJ/UFB0dN59/pK5u6DbI
	 u15wA2C7VmdxIUwAn9OEiiFEql9MGXPAbWlJNK7F/GDscJTvljkGIAmBUlw618TaN3tYg
	 zNQNppP8/QJv4tS1D6CtKLL5vQH0SoPnNUYBYjEzfxr5cFQl+6OlIKKnvX25IyL22Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KhfFUdlZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE0A1606A684
	for <mfd@lists.linux.dev>; Sat,  2 Jan 2027 18:10:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KhfFUdlZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B4771F000EB
	for <mfd@lists.linux.dev>; Sat,  2 Jan 2027 18:10:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798913447;
	bh=lT5g7XOtFK/0mMBRTcsEG9lPvb/B8gyGMl/Xz0lUDkg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=KhfFUdlZtZZ1SmcMyuMonYnT16ABi9MAgzCQEChx8tMUweBNgrUXv7smmHyjPy82k
	 H+bxuEUxzht1nuXD5fx7jStliHVWoaytbYwJ8O4s0lr34CLUvUeaMQMeLgiAri3KI6
	 5y55pRYKrpxIV8ilHdhq7oF1f4CTVA2widxxOkMpN8J5JelW0vrxUgUFMbBquITS34
	 ywFLLb0zLUzg1VK79MlVRc3ZCy5KZW5aeOJqIQ5VIPuqwdvWN7rWemteHpBszP6U4O
	 Bp2V3lsm4BPg+h0ggq3kZRSSEi+1F5RVs2CJ3sRC4Uv2RMDaPq0kduYgpP6wssqsFa
	 I7orfimMoGFJQ==
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c5c0260906so6769314e87.0
        for <mfd@lists.linux.dev>; Sat, 02 Jan 2027 10:10:47 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHqoMDBG8W3ou6M3B3x87ZBT5+EwYvEWa1JUyI9cnkM2yQM8WzuZaMGWypc1dNF+ZwIKQg=@lists.linux.dev
X-Gm-Message-State: AB4q+uFCPcNLc9K2/wT8kUS/Fb3/uzh5BbsBKj1+3AgFlK3xd1XOFY1a
	stmz87WzmlJJOn7KpgXLuCy7MfKg5qTL8KNRpG7r3UhO0vIAzAsjDAfy2Nr5/W23JgZI+36i0N3
	fhpl5Go7u4H3RUQWBwYjX4b8qn7lJUmE=
X-Received: by 2002:a05:6512:12ca:b0:5c5:6ee9:286a with SMTP id
 2adb3069b0e04-5c5a3d09c59mr7598000e87.36.1798913446390; Sat, 02 Jan 2027
 10:10:46 -0800 (PST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20270102140417.1204477-1-hjf3108@gmail.com> <20270102140417.1204477-6-hjf3108@gmail.com>
In-Reply-To: <20270102140417.1204477-6-hjf3108@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 2 Jan 2027 19:10:33 +0100
X-Gmail-Original-Message-ID: <CAD++jL=MUSczcLA+4VOo-uQAhhgx1xNxhcJ76ZJk-TDwsWCJLw@mail.gmail.com>
X-Gm-Features: Aa3M54ovuCSJToVwWVvQvpEKrQe8B8CCvSTgXe3KszdRGWK4tBpDdXK-lAWMz2Y
Message-ID: <CAD++jL=MUSczcLA+4VOo-uQAhhgx1xNxhcJ76ZJk-TDwsWCJLw@mail.gmail.com>
Subject: Re: [PATCH v2 5/7] clk: bcm: bcmbca-pmb: Add BCM47622 support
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

> Move the clock table to match data and add BCM47622 specific data.
>
> Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
