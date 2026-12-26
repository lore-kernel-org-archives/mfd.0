Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798311183;
	b=GP/sCZeQ8VC7/lMJuPpgsB05gC8qAISKCHp91+roPvvcqUVJKa8psSGI01UJ1wkioPFl
	 GQQKPAJWhe7UZe3dzagMlul3YjJsbuZltZxgyIe8EJTE72kNe6GflbQupqln1oHcDBaMq
	 C/N/iXYoaweLl9qiexJ89/rVSSk1g57GUKN1549FhWNeuEy9mouehtAEuBmKdX5sOZXX2
	 H3Oy+F3aPycO3H7vaVzeFXnU5Ivkx8wGGeaZRztE2iz/ITcUTaIfZMSdfdNe2hoLDCe5E
	 N/cJyP7t3nm0eTVzYjfDYIHbQ5+KgyEcf+sIExM2gyeK/o9ddQK0KO00uOCR8c0jHIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798311183;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8KDlJOoqu/UrO2Izvx2wZwRTgcg1SqHnnRuEZh/orqU=;
	b=FppnOL3BEglDf/ETojQ0WY8mA6pW1izGCNDXduGurswUXFivFauRiHlpigLp+9aZS5Bp
	 YtweozEWTieoMl+9VPPefzsszFc0JXW+/cntY0TLPtEbJ4u+hqjTxUpt6Wngb+NnfYjh8
	 xKauOg3ijLnfFirmhnvRyBqc0clQRmlANQtaxYOhse/9v4cbWswtowCsGBYWUmSEgC3RZ
	 P/AAFqW/gjh6ijZGET4DnwlECiwGYLI10nbypUDiwLHvpZzdYSoRl0F9aeJMdEZcPqgUu
	 Au8gpr8G6FdxE/a1pwBCRoEvnvA7r8ejn4xFZwQRa7HfbdbLPDDjqU83+aSV1YVlFgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dWD16DEU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EDA5606A31A;
	Sat, 26 Dec 2026 18:53:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dWD16DEU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A54511F000DA;
	Sat, 26 Dec 2026 18:53:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798311182;
	bh=8KDlJOoqu/UrO2Izvx2wZwRTgcg1SqHnnRuEZh/orqU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dWD16DEUxIqYwjALgNKPUtlhkRRmDaMxmxi1jvZ+/5aVXO/WhuOnF1eQZcCV5dta4
	 vTBrfnGoTpSKi0BlXLCLU0DS+XqeUPDn9weojnCuXWUv48Rv12pTB0yNYGivWzufMk
	 RNee3KK7jzL1fqyx+o+CWtG2XTSWeFWmpUyWD+n6Tba6+PG6pNGsroARmwb0+T7HUR
	 nJONzPPRfVYlSmjWVtHOwO5fYI4ph0he4eD/QKTkDXlJ2yvfaOPeq7GCleMoRsCwys
	 ZzJ9ckydoinssCle7CIudmBbaPUR51oUwlNJUdVipGHFrrXd7qR37VrlGZpVkWxyEH
	 juGh+PZG0/5aw==
Message-ID: <sashiko-outbox-289188@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] mfd: qcom-pm8xxx: Mask stale bootloader and unmapped
 sub-IRQs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bin Kong" <0x200kb@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261227-lumia-13-pm8xxx-unmapped-irq-v2-1-6ce3f6f818fe@gmail.com>
References: <20261227-lumia-13-pm8xxx-unmapped-irq-v2-1-6ce3f6f818fe@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Sat, 26 Dec 2026 18:53:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mfd: qcom-pm8xxx: pm8xxx_irq_handler() conflates errors and
  empty status
--

commit 44b8e3fcf219ff84563139043f6cf746d3c73c9c
Author: Bin Kong <0x200kb@gmail.com>

mfd: qcom-pm8xxx: Mask stale bootloader and unmapped sub-IRQs

This commit masks and clears all PM8xxx hardware IRQ lines in pm8xxx_probe(=
),
masks unmapped sub-IRQs in pm8xxx_irq_block_handler(), and propagates errors
to pm8xxx_irq_handler() to return IRQ_NONE when no valid master bits are set
or handling fails.

> diff --git a/drivers/mfd/qcom-pm8xxx.c b/drivers/mfd/qcom-pm8xxx.c
> index f2c931339206f..076f0dcb02381 100644
> --- a/drivers/mfd/qcom-pm8xxx.c
> +++ b/drivers/mfd/qcom-pm8xxx.c

[ ... ]

> @@ -184,14 +218,16 @@ static irqreturn_t pm8xxx_irq_handler(int irq, void=
 *data)
>  	}
> =20
>  	/* on pm8xxx series masters start from bit 1 of the root */
> -	masters =3D root >> 1;
> +	masters =3D (root >> 1) & GENMASK(chip->num_masters - 1, 0);
> +	if (!masters)
> +		return IRQ_NONE;
> =20
>  	/* Read allowed masters for blocks. */
>  	for (i =3D 0; i < chip->num_masters; i++)
>  		if (masters & (1 << i))
> -			pm8xxx_irq_master_handler(chip, i);
> +			ret |=3D pm8xxx_irq_master_handler(chip, i);
> =20
> -	return IRQ_HANDLED;
> +	return ret ? IRQ_NONE : IRQ_HANDLED;
>  }

[Severity: Low]
Does returning IRQ_NONE whenever ret is non-zero misreport IRQ handling in
two edge cases?

If one master or block dispatches a valid child interrupt while another hits
a transient SSBI error, ret becomes non-zero and pm8xxx_irq_handler() retur=
ns
IRQ_NONE despite having handled an interrupt.

Conversely, if masters is non-zero but every asserted master or block reads
zero pending bits, pm8xxx_irq_master_handler() and pm8xxx_irq_block_handler=
()
return 0, so pm8xxx_irq_handler() returns IRQ_HANDLED with no IRQ processed
and prevents note_interrupt() from catching a stuck status bit.

Tracking whether any sub-IRQ was actually handled or masked separately from
SSBI errors would handle both cases.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-lumia-13-p=
m8xxx-unmapped-irq-v2-1-6ce3f6f818fe@gmail.com?part=3D1
