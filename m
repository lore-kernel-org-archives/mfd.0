Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798913222;
	b=eWK+3Lxuty6DlBz8VQUZB+WsT+UMrpZ9DEa03fAnWqo7J4baEVVigwWu1tX6H0Au2KoX
	 d8x4+Yrfe4JCO+iok4/dexY4jGdLjBwqSG/TYjjm1ukQ7XpPGTuZgHSwdAClZtpQOKp81
	 xj0/Hwy2Ae1gAtvb4IzQvDiw2muLZpD/3nmsb2396qoh1xbGlnVQyxQOdhSw6mKvd7H2z
	 QAJYCyx69aqG36hXBVdylO83fOoC/FV6BqqtBS1srUCyXtT6wMMdEZBEFZpqRkRWTbV3r
	 xkgc1dLBF6xu0zZwbfH7S86XgrENBKdJ0Vxr1ekih0CgFktP/C7vFecdhKEQKpkJWVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798913222;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OXARXSPbmamGyGVTc4BlkJ8m4HEuVT6Ef0G3rEya5mQ=;
	b=jB+DQ7Q6VmKa0H6bkCEgXlant+WwPZsAzrF20hP8zYHRb2+YjJWLIIz2QM+JOEQxGnLe
	 takaW8eMvfkUlVPTETKofFrtpX849aLfVwgi6DyGPe9FwCGKcz+baMff/A4in9pzsw9ck
	 96nuGBB+5kiO/bEKMAMN7rBTClt1QNi8iATy8v3NtcdYVOlkfcfVf89zx9mb8kyVcm8XW
	 gMLoIVPeSj3cq2BOaFpGcGQZ6usE+nVxsC2ioQRW8/gutqj03OmdlUIa3YurMZ2aQLugB
	 9s1X1kbH3XVYkjrkGbra2ac4jR8ahwb7dHlbnQE3Y1Yoj/QLWeGSGsEn732XRBa4Wpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bWyTtFF9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC421606A68B
	for <mfd@lists.linux.dev>; Sat,  2 Jan 2027 18:07:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bWyTtFF9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5146D1F00A3D
	for <mfd@lists.linux.dev>; Sat,  2 Jan 2027 18:07:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798913222;
	bh=OXARXSPbmamGyGVTc4BlkJ8m4HEuVT6Ef0G3rEya5mQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=bWyTtFF9ufOXT0CuZiKDVOTUocp828RJawYub1OgovO9n2GIxwYRmw/EaD4iQX09L
	 CsE3Ll+DZHneJnHODhFdp9zOncRjdyROgRwtzomAvfy6oSxYpqJPBG62ZT37YcYUGW
	 meCDdcEkLYodb2VGRLkfkB/m6SczVeLzznkBsZPCPSCMXP5s2tRVvRndMOViEC14M2
	 4CXMTiMsrRz6JP3UO3d/92WVncVle/bYx+KDemvhTDp0VhLdlNeYaitKfm7kkteJWK
	 naAZXRnN2hWw8aYM2KLEYylSaG42fUqRgz+l1ZsUIkWu1zfS6hcS3B+wZu3Lx85lGR
	 Y7pQ7UFKPDF+Q==
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c5af9ba17bso7182574e87.0
        for <mfd@lists.linux.dev>; Sat, 02 Jan 2027 10:07:02 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE8blIKwrLGNljriVhYBDBnwvbiHBQT9uNpXsQ72cZ8ufz69y/Rm8qWNdSBKF6HOCnb3X4=@lists.linux.dev
X-Gm-Message-State: AB4q+uEferC2XVGQXOg7vBu787ANMMMKtkdiOx8BdLq6MuKynqGdehTV
	1Wo0K0DmFJ2XjAaIVU4l9axC3S9suVdgzQpM5mXVyJknlt7Z4J8+IQ6IETlXuP1Hpgv29HKNbDw
	a8UshEn66fvCLIJ1G70ABkRMT/2i6LB4=
X-Received: by 2002:a05:6512:131e:b0:5c5:de31:4363 with SMTP id
 2adb3069b0e04-5c5de314c07mr5056355e87.21.1798913221025; Sat, 02 Jan 2027
 10:07:01 -0800 (PST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20270102140417.1204477-1-hjf3108@gmail.com> <20270102140417.1204477-4-hjf3108@gmail.com>
In-Reply-To: <20270102140417.1204477-4-hjf3108@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 2 Jan 2027 19:06:48 +0100
X-Gmail-Original-Message-ID: <CAD++jLkWf-k3injVyDVwp6zUkkbG4zAXXxuoyeo5igXnOL2Rfg@mail.gmail.com>
X-Gm-Features: Aa3M54rO9Sa_IIDJsAieTnZ1DWVca_MG9atMyQ1R3gRwO8mEzwOd-lcLDj0-_1I
Message-ID: <CAD++jLkWf-k3injVyDVwp6zUkkbG4zAXXxuoyeo5igXnOL2Rfg@mail.gmail.com>
Subject: Re: [PATCH v2 3/7] pmdomain: bcm: bcmbca-pmb: Add BCM47622 support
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

> The BCM47622 uses the same zone control layout as the BCM6846.
>
> Move the domain table to match data and add BCM47622 specific data.
>
> Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
