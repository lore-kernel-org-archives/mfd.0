Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815709;
	b=fGxUznyZ2ew3Lm/NPDV33xeIL1e49orBKm7Vg7Jr7vpx8fm2v/xpE+lNE4U/gmYzNUrz
	 amrhuDlDSXeqUJZ6iDUvODIy7M1mmJzd+1GxcA8+1ZrIwvLJW/0Xqt8WTK/Arra80uDdk
	 U+xu3RtjuVghDr5h771uZsHph9G0kWDcQmkwqIt/iUGAz3j2ifUer/PwuoTg0BeH8uO9M
	 dlyfU5Hy/JWPRlMTIB2DguxzVlA2ECs8sjv32ZszVwWRjcDmTtL0XldWj1ZZ1nnswXkW3
	 mKVAEI1d+lpJVHfjcrtjaWQr8OqJ9iDX7huNJqTFff5kFTYwOSilgmwxr0L7zRZOvyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815709;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zfWXK4MajwcqwwlrZpC76hb+qaFYKwqq+c2+3cMP5GQ=;
	b=wjKeJDm/fNAVHdegD52FpEmfuMzEf7787XxzkaGzOmXKK3eRI5rRk4E3UU2nmpO3NXKo
	 /sePi7newI4Rky+StFs8tqpk/hn3GrjZgumoT8RxnD4Cyp7ds/S++Rmj1G9gU/hynNoKB
	 kK5rZUngZCKxUrfwBnnt6F71TZyP61YFX6SH7JRiLKpul1m3U7zZ1VvivporQBBf3nGHW
	 1Q6z5gbAjKHS6iIGik7Fczq7pGC3SWaOojdTR2+6Fc8vj+eVxbyQdzPv2d3eik9x3tkDQ
	 9bt/P2xu6fEcEPRWa0rCPddH8YtY9k7+gTwYsCLOf+5eHSrieCcz/emP6Iy88iGPnxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eepOkVW5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6341606A692
	for <mfd@lists.linux.dev>; Wed,  9 Dec 2026 11:28:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eepOkVW5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 944AA1F00A1E
	for <mfd@lists.linux.dev>; Wed,  9 Dec 2026 11:28:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796815709;
	bh=zfWXK4MajwcqwwlrZpC76hb+qaFYKwqq+c2+3cMP5GQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=eepOkVW5qnSa9md/oLPBFtUQ8ZeOG9OPokShclfKrONSoM/3lGIX9d0ogEYyFuPFN
	 rhR/eTMB4hfbv7AbGdXUm5eJRJropoV4UDCsqnGTqSrFIbHf3+FrfLAJDj35dmX6+f
	 NFqMcvevUExaqE1I9yeCTT8gNj6wmPYIH9+yQOGOaBvl6Fns0XSIWdYi+y6KJpW35C
	 USYUUl7963Gn5C/OVofZN2Bo7DkdWcKc4yz5u8j/D4TnG6g/tbtXMFmxPahAEXpSsw
	 0sr61V7+sG8ZDXnHhHHde3P+QwVxxqrb4pNLBW+5U8EqUilrqWWFjEyp7wE+Kmi1GJ
	 QAVGEeWTY7H3A==
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3b03b687cbcso6442561fa.2
        for <mfd@lists.linux.dev>; Wed, 09 Dec 2026 03:28:29 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF1ZXxPQGYm0eaYrRECV8IPLT5HqDH+j4vGOc9zq1A5kDA+SQ5JAxnFjG9GnXmrR2lH61c=@lists.linux.dev
X-Gm-Message-State: AB4q+uGBfsQ5W4G6YhqMMkphVf1GzmJCSXmfbmnBdiGSj0MvP2dN/qgO
	hkqnOz30m7qmL9peA/KqvagOC4BoKbTOcHN0S2qyF1O0sz4plUPLsLznrEf+fd/DgqxGM1TWsQw
	h5Qa59D4XfQyrI1NDZFFKL/VDOKhlp50=
X-Received: by 2002:a05:6512:1245:b0:5c3:3b1a:1c9 with SMTP id
 2adb3069b0e04-5c3b4bfbecdmr678541e87.50.1796815708068; Wed, 09 Dec 2026
 03:28:28 -0800 (PST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <CAD++jLnvvFTbeoLuX4-Pjjn8=weLJK0y1O6bC9MXZP7uSUSCKw@mail.gmail.com>
 <20261206021522.5225-1-atharvatiwarilinuxdev@gmail.com> <20261206230741.12ba0f93@jic23-hlaptop>
In-Reply-To: <20261206230741.12ba0f93@jic23-hlaptop>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 9 Dec 2026 12:28:15 +0100
X-Gmail-Original-Message-ID: <CAD++jLko-TGpAsXMb+U8MrGrYpJm7akVpp6JyGvZAxkYDWyzAg@mail.gmail.com>
X-Gm-Features: Aa3M54qPHZmWAfwJSCKWflfuqRMeDbNuNUkPVneQlyhIe35M-zz2aROiaj2aUH0
Message-ID: <CAD++jLko-TGpAsXMb+U8MrGrYpJm7akVpp6JyGvZAxkYDWyzAg@mail.gmail.com>
Subject: Re: [PATCH 05/14] iio/accel: add driver for apple SMS
To: Jonathan Cameron <jic23@kernel.org>
Cc: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>, andy@kernel.org, 
	antoniu.miclaus@analog.com, asahi@lists.linux.dev, bp@alien8.de, 
	brgl@kernel.org, dave.hansen@linux.intel.com, dlechner@baylibre.com, 
	j@jannau.net, lenb@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-gpio@vger.kernel.org, linux-hwmon@vger.kernel.org, 
	linux-iio@vger.kernel.org, linux-pm@vger.kernel.org, 
	linux-rtc@vger.kernel.org, linux@roeck-us.net, mfd@lists.linux.dev, 
	neal@gompa.dev, nuno.sa@analog.com, pv4k@odayny.com, rafael@kernel.org, 
	sven@kernel.org, x86@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 12:07=E2=80=AFAM Jonathan Cameron <jic23@kernel.org>=
 wrote:
> Atharva Tiwari <atharvatiwarilinuxdev@gmail.com> wrote:

> > I did some variations of what you're suggesting in the previous version=
 of the driver:
> >
> > https://lore.kernel.org/all/20261029085504.3547-6-atharvatiwarilinuxdev=
@gmail.com/
> >
> > But Jonathan said that I should use IIO_MOD_X_AND_Y_AND_Z instead of cu=
stom interrupts, so I removed it.
>
> This is how it tends to be implemented in practice though there are other
> variants of impact detection. Freefall is always all axis acceleration ma=
gnitudes
> are simultaneously below some threshold.   Where possible I prefer to
> describe what is actually being detected rather than the vague naming
> of these events we get otherwise.  Given the conventions are old (go
> all the way back to the first IIO accelerometer drivers) I'd hope
> userspace figured it out by now. In practice,

OK I believe you.

Gnome's iio-sensor-proxy does not detect it, so that would be
an authoritative reference if someone would implement it.

> the kernel is generally
> too slow to do anything much with these anyway (as it was about parking
> disk heads before the laptop hit the ground) so they are kind of there
> because the data is there rather that because it is that useful.

One usecase I've heard about is a phone making a sound if you drop
it, so you don't loose it. It doesn't require very fast response.

Yours,
Linus Walleij
