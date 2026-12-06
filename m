Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796591246;
	b=4BmgMVoYZLur621kiAC1QjGBZ9qzQGCCCuxeylDjlnrZ9iiDZjeLQ078H49gAagu2yMN
	 0h7panjzXfPxhqpKerKXG37s+zaUhScBmsLL++/9QnGCe0N6Kj0CmiF2iS3BHGbsfbS0f
	 HjrK+7DZ3HYLR/YZuxB/5I+Jwugx/AGh3wTURpX+foL8kMvRVY/8cUHBX22dUoDGMcgAW
	 hUyFqnIV1zy48BZsgw5NcrfMusTMjN36eYCNhoAzzZokVwsVipET9fZSEO5uYZ6ztDUL0
	 TAUsAd8XPc22U1cGKQDCfq9sqk0ZbuPsI/E0RjCQX2lLYMx/NQdx/pq3alwKy9ShaVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796591246;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8sV39vqHW4ACk9PpiNtp1qz0ya60ZYRXhSDlIfWz1Vg=;
	b=yb/MQZvxRkwUfXSbSuiuACUCJFpDAwz0vzW2rewop0V03iY+cclYDiweOGK8IXnc4Qpt
	 e2fMFIYL64AqXiIwZ6WYBE56W4zBbkwTFr74VdJIt3SMui8kvqH8tLlHEamZPe2SU96ZA
	 8wUbR3zEqjelFST3gOzH0AgKo5uHYgWTSpNxmAh5Oa8XrI7rQvX2QXrjYEomQndkGd8/1
	 H9983Sd6dSE5yV63pfVOn0xe+0DrcW4A+XlCijdJrjLtEUQppkFpj7cL2GRYr4ERZtjtL
	 IFxgvdQvhX+rds7eamsB+rCYttnOhmn5levCx8DNwmqDZP8Kn6D6J31/hIhujVO9p/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZzkyPkRT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA12E606A321
	for <mfd@lists.linux.dev>; Sun,  6 Dec 2026 21:07:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZzkyPkRT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 792CD1F00A1A
	for <mfd@lists.linux.dev>; Sun,  6 Dec 2026 21:07:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796591246;
	bh=8sV39vqHW4ACk9PpiNtp1qz0ya60ZYRXhSDlIfWz1Vg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ZzkyPkRTA3ifA6hZsL79yULTGEY8Zwz3hxYbAJHhqB7LDCdDre7RlXQ5UQx6cxALc
	 0Q9EpK7AgS3X28Ui/cJ9GvFGdNkCRH/yXjjNJvhwR9WOzBmvILr37ABOE1pKMPUGXu
	 fVNe9if+YE5aBdVdJ/rh7Wj1X8SP0Ai4A0zIEIvOQRvRLFxmD2mfSeSskPkThIPesh
	 jtXBQ1P6qqC4eO7Jrnh7EdJMgd1A4oXORWS+iVvLz4Zpg4fhxOQbAD7+VQRbSWAClX
	 2VEJV7emh5H5MW91UdECwMyx9P5GDgpL7Y8MiMEhh/Q3QC7Ca8S2fGYEmHEyswawJS
	 f17MQ4TgJev3Q==
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c39f9b64c2so166468e87.1
        for <mfd@lists.linux.dev>; Sun, 06 Dec 2026 13:07:26 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHN1ker2ilWArAjkqnsFTKPG86DDdMax02J0XbeMsx5wFTywfdvIRBs/ZSEshkjSRcMCZA=@lists.linux.dev
X-Gm-Message-State: AB4q+uHJS4z0lKrX0FqRT3Ji3wdwtKsooMS4QqRMyQbVhhAD3wr9Lvq6
	PENJRqUJCeqdvhdPmo2ADX8QW7Z2AGSGljttTYUCLeUCpdQcv2P7VgNbkt+RvQhF9O34AKO1iAO
	Sepd3TcN8TC8XlqBIyg7oQEbF8MUesgs=
X-Received: by 2002:a05:6512:124e:b0:5c1:ac33:5a45 with SMTP id
 2adb3069b0e04-5c37988e483mr2637090e87.4.1796591245272; Sun, 06 Dec 2026
 13:07:25 -0800 (PST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261206193528.136838-1-wafgo01@gmail.com> <20261206193528.136838-2-wafgo01@gmail.com>
In-Reply-To: <20261206193528.136838-2-wafgo01@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Sun, 6 Dec 2026 22:07:11 +0100
X-Gmail-Original-Message-ID: <CAD++jLnaF7uAppoachDVd4Zzy8xm0Q0bHAz6fDLG7Fn3ADLLLg@mail.gmail.com>
X-Gm-Features: Aa3M54pAy9RLjVZzMg_7leC9Rbn28d7kRB2qX4pmEgp3mmjbEcCbHZ23xpAuf6A
Message-ID: <CAD++jLnaF7uAppoachDVd4Zzy8xm0Q0bHAz6fDLG7Fn3ADLLLg@mail.gmail.com>
Subject: Re: [PATCH v2 1/4] dt-bindings: mfd: brcm,twd: Add BCM47622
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

Sorry, I missed this:

On Sun, Dec 6, 2026 at 8:35=E2=80=AFPM Wadim Mueller <wafgo01@gmail.com> wr=
ote:

> BCM47622 has the same timer/watchdog block as BCM4908 but a larger
> register window (0x100 instead of 0x4c), so it cannot fall back to
> brcm,bcm4908-twd.
>
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
(...)

> +  reboot:
> +    $ref: /schemas/power/reset/syscon-reboot.yaml

Don't do this, let the watchdog handle the reboot.

The following patch is already applied:
https://lore.kernel.org/linux-watchdog/20261015-genexis-xg6846-watchdog-res=
et-v1-1-9577d65223d5@kernel.org/

I don't think you need any other patch so drop this.

Yours,
Linus Walleij
