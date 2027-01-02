Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798913548;
	b=liOvbdmJ5VHrzURQ/Wbx8ngOgINnpsvJJvB8OW1vRkJNa6W0vYQMVFjo8D5Hdtsh9fbF
	 PISFu+x4VJApF3MIznEgZGkJGD75Xd1OXPlFGv9iGpADMkJE39O+Ixs1kPJl1lmnrdktI
	 oIeeffWQxOcVlp39UwKFVYE9SDMJE+K6IFJ383dL8IBk6oTmtSrD0CgmVAmOWfF1ohnui
	 hvZbevetctuYc8L1C+Vytfvj5pA3300CFOd5ALAe0cNlEWy1aQd2zM1582vjRDDHwuwox
	 /5sqsGIRD3jUVus/CKb1raKUp5Qh5cU0L1pDqfbL2bf/dzRZhtof0dK6nDiJcZndKdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798913548;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8j2rfflsoKKQHPeBn73BWtGL24kR6zyzWBEK6GIHGlA=;
	b=nabOcWl/jdkeqJkwnkOzUQDThkzjEy7PmMRENb1WVhThLoAChMdXnMIpv7K1OxVTcylZ
	 YjG5e25AcnBn/CnOMKWR/D+5+ao90vylqxEmU7mnE2T2ryU2h03e/JfnRr1m4uJrFuSRP
	 hfqzQQsEfDIzmqvoJGL1fNk+GjzKBFTbkIIn0ft91d7bgei1DK1x01aBlym6CrjnI9hg1
	 KK14iNhiEp83D++5wyBhkHax4BjNtn9pAyVlXC6dXI+vVAFozUrfCASoKgDV7LzI9n28H
	 cQDLJ4AFFaXMia45hfcU6D3ykIvielEYmwQoGh7COG0d9HxuXqIKJ6dY4k/CiXW6UIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZigZNY6s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A5DC606A68B
	for <mfd@lists.linux.dev>; Sat,  2 Jan 2027 18:12:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZigZNY6s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 941401F0093C
	for <mfd@lists.linux.dev>; Sat,  2 Jan 2027 18:12:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798913547;
	bh=8j2rfflsoKKQHPeBn73BWtGL24kR6zyzWBEK6GIHGlA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ZigZNY6sXH/aKrwFEySHTOKhejEq28/NDpC7nnPdT2c9+2ni8MTAb/SvcrfFAb36G
	 pFolTfl0jB2lJBjRMZW0daEuc6l0XWkhQwka9WfQfYTWB9vuvlPRMr3pTK8np8A+ef
	 ZnziuCiNex0VeCKmAHPuXA/e7AdRqUz8QMsEnW80g5fgu54U3DyE7VcCQQ7ruUFZlQ
	 duedhsNTvKfYVZWepJCm967JuwZfTPSqvZ5f9CvTcL+IbWDxFS0U2my7KwVlkyyS39
	 7/2WBL0DGCJ84zdFUcmUdx3e4++1XESx80kUKTGfi89oWggvnAvxMh7MkR2qxuxqGE
	 xHEwBIH6jkgvA==
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3c3506ec257so66954491fa.2
        for <mfd@lists.linux.dev>; Sat, 02 Jan 2027 10:12:27 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFxzYuAs3q+8IbO98TdivvfoArkXvILkxFEWRS2WcpWdgB4L2VQs2CZt9gIZgDwApN4mAE=@lists.linux.dev
X-Gm-Message-State: AB4q+uF9dFue82MrlqkAOi4eZiLwms/oH86OL8t/JRHyzlbIFfizSpzv
	49kU9Y9fu2aLlYByqJB6fQwu7sCkA2ojRo/0l1v2uhWo6pk7ELkvVxIqxRFBjg3u7xZ4T9Nk2/W
	44fRKhB23d2Jf8xKXMf+8LxD80TApsho=
X-Received: by 2002:a05:651c:b08:b0:3b7:eb73:b949 with SMTP id
 38308e7fff4ca-3c253b5a237mr84442511fa.11.1798913546349; Sat, 02 Jan 2027
 10:12:26 -0800 (PST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20270102140417.1204477-1-hjf3108@gmail.com> <20270102140417.1204477-8-hjf3108@gmail.com>
In-Reply-To: <20270102140417.1204477-8-hjf3108@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 2 Jan 2027 19:12:12 +0100
X-Gmail-Original-Message-ID: <CAD++jLnMNzGGkcx2SnxpSADNg+JZOmd4KYGaiWzsdG5BRB0DRQ@mail.gmail.com>
X-Gm-Features: Aa3M54pZqn9WtsBG1dgtePwHAFfF6r1vSKa5cv0DG6r2CadQEPBXEoMVWxuu5go
Message-ID: <CAD++jLnMNzGGkcx2SnxpSADNg+JZOmd4KYGaiWzsdG5BRB0DRQ@mail.gmail.com>
Subject: Re: [PATCH v2 7/7] ARM: dts: broadcom: bcm47622: Add PMC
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

> The BCM47622 has a PMC3 complex with the Power Management Bus.
>
> Add it with its own specific data.
>
> Acked-by: Florian Fainelli <florian.fainelli@broadcom.com>
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
