Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907146;
	b=ucB1qoeuSAfFLELh90UPOBuVZ9Vol2VxpPqx2V10H8+HHoAdzmhZxtZPsCeqq71M8LFM
	 m+GBvFoGx4CIVl5llkF6lqfU98nCPZbZSlKdpfP8hmHHapFOaLq5s5DZTXFjI++zl4lQH
	 n+l9UXl4knHak+2AR/RufKg146STCpvV09laJXE9WgxC521lQbGg2bAUk+DAOW4Npz9oq
	 54+/E6bEgVWr9aHhI/X6CgBrXemfqLfcfdbaZDUK6mKizShDZ0csvzMsoc39xuA4kp2qP
	 i/BMDxwki/l6UF4nrK1dPLOuIvBk9Oe/6lpu9VK3BVxi0ICrZo1Y1IDby+fL0wqguBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907146;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Ojr5eOEDDoPdhdAqRj+MymgdgxsbV6dQAt+PusuAEjM=;
	b=FG3VBDfvXZz2zwl1UlGlR8fVFemDc5gAC62dOZ3soHcJ3w2dqxRcIgWCY6G78kjyjzSd
	 O5vDMxLC39aSeTmyk8Vw79PYDVnxKC9gKbXkP4xpIon+ORP8RzYykUsOgWPtJw/a9o0N9
	 8jFQC8IkvkAVEyhcKmN80lgq4UiDJZn5CnkU7s2iBtC5YiInbWk7s5UE1ABC1I3sHzGnA
	 4r09omp5QGernOy6cmINvhEp/2YNcP8D91CXrPnhVN2v+MoERLvuvoplkHj8oRZLjygor
	 TEdmECj70hQEEC7bH37w4PuCDMYRIPdAsZBtxrRuMHgJB6fIkF/AUH3xFEs6dygNS+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VbOa4L7H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A66EF606A329
	for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 12:52:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VbOa4L7H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 822041F00A21
	for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 12:52:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796907146;
	bh=Ojr5eOEDDoPdhdAqRj+MymgdgxsbV6dQAt+PusuAEjM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=VbOa4L7Hxh/ebMqUxqZlo79hqSGiucfCTocOL7znCYt3SqEUH8PMe5YjMNUZ/aMfO
	 ug59v/zfC87ZuL3Mjm9EJ+bYRami7qEq8KanBghAX0mMkOPLSsQi7lXNT/sFUcZson
	 pJ6w/4rNac75J5wnBjyFdCqZhGxVHQ70Lu9M0GTZo4byF3iS80bG7DQcRaTv9OMI8k
	 beJwrOdX6PATJdvcc6IwBRustJN+C4zDEmE+z7t76g//PXNAGkiuAVZwcMvazWh2Wh
	 2HDqL/OKtRNrK4GQYs3M7SDI7OVGDcizvYbvjU82E0C4opPI/I0wWxyLBOoc6RQVPr
	 aeDYotvlb5v8w==
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3aff83e1c17so6041191fa.1
        for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 04:52:26 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFHT5cW8lNhfG0E3zgUW/JdVJsqZ16A0qCqAZJ06Mqh8HFnDtVmpsTQpynbv5a38SF9IdI=@lists.linux.dev
X-Gm-Message-State: AB4q+uHcMfU2vpCjAonR7Gy5Nv3XAcv3sliMYqPsDf00gYIKACOmrLBK
	iOcX342yuAc4Bo0pPHRnBd2mhUrWsR6aPEpAFh+ZLi/eKst8EfQmn/gJwxgdH/1kjL3x1F3ag3d
	gGOr4cah+dNj+Gg7PWXu/Oa2AZHjSRzU=
X-Received: by 2002:a05:6512:128b:b0:5c1:ae60:9b12 with SMTP id
 2adb3069b0e04-5c3b4c1a6e0mr1547179e87.60.1796907145332; Thu, 10 Dec 2026
 04:52:25 -0800 (PST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261204140732.31223-1-jszhang@kernel.org> <20261204140732.31223-5-jszhang@kernel.org>
In-Reply-To: <20261204140732.31223-5-jszhang@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 13:52:12 +0100
X-Gmail-Original-Message-ID: <CAD++jLkrXpjaL74bkG+JhnY29O7=Gy=BhmhLXsms_O4z3M62Mw@mail.gmail.com>
X-Gm-Features: Aa3M54rxu477uVeVoyalwh2ihgvOQFPlEcsY_PmAT1gv3ZfBpT0L99vD-IDykDU
Message-ID: <CAD++jLkrXpjaL74bkG+JhnY29O7=Gy=BhmhLXsms_O4z3M62Mw@mail.gmail.com>
Subject: Re: [PATCH v4 04/13] pinctrl: berlin: add optional pinconf support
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

Hi Jisheng,

thanks for your patch!

On Fri, Dec 4, 2026 at 3:28=E2=80=AFPM Jisheng Zhang <jszhang@kernel.org> w=
rote:

> Add pin configuration support for newer Synaptics SoCs.
>
> Signed-off-by: Jisheng Zhang <jszhang@kernel.org>
(...)

Look into Sashiko's comments on this patch especially the
 [Medium] ones. They look relevant.

Yours,
Linus Walleij
