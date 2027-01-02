Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798913500;
	b=m5bBdeCKxJwe1f+J5UW2lKvwNwyxcL2LRmAqJQijlPZpb/4Owgvp6pDbpcTThEWYa8ok
	 bUFYtqwCTzdcoSSw5mSt3lsXT60id9garIoGKRQqMZUTVsXbLJX9EajxHu0TNS2+YlBbv
	 i8YRUNNuk63NuaVnwVffvIJdUfVKbaXWRXjijVNZGhAgoRNilEitLfdDnW+2PjX8Ji3X6
	 6nR4bkjOE0IrlbE1heVCFEFbmlABklnHw3+NeIGOTgoCLi9lBbDXORuGjAZgMmOBCFcm9
	 eiGO75aTX+FbI4qMyK3/432dXXhliT6nBJkd/c6iOBfB+bFOpZ57ZrXytvKCYL8hAUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798913500;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OtNm3zegW1dAQQB3K/7oTLPO9rw9ZEIYQ4jzGngh1ak=;
	b=FQoY5ZRWDXosQ3bTsyC6We4S4zu4pS7yRYx5OlgKRQhdkcj79LyxgPLZfmVYE7A8h7nC
	 KcfVkT3Ecb+JMA1hj8S8lgbbajpqOLKzi2W6s5I4Cn7Hj951X4TszOuv/7Jj/E3qqP3+7
	 CgNl3PRSwcdoirt/rbf/edBxjgOckeCSZUU9dMpngPzpzFRjoofUfnI3aO92ZTt25xKn6
	 gnvWGMkB3ogRF5b/jO6MkVQQYXm/Vqejq2eZb4oujF3RNuQDL3H5TBjU0/g7+ylLOYpId
	 fJywe+7s9qSQm7FeP/OnRWnMN59AaP9t/NUkYlyJU70UeNPqnd9UDD0aPMxXVKuFVBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RD+TZLy5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B724E606A68D
	for <mfd@lists.linux.dev>; Sat,  2 Jan 2027 18:11:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RD+TZLy5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B6751F00A00
	for <mfd@lists.linux.dev>; Sat,  2 Jan 2027 18:11:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798913500;
	bh=OtNm3zegW1dAQQB3K/7oTLPO9rw9ZEIYQ4jzGngh1ak=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=RD+TZLy5AoPF2g8FRLE+oN2+hEZV1Vb1mFUL9XwNqzUPnaUi5uBH+CMu5z/IEeSBC
	 ucvm1ouOjLEauCdESuyGLpVDNvYDRhjK+u85XggiHpmnDIP6PCRHlc2yqFyyXyXR5a
	 zq5+I826mjD0L1DtiJ0fCS1g19c45xTekVmUL3vnrQJj9ISisX4/DVV/1hYzWSutAj
	 6LZMFnLHJt44qIqGzi+fnyQ4gtDyIidXT6p17MJc0dOzZGyg74uqoZENRyHoGTU7Tt
	 QF5Lt5Mj7RbFrritcdiJWdqly+dCyil/p4HpIyvA3ARWrqBCEfwahhQ2W8qTHoFS3o
	 yDaaN99iNHeFA==
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c5c37147b6so6737888e87.2
        for <mfd@lists.linux.dev>; Sat, 02 Jan 2027 10:11:40 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF4/UIfYsFO0PUkDXrfRKOnQ9PWZgbTtk/4+pIuB+I2bpiy25C5UY6GZHaeQM0morOb5cQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uE461qHDiOnL0zr6z4GJxb6ByZB6ORPiOAkePoT62a+bkn+hgmV
	rUx56kJtG8a7iizpzHq01klHOpE1eIaJTUIjxSHs+YJoCkE8rDNp0ggBwylq18S1FmHgDFf1gNR
	mJnLCoyj2tvgRJQfBYzdBjmQt+OKwEKk=
X-Received: by 2002:a05:6512:3056:b0:5c5:80b8:cf24 with SMTP id
 2adb3069b0e04-5c5a3d2f9cdmr6730077e87.44.1798913499176; Sat, 02 Jan 2027
 10:11:39 -0800 (PST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20270102140417.1204477-1-hjf3108@gmail.com> <20270102140417.1204477-7-hjf3108@gmail.com>
In-Reply-To: <20270102140417.1204477-7-hjf3108@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 2 Jan 2027 19:11:27 +0100
X-Gmail-Original-Message-ID: <CAD++jLnhRcXQO6AnkgU3WLCSX4ZbVYYTH-BCGx09NEDFuyoz2w@mail.gmail.com>
X-Gm-Features: Aa3M54ojGDNU_Rax4_uSlAE7y3ayWqhmMH4VlIa1jvu8ApGCxw-XkqerMT13opU
Message-ID: <CAD++jLnhRcXQO6AnkgU3WLCSX4ZbVYYTH-BCGx09NEDFuyoz2w@mail.gmail.com>
Subject: Re: [PATCH v2 6/7] hwmon: (bcm_pmb_pvtmon) Add BCM47622 support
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

On Sat, Jan 2, 2027 at 3:06=E2=80=AFPM Ho Jie Feng <hjf3108@gmail.com> wrot=
e:

> Move the bus and device numbers to match data and
> add BCM47622 specific data.
>
> Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
