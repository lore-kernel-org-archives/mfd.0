Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236615;
	b=usHQaFrij3buxDYRJ4PVpgm2p6jnUwMIRyjwZzuoaYPWftzg3ClNoCCvDdqmh83cIx9G
	 GYSX2sksx8Cie8AUXmj9BgSGtRMUoU/DpYYeurmrdI9izPEvaxUJXKaLLlym928snD89E
	 lhRv48tPtJDARBugb3XNFZZGHuhyxNYMPS+C44zgNOjM0fuLYRn9HacZMWuUq1fb5tlJf
	 r78LA/f7tCOKL+u8FxJ/P9gjee/F2cx44sPuDtpM6AC7mQb6gLRDpykusIvOrEd21TRFD
	 7Cmm2GDqoKnKcE+Uf2uKnqtsY0G9CeyHh89k3k4zdrQo4ac0UOgAo+IEZxonX8LBk2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236615;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=MFyXGr7YVxCVq1ByyEjmt1bp/BjvjNnJ7XtPKHen38w=;
	b=0pZy9AcLGQ05b9WuZlllKxUYZRn0BeP6i/kJq0JZfUIhVR/NETzx5v3oO4pKU7Vol2kT
	 JmdQR9eBdq4lsnwrVlpV4LhP+ooNZN8Rn/p2pL3FlMrB93+9YVKQ9W2VVlzUGcMXtU+1Q
	 H9H18eZNV5VM6/Kpha7ky5v3DZhBfGse1pok2NEzVuLVGSoA8uGhRh5lRDXKveQXjApmg
	 YStOv4qXjSxwTFyhkh8rEOk2m/3jzNjtcTs5jetUnzCIITOx332VSSrHgh454bftmPRP4
	 D5PidfbEqTxfCkJBr0nBd4jaoEU/AGJBBkSDfHK/1OtRQYVLcMHOi4Okrwzh76rNIlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="cy8mRPj/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B370606A330
	for <mfd@lists.linux.dev>; Mon, 14 Dec 2026 08:23:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cy8mRPj/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C7BB1F01573
	for <mfd@lists.linux.dev>; Mon, 14 Dec 2026 08:23:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797236615;
	bh=MFyXGr7YVxCVq1ByyEjmt1bp/BjvjNnJ7XtPKHen38w=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=cy8mRPj/HZG/7Ah6/UY5V8e3mTwauwUNjdlY27hhjzIwIICr5oH2ZuRxCbK5JskW+
	 DKIyBtdL0bt6rl0pLV47uGUHeHoUGcYYvhWe4j6zQ2u3AGw0daKAZ4tgTPb19eR4VQ
	 q4n1W0GTNkLQgCbAGUiNB8eEe+O2KaCnbvF7WBTosobTL4rWsQ1pBLl5hNUM6R67i2
	 4I7EQnAYmNSEUTpG5l0gU5Oiq78BnfnlJROQ/GvExNEhf/S8hzSOol5c4dzxSBVFDs
	 3nMANw+496VBUnDE6Dr3GBlJI7RiaK+80RjsHfxfd9h9ZJvwvTIWGcAdX1EG9jT/nP
	 HxlxDIAD4Toyw==
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c39c3bb0d3so1803779e87.2
        for <mfd@lists.linux.dev>; Mon, 14 Dec 2026 00:23:34 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHJSzIYcPrAGzZ4lj65pUHvJX0KJo+O4wLA/1lscydFXHMRbM8C8vGMf0UDV2+vO1PpKT4=@lists.linux.dev
X-Gm-Message-State: AB4q+uH5e3X62F/7UQ0m3dvZLRsiWKokrzyNGAs7IVh0k7lZLFZaZ41w
	1S9WJl3+r1wRxiy54+sVwv/r54sOY7LxZBFBfcSpWtERXJkDjyRMnQECXdL6ObOXnpE9hJoxRr3
	qGH6qAC4UJFYoLzHlHXOOkqfifs6BeBI=
X-Received: by 2002:a05:6512:a83:b0:5c1:a403:618 with SMTP id
 2adb3069b0e04-5c51894f53bmr1107952e87.37.1797236613567; Mon, 14 Dec 2026
 00:23:33 -0800 (PST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261212125311.1494299-1-wafgo01@gmail.com> <20261212125311.1494299-3-wafgo01@gmail.com>
In-Reply-To: <20261212125311.1494299-3-wafgo01@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 14 Dec 2026 09:23:21 +0100
X-Gmail-Original-Message-ID: <CAD++jLnmZ618YBQZJerGGko=awhwc6wafPegUMGVtfxK0zPAxQ@mail.gmail.com>
X-Gm-Features: Aa3M54rlUsisR-61b5BVcl6BvnfFXgIIhYFb7KI1RyOzH-agtLSClmwT721ZSHs
Message-ID: <CAD++jLnmZ618YBQZJerGGko=awhwc6wafPegUMGVtfxK0zPAxQ@mail.gmail.com>
Subject: Re: [PATCH v4 2/3] ARM: dts: broadcom: bcm47622: Add watchdog and MDIO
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

On Sat, Dec 12, 2026 at 1:53=E2=80=AFPM Wadim Mueller <wafgo01@gmail.com> w=
rote:

> Add the watchdog and the MDIO controller. The watchdog is a separate
> block at 0x480, like on the other BCMBCA SoCs. Reboot is done by the
> watchdog.
>
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
