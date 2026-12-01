Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796114197;
	b=FrptC11VI9VxXpMpkcGOP5eJTiIcyb9LkCrP1o/E1xgjL7OSTDppEPRo426LMV/sRBs5
	 4d+g49QCYx6AWSBuJagh0aRfOwKYm/Ueu4R7ZQLyQOXViYaB9KyBc0fJhOmFU+q/7Cr2L
	 l7Z6aoutNec8uLA6SGDaoomBGQVvdz8xhaTjkDqXMLrl36LplD4IqKyBvxHEd0Pp2eVC3
	 JgrgTaaAJMy8qZ0rXG469ebMeUGhrhbxNRjXXTO5RCsSJ81dUnS+LsYnmGhkVzdA4lSv1
	 AiXZBMWc09zgl33yBup0LQj8p3N32ACPsDFc/rYlkajdOQWN3/9Fgmg5jD6rgKwgZiw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114197;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=EbJbtdkE9HvCSHrE6hxBXNy7cXxXFZusxD5vDAq0zEQ=;
	b=fu2eviQkVMsCIROxIJh0xdVxQciJrKX9IRVoeDgM81wM7qHP8sU0ee1ojvk3mZikhAQb
	 lfnnuIoukhfotV2CaL4dCdGZNeoiPKZJtnI1X83Z4weSBgelHeMzDzWMvSN+GgSdEZOg3
	 aDxMVF8AoZj0tfAvAPdExbFoOa0NA3Ts4FvsGudwD5/iqiVLZ+viU94pU9Zhl808MEV8Z
	 PPr2M91HhFCobTl+TCPSE4D2OczjTiUNo2dm6TyC5ctY+MHdYk8khROZdTCjCN95qBsDB
	 P1iRaYUhGacyABjaCJ+VVat5G7B08fOAjT8+uzlc3x1QjT96gDVffS+5teiDwoePI6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JkLpUUv+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h6Qbf3xY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B24F606A336
	for <mfd@lists.linux.dev>; Tue,  1 Dec 2026 08:36:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B24F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JkLpUUv+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h6Qbf3xY
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B18LS3e3573244
	for <mfd@lists.linux.dev>; Tue, 1 Dec 2026 08:36:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EbJbtdkE9HvCSHrE6hxBXNy7cXxXFZusxD5vDAq0zEQ=; b=JkLpUUv+XzI7zVkt
	tF+av1CsD1nlkRV+SJmnxOXMTLgbdctveOK0HgQx/im32/0qbE6utiA++l6AGoOO
	VPrDO5kJU/vUSfztvK/v4zSFXYodXEEXI8dGYIGrd9MNV3WREKnUNpAj3jPLmJQS
	kYHx63PqU8mo8/dOlK5y0iGtdR2OtA6lA0iXmNxyNHIUdAaGvl9n4eiVCfID2s1v
	PzdeuJDC4z2ZVwP1XGoGrYiyDQJcw20p/AGH/yh/kDviOqtpb0EPpH0BTZkpMdUT
	9Jv1sfh+CBx4cTabIJhxfbrB/hlgT3Trpj/nXgT4ZH/8Jy/KZjCqBxRzo0gWSfnH
	CSPHDQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tng02bs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Tue, 01 Dec 2026 08:36:36 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso1651881a91.1
        for <mfd@lists.linux.dev>; Tue, 01 Dec 2026 00:36:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796114196; cv=none;
        d=google.com; s=arc-20260327;
        b=sHQp5KwE4MUGg+y29+8OCfIKSad5vMbuGN8kjJ1JGIn0Xc8ht/IVeWqwdr0MXpjhzR
         I5b19VNCLF9SK7ODPqCd3Nd26u1KNmy+c4n8rBt4ULzVo013ODOJv6KBNafEPerar5wJ
         6lQJUXAd8pLReDGWW/SCokK6rRsZn7V29Eln9w/AwLiKVFsaP767YrYLUnjlP/aHR3hE
         fscwCgT44i2c+3BXj8XzzZz5mzskgxHTGT9C+RTa4lQoQsYL6TXFaTlJx1s6+o0psNEs
         dUt6euj5ldUTbWEtt/KbmMZRPyES6SbkpwXyqglaro2ErhcaJ2bgFKl/7xNAytKkt4jx
         RqTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EbJbtdkE9HvCSHrE6hxBXNy7cXxXFZusxD5vDAq0zEQ=;
        fh=lbhbdGW1bXdMpcDWApLXDWAykeW98o0GGf3h4rK+B0E=;
        b=bwKZnJrD1CrNn7XWHXGzoZXlFlY9Ul830NBiE1684pP0bbDUoHxJaxnYc8v+kLTtD4
         9r/D8NQAKrdkJuo0xlCD8zKVGRu89OOWF7epA+Uss0FMCS89sqLPDBVKQhL8ENku04Tp
         ox7Fcvxu8DMLTrKWic1/h5NiJx1m9gbhI98PK6y/gI1IjbunAp95X25YC4KxL+vdHHgz
         pFdBkTzpzT0jrOHyhqTZHq2ffhPmag3i5VksytM53LFd+gJZRLFF8kN+csTGQ1axHFfm
         aUfynQgbH6ADCVj1/BXjYLuycXF7eg/X3g3Jyft4BDvbVhRwEUjfhniNDPM0i+nVO6Zh
         61ng==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796114196; x=1796718996; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EbJbtdkE9HvCSHrE6hxBXNy7cXxXFZusxD5vDAq0zEQ=;
        b=h6Qbf3xYsjHdAzjUCeuoH/lfcy4QH0FielWemlmosDnJ94+XOwFc4q1Mvu1lNindhM
         +lDxL0GQnpMcnqKOKOUjxfBB6xgUY/JcNaoxyG18ruemtE1t1GE62ii2mc6/fTflr1C7
         eJkzrZpTRa5vkTewxIQSMMvQ7PP6sKaV/HRGj7wpu5oHO6BnTIVqXaRnxsuOAnpEd7MH
         bzBsY1NSokN+pwmySW+rxFOrPz1VL6Slah3FDn6eXsoe4DpXaXgEJp/DAIM4wFonneKv
         TgMVDtqvuJhHa+T/1BZECwRwrgAeukm6qoToaG28trctBk3jK/LJLIbeO9vVZC/m2Lc1
         4qQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114196; x=1796718996;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EbJbtdkE9HvCSHrE6hxBXNy7cXxXFZusxD5vDAq0zEQ=;
        b=ADvKcDwl4DvnHSmM8Jddu5sHK8S1d5mJbYk0KEljiDGICT9YidR1L0Vi3nSSym1xqw
         bRfUulzByzWYCrJsKeLmCAu9HG1whK9K+7yek+8NPv79JeDvIAvbjl4hv/W7YYwePeF5
         KFAdaV/zo+IblVvp7iLduMsR9F32uaSfiTp/A4KHipegLIbxtAXYs6c9o9VuANLLXkFQ
         ZBseQKwh68DvmmLNuOF3IPsdeOKuAcpBNjdYH7nEjAWwfahUPRHu04pCV4rP0y8YzWmo
         O4RY9wvX4+tHnY0LEKDdZaIAnALDkN9ZE5oVxyzAJjnwkCggV1s9I9cYSP6Rv1MJP9Za
         xAJg==
X-Forwarded-Encrypted: i=1; AL+hErHImf8lbOk7w/3TxXxU6ULWU4MPvPzmletp1MUhoj5pIrISOWNQvaTX5a57pj33cMboC2g=@lists.linux.dev
X-Gm-Message-State: APuU4Z8VNF3RZfy5t+0TjjJXVACiflC2cYnb3MBljvtHZsrJtCH9JIpv
	pyZoL6mrP0QI2ax3SbPGNacVJCHThJgKMj1eGQFg6K8v9wiQs0a1CJTy4S3xHhZt1/2yslmum78
	754sO9kIvfQ15clhUHO3Mo9BmyxgdlgGPo81U8zGESesxw7mqQaIXV6vwRmbipf30iWfTtgi9xp
	nPe/2i+MEX/BAEDHoLXh5cxAUaFF0wgw==
X-Gm-Gg: AZFdTZdDHmBL2aETzpCeJX3CfqRMRPEVflfRIOjMBPgKhLWoH3FvDu7rncGGyG7aGFO
	/PSHHGku9NiULXTqBthJv6L2bFxXaoNTobgeo1njgV2yZz2y3VZEn/XeFQ0GGjk717cpHYFdlsG
	ZN1uIiH+JhkQXe6CutvbgYYGhD4rF+zn17uRi67lGS5S+W5wKRSNrvAG0E4A==
X-Received: by 2002:a17:90b:5287:b0:3b0:d35d:bb86 with SMTP id 98e67ed59e1d1-3b41c8fe261mr36257139a91.15.1796114195820;
        Tue, 01 Dec 2026 00:36:35 -0800 (PST)
X-Received: by 2002:a17:90b:5287:b0:3b0:d35d:bb86 with SMTP id
 98e67ed59e1d1-3b41c8fe261mr36257112a91.15.1796114195334; Tue, 01 Dec 2026
 00:36:35 -0800 (PST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261120-zx29usb-v1-0-b0433258e51b@gmail.com> <20261120-zx29usb-v1-3-b0433258e51b@gmail.com>
 <CAPx+jO_zuvcNnBWqUKJHJ246xEDb=FbN6FYKcrN+p6ERmjg2tQ@mail.gmail.com> <qBBdBMwWSaK2Eq9RGMmPfg@gmail.com>
In-Reply-To: <qBBdBMwWSaK2Eq9RGMmPfg@gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 09:36:24 +0100
X-Gm-Features: Aa3M54qZCp23OmPo4t32xjWJdJKFa4uUaaXXh1cJPFf2BmV1k5GPCJlVqOBSdug
Message-ID: <CAPx+jO-TqJzaamp+d8mEyKKYKP3a_qyXimh=GTRzTPRyR9Ok6Q@mail.gmail.com>
Subject: Re: [PATCH 3/6] pmdomain: zte: Add a zx297520v3 power domain driver
To: =?UTF-8?Q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>, Lee Jones <lee@kernel.org>,
        Ulf Hansson <ulfh@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>,
        Navid Ghahremani <ghahramani.navid@gmail.com>,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, mfd@lists.linux.dev,
        linux-pm@vger.kernel.org, linux-phy@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: ch3i8vOlXHPfI3zjNj_HuQOJ4XPsdugH
X-Proofpoint-GUID: ch3i8vOlXHPfI3zjNj_HuQOJ4XPsdugH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzNCBTYWx0ZWRfXwanX5vQuYjQL
 Ym+SZPRCSh+CzijOC9DbOjx7CasTE3UbwpmrtnAVfdlVb3790vEV3JPjnczal8efhABCO1+qgYU
 PDUaqGujG5MZ48q10LdBF9vuBq+EN9J59+4jgOdhCXdAIN1+V0OXx4EVYLRWyIJtg8Dv6yggzao
 2i938lQWIzBZTdOpG4PhoLgeqtYXIs4bXsv0mKVdcjQ8K2JrS7bz9PWE3ImBkEQvXannCyunM+k
 DYFrRAlLg+DyevgGpn320wlyE81CY5CJhwmuXK4OoXGcqu7ItcH+qfc0OZM7dNBQ7WR6kLWF8fl
 PQX+3HFyP5RDHfeXyhdEz/e9gSKmDXXirQJTIEuAZrIFpS3oRXKDBVRaY3iBZ+TNi3WGbsf2iDL
 w2aqqLTEDh9d23tLs1T7NhP3gkgxYn7SEBSQbLZjszB5HGKQPKO/r7oiYlq7i+bkBBMIyW4v9G5
 he6/6FMQ1N3VypdBkUg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzNCBTYWx0ZWRfXwhr1ufMu16X2
 7AL7pErvhBnsMWNs42om+gSrLpA2EFTRu6w7KOVuXVSo5oMEXLnWSzofQdsIjq9Qka51GtwxfRY
 kdBI2NDfohL6SesY+ujD3y7G1uF6Lr4=
X-Authority-Analysis: v=2.4 cv=O5ysLx9W c=1 sm=1 tr=0 ts=6b0e8714 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8
 a=BqzBqfVobp0Nmh0kSMIA:9 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010034

On Thu, Nov 26, 2026 at 7:09=E2=80=AFPM Stefan D=C3=B6singer
<stefandoesinger@gmail.com> wrote:
>
> Hi Ulf,
>
> Thanks for the review!
>
> Am Donnerstag, 26. November 2026, 15:26:20 Ostafrikanische Zeit schrieb U=
lf
> Hansson:
> > This doesn't belong in this particular driver, but rather in the genpd
> > core. In fact, we have a proposed patch [1] that is being discussed;
> > but the bigger question is if we need genpd provider drivers to be
> > removable at all.
> >
> > What is your use case for this?
>
> It's extrapolated from the clock system maintainer's request to keep clk
> drivers buildable as modules. The pmdomain is even less critical than clk=
 and
> can easily be unloaded and reloaded, even though I don't see much practic=
al
> application.
>
> I see the following options, in order of preference:
>
> 1) Simply remove the device_link_add() call from the driver and add a lin=
e to
> the patch description that this is deliberate to maybe shut up Sashiko.
>

I suggest to start with that and consider a fix/improvement on top.

> 2) Set .suppress_bind_attrs =3D true and make the option bool.
>
> Note that the MFD parent is tristate and unbindable, but that should be o=
k as
> the pmdomain consumers target its own node.
>
> .suppress_bind_attrs =3D true combined with tristate isn't going to help.=
 Unlike
> the phy subsystem, pmdomain doesn't hold a reference to the driver, so yo=
u can
> rmmod the pmdomain driver while there are active consumers.

Yeah, we need to manage module_init/exit as well, to prevent the
module from being unloaded.

On the other hand, if there really is a use case for this, perhaps we
should accept the patch that is for discussion [1]. If you think it
makes sense, please reply to that patch.

Kind regards
Uffe

[1]
https://lore.kernel.org/all/20261112-01-pm-device-link-v1-1-8932e0862378@ke=
rnel.org/
