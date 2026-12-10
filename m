Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937286;
	b=KCcBMoAUKuHqEqHQCPXZwfwYJWFIlayoCvbLgBASoyyfyQYtidsTKvkMwsaNVetYyWGU
	 zhHchRMcesg3Rwhk5+VgbhsNhc3WMd/Q26iWgAa40aaxfHglU1QBOPSGl5j3c/1KU2D+G
	 mxEpIcaEbJYmhSgijMGB9zjMEMDHsXonZAsbTJBkbMFAiSalnQbo5EioQLrG2HbtK519k
	 maEVgo0wUIMh/E612f+y543aIof2hQ3NhsfFSaiRHX6uHRN20M3lk2youjlrNykuWaPYy
	 KdkIDpymf2XfRvz0wHlaus9r0Cyqdb2y1bG4BeVkviLBAwXdFJKjsCYSMDfkr8mAMCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937286;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=K1Govr0e/gsJxmXml7XjKJpf/ZDBiMD2ZJO1/d+MSiw=;
	b=lhYcxqpowC31fO8GexJFPcF+Maf6epxvJS+lSAEZm5f8lC1L142HWPEirDKddxvs32ij
	 h2mmCQhvBiMbOpjB8hICoUlOigvAp+dDbf2LSmsthNTovs/GiV930KQXZ/DjctTGmuArn
	 eFGn4Mr9K5nkahIkae8pqLFEDOqSwVZWgQvi0v1MW0T2JFAeiR6zC2m2Hfj5jkWKxy0ov
	 m7Lps5+UHD78iTGD8hvsT2bPD0+4UCCZEnnF8az+KLW6VVF0zCR5WEH1S0/XCTdL5LYgk
	 biRxmoS5ZwZwzoNUmODayBP+BeexcgA8JtKJh/uxB+Jb6eqrOG3D/q+1t5gXj1tKIMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E5E7qEZO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BE12606A338
	for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 21:14:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E5E7qEZO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 465331F00A10
	for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 21:14:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796937286;
	bh=K1Govr0e/gsJxmXml7XjKJpf/ZDBiMD2ZJO1/d+MSiw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=E5E7qEZOmtErzi9ESmRT+8BMcJV/OM1venfaAH9Qo2ia2xex5NLcErixtRrmeBr/U
	 epxESYqHbWG6J0ur6Z7poPXPTWhXj9bak+cr70lX4o32NguO0ZQWQiDbmSzelkXuKg
	 0fZL2ymnKkdClxwRPuuyw59y5dr1bzqSjTRxTEYUS2taT/SGxYKyt0ZwKOOl3odEWe
	 sDCqM7nyleXm55WGpbV43F4ayUaKpWmTDYGd6c85qBAJT/s+D+YydwLsvrZJLuGHFH
	 OT+1nMhXtMYhiLe/xIIN6Wg+six3NceVwh1xVk5m7az8HOtX6bk4F4QVA69LYlZAQJ
	 LvL4PSmvogc5A==
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3afdc36f3abso2510871fa.0
        for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 13:14:46 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGRDInF45lqIuuW22anIj6mAqUzzgV0rc3crnDJ93SZwRq+abo3b2YVVAo5mivHSYLsFj4=@lists.linux.dev
X-Gm-Message-State: AB4q+uEGl6+DF10gRvRktw9jqGAjkhthLM6FcpUN3+/zjJqjDm/pLkWV
	fUCFvaY5aQnwvCOGh2fg05GGkqGMelhppPxwOQKzll1PiKh0awU5HOG2+NB4lQSUo7o9f1LHX/O
	/Fo4mB+erw7W6TUgkRQdab1nFvP4+t+o=
X-Received: by 2002:a05:6512:138f:b0:5c3:a764:15e8 with SMTP id
 2adb3069b0e04-5c50551af2amr104419e87.40.1796937284452; Thu, 10 Dec 2026
 13:14:44 -0800 (PST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207-topic-clk_chore_nulldev-v1-0-c6e928b44ea4@oss.qualcomm.com>
 <20261207-topic-clk_chore_nulldev-v1-4-c6e928b44ea4@oss.qualcomm.com>
In-Reply-To: <20261207-topic-clk_chore_nulldev-v1-4-c6e928b44ea4@oss.qualcomm.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 22:14:31 +0100
X-Gmail-Original-Message-ID: <CAD++jLmyFMq+2Y+dWqe8ArOP=UVTGLDFkq2EMaJPuqGOtrGWUA@mail.gmail.com>
X-Gm-Features: Aa3M54pwEluI035EztL5eV2cx03L0ORbzJjnXDo5mAMTZLGOKgDn5v5vLfpNON8
Message-ID: <CAD++jLmyFMq+2Y+dWqe8ArOP=UVTGLDFkq2EMaJPuqGOtrGWUA@mail.gmail.com>
Subject: Re: [PATCH RFT 04/19] clk: gemini: Pass struct device * in clock registration
To: Konrad Dybcio <konradybcio@kernel.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, 
	Ryan Chen <ryan_chen@aspeedtech.com>, Joel Stanley <joel@jms.id.au>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
	Billy Tsai <billy_tsai@aspeedtech.com>, Tan Siewert <tan.siewert@9elements.com>, 
	Manivannan Sadhasivam <mani@kernel.org>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, Taichi Sugaya <sugaya.taichi@socionext.com>, 
	Takao Orito <orito.takao@socionext.com>, =?UTF-8?Q?Duje_Mihanovi=C4=87?= <duje@dujemihanovic.xyz>, 
	Andrew Lunn <andrew@lunn.ch>, Gregory Clement <gregory.clement@bootlin.com>, 
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>, 
	Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>, Abel Vesa <abelvesa@kernel.org>, 
	Peng Fan <peng.fan@nxp.com>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, Santosh Shilimkar <ssantosh@kernel.org>, 
	Martin Tuma <martin.tuma@digiteqautomotive.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Lee Jones <lee@kernel.org>, Jiawen Wu <jiawenwu@trustnetic.com>, 
	Mengyuan Lou <mengyuanlou@net-swift.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Magnus Damm <magnus.damm@gmail.com>, 
	Krzysztof Kozlowski <krzk@kernel.org>, Sylwester Nawrocki <s.nawrocki@samsung.com>, 
	Chanwoo Choi <cw00.choi@samsung.com>, Peter Griffin <peter.griffin@linaro.org>, 
	Alim Akhtar <alim.akhtar@samsung.com>, Nishanth Menon <nm@ti.com>, linux-acpi@vger.kernel.org, 
	linux-clk@vger.kernel.org, linux-aspeed@lists.ozlabs.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	linux-kernel@vger.kernel.org, imx@lists.linux.dev, 
	linux-media@vger.kernel.org, mfd@lists.linux.dev, netdev@vger.kernel.org, 
	linux-gpio@vger.kernel.org, linux-tegra@vger.kernel.org, 
	linux-renesas-soc@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 5:42=E2=80=AFPM Konrad Dybcio <konradybcio@kernel.or=
g> wrote:

> From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>
> Clock registration functions allow the clocks to be associated with
> their provider, e.g. to track their runtime PM state. Pass the nearby
> struct device ptr to enable that.
>
> Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
