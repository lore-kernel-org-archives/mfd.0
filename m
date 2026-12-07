Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665716;
	b=c64O4xa11wzt+GEmgzFoFSgBJfM8G5TRAT+zMW8J00zLK/pZTwDBWTdrzPFULylpX7CF
	 UVMEHW33iC8mytjeopKhGu7j+D5Z+HtFLXoIF8mJ88BxNOx80WynTZyXCxTQA4G84HVTB
	 fOSz1NSq4xMzLZP/zJBfELkx/6LhcxC3xym4DWJ4JBZ9ifI9icgWbxCIRDaSwKfD8KS4H
	 jLvYkKTIiCC06RqoCz8c7IzAzndGID3rmt/9yi4hz/MIM7YAdg5Ifdzwia+oCgnIhm4CG
	 vcKqLJGea5uteEOdpeWhIGo33cflCqZEKn9xWeSofO4CPjQorjKBbAdqlTEEiBEhhUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665716;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9/7+n2rDHkLXIQNas5fx0jIeBN+qiUtU5DO0falv8CU=;
	b=y4WWmg2BNFaBqbm+RT0/+g3pnt64YZB/e8EEwklJPnoO2VpF8lsuYNQ2aXclxgVmwnk/
	 u6mog4H0CsPw4SteGVaY9aKQKfO2DLxiWxjBZ5pFPFbMdpMBWN/+3TvEjVck9KL85haJY
	 yI0r9OMmhQtUlKnXaJqD6UqHaUPcBI56KeIMdlh4M1hs2k719zEbD2qkMr97PRxq8ddiE
	 k7N6D1mxS/wC2tQy8DADMFNR8dAObLiUmgUR0BZhy2w/MJZXrRBhhBIQq6rNwTjSUbDs6
	 P08LMpW0H+v+MmWRLsy0x1pcWw1XtMbdaT+yce0NvSt1OZFOlcqoDU9zwb/TEPWlVWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OJ7SJaD5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0D11606A31D
	for <mfd@lists.linux.dev>; Mon,  7 Dec 2026 17:48:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OJ7SJaD5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E8B71F00936
	for <mfd@lists.linux.dev>; Mon,  7 Dec 2026 17:48:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796665716;
	bh=9/7+n2rDHkLXIQNas5fx0jIeBN+qiUtU5DO0falv8CU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=OJ7SJaD5EC3myAfl2INCxe1+6X/FO4h0UzKcdvqmtWwsFbRvV+Fljo8/7wx/SHNIF
	 yWjmJOa3d47a/45bkndIwNIw61M6k1tFL8eiyln+8HfDgTaiB0VVA4sSMgvF+6YF69
	 mc8uDFbZXyLuEaLLxqDTOHM5SHVrdqc87oKpzdbjceZ/uOTX/07RtcCphYYDLfCkbZ
	 jbAZWo676ynKE5f+UxuTD0LLFcKmCLpmN6dthZL4seoQbNcqas2jZ+GwBEyHDBH16l
	 5vshsw80oMTTOkB7V94tFmT0tA6SoET2s0K2Wj/isnFHNw1GywmCm7gfVQwzZ2DyYb
	 B0bdJaFzpKpuw==
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so4431602a12.2
        for <mfd@lists.linux.dev>; Mon, 07 Dec 2026 09:48:36 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH+11Z4CAunOkb9X5uKj3UdmF+aaKrQY9WvpFV985VrFjVI0K8Vg5LrkCjjaDUcH0m0jEw=@lists.linux.dev
X-Gm-Message-State: AB4q+uGv4CbZ7xSIUrlTJUR0IFNY1ysyW9CcXhGqHU3FKcmU4is/IN5O
	HOjoOssdZdXGAmoZKj+NMCvpPAZad5vrTM+k8tKPZ2WLNdZmrHEm9UBie7j9juK7hc4U9yP08Ll
	r4asNNadlPbqfmoiHyTT7I+ZsIkLQwA==
X-Received: by 2002:a05:6402:4593:b0:6ba:a79a:348 with SMTP id
 4fb4d7f45d1cf-6bcc213f1bemr5938573a12.28.1796665715288; Mon, 07 Dec 2026
 09:48:35 -0800 (PST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261121-t8122-smc-dt-v1-0-898f3f5d6228@gmail.com> <179633215469.35928.14067100508861678749.b4-ty@b4>
In-Reply-To: <179633215469.35928.14067100508861678749.b4-ty@b4>
From: Rob Herring <robh@kernel.org>
Date: Mon, 7 Dec 2026 11:48:24 -0600
X-Gmail-Original-Message-ID: <CAL_Jsq+P0bvckEWCTXbKmPw4gokOJQHm_OG0wiLzTGS_ChC8vA@mail.gmail.com>
X-Gm-Features: Aa3M54pWV1tiC2UEo3wc_JtxQ6Wzc6xlWk95bpQUXP5FET0abpI3DNzOM1eQz0E
Message-ID: <CAL_Jsq+P0bvckEWCTXbKmPw4gokOJQHm_OG0wiLzTGS_ChC8vA@mail.gmail.com>
Subject: Re: (subset) [PATCH 0/4] arm64: dts: apple: t8122: Add SMC and NUB
 SPMI device tree nodes
To: Sven Peter <sven@kernel.org>
Cc: Janne Grunau <j@jannau.net>, Neal Gompa <neal@gompa.dev>, Stephen Boyd <sboyd@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Sasha Finkelstein <k@chaosmail.tech>, Lee Jones <lee@kernel.org>, 
	Michael Reeves <michael.reeves077@gmail.com>, asahi@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, mfd@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 3:10=E2=80=AFPM Sven Peter <sven@kernel.org> wrote:
>
> On Sat, 21 Nov 2026 08:34:14 +0000, Michael Reeves wrote:
> > This series adds the System Management Controller and its NUB SPMI
> > bindings and device tree nodes for the Apple M3 (T8122) SoC.
> >
> > The SMC node includes its ASC mailbox, GPIO, hwmon, reboot, and RTC
> > child nodes.
> >
> > It is based off apple-soc/dt-7.5.
> >
> > [...]
>
> Applied to git@github.com:AsahiLinux/linux.git (apple-soc/dt-7.5), thanks=
!
>
> [3/4] arm64: dts: apple: t8122: Add NUB SPMI controller and PMIC
>       https://github.com/AsahiLinux/linux/commit/ab8224429ddd
> [4/4] arm64: dts: apple: t8122: Add SMC and its mailbox
>       https://github.com/AsahiLinux/linux/commit/ffbcfb46cc0e

Are you going to pick up the SPMI binding change too? Now getting
warnings in next.

Rob
