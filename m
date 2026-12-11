Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797003463;
	b=AYOjeIAdzcGL7lkNXgHw4mKCC3G8II8IrzEYDdQkZUAWreLTgtCsz+1xqe7IHXgdTiw5
	 80M232Epc1qfkdT0K9Qh83+I1G6iGkAoxe53n5Veyvv0rWxa0aBxCoWgmSGdH4+xAEGBr
	 Sr5jIR7h82Ig+qrE83Q2K4fZDSfOGVWkAZOZhqUB4+L/CmDixbRt4/0AgxHD3eUYPT+tl
	 SFsXodN7kY6C8dzQdlJ3h4+Y4lmu9aC7i3DUAa2CqG4sV9FbjykJmTT0vIO6PPq4Xelyg
	 Bgj92lfciv4Wa3HWvW09oBcJvGoE7+cSIZSQhydR5efc7fyk0UAG0lhG8WEryuQR/qQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003463;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cZbWllYd8K5FoONZmRdSdTJKZDBJjaFSMs/sWz9QAec=;
	b=YwkFG2sEZy/2wrZK5Mf6jX1TruCv+CvtXa9AZgInW9DktQF3hR+rubrt78z24k1NFZzP
	 2olgPYqaeWlgyPfgr4TkKfo8kPsmfqxnq7t1DrsPpV4iHUaY2vfSHVWMF6RVOy00kwTU3
	 1QzTLpjDorrCD0/F237MWXcn2N+WnnGybdnwSfhNJ6Tcfyn1TB0t+jcAsOgSwLRGmEmv9
	 rAQk9E9XXWLmybNywG1MS1Ezgmr06q8aGQYKacPEjcXXXHtVYzo36UMeo+nCEzR9LOL8o
	 W1hpd+MLhc3tCtlzWfxRLvZxPVtiIlTZQ8l5xSmblgV4X1Ny9Af2sD7RtMXosu0lLPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cpyPWq6O;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GZ8DnKaV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43291606A327
	for <mfd@lists.linux.dev>; Fri, 11 Dec 2026 15:37:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43291606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cpyPWq6O;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GZ8DnKaV
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvd743192715
	for <mfd@lists.linux.dev>; Fri, 11 Dec 2026 15:37:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cZbWllYd8K5FoONZmRdSdTJKZDBJjaFSMs/sWz9QAec=; b=cpyPWq6OzRocmPHm
	f8dOW0E6nnRaKjFfCVBCXNM0qD/lhmjpE+obxToGeLYSIiZTqQqmhK7RD65dlptF
	WC/BonX+duqKDVXil3HzBkFYGX/78utTEZQCAvrRa87YNmtPL6OEmL1MtnvnZVBM
	JX4KYdaYSReq+ngPWM1Iuy9/9EpP4r7WiZgdlIXD0rCjYOIfL9zoyQ/3gQFC/s9Z
	Lh4I9mLVwVNq4NkLhbrse3RISmMJbaB3EsrcI2r7mvYdNWXYbabQhr6oSPUA3PjG
	t7H//+phanLXf2zGGSc+o2S2U/dx1j6AmhCViLSRZFzJxYw15pngLACee3vV6MRf
	9skjew==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6fbb1nb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Fri, 11 Dec 2026 15:37:42 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b5361fb600so940087a91.1
        for <mfd@lists.linux.dev>; Fri, 11 Dec 2026 07:37:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797003462; cv=none;
        d=google.com; s=arc-20260327;
        b=EZiSBYnv8KRMaPVsldVFb20w6DGK54hZwjWCSyZrYXqdANrTOHPRBFngVBAZuPTCj9
         7HY2d1CgtIA2K98CyLtfClaIpzNnunSIUys2OMQ6UzfULYIxtrwgiZD6+6n3ROyQBjVv
         FMQqfJ6IkxVA6jGaQCBaJl7NF06VUBA+vmNc+ypoo9pVqfQhG2RAnprYH0mhP4jwIHQB
         Aoa+U/jyvG2r40UfpEk9RHfB85dtTlv9S/NSdVsKuxO+B7eEfRiEV60z2DFmlDA5Msih
         ox7CElj9NyDSb2iOvdiSJqXkZIqrNeNjDf10+NRq722mDGXBWiG7FMyfLSJ9ZrIPP+By
         wFHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cZbWllYd8K5FoONZmRdSdTJKZDBJjaFSMs/sWz9QAec=;
        fh=A3zoSg+01czOoTkGJ4Xx6PgQMiy/ab7hEC5ycvDRiQw=;
        b=CEVLNcVtWqPjnQbr2pSSKheCmNGQy7QR6rVEizVXzUcjV7x2nT+7tCcylFjBp1UBCq
         NzDFG++7MMSbvg7BRa8PbAVtHpYwBxZ8iuiZ/bwOlYpPoA5ShzXv6JVl6A2SaKgbRKJB
         v8iIcNGm+7LpcT648iF7uOflWB3YN8PwwQQcFtGNsQNKppyMWDcNHB6HoMkFwKPO0Vxy
         rveAitOEcuAIKIkz1plFgP0vC2UHow6E8u/r6F98Wcdma5q2Hq34Qco8vbJg3t6zMsiV
         D5LTMjK6nfCsME4iixvb8Ej6ZFcwtfevgUaGpiuN5jSeT5Vs2uaOKPHoiL+qc9jHnlJ9
         gmnw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797003462; x=1797608262; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cZbWllYd8K5FoONZmRdSdTJKZDBJjaFSMs/sWz9QAec=;
        b=GZ8DnKaVtIuRqUg7O/rE51u7BOko9M5Scdoe42a6Hid648rOWUbHxoaCMNekkXmQ1J
         CpnSYRb9DKTTO9VkkjoQMeDELvZtw6T7xb8orW/BRaGOCLVpSEDQ4B/B5JT2xOBhdx3O
         6Eh/XJxxP7DqMmImxkSaHycdDIYBTGiDdBFem6uyR/xjdDnZBKFIOdKFXB0XwctiHHjZ
         l1HoLJgBOfNu2aJ93ykvEZdWI05HOb6Jcl9Z/5KSBeAX11W1Ble18dXOQ9SkpydyZS2f
         wy6XE505huXuaG/r+ieWZWfaOc4+7jleTz2snbAM9pJyxhYM6mzBOdKOJDKZ5QtZbiwr
         7EZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797003462; x=1797608262;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cZbWllYd8K5FoONZmRdSdTJKZDBJjaFSMs/sWz9QAec=;
        b=h7kn3EfECIqPaTG8+Iwv7kjbn79k8ciHw3Xw2Dcjx/9tJ0s+ndpiSQjN6N4ul7qIhB
         /uhbWJf/DOfcW4gGhUQXATvwkyq0CLDk/J3DSu5aFKqpMiyu8VoRBDdAkiWitNTNYAPc
         i5X5vTpbTnVFEjP3YT8dQF1NPYkueGeA3NMX1mZ6hS9od82C98+PRucl3DblvlTNtehH
         GKmK4IaDr1+PN/mNDHUiycBSGNZm9hYkJtM97BEov+CByomApYgzu7FmZ6ObTA4Y6W/u
         zCUGLdYXNmn6Vnaod5MBo5AtBX5sX0Vts5LLUGmp64Gnl80anYhtvE6DTG8pKGWduNVu
         eEhw==
X-Forwarded-Encrypted: i=1; AL+hErHLTDje8aTIllXo2PIisggDp+VIetL6ogWpV2ncPEq2uT+rHPD2lr30t5a6QW3sFZ8EJ/k=@lists.linux.dev
X-Gm-Message-State: AB4q+uHJnLVg1ffCvrr4I3bnzBmxh44jRjtwNc8fEMNsBYKCwRYed+N1
	9lrk/NqZZgDaRzPrLgiuiDam6SC5bOJoWaR9WwLUOO/XOLVNkVEMo0dUI+bmdQHhhUzbCAizorw
	bPHxKGgjZYP5iBKFNNcVTl+zAzJd4u98pAx1q1PHx5OiBZC+JhXrvQ29omFlj4/PqbtOzrlRNZw
	vmniJhjcRlPZHxnuUPoOLLxKy6fmkQdA==
X-Gm-Gg: AZFdTZeBu2TLKydwvWfdUD5ATqsXPn/6aiVIK0p1w8ir4LN76WkDekteA/EUrA/Hzgp
	IpMfvl5JIUF0nY9MPI5TTvSMEk4DrfRnpuyt93W4zQMhWcqM0by9Bauf9yehjG1LHtDieTZyRvs
	aRwTsI4+qClef7UwkPce33qsv3Mg7PqfzJ+v3iTUEC8oFy2UtDgsgobKsFCdv+XZivNFG9
X-Received: by 2002:a17:90b:58f0:b0:3ac:9176:e837 with SMTP id 98e67ed59e1d1-3b8ba8527efmr2584131a91.50.1797003461702;
        Fri, 11 Dec 2026 07:37:41 -0800 (PST)
X-Received: by 2002:a17:90b:58f0:b0:3ac:9176:e837 with SMTP id
 98e67ed59e1d1-3b8ba8527efmr2584096a91.50.1797003461242; Fri, 11 Dec 2026
 07:37:41 -0800 (PST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261122-xg6846b-bcmbca-xrdp-reset-v6-0-bf2104a25095@kernel.org>
 <20261211090722.GH49569@kernel.org> <CAPx+jO_QBusehuKJ8WJHxBZwHLW-ev+41SQkUTToF-UsbfTBgQ@mail.gmail.com>
 <CAD++jLkAAPt5Zjc8FjaFrKwVXmo-GfsK_5gJpT0PeUPwMqs5DA@mail.gmail.com>
In-Reply-To: <CAD++jLkAAPt5Zjc8FjaFrKwVXmo-GfsK_5gJpT0PeUPwMqs5DA@mail.gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:37:29 +0100
X-Gm-Features: Aa3M54pyy00VIG7Y2cKn9TuzNCWjxpPZGp1q9qAG1GTSkrMOyi6ZdcQPE69UbO8
Message-ID: <CAPx+jO8yNPnn3CHRj-+_FeSivOk44Vd-DEzgTE9P98vAKRaxMw@mail.gmail.com>
Subject: Re: [GIT PULL] Immutable branch between MFD, Clk, HWMON, PM Domain
 and Reset due for the v7.5 merge window
To: Linus Walleij <linusw@kernel.org>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        William Zhang <william.zhang@broadcom.com>,
        Anand Gore <anand.gore@broadcom.com>,
        Kursad Oney <kursad.oney@broadcom.com>,
        Florian Fainelli <florian.fainelli@broadcom.com>,
        Rafal Milecki <rafal@milecki.pl>,
        Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Guenter Roeck <linux@roeck-us.net>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>,
        Ulf Hansson <ulfh@kernel.org>,
        Benjamin Larsson <benjamin.larsson@genexis.eu>, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-clk@vger.kernel.org, linux-hwmon@vger.kernel.org,
        linux-pm@vger.kernel.org, Brian Masney <masneyb@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MiBTYWx0ZWRfX8BHRWb5WeeRz
 T26xbVauw7mK91Vt2mSqiI4vF6NjWdM93AiRpZkX432cDD8em6GH5MLl80Byv/3sBSwZQ2hpRPj
 sCeQmF6p/hE+fPKoT0NzCaCVMjzpu5k=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MiBTYWx0ZWRfX0SJh871glPX4
 sB+kYnyMVuT6jQjbS6zPDmn+t7ztWFb/1B6dWmI83H4GF4TvCIAStdDN3e4KZCml6lZ1NQn+z9i
 kTq5dDOlz9cNZcKoXYxz+tNa1p8LUdWMqOYFEfYowELDhpWptOz2JOnv+duA3v8KCaDxWvWw8iE
 uFkmSyd+2FLheaUfAGb1187nEsXvech3ALdbcnkNEvb9YNE1nZXxDhy7wU6Sp2TLRIzqBTw2q+8
 QuAefc6F9QUUsKdVLSPMT09wngApdWabuJhWIC5OShQ8C0PLmLZRvWM7CCSf8batwuhwDFB8zIO
 lu62xmllRhLHk4gK4osd/DIn3SOl5Xy6eRNKjdWUM0TOp1qKIPW/LWjuI0zbf3DpcLOiH863tg3
 5qHl1DhFxh42JemL3qHBY2IsH5l8OZb/EIv0O+HqBHVVD9k8MwQ2/6bX9YajlkEByMcePuvWYJ9
 6kOXhGsSMwa0tvlXGBg==
X-Proofpoint-ORIG-GUID: ZaHnIVUUn30rK-mfd6jX-afZzLDLnqch
X-Proofpoint-GUID: ZaHnIVUUn30rK-mfd6jX-afZzLDLnqch
X-Authority-Analysis: v=2.4 cv=BvoIUoX5 c=1 sm=1 tr=0 ts=6b1c18c6 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=Bg_4OAC9WBOiayZL:21 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=YbCnAuTVVcHcSjRvd2IA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 adultscore=0
 malwarescore=0 suspectscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110062

On Fri, Dec 11, 2026 at 2:16=E2=80=AFPM Linus Walleij <linusw@kernel.org> w=
rote:
>
> On Fri, Dec 11, 2026 at 12:29=E2=80=AFPM Ulf Hansson
> <ulf.hansson@oss.qualcomm.com> wrote:
>
> > Alright, so it looks like you decided to pick up the bcm pmdomain
> > changes as well. I still don't have anything queued for that, so this
> > should be fine as is.
> >
> > Rather than pulling this, I will just defer to queue anything for the
> > bcm pmdomain until the next release cycle, to make sure we prevent
> > conflicts.
>
> The driver is pretty simplistic so I don't foresee any urgent fixes
> for it this year.

With AI, I'm sure one can find something. :-)

>
> Maybe this was the first MFD driver with a power domain cell?

We have more I think, but usually it's better suited to use an
auxiliary device/bus, at least if it's the same device node that is
being shared.

>
> I'm kind of used to Lee's large-ish immutable branches since there
> are often GPIO and pin control in the MFDs. If I see conflicts or
> new development I just take a deep breath and pull it all in and
> put some fixes on top.

To me it is case by case, depending on how much there is going on for
the driver in question. If much, it's better to get an immutable
branch with only the minimal dependent parts.

>
> The only problem is that all the other commits from that branch
> end up in my shortlog in the pull request to Torvalds, but I usually
> just write that in my pull request letter and that's fine.
>
> Yours,
> Linus Walleij

Kind regards
Uffe
