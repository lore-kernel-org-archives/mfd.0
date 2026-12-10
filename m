Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905798;
	b=Jwwpm88AEiOBM2s1uujQLJzjXYm4wFmWa3zjvdxi0zL4EXsAikDCL1XiIjcgei37qoIF
	 UBHcEqsb1hNIVgT6gspVoJNqPceq3Vegzia8UBvSiWnYwUtZ/KJo4GSxtETAGXr73VEQV
	 L+dDnYIkDWVk38qk8Um4VL2CiMgtaHCteX2yC5ula5p11ZhJqQ9f/d+k3lDMzspe9t/6A
	 PtDVKhy3KjsqNk9Kl0piWeuqmISwApIs8YJVQU4YsUHe4RYQjP7FjCmVkTu3PYTaXme2j
	 k6gDrzQBoS83uy4e/XbyVhMLA15AZ6jLCzqNSDnRvcZA7dG2Yux9XrbgI5JuB7Heg2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905798;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=g4zcaKmicO7EkAoTlajFaGCSiZklBQn9lahJC98/yc4=;
	b=NTb+CyjrP775ISHnK6Des0ZahOpw4mnetcEK9lm7KYgvmJD/ZX0rbkAo/ZGm4J04P+gK
	 YXV4nofi1EFKztLV2omqDz/Ca0ljINRqMhQg6bsbxDG2FAWVGYuD/t6GxMvvumGPFtlbv
	 /tKGV4aGEKZtEzz2rP0h5jwFNZRsiNY4wNl5KzVoHcTejG08DFhEsBG443aBobsHOmPwj
	 mv5UGydTVQZPz+u+8p2F/dJUhMpDV3IE6l4C7gPZPFjmKZqpLneEErE7Pw7gLJQy4xoLG
	 LwgSR5Nz78gCz1GxTVTXv7EQ2x0K9L4AhCALJwVxsi/ifds/75eDl0h24UkqTkLwcKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CLtqAbp7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E1EB606A327
	for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 12:29:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CLtqAbp7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 172861F00A2C
	for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 12:29:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796905798;
	bh=g4zcaKmicO7EkAoTlajFaGCSiZklBQn9lahJC98/yc4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=CLtqAbp7HxSDLfMdQepW64xdtCf/xOO+uDbohRZkcFpzzk4fzxCgPDCELnnwBiL0d
	 tTR+xmppy7/yJtCTYQePwHH4yIKaZqjqgWSkoiPMKKyCjTcJADBoz5xZ0S75Po3ylz
	 R7RblrsduywVK5a5t52Hbfmf2tm5atuvDOxOFAitXBbx3J1tTUWinCO1g+SojfI5K/
	 ih/dKDijx2qSnNaZTFxfon3UzBJJpG5mYTTC6JDJ51lysOmsPKi+Z4MIn0XvPYEDSW
	 O+Xd2npgKPNVhNKIRDNUHvrm0xPqgjsmHozKj2Dq85t/5QJIcbrBoFWfdEJGFni2Ij
	 NzGMKKrXgS+eg==
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c3a76cd7f5so374123e87.2
        for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 04:29:58 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG3dFwZuvSmZGkWGaRUSf1nv4l0c7Sgv7ROPcGg/Nihs+MlOtSfDY8mGKT7rtno7IYHcYs=@lists.linux.dev
X-Gm-Message-State: AB4q+uG+1mpZaDnmN0BvU5oORT5ZS20r1gd4rE4vE99IeznnUEweoXGq
	AFlqIkdlLp/UmCWPMF6mf0qsmV6X8glufmYNBiSENWN5jS3Pdcne38rFE2TvE607LAHnw4nUCSB
	gs5pqKDeuZv2/VabfmSDIP6rpAYhMl0k=
X-Received: by 2002:a05:6512:b9b:b0:5c3:80c9:2b91 with SMTP id
 2adb3069b0e04-5c3b4bfc43cmr1637578e87.54.1796905796754; Thu, 10 Dec 2026
 04:29:56 -0800 (PST)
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
 <179683320689.90236.9542022765678895560.b4-ty@b4> <20261209162359.GP12361@kernel.org>
In-Reply-To: <20261209162359.GP12361@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 13:29:43 +0100
X-Gmail-Original-Message-ID: <CAD++jLn+Zhm_7ujwuraFkKNjYDf4KUfm=xYY87zhv-09at1BQQ@mail.gmail.com>
X-Gm-Features: Aa3M54p4Uqhh2dzKSvITJuTwVkAf42dms_B7jy_1-flzKTjuoVCMa9EZoISAA4c
Message-ID: <CAD++jLn+Zhm_7ujwuraFkKNjYDf4KUfm=xYY87zhv-09at1BQQ@mail.gmail.com>
Subject: Re: [PATCH v6 0/6] BCMBCA PMB power, clock, reset and hardware
 monitoring support
To: Lee Jones <lee@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, William Zhang <william.zhang@broadcom.com>, 
	Anand Gore <anand.gore@broadcom.com>, Kursad Oney <kursad.oney@broadcom.com>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Rafal Milecki <rafal@milecki.pl>, 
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

On Wed, Dec 9, 2026 at 5:24=E2=80=AFPM Lee Jones <lee@kernel.org> wrote:

> > Applied, thanks!
(...)
> Sent for build testing.  When all is clear, I'll send out the PR.

Thanks a lot Lee, really appreciated!

Yours,
Linus Walleij
