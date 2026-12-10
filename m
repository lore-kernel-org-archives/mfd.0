Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906878;
	b=gbIbR0l6SIMhXL8UX7tjOfE79CPtdVhx1fFIgxI8zYsMg+L6v/tC4hcM3Q/khb7pZBVU
	 4huG+gFSIQ8KO6tDh+Lg8NWMi6l5KDsqPQGOyhyfdajyMYwT4hiY3GB3iXQNdZS3Qm5Sd
	 9jj0tEQDy7wINwyUap95u0CzZXWgzqQTmQYOhp20yHy3moGSFw1vcmyVVhGD7TYI9E70U
	 zEFHoc6qE3Hn95StIDIpgPum80CsnBM0bm2+se8EdBV8CaC5dp9opg7THZQzEA7Hp+P69
	 1U4kVgnRGDUW6nqkgBbURo57dnR4Sl45pRTQD057f+2cqHVPqi2Xxv/4cFGDvM+aYww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906878;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FBMrW8ZUl9ML8p4H59rncX5nu5+8wMs0+ly/3JIWLx0=;
	b=2Ml6QAiQZ/uf/Y4h2LY5SUtVcLj+fsUs0IAj8qn2i1xYSEJGzHRYtF1GVcfSxMx3yM3t
	 cvQ6ZZXQEQ3ZYmMac1PL5cik+LXkOeNVvDHb44ytgCeNjfxZYtVApALeO/Nxd4vypHeTa
	 QO9wvQPlo8IhsuKaquowSWGYS/HFtg6XZS5QlLsa/RywTmGxO/QtpNhYxYG1vMBKeDG1G
	 xszM4u/L7Co/er8ianx27LMfoDJjV1q9pkC3g5cfuKuER3bQHuyOZvsUklZrd0Ji7hdDQ
	 VaDKXvzOvJ2t2JzXLHoycx4IUCH8AnYjUf3PvQzSL5AW7XsPGA9tqj7wRw+9ycGF3yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AjAX28Oa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99696606A33F
	for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 12:47:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AjAX28Oa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00C821F00A1D
	for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 12:47:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796906878;
	bh=FBMrW8ZUl9ML8p4H59rncX5nu5+8wMs0+ly/3JIWLx0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=AjAX28OaUohQR1LyOMinfZyJfUiM9mB9OSRWFf5gLClY9pRHuQiJsHvJdhXc4j/Q5
	 7uO7EbPXqkUeZJ+Zd6bcwlZfqeL9nnmnKSDG3MSP1wc0vTaWUO+ddF9Uo7RoFMsD4b
	 4imkrY5DGr0xapU8kKOq1vHWEmPynzoHggq0XR0Rsp/LqJSSGWXTFf68rlvKB69jbM
	 t5N9QHj9NVm13SSpQZ1+rUpx+tQIek/pVgYnLqpLn6ivfDr/wfURRDOLMFtk6rTS01
	 sNafGl9GoUDm51zpJ9QOKq1azMubqetjJtF/pw2aJnBkvOAdH6NMLrNQbGmcG+sp1M
	 Gs7jkkjPNYIgA==
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c3974c774fso1469151e87.3
        for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 04:47:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFDca8aoaUJTdUjGqcAkm/KO6nSfBUPlAxbD0O3j5n25C1q4mYsd20IZEPoP+akf9nuhHA=@lists.linux.dev
X-Gm-Message-State: AB4q+uG4Xk+Opn9dwInfFIq0N+N9hIcVgdOUVVSPmRIkHoEKVs1Ivmao
	PXJsRJmDh7SvGAkeT+OnQo3z+BYg+OsJbTMx66rWe6s9PR6mKtjaHstLohDUBPMHD62KC0/wGpn
	ibRR7FuAa5vF/BJ8l/o48WfKP+HEUZsQ=
X-Received: by 2002:a05:6512:31cf:b0:5c3:9936:bab2 with SMTP id
 2adb3069b0e04-5c3b4ca7eabmr1345612e87.62.1796906876708; Thu, 10 Dec 2026
 04:47:56 -0800 (PST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261204140732.31223-1-jszhang@kernel.org> <20261204140732.31223-3-jszhang@kernel.org>
In-Reply-To: <20261204140732.31223-3-jszhang@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 13:47:44 +0100
X-Gmail-Original-Message-ID: <CAD++jLknqmhXjSGjBRGoMGODP7vf8PE+pb-VeAV2XFBvH9Bc3g@mail.gmail.com>
X-Gm-Features: Aa3M54q0NZJtIHDXPkOvyFaJgS4zjwKgxPxev42xsR5PmjktEqIQQLIe3Zn9HGU
Message-ID: <CAD++jLknqmhXjSGjBRGoMGODP7vf8PE+pb-VeAV2XFBvH9Bc3g@mail.gmail.com>
Subject: Re: [PATCH v4 02/13] pinctrl: berlin: use u16 instead of u8 for the offset
To: Jisheng Zhang <jszhang@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Lee Jones <lee@kernel.org>, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org, mfd@lists.linux.dev, 
	Richard GENOUD <richard.genoud@posteo.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 3:28=E2=80=AFPM Jisheng Zhang <jszhang@kernel.org> w=
rote:

> The u8 may not be enough for newer Synaptics SoCs.
>
> Signed-off-by: Jisheng Zhang <jszhang@kernel.org>

Patch applied to the pinctrl tree.

Yours,
Linus Walleij
