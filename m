Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073773;
	b=lf1eVVhbBR/og6ekc1K9//Uatk7y2ZcutcEespWxE+937HZtP6ddrHtsBitmr9JwNnIc
	 8ZLcKqaD3sdjNVfq5tkhdM293s74InwL8mfVLT4a+6u5LrS64naQ2j9X8OqctOVih1CWF
	 FBLu2ai5aXVCB1p3yBvXFMiOi5I3UFSWp6ZmZlZGFvj8dOTGtdC0GwmquMwPAPQr0Zlz/
	 zSIRjUhwvC7znWuvjwG295rnHN1TpfsrqynpKTRC/ZRYax3d4nCDn+0TpsmLBG5DgePvo
	 Qtw5mqSf8a+ANthInxM95723pccJlC1EhykEXHhJJx37mbRqEgEgVxHSSm5oK/i3ZXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073773;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZmCb7Upyr7UH7m+3CbWv5DXp8JhEgiHxwgAmtcP/AQI=;
	b=gGYxebJ3Y7KVQ7M9jXzH3bypTm+ZHpFNAoPLv4gCWgKLqNpiUmQJnCJiqzcG12ErcgR4
	 bRg9/nCdu6VcU2IYCpFiFoei7G08CKjZPgXc2pFvLpve5lpaVqjsSidbEjDOkl/fPzxVS
	 J1hhvUBMmIM3wkC/M5G649oPIvskqreacfDeeRqlBnAPmqDE3NwERERMcQ14aVQ97sQzO
	 C5hA7uC259pCN6iJlTYTIuky1C1GQtIQh7UK339UHNDnoChdIRGIvCAtcHXL0EOnbp8hf
	 J+RH2lPG3EDkw2cniJYasPOFRaDj5S51Y6Ou7MwDsA4x0EUTf+u3X/5k7RuZdLOwGUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MfQOxwfc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7287606A31A
	for <mfd@lists.linux.dev>; Mon, 30 Nov 2026 21:22:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MfQOxwfc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68D3A1F0089A
	for <mfd@lists.linux.dev>; Mon, 30 Nov 2026 21:22:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796073772;
	bh=ZmCb7Upyr7UH7m+3CbWv5DXp8JhEgiHxwgAmtcP/AQI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=MfQOxwfcZo3Wm5bVB/lYVOyF09dN9LQWw5kLh+vmmH1yms0SlTJBXlU/6/zKaeQ6b
	 nqtdaU01q8J0HLT7rPt0jUW/q7H97bHlbpD12OnZy4CX2B82toIpSezG58yzCsneEk
	 Qizo2ZD9EfTQo09zlw509gB3jckfZ65rMGvotb6Gj7msVGcrvuA/sK6n0JzsUZ/ECe
	 z5+uAaiNuuWix3WJmSGAsg0r0b07DZX0/vRIZXu7K7H3Fxr2PeVa1C5H2T/LKKR40O
	 jcl9mZqGguF1kFc1t8LDlcHhHEwnT+63tSRolkFZtJlEsoO/6SMr3YmGtzVcbSSSFw
	 wMLDERZIlOJog==
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c102ad8420so5728868e87.1
        for <mfd@lists.linux.dev>; Mon, 30 Nov 2026 13:22:52 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErESBT/JKlinpzUnG3JDS08SLnpGBEtBjf0WJIypMt6dGI+zZhKzPq2GOHg2Y7xPuCsWZ70=@lists.linux.dev
X-Gm-Message-State: APuU4Z/CAxvzh13lCpcMzc78EQiJdBo32E6rvaoO91Fl373phJE4E53z
	0nWWLjCNOdeAVX08OPWhM1n6/RqGRIMqPznXdyi+jvDIqVORtWNrWdArnTDPk04ybtKUYOq8/IA
	bIItki5DHLEjnjPb0om31vzKaPL6Wf5c=
X-Received: by 2002:a05:6512:2312:b0:5c1:4fda:a97a with SMTP id
 2adb3069b0e04-5c1bc7cf9d7mr9614344e87.24.1796073771217; Mon, 30 Nov 2026
 13:22:51 -0800 (PST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261124094059.3882014-1-john@phrozen.org>
In-Reply-To: <20261124094059.3882014-1-john@phrozen.org>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 22:22:38 +0100
X-Gmail-Original-Message-ID: <CAD++jLksbB4Qh1ONcAEMfZHYSqfiWcMgwxgDU2smLQ07Ga5Aow@mail.gmail.com>
X-Gm-Features: Aa3M54rkeTUIpZHrEGEGnq_bZnmUZn6QxHVUVvcNKU3ezWqLNMlxg7C7stGRPe0
Message-ID: <CAD++jLksbB4Qh1ONcAEMfZHYSqfiWcMgwxgDU2smLQ07Ga5Aow@mail.gmail.com>
Subject: Re: [PATCH v4 0/9] pinctrl: airoha: add AN7589 support
To: John Crispin <john@phrozen.org>
Cc: Lorenzo Bianconi <lorenzo@kernel.org>, Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, Ahmed Naseef <naseefkm@gmail.com>, 
	Benjamin Larsson <benjamin.larsson@genexis.eu>, Christian Marangi <ansuelsmth@gmail.com>, 
	devicetree@vger.kernel.org, lei.dong@airoha.com, Linqi.zhang@airoha.com, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, mfd@lists.linux.dev, 
	Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>, Rajeev.kumar@airoha.com, 
	upstream@airoha.com, Weifeng.xu@airoha.com, zhengping.zhang@airoha.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi John,

On Tue, Nov 24, 2026 at 10:41=E2=80=AFAM John Crispin <john@phrozen.org> wr=
ote:

> The Airoha AN7589 has a GPIO controller like the EN7581 one, with a
> third bank for 74 GPIOs in total. Its pin functions are selected
> differently: a separate IOMUX block holds a 4 bit mode field per pin,
> eight pins per register, and mode 0 makes any pin a GPIO.
>
> The first four patches prepare the shared driver and change nothing
> for the SoCs it serves today:
>
>  1. The GPIO register layout moves into the match data, so a SoC can
>     describe more than 64 pins.
>  2. A function group can carry one IOMUX mode per pin. A SoC
>     describes its IOMUX in the match data: the width of the mode
>     field and, from patch 4, the mode that makes a pin a GPIO.
>  3. The chip SCU becomes optional, as the AN7589 needs none.
>  4. A pin requested by gpiolib is put into GPIO mode through the
>     IOMUX, so no per pin gpio function is needed.
>
> Patch 5 adds the IOMUX to the syscon compatibles. Patch 6 adds the
> binding for the pin controller. Patch 7 adds the binding for the GPIO
> system controller it sits under, which also holds the PWM controller.
> Patch 8 moves the GPIO register offsets to the common header, so the
> AN7589 data can describe its own register table, with no functional
> change. Patch 9 adds the AN7589 pin data.
>
> The series applies to next-20261123 and has no dependencies.

Lee applied patch 5 so I just applied the rest to the pinctrl tree
now.

Thanks!
Linus Walleij
