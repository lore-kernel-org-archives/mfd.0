Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798913189;
	b=Z8B9HFMN834xjplTOEQAa/yc1y5l77zgulXaz3arKs3lWCaJ+MmzybZnO7e4Sjsb0riQ
	 NISfrtVHq4u0VQ1lgJ9KfbMnRbAY7ZD4o6+VqEVFfar8jf42fZuzMg/Sp9ypi/T1aglME
	 /LSvX7x4tqPdAaI17tibCZKnUufXquVICSnit0P0mtRfP8+PqhCs1jY5fHbU1bO8v5DAS
	 RH4ewlSx+YmpEXSimu7I3w3M37n4kGzCrCVEwNt0o9KJou75xcKZCB93chEDuwrOQcPtE
	 v9uRlMcVNuA2nf1CWBuaMtNs+Mue+E2Do1gmL53b60mRdcMxiWXsBupOdU+MAC/r0OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798913189;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=muWhegFYhhTdz0kCS19l6AThA0uO5J66oW3AVvMRKoE=;
	b=wP5Gk3DClxH07KH3rGxQmrSwLEbY+2/Hz/KEBfiyqIFenT+1+muwBa9QR3AXYhDXKPeo
	 F6Wb8zimoZuMgQiUBZa0Y56pn1nlOI3v4RN0F1RIqmkc+uV9kOhNZEvUKmRhqxU1GH9oW
	 N4RXfrEVjEgxVyOUWnuYktmR+DMkRQHcNUwEEltojYhz2sh7X4fOWzjjv4iznJBXAq3c9
	 qoeWk3nKx5umKFN4un/tCGI40Wy11MbaHq7MRtgjAQLCa5VBZMRci7OFLiBHcuuhr5QMs
	 yvKGe8gv4RVBu5UiyDjmMCUoRrrHvZiNyPIJknOVAwSS/FSxxddSy4l2Ql1U2T1IBIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dp12ajuF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D93B606A68C
	for <mfd@lists.linux.dev>; Sat,  2 Jan 2027 18:06:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dp12ajuF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEC0F1F008AE
	for <mfd@lists.linux.dev>; Sat,  2 Jan 2027 18:06:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798913188;
	bh=muWhegFYhhTdz0kCS19l6AThA0uO5J66oW3AVvMRKoE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=dp12ajuFOpC/tIY//N/cYJ/yNA0Iou5ufO0K0uZjSsanFZzJrMGlKMkdrCORTC+y0
	 Hg68laKS9X8bR3s55ESAfzK++CCpSRUWYbl9pyTIumdeogF7UgEzd9Zsrr0kdtmwmJ
	 E+bwrBRcqSKam13vbipRCM5PZfxWLS32V3xTlEIZzvSSCdBRsRNTCAQk6pSh30VhX8
	 m6RCDIvzJIQIiaARZ2henq7ywD3KbiF13dVny7/G5lORMmYymcUNf7+pzrFJoS3iz6
	 ACpPemt2YpLqsfK03+/NUM/UlRNctEA033eHrhw8hZU0cyN7MyjadZLbHUiwPvWuB8
	 C/Fo8KOpKoszQ==
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c5c110dab9so8411118e87.0
        for <mfd@lists.linux.dev>; Sat, 02 Jan 2027 10:06:28 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGHUC3IZsee7esP+8LRbcJe0uxuqQRMAv5p2T1VW8Jspg2EMt7bL1H2LpVxQX6WipjgaDk=@lists.linux.dev
X-Gm-Message-State: AB4q+uFUM/Z8bYjdQf6ftly2tXYSKA4ARTflpxyU+O4hh4u+67sQuyDU
	vjb4EynPgK538h+SkU7mI0itxtJOpXrNBRBmScDO/Big2tDYA8XbMMRXInDAnYuOKnR8ZaTANq0
	3WB1ZeOJwW/SObeGp8s2jSS4hNma4ydo=
X-Received: by 2002:a05:6512:10ca:b0:5c5:8575:6e45 with SMTP id
 2adb3069b0e04-5c5a3cfed20mr6978933e87.33.1798913187580; Sat, 02 Jan 2027
 10:06:27 -0800 (PST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20270102140417.1204477-1-hjf3108@gmail.com> <20270102140417.1204477-3-hjf3108@gmail.com>
In-Reply-To: <20270102140417.1204477-3-hjf3108@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 2 Jan 2027 19:06:13 +0100
X-Gmail-Original-Message-ID: <CAD++jLmZum93DXfq6yjQd0ezvYHo60bpwm3h420W1LgNPbL2iA@mail.gmail.com>
X-Gm-Features: Aa3M54rPMk86bDNEFGcCdbKonQRajKUhpI8X3OLqoa0Cz420cdmHEulG3RtSHXs
Message-ID: <CAD++jLmZum93DXfq6yjQd0ezvYHo60bpwm3h420W1LgNPbL2iA@mail.gmail.com>
Subject: Re: [PATCH v2 2/7] mfd: bcmbca-pmb: Add BCM47622 support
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

> The BCM47622 has the same PMC3 keyhole interface to the Power Management
> Bus as the BCM6846.
>
> Move the cells to match data and add BCM47622 specific data.
>
> Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
