Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796029749;
	b=KXvffMyT38Jj6m4044CvJoLOudITQzIeIz/Bq67vRVmPul7mAPpF9Cc5xMYsLBkH408R
	 ls7AdGOJvssZgZh3P3edExEixciFJAKQCA0rRuDNIeYhSECjpBsj5Pk30qq7tWM6413iI
	 8+Rh7ZBb0+0H4X83R+kQFhjm67IK8lbtxhkEjmdeZ21P5VE50AgVtMJRbiP1BZAdKcMMa
	 C+WD+u0+lpsBZSk1eJaPqql0naeUDspKrQbmSkQAPSM3bUPkJKsYlSiz63HVJuX06qSGA
	 mpMjgdpQHucTLXjeooA9HbDzIxEV0eo8Ot4X/zvMs3Gj4f+UNB2FGkOAqm0B0+YIKFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=iQq/S4JrbdG10bwaSdDfxqleka9mzsRBAjzgSe2/Azk=;
	b=cMOPtJATkDiQJ4t+bPtLz0YZQB0mNaIZlgp0BA1yhTIeC7vZO6mAvI2jc/+cllsN2TV7
	 fG7cpBR6JN2mGynKeSzkjVxRJcLytsvasFxk82vlrgKhWR8Tn1LXJG9t47zGByg4v484n
	 CpT2SUgqENQsVuYRRxBjWn9He91MSPaRuJLA0FmGB5H3mg3A6iJIzhXon+40O1s3izQzm
	 2V/s5CUPwd66bMY486DVlSHMvEZDes8aXdkCwGad/zDyM+a4GoDh+Mdokr9tbcoFnE/Zp
	 +mpYfA/8OP1rkCE9ojdVpMg0rdcd7K/oCgNTucT2nHPeozBdL9PALHYPq9x19SiQ6uQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zyrnZHak;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F620606A325
	for <mfd@lists.linux.dev>; Mon, 30 Nov 2026 09:09:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F620606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zyrnZHak
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386bd881d39so2837079eec.1
        for <mfd@lists.linux.dev>; Mon, 30 Nov 2026 01:09:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796029748; cv=none;
        d=google.com; s=arc-20260327;
        b=GlP177+MTBBlbDQb0JhIb0jvsQqSUVUoAPaKn1O4X6qOHYqSFComUKzZIzHMRwfWBA
         ZI7Z8XfJZI3DcMB6Xe8H4ChpgMGMU5RTXntJBQ6o95PecBFVrpQmA9MNyBwsKwYv6JJE
         V7LCrlGlT5IGdtVE98BXZZIoxyf5xmJlD6qMOVUC6yR5PhaAiPdG3HjV2lxw1kIqg6Pw
         RIWDmNq1y6DpTGF7epwHhInUt6eWT28fyauq/+w3cZI+opEREwhgWfUnwno/wyA2ViCR
         zOd9iQ+/iG94kGX93Zs+cjqpJmVC52V+bAT3OpQqRUO2xLIdnGDDWd0JjIfDYCC+Z8pW
         VxgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=iQq/S4JrbdG10bwaSdDfxqleka9mzsRBAjzgSe2/Azk=;
        fh=CyjjgVne712m+1qy1jGdMhUYQvAbTU1BX+S/2kSL6sA=;
        b=hlFU7Jwym9e/i8/F4QWlUaY6vaeTrGIsk2Y84tE8/mBud0elDy2KlbauCpPAPGregp
         W2iblowxWeUc1hrV4aEmfme99QS2mfT6ZTwzgDO5B+y4iUI61a4tgE0e2V2Ijicn8AY8
         MCs7Qz12IL/ewh6GYyJjh2irv9ZUamDjJFD5zGeVIh8tzZnwdSwqwY1a854TTj+Lm+tL
         DtS/OvBosA/53+lY2YK/ON0KjXGDxe/mVXheJ9Fiqyd85mQbZq0pwevAtg8emPW9Vsg7
         VUGdNFojHzWBBTEJHad9N6DTmMfw6E9DcOkFdelK3aTPnCiqWIBsjQYSH7jAg0CPS7SZ
         UVOA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796029748; x=1796634548; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iQq/S4JrbdG10bwaSdDfxqleka9mzsRBAjzgSe2/Azk=;
        b=zyrnZHakjx44xtYo0UN5zeoy30GXPDy5GPRZ5K5CdKRUQfHuFXvB6emxeozGZWFgR6
         Gy2fD2iJ7SWgP3xQs7pUGRs8U1rWr41hcSeNXe/WsT8erWEpu1yGqTmtEfA1kSOmZN/I
         SZUDhxhPnZSNURZJaN+Fc4EVoxusFpZ2r3Cq/GimXdpL7n93sMNGAIgJKf8W3JXHTV6u
         mvtxHVUFnBdnFwGe0cgqDB7cH0jDCKNRt03PIl67shXHIsDflJGYvaBQn3mOwEyHgNC5
         RfzP+ia/vOechrTwqAhfyNrYBg7JjK5PUmElU1z92O1cnNLL3y3e7j8+w4CuGCfOyfdo
         Vl1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796029748; x=1796634548;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iQq/S4JrbdG10bwaSdDfxqleka9mzsRBAjzgSe2/Azk=;
        b=oodf8wPTl5kt8MckUsW4boOTpuMM/7vFvAjSH1yPqEMXFfoDWh+aYLKe9AX9lnRklQ
         T6Wq/nbFbDc5zdJoKQRjKmuwxTrg/sVZCZW7C/dHugT9AmPG+X4zjhIhF3lku944Sjiy
         PkovjJVSyIfzvy/4APiY4DGwYcb0n5hezQs4kdh8D3OFZ/sqoGAfM1mzyuWqn83MDja/
         XVYHR5XMTdQKtw2jnrJcUg7zNAtYQFXb2U7UQpHqfjp5TVhTPolxMCkbyVAeHcCTZLL7
         mEeQxgDRNSdIyrvmqNSvCX4Ak6m99edQKfDMEiZu/1SgcTD4AQiHxnT01lscyQtLiAY+
         Qcag==
X-Forwarded-Encrypted: i=1; AL+hErFOWIsSQOAv8+lyaEK+nfWdphoJJc8nMDT8XUiteXPtVQVKhgXOQJiyOd9Y3pBli3lJdQM=@lists.linux.dev
X-Gm-Message-State: APuU4Z+r89pRrIlCjw9EpVGygsAecNfATiYFhkIr9pZAdlU01xgbtSa4
	MJvvp7+H3c1b3tYdA7xNj/65BeYyeBRLz4+vmQUCYjMjIxIo1mzasNVGDAbknE9aEpuFhamSjQW
	jue1NDOW5ZrpJRBTIZ/j2Gci0WpDkFkg=
X-Gm-Gg: AZFdTZf6pFJGReTmmCpGP8yrgE6m48x2P8W4tDkcTH/3JQolXKdA6kTbzAbx4RJ1eut
	cKAWcYm03qo4f7bvNc9fxZL4et3EKK1YndWz6qf1ypsjT87XNjmrdFbeOMihC5AGLiSDUziWOyO
	GvtvyoIwseBTgLq7U0b7CDULTZ3f/RXKFMHRp91zaMRhwte2uH9b79GsN4VvMNPZ8tT2Emy95B4
	OQ9v111LWXFs9vyZRYbM2goeN37ewlTD445sQgdosUf3VnMxZqF0DhteuId8RBZT7dJAOXZCeAT
	s6I21HQ9wHLlINrQY/60158r1+qmI99IDo/6+5gCHkovERsIYNLOFiEHrPaZ1Qiawd4t4y2dsq1
	2NyzAtJXkl7yHgauEk04oME5WWiPwb94fQaAez0b8x3AOtASeidMQQvbbnwpl1uRSVH7/2yjLaz
	KbvZ3ZJG/iVeER7cJ/pT3TegFYjHUeSA==
X-Received: by 2002:a05:693c:42c5:b0:386:bc42:b5bd with SMTP id
 5a478bee46e88-386bc42b660mr19899121eec.25.1796029748264; Mon, 30 Nov 2026
 01:09:08 -0800 (PST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261115085826.89641-1-clamor95@gmail.com> <20261115085826.89641-5-clamor95@gmail.com>
 <20261126114728.GG38590@joneslee-macbookpro.roam.internal>
 <CAPVz0n138PXP88++q4QXiao-7=nzade=e_jAdfKK0_xsEyPtFg@mail.gmail.com>
 <20261126124719.GJ38590@joneslee-macbookpro.roam.internal>
 <CAPVz0n1xgOqusgO23pXzZdaq0A-j0NyX2PvYPyzrzrqUfYM+3Q@mail.gmail.com> <CAPVz0n3UgNrS1vJnPhbaEFN1rPMyM1eBHHhVt8X+Vq_Lvc8p1w@mail.gmail.com>
In-Reply-To: <CAPVz0n3UgNrS1vJnPhbaEFN1rPMyM1eBHHhVt8X+Vq_Lvc8p1w@mail.gmail.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Mon, 30 Nov 2026 11:08:57 +0200
X-Gm-Features: Aa3M54ri_oTcTvMJgqNsgzXMUc8eDl52AcCyXeZ0AoQXKhgf0CzxsWZ5nTaRJo8
Message-ID: <CAPVz0n2Rj2EKpKtFcf7o3LbSQfsUJjgNFjFCPvVYLqE3P+tsMg@mail.gmail.com>
Subject: Re: [PATCH v7 4/4] mfd: aat2870: Add support for VIN and IN-LDO power supplies
To: Lee Jones <lee@kernel.org>
Cc: Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Daniel Thompson <danielt@kernel.org>, Jingoo Han <jingoohan1@gmail.com>, linux-leds@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, mfd@lists.linux.dev, 
	dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D0=BF=D1=82, 27 =D0=BB=D0=B8=D1=81=D1=82. 2026=E2=80=AF=D1=80. =D0=BE 17:0=
0 Svyatoslav Ryhel <clamor95@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5:
>
> =D1=87=D1=82, 26 =D0=BB=D0=B8=D1=81=D1=82. 2026=E2=80=AF=D1=80. =D0=BE 14=
:50 Svyatoslav Ryhel <clamor95@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5:
> >
> > =D1=87=D1=82, 26 =D0=BB=D0=B8=D1=81=D1=82. 2026=E2=80=AF=D1=80. =D0=BE =
14:47 Lee Jones <lee@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
> > >
> > > On Thu, 26 Nov 2026, Svyatoslav Ryhel wrote:
> > >
> > > > =D1=87=D1=82, 26 =D0=BB=D0=B8=D1=81=D1=82. 2026=E2=80=AF=D1=80. =D0=
=BE 13:47 Lee Jones <lee@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
> > > > >
> > > > > On Sun, 15 Nov 2026, Svyatoslav Ryhel wrote:
> > > > >
> > > > > > The AAT2870 supports a dedicated main power supply input alongs=
ide parent
> > > > > > power supply for its internal regulators.
> > > > > >
> > > > > > Add support for retrieving and managing these supply regulators
> > > > > > (vin-supply and in-ldo-supply) using the regulator framework to=
 ensure
> > > > > > proper power supply dependencies and power-up sequencing.
> > > > > >
> > > > > > Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> > > > > > ---
> > > > > >  drivers/mfd/aat2870-core.c            | 5 +++++
> > > > > >  drivers/regulator/aat2870-regulator.c | 1 +
> > > > >
> > > > > Is this a build dep?
> > > > >
>
> On the second look, it is a build dependency. Since prev patch
> removing platform data changes regulator macro as well. It cannot be
> applied independently.

This driver additionally needs depends on GPIOLIB_LEGACY to be dropped
on conversion. Let me know if you are ok with all current changes and
I will push update removing GPIOLIB_LEGACY.
