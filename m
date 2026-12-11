Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796988591;
	b=Gbtj9o2hsD5QaVZspGjyAogNg0NNQ9vylgKi89xDVm/nnzdumum8Rn2u7nN2Vel/GN3n
	 poFuYpXsXjBVdoGeb9adNARJ4Sq6Ku9aQjcsV7x07+5KVK8dNot43jnXSC2j21bOgDdDZ
	 DghUmIzawfNL90wWgcI1qGBDqcTKXNWMcq4540AQrN2cbqcTn+iqLs7rWLmn0yvXZyEc+
	 C+HihLK8jhtw8mlENLaDksqIUlofTuptMAgd6KYzmcdV1lnple5yKAZ8JcqjFR8I9I7E3
	 He+xyupgPe9zHWbxmksHVlP6mcTXky1ISM5Fvvig/DANJe65VB9lPtBqQz9x/cWLTPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796988591;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=unagWH3ssRHQcdx6XWPyDcoCUsJhDh9Dbe4Nv8eyiSM=;
	b=k0rBdr9QKxwenbbnCdR5peY7rqFgmujiqJVyhH9bei8vA4gsJ2/ubzV3QjHuFOW5F7+A
	 aL6hDV1o63uLHpzYdxt/av64LJvqltzyxXpLR8Laafs8Q0FSjb181zY/tqCrlEjn9Gkir
	 b1apRWZT+vtgiUvCxTROf0D+P8+s+TMy0nao3Ka2zi3F+NP4DKFuocbxg6McyaV4i6Tx8
	 bqw/vWCFQGvlzNgbvpZO7/54XcpQPAc2A4rZ/fVHMJgNL/riKIMmjXuEBZ89k9UxijPj2
	 C6Twv5W1bAkD+mpYG1awb8t0+9fuSd7D2aGHxe/JjLkWKnInrm9YjI4V7eD1O97YKGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k3ITnB4l;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T6w5YPLz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D581606A329
	for <mfd@lists.linux.dev>; Fri, 11 Dec 2026 11:29:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D581606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k3ITnB4l;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T6w5YPLz
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pnXA904601
	for <mfd@lists.linux.dev>; Fri, 11 Dec 2026 11:29:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	unagWH3ssRHQcdx6XWPyDcoCUsJhDh9Dbe4Nv8eyiSM=; b=k3ITnB4lmGnPpSuB
	/cvpa7I5lJdsn0V8wKDovNCQIR5RDag+2RGAXox4Zed9sjegWJTAx2bR+Q+q90sp
	9g6iI8yl/L74GOrk8HIUpwZwzdSr55iThW9Fla0GdH0DBxSfQna3mTb41R1ucffm
	VrUsmNTE9NZSh6y04aDpxkrMVUfJugnP71xVZUpdv9WtN4bH9sOAkHBarwFUCZll
	IeWishBfWXpE6YgKx0+zu8nZgDtZFqXD83fy3NSLXv0De/iKiBuJUQqBeg7RXoV2
	jvRYpGq+Oywv8DPO92sgoU3ouVqa5EamCEcIa1XxGSI3g7g/SDTgPJ9G3GvfjXUU
	6levtQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bpa7g4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Fri, 11 Dec 2026 11:29:49 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f053f95aadso6992735ad.2
        for <mfd@lists.linux.dev>; Fri, 11 Dec 2026 03:29:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796988588; cv=none;
        d=google.com; s=arc-20260327;
        b=BVNnuoaoHwcxSOLyA+pgLElbZ27e4Uf6ZWOdVzF/iCse3kW1q6hrhXUQi4L49gfdLv
         E9il8eMt5mAWl07mxcJwkVLYdy254odEc3m49D7G4zTHX1uoi/notVmv/KMvExAimyf7
         7NvTvh8v1C+MSt7+xnbKG4FxvjNl1cm8yPB2GFcETreDEPxUFJ6tHWfCDxnZSPlfzLW2
         +BISn/XE4r43qvAm7e4SEiMljRp5ePfH15bdh14HEKQ3/eqgfJCw7XUWImZSM1RIA/4D
         Vr2BP8MIW0vrDdOXOkJgkGL/zhgREDcKI7yo38tLhV90Amn3EW97+ywCgTT5aJcubXaK
         QXWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=unagWH3ssRHQcdx6XWPyDcoCUsJhDh9Dbe4Nv8eyiSM=;
        fh=VLlJGdkumUyFtSBh+qN6d1GXTr278NF38Ll3gCERNvE=;
        b=Ffle7rGx1gjHLgEbgHJVNCWdzg6PoOvjGohYnU+7L+bAufN4RdfXA0Zla3HLgxKl/f
         Q4wPrCo8jHbLuoE0Km7UGKUotiSXzSK5V5c4K3KbcXJLO+nBZmN+9whh6f3U15WR4X96
         EkXuvpnAml4spo3V89Y/GHG/hz4bEnZYCDSIgzp3/cj/0ag8tPBUdybxGL24UEStsN+4
         EULUpGdlDgEm7b1etsNXRXN9jUDb19fcXdz97mGbWegx9bt4jq+3SWoIHzQ6HzOiJKRr
         /mnpg46ghPl2qck98/bjujg9YZrJPDkETx9+PVR8JGWauQOwrHvBDNZo7+/pJHn3YFP4
         KvRg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796988588; x=1797593388; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=unagWH3ssRHQcdx6XWPyDcoCUsJhDh9Dbe4Nv8eyiSM=;
        b=T6w5YPLznJsdgfUsTvjxJS+i7t4nKnuTSy/P8CGpk9s4Rrjpu85F6eTo00DXQiYAdY
         r+jB5lQuRQ9GaW3unLiy91bMHSWGg2N5EwQhvWQ0nXgB0Jw7BXpH+6MQrvXJcdTaXZdQ
         f7MhC/obmKF1LxYUc1t65wg85cRcffRP7bbGTTWOYkGVMQ9hTiJVKW3qz44ZE77Y3gRe
         eJ7+WG1i8OcXa+MTQaea3Wo8+24Y3UedHqN528HDT29LOLOcKWs+IGk/ptskAxejk+5A
         3vFoh6JC2XawAD9BtSgOXMoJBU19Azo9DEXbd24SZcJiN5WE2yN2dC0/sZ/QZHHJKMML
         7wjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796988588; x=1797593388;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=unagWH3ssRHQcdx6XWPyDcoCUsJhDh9Dbe4Nv8eyiSM=;
        b=HQMTPJrAlUN65XHbpYoQZBAy2zu5lnIe2yVW+NTGBRLgexAytLT4ApNxtC7dMh5D59
         PFrTWaO9shhlMii77ZNgN/hcl9gikYB4gldLelyhlNjFd/LYZIvK+FbZnkhUBYwts8Mr
         SATSMMa1MoqIBKbDwOx2iHlbRREvkt0kpwegJPbIISceFYE9YyHyxqTpV7nZWr+Q9Ej5
         W5Asco4+zvHpDDQRoPkH0eNPIKVlcBP3qo1DOCGsW0G8F2UeDPaX5PSox7MPqgCkcM0w
         AkWpKUsD4KhjIekbiSU8zT83OEMKMi5TqKg7UIDvL7BdljhVF5tfD1yT6eZkzGthiF1R
         rn+Q==
X-Forwarded-Encrypted: i=1; AL+hErFxXAjEdwqV9fEFPw4RhA0ZO7/RX8xPgW+wk2gZPTpwZ5gYxtP6N8VGrP0Sb7wJ9nNFSMY=@lists.linux.dev
X-Gm-Message-State: AB4q+uEdvxexCa97FtTwCJoXzcf7l/4e3HCMurbUazJ39BWlUgbUzHMC
	sWafQfcPGunKV4Od9wA2QOob1EE9f2clBDW+Z5FjFwXEGaYlwC1PtRYJV245lzyxaJkh9hrmtAM
	hwnH4x3qZ78eSjPw9+DdWCXqG7A+vcMn2DUhY2pYnURm9iZRmhK2GRjfJScdMZDMKzaO0aXsAjz
	aOvormwKJg7NmHRSJZuDH5nByvOkmtrQ==
X-Gm-Gg: AZFdTZeqCbuPGUpqOXYL1XhGtaNPnCGx5BSFVW9QhzRfTiQDZ/hPzg3xO0wGYAqaLRp
	GY3F+5pexY1PqYUnfVFGU+iFEsUOJqzl021eacEHUzZfgp4LOTk4WtBxPWded4g0Cl6x/WbF5/O
	4S+vLEPGqMPusa3psNRaOXL4zgTRSVdCp5Xy1zCm58iUnjlw7Gdx0LjNNCtOLB+vzDuOy6
X-Received: by 2002:a17:903:3c4f:b0:2e9:6c15:6b2f with SMTP id d9443c01a7336-2f47bb202d2mr23931795ad.25.1796988588191;
        Fri, 11 Dec 2026 03:29:48 -0800 (PST)
X-Received: by 2002:a17:903:3c4f:b0:2e9:6c15:6b2f with SMTP id
 d9443c01a7336-2f47bb202d2mr23931555ad.25.1796988587764; Fri, 11 Dec 2026
 03:29:47 -0800 (PST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261122-xg6846b-bcmbca-xrdp-reset-v6-0-bf2104a25095@kernel.org> <20261211090722.GH49569@kernel.org>
In-Reply-To: <20261211090722.GH49569@kernel.org>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 12:29:36 +0100
X-Gm-Features: Aa3M54qlIjj0vBD5NPtuSPzK9VeAEFZzrwGznMHSLV_zD6u3Pyg4rmo68rQZ33g
Message-ID: <CAPx+jO_QBusehuKJ8WJHxBZwHLW-ev+41SQkUTToF-UsbfTBgQ@mail.gmail.com>
Subject: Re: [GIT PULL] Immutable branch between MFD, Clk, HWMON, PM Domain
 and Reset due for the v7.5 merge window
To: Lee Jones <lee@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NSBTYWx0ZWRfX3ReZLS+hEkpo
 7G8tuJsCQTX3AuyY1hnLYW0cijGeHehruHNs8yLPtQPGspr6pv2HKw44OgK+i0IF/T4CK/Dc3/4
 tq8Cxzh19e+C2vAQVBncWFzLV2XCeXg=
X-Proofpoint-GUID: V7rC4eemVdOB9zNmpODIlcPDmio-Su2k
X-Proofpoint-ORIG-GUID: V7rC4eemVdOB9zNmpODIlcPDmio-Su2k
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1bdead cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Bg_4OAC9WBOiayZL:21 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=x2PwglnII_wofU0jX9sA:9 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NSBTYWx0ZWRfX7kOVmoRsRgcT
 Jmk9J4vA79BSG2vVzKxDjSwWn9AnZKJ0VszQ2ZH2OHGQzeYQXvoiNyuaDUHctB6dGzbDpYFLqPZ
 vm5R46//ax2n8ZHQ0gR3vfsRgYTGa9L1swRppAkizf6j5TgL/VHlCkAjkQUREj3Tv2z0wsKnttY
 1II+pf6rwKgtXpgoGSVGSl67rd1eLLn/cAFbvq31UL7TIEtlIVWRmwXxwE/KQjOfWu539aD7eLN
 ou5kbTmxccgwvJ/EDSp9zxyJD0Osvo8nnXdMjRhCvIFNAz9JXnNDKYDd1Ntfa1tOcwqSu3Z8w7K
 SuJfvkcAPJBOHjE/M7grS7Fqtw2MXGnL71k3BX2VZrHQNFQryKNjcPquXXJnXOA+2TGjPlXO170
 ooRwdHlVq5QCz7PAL6lUbneHXXmFLMfr8f2ubqAHbEItvNW1QiVZzTod6BRs5Ou0bfbwe20sIc5
 WL144Sfb1xqt2leWlvw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110045

On Fri, Dec 11, 2026 at 10:07=E2=80=AFAM Lee Jones <lee@kernel.org> wrote:
>
> Enjoy!
>
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7=
e4:
>
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
>
> are available in the Git repository at:
>
>   https://git.kernel.org/pub/scm/linux/kernel/git/lee/mfd.git ib-mfd-clk-=
hwmon-pmdomain-reset-v7.5
>
> for you to fetch changes up to dfd4a7553060162cdc220ef82fad72e2b3133abe:
>
>   hwmon: Add Broadcom PMB PVTMON monitoring (2026-12-11 09:04:06 +0000)
>
> ----------------------------------------------------------------
> Immutable branch between MFD, Clk, HWMON, PM Domain and Reset due for the=
 v7.5 merge window
> -----BEGIN PGP SIGNATURE-----
>
> iQIzBAABCAAdFiEEdrbJNaO+IJqU8IdIUa+KL4f8d2EFAmsbvSAACgkQUa+KL4f8
> d2FOXQ/8CJhtdiYI+2nkez5ldqpKgtHXpcm1EVkFVj/meZRjxkv7GxHkog3yVzyD
> nd9mro18Ex0ZFeeSLF9J9nOORwxuAyq2DcHMJ6oou32S5ZB8QId3HUDkY4fx5dji
> Lz9I28HnB/iYz3z0c7La6/p3a12RCeyzh3zZpd0KQaxk1/W5tz7rL3YW68L2zKh5
> l19227qB8oAbTHwWx65dyDsaFNZy/xO8y8C5/uRiQ+Hcy0FqEbsZN8VtszuCIuPZ
> XzgtEo556A1ld/Gq5OQ8VFLflWzo9M6kIbAoPIniLlv5T70WoGFUlLpCM0a7qD0y
> IbEZJaGLZCqfveB00O7SB/4uMcVhZ2V5JaRamDVBDrZVY1DUjpvDAZZgM+TKg02D
> J2JeiDyc/4kKew9zCyH7yFVTuPUra7n4BCrpmY00AiU5dk4i1rjBhbBBzKnUnuwD
> Mr6I83KOlQO665IXGSaetu+1+mQyekxmVSZbjnPI0K2KFDqAERbY2SD16JF8pMzA
> WMKTgTI3hTY8CL7jRegPvwLgIa8dB5Hn1hhpaZhQH5Q1YCcqC7vnIbALspb8a1EE
> Kl34ujuBx5h3pa8fLN+qzyqqjOpOAyL06Spjn5OzQKvv6JWRMX/PedyiRfrzpzfJ
> c9oSr7whuh01R4OHEWTbQF1UoEpttNNxmhz49gVmAGpjlR3HI+c=3D
> =3Dz4AM
> -----END PGP SIGNATURE-----
>
> ----------------------------------------------------------------
> Linus Walleij (6):
>       dt-bindings: mfd: Describe the BCM6846 PMC complex
>       mfd: bcmbca-pmb: Add a shared BCMBCA PMC3 PMB transport
>       pmdomain: bcm: Add BCMBCA PMB power domains
>       reset: Add BCMBCA block resets through the PMB
>       clk: bcm: Add BCMBCA PMB clocks
>       hwmon: Add Broadcom PMB PVTMON monitoring
>
>  .../devicetree/bindings/mfd/brcm,bcm6846-pmc.yaml  | 238 +++++++++++++
>  Documentation/hwmon/bcm_pmb_pvtmon.rst             |  53 +++
>  Documentation/hwmon/index.rst                      |   1 +
>  MAINTAINERS                                        |  15 +
>  drivers/clk/bcm/Kconfig                            |  11 +
>  drivers/clk/bcm/Makefile                           |   1 +
>  drivers/clk/bcm/clk-bcmbca-pmb.c                   | 382 +++++++++++++++=
++++++
>  drivers/hwmon/Kconfig                              |  18 +
>  drivers/hwmon/Makefile                             |   1 +
>  drivers/hwmon/bcm_pmb_pvtmon.c                     | 231 +++++++++++++
>  drivers/mfd/Kconfig                                |  12 +
>  drivers/mfd/Makefile                               |   1 +
>  drivers/mfd/bcmbca_pmc3_pmb.c                      | 291 +++++++++++++++=
+
>  drivers/pmdomain/bcm/Kconfig                       |  10 +
>  drivers/pmdomain/bcm/Makefile                      |   1 +
>  drivers/pmdomain/bcm/bcmbca-pmb.c                  | 279 +++++++++++++++
>  drivers/reset/Kconfig                              |  13 +
>  drivers/reset/Makefile                             |   1 +
>  drivers/reset/reset-bcmbca-pmb.c                   | 227 ++++++++++++
>  include/dt-bindings/clock/brcm,bcm6846-pmb.h       |  42 +++
>  include/dt-bindings/power/brcm,bcm6846-pmb.h       |  12 +
>  include/dt-bindings/reset/brcm,bcm6846-pmb.h       |  11 +
>  include/linux/mfd/bcmbca-pmb.h                     |  11 +
>  23 files changed, 1862 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/mfd/brcm,bcm6846-pm=
c.yaml
>  create mode 100644 Documentation/hwmon/bcm_pmb_pvtmon.rst
>  create mode 100644 drivers/clk/bcm/clk-bcmbca-pmb.c
>  create mode 100644 drivers/hwmon/bcm_pmb_pvtmon.c
>  create mode 100644 drivers/mfd/bcmbca_pmc3_pmb.c
>  create mode 100644 drivers/pmdomain/bcm/bcmbca-pmb.c
>  create mode 100644 drivers/reset/reset-bcmbca-pmb.c
>  create mode 100644 include/dt-bindings/clock/brcm,bcm6846-pmb.h
>  create mode 100644 include/dt-bindings/power/brcm,bcm6846-pmb.h
>  create mode 100644 include/dt-bindings/reset/brcm,bcm6846-pmb.h
>  create mode 100644 include/linux/mfd/bcmbca-pmb.h
>
> --
> Lee Jones

Alright, so it looks like you decided to pick up the bcm pmdomain
changes as well. I still don't have anything queued for that, so this
should be fine as is.

Rather than pulling this, I will just defer to queue anything for the
bcm pmdomain until the next release cycle, to make sure we prevent
conflicts.

Kind regards
Uffe
