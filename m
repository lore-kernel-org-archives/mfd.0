Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796229812;
	b=RZm5sSw131BbujKbCAVjZBIj8b1OPbClFBJvCSHRHavJ1/kgi3ZBS78p3m2lWTheKAxV
	 KfR2PDCsx7LiDJr2XPKAVDbPSLvZRnUNrjJN2Y7zAIk7PXcsI5hD8iVxSieKN5B/au5dL
	 Yr2PfsMQ1NKFIVoWnm5tr26/8m2cDIjljFI9/bv9tskGVPjX1RFVcYAdcf/FHrF6T8wGG
	 SOW4gAI+PqZVHMI/sVYA5kjkDo4rQqAzuzpp4HwDLbUqLtjQDLEZUv4wE0NMBNQEBwt/F
	 TimjJ4sPfQx6A6bXI/RKWmouAdVWnxiAGl3DLLeV5qvZImLZvIB+egsenT8faXebn7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SgjxWuZuGy+Kq92kL+FdbTzD/edxnxEBHpYYm2FHlRQ=;
	b=TjYQl6ZR0s+aJv/agSUsrR1yBhGMDnxwKFQytCC1A8yDe2rJ9G8ljxGqBNPiOil9JpIY
	 hQuMOCdTsHtAkxhk1dwhR9U0SisyDmKDiJiEWeytPhcw3UrnHCsUmSDrYkKVCEXQnt47w
	 tc9JD8ZDlBuGc5Y+8O5kkHShB9ugLJ42ZNrAErt2i7rFg5WXCkfq93A+65lxU36+jrHsT
	 UEJZN7WSOOfBdycak1mXhRyd9luoz0e4cJpZhzYx+mgpM/sTA+Xwe9ugOqdc5tCo0W2Wy
	 V9Mwv3/51Tuyqi+aXMXzxVSdf3vov91SDWdoGw4w7XDrOF99tQYBKJUsqTmEiJE3KgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yYHhC6jg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC669606A327
	for <mfd@lists.linux.dev>; Wed,  2 Dec 2026 16:43:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC669606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yYHhC6jg
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-385d8a00598so22939580eec.1
        for <mfd@lists.linux.dev>; Wed, 02 Dec 2026 08:43:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796229811; cv=none;
        d=google.com; s=arc-20260327;
        b=Tt1OKS4nN95N4b8LkK35GVCWx6D+4ygIk5+Vrxm+Ch/yaWVuUUiWWqL+iNBG4q6asq
         whJKMjTxdU3adOBsuJpNoi8F5XsheQCPpaAbzRdOykBIZxV1OEomheOzuGRefKmveAZs
         cvANEKWY7XPFhcCjsyocwAxxGauhYAF+fweKWkZYWarS7AogZBa78LRlJLYC8j87oa2d
         XZoIYox5WoWx28cmWA+oXp/zwoT2FAMgeQW6kdL2PQiDljsQwx1+BQfbJpLPdTG6vuX8
         Kgo+IYB7vhnZNKlBMmHNbmm3/vKr8xqZblhfV5AlPh0Px+l7TosV+2ebCMZzh5/+8oQr
         MGeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SgjxWuZuGy+Kq92kL+FdbTzD/edxnxEBHpYYm2FHlRQ=;
        fh=LmO3U57wP8yhoj6iZ80L/QJylP+txUKqteUdZZUUpWs=;
        b=edTNwpSeqSXms38XJRE4rBQvgmeLoO2I588+UcFFMy/fIuvyib/LLxj0KFvODjykpa
         wENSrOTGk36tnk72k2E4nsZaUiiLVXGHOofJEs1rYpCFbHsxcPVTQV+PnFOkL4ctpPd3
         oqaebosEg/aFu2o9Lj231U2aoxkvg+OWLnyoWcvHiipCxjVzuofB+al9EmGx42ecZMOy
         pKQsiOMStXc5BCAgzz70MiG1bgMHqtNTZk6ywHtHVlYl1wupcJCESQXxQAJIRuK9rr1m
         V7fG0M4LEztU2yUFrFQhYri2Ad3EqqC3Qp1pfF2ijgqP4bWJmZQkFiSOILTkkDxfwwnB
         qopg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796229811; x=1796834611; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SgjxWuZuGy+Kq92kL+FdbTzD/edxnxEBHpYYm2FHlRQ=;
        b=yYHhC6jgOWJ9S+uFRNEzKwnMnj4g+UzQqQ427DfGZ2oQWRy+RcLA9NR5KhlrlF9RXB
         hlkD71nrjIPmq8hehoGYhWY4Ipv/5yNbqX8C0UHhCj+l40oqLnU7ve/8c4IKDPy8Xhni
         ppsNSXITB4wO4MAVLb78069yOVNuNeKv84h3E+UaKc9XKs0yV/yAFZHks1WTnGC3gzb1
         UObCZnT+NTPdjfsmoWUNtrHSuA4TCRbZZqXSK8D7ev71h4IQ4oUVxaYTqste/i9PIkfj
         0UjVmTeP9CxKYeIQJyIapZFhIwzVSlFlyP90b1Cg5v8SR9Yurr69zK8hHZiATeFBHedK
         DFvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229811; x=1796834611;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SgjxWuZuGy+Kq92kL+FdbTzD/edxnxEBHpYYm2FHlRQ=;
        b=Mxmsz9arw0Fm4lQJnIKoGaSJtzZp8CgC/tQTIlciZbswzps5qG5aXfUCx+LbDK4Bqm
         AUUXtosAIZ4TT7VC+azTSAQI6FPfkcVl1gm+DtbW7TppNjqrOnIGSeUnR6WOLQJb5LbZ
         Ayl9qzIRRtarRgTe91Qnt5NBI7+8tcnzP5w1Pe77j9mBc0C2VgUn1Bb6x7v45Acw+3oB
         nd48QMQkWthj6EpAPj4w1j7rQ9RZ2yBnzY554w+f8RLHq1xWwEzFHEab7l4xUirDx3ll
         PsJ73u1kOaFyN+BTyU1ojLRkNhlE34hyU/wPXUrfTp4SZpdfjZLYTvAI/mnahtRAHCoe
         YaGA==
X-Forwarded-Encrypted: i=1; AL+hErFkkQYT3am723+imfqS3lbKFynjBjalxRv3SrSfVZvRfkp/DajZuPgQ0Uy3bNhm5TjQxUA=@lists.linux.dev
X-Gm-Message-State: APuU4Z9Cqy3krevZDWUYtCN7FjnK9Hme0kvOgRL1h2FkJPKgW73iPkyX
	+vZLI/+fbTmXP0XNnyqLM3iZk1fT9hs8dx1oVI5/jH/VpsIc7F44jCRsAIXxNM3VZsCOtOUXY/K
	Qhxan6tX/MOEBfHwnWP3okDdRwr/4vdc=
X-Gm-Gg: AZFdTZdkeITDx3PEUY0puZrF/smSgVYkdlrAlEf1n9QV/DkuPCi/DFhtXux6gEm0Om7
	TcOnWVPPgt5vuAWyjxz7HAAyE6+PK3B9PMiuuLf1zitSZCI/OVERqRS885hnPH6NayA2apRVIpQ
	qHXLM/0utyry7pJHxkh/zAb7TFI0263CNUbc1n7QVMG5qjYELYIdnKUKu4LA4RtSc+JYEhI0g+l
	RdCeRUR85Z1x/E0Kc76KcufMI0OvFXbnzHY1CisWDYamzIPMBswjthOEeQxNrWqIXiBjysX21jU
	0oO5qHWAQpnkGv+3RY+t90KsK9kOFAPz26IHlXNWjTO8JuqJL2Rx1omQ4s+UUHsAqiKY9hEu430
	9gzW7bJbcVtNWmdjHftdlwdVPCXGE7FoJz5QAVNvby7yMuNHzwLACXl81eofmbra/aI5OIsPg/Q
	yuvdp2U5rlx54WFjqc6cIS/dLaGDw9Kw==
X-Received: by 2002:a05:7301:f02:b0:378:7434:a526 with SMTP id
 5a478bee46e88-3856f8519d9mr39707361eec.14.1796229810897; Wed, 02 Dec 2026
 08:43:30 -0800 (PST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261123150224.199601-1-clamor95@gmail.com> <20261123150224.199601-2-clamor95@gmail.com>
 <CAPVz0n1GzY5BJLUZrdCgJHrkZ+45Kix7VP05EJeiY5FVycwKBA@mail.gmail.com>
 <9a9cac1b-edaa-429e-a5b5-46adba2841ab@sirena.org.uk> <20261202164138.GM43081@kernel.org>
In-Reply-To: <20261202164138.GM43081@kernel.org>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Wed, 2 Dec 2026 18:43:19 +0200
X-Gm-Features: Aa3M54pJEsKDF1CfT_LjeJF38YR6bHyoBcP_41t7DAk9zjpo23t97zVvCdJcL7g
Message-ID: <CAPVz0n3n8H9EBw3p1cwiu_Zt8DbesbO591ri-h3t+N=XNnd7Lw@mail.gmail.com>
Subject: Re: [PATCH v6 1/5] regulator: dt-bindings: maxim,max8907: Convert to
 DT schema
To: Lee Jones <lee@kernel.org>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, mfd@lists.linux.dev, 
	Conor Dooley <conor+dt@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D1=81=D1=80, 2 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 18:41=
 Lee Jones <lee@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> On Thu, 26 Nov 2026, Mark Brown wrote:
>
> > On Thu, Nov 26, 2026 at 05:52:22PM +0200, Svyatoslav Ryhel wrote:
> >
> > > This patch is prerequisite for MAX8907 LED patch. Since Lee is quite
> > > strict to what he picks maybe you can pick this, LED and ADC[1] devic=
e
> > > tree patches?
> >
> > Please send a coherent series that can actually be applied, it's too
> > much work to pick random patches out of independent serieses.  In
> > general you should try to avoid dependencies on in flight serieses, it
> > makes everything much harder to manage.
>
> This set looks entangled with Regulator one way or the other.
>
> Would you like to take this patch and:
>
>   regulator: dt-bindings: maxim,max8907: Document LED support
>
> Or shall I take all of them and send out a PR?
>

FOR MARK: https://lore.kernel.org/lkml/20261127163612.280186-1-clamor95@gma=
il.com/

FOR LEE: https://lore.kernel.org/lkml/20261127164044.285910-1-clamor95@gmai=
l.com/

> --
> Lee Jones
