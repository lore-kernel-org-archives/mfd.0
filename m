Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363565;
	b=rP4EKIQLc2cIYvT4axyuAaj7VLKCkfBcMT1xeMxSlYK+7jDWFC5SaAa1R2voqyyFkcDm
	 xgIBwAbA9t1z4VZpuK4aDHHw0Dn/fxGF+72v3sWyXVLwYF6yUcgnFs5o4QbprZIsMkV1p
	 2mDgHIQXgXwqJUEx1bYW9s5gyH1ORDFbHkZWnFqxlLm6VGu2jQPjrAajoaKkUxUQ+tReG
	 U+2yiOmMXWoni8NmRggA4qacNtkCKcCjmsCd2G8YTP+BKl//yBTz+OBNOZsyWkmC1d7/7
	 rfUXHYbtHg9ocx7aOLqk0Fp09BoBe45daPmm2dtot8oIQw+b/PMBHhbo6AqPRknl7rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363565;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VvFd/cp1dA5HHetn31OSMQQLZ4+afvPa9cXzj9AW0so=;
	b=ro5krQLrI58kGRU4j++wnuJxRaM+HQRcKc9b3yatXLjfZs3hMHPQ2g8WQuUityyFHYux
	 Vrw7H8B+3w/g/CNW78a3OEq11uDtLCL2gkiO1GMaiDxBGONL0Yql8N9m+NI+3TpurdLfo
	 VtB6tNMvktEf6/+azh65jfCmU4okEUufVeOTPI6vID/SMwdwmltW0a60br+b6j0J+zVGR
	 p6MOIe5sexI4WbvGbhS4iix1jNuHrDXS/nioyA6c82+K1RULUYeEvoQwgGZHVu9QVztMx
	 CRNSIxFUOMzLHoaxcMqcWx5s5uVi5k/uRGs1NEypase74ugoVdvJgyvXiQxo8isL3ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JFtUd4Sp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SK2a7cqP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A75CD606A333
	for <mfd@lists.linux.dev>; Fri,  4 Dec 2026 05:52:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A75CD606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JFtUd4Sp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SK2a7cqP
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45HNt51687494
	for <mfd@lists.linux.dev>; Fri, 4 Dec 2026 05:52:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VvFd/cp1dA5HHetn31OSMQQLZ4+afvPa9cXzj9AW0so=; b=JFtUd4SpN5U7+J1y
	93RkHqh54dsIpPtpHlfODCmdd5fsgcl9LIieTz1t+5ZDgyS7wHvEHb+EL6gHEb6D
	rUyT93vLg935Xk56tQYKEfY2D034ITGx40za/GB7OlLeJJfPQRszOLD0IK9R0Jd5
	0EmbidJadvV75q9VB1AxhBr6y656LZtsav1/scJQ0agnKgXqioZdx9j0O8vi0zVS
	0wrWVLxJaFXFrjzM9m2Py5FEMEQ9hVKDVthHBLsCsvX9o5D+jxOeliQJSTaW+Y5X
	WanTULnb8dkyBrBfg3YlGtMjkvA5+OUbsUrdl9ZLnzbeEgqTV5+jOnvHFTWt+FUw
	y8IBnQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7xr3kn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Fri, 04 Dec 2026 05:52:43 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b505a2bb1cso557531a91.2
        for <mfd@lists.linux.dev>; Thu, 03 Dec 2026 21:52:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796363561; x=1796968361; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VvFd/cp1dA5HHetn31OSMQQLZ4+afvPa9cXzj9AW0so=;
        b=SK2a7cqPc7EHhFqqcr9jLu2qMzXveoMQqTiKXoZDNEob75BHOsgIQ4hFd8fZv0mxu0
         +YOVpDB5QGwgLwykjG9nC84YITP43u4B2HDj4AnwF6zPJhEH7YYRGbwBbqSxSgDgdxcD
         E6MltdZSsc9lDqDWYIWMJ+zOC532BuKxtE2K9OYNEIgC7Wcq4pX0mquPps7yi06Tybnp
         MxkenPIWfq3wb+of5kG/x8iMHvRaKWZR7bHM7Pw3H18meJ3Hq56Tk7oBMO5rqxh/aUNK
         PFMe4rfKwi39+FPUFPc26wYkmFYgdmEE+BHgTyFWUH7Fhr6Tm0+eMm04q6URntVPEtdk
         aqYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363561; x=1796968361;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VvFd/cp1dA5HHetn31OSMQQLZ4+afvPa9cXzj9AW0so=;
        b=ix1KypyTmsNhvJMP7I5WZV2fIQ7XzaIEfxwA0QwEl86maZep42l3QUdtjQqT8/nfHW
         K4qEfY7VEzKvBL4UQr94a3OuAdGdy7N+ffPzzdqF6U9jwNYTJa77KmH8iybLhGurWSQw
         s7y6EDXoUqqBlv6HCYASRarv9cwrNz6q42Z5qEep6DtAI+01ChA4olKCqVREAXyAbT5E
         hRq2ATYgNGtBOaMrNW77PDjRnT0QNxsv7+lEwjIwmAI5HSMPY2LeJW4p8JIotp4Ssm06
         gXuWOaPq1vaWHylXBquTQr885Ll2tMTzaf4+t7iBQGtLZ0bxTCvNR7HEnYHfFI7jYZQt
         gh5A==
X-Forwarded-Encrypted: i=1; AL+hErHPSiCG1i48UBBHIhObB9mOxvfh5G6aGi27v+6m1k6uaXAPSc6YS3ST9fQQen/hgD03tJE=@lists.linux.dev
X-Gm-Message-State: APuU4Z8+MYtCe21mORXelxlo9loJmGnsL6YdegbX4ZG00t/DM9ua0t78
	ZZlDJcFH/YCvqP1KOVDeyp6jjpn6v6uFKda7gAJa4WFCeazEC2UutDggXrsqZaUvfCx8Z3vcGAD
	DsMGrGhHJeJB+PSUII0JAaIDAPeH+Qohg+yPVT2WpcviSU/HsGj65AHA=
X-Gm-Gg: AZFdTZfT/I0UvPkwnxmKersrxa22T9SZ894xXxfWvooVlpb41fdnec4DXUK1DYAiGjj
	lQ77BJOR6tgwRW8fmkNEtmiw4Fgb3qgINLLtcIE7+f+Vb/DEZKPoGHu+jmI1sO54ji3d60ybN4V
	KUAF+obwOm7U5/I1ofTtj8FxFNigUCmHTzGjvb51RWz+hp5AHF2RQzrqbcu4Zqp8BsSTx355qDv
	+ShGICDLRbe49CJLYtHF1ySzYdF+x535z8Gb8pxAlmFC8TVWkX3JZkn4wH+Msri/dH5g6gnTiQt
	grgm1mFHkZ5Y+pfWxPX6HqQcUm/ab+Lbv4yCbekm2vWCuzm/KT1Nz2vi3d45aazdx9DEY73Bbg2
	8uMfg/XTAgSobzAajWD2YU8a6NAV0bcGH+d1ZwqInW/OAf3aKs/nl8kwLaViBok6l1RDBnzw3Xo
	vvyNV3CN4=
X-Received: by 2002:a17:90b:3909:b0:3b0:ae41:2711 with SMTP id 98e67ed59e1d1-3b5e063ee26mr756714a91.24.1796363561416;
        Thu, 03 Dec 2026 21:52:41 -0800 (PST)
X-Received: by 2002:a17:90b:3909:b0:3b0:ae41:2711 with SMTP id 98e67ed59e1d1-3b5e063ee26mr756688a91.24.1796363560911;
        Thu, 03 Dec 2026 21:52:40 -0800 (PST)
Received: from [192.168.1.102] ([157.48.129.126])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc56313sm2019164a91.14.2026.12.03.21.52.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 21:52:40 -0800 (PST)
Message-ID: <ee30c110-b91c-4f09-83e4-8e0d327b596a@oss.qualcomm.com>
Date: Fri, 4 Dec 2026 11:22:32 +0530
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 0/7] mfd: qcom-pm8008: Add support for PM8010 over I2C
To: Lee Jones <lee@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Dhruvin Rajpura <drajpura@qti.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Oleg Keri <okerixx@gmail.com>, Burke Cates <burke.cates@gmail.com>,
        Christian Cortner <ccortner@gmail.com>
References: <20261116-pm8010_i2c_support-v5-0-5626ba17c0fb@oss.qualcomm.com>
 <20261202165724.GO43081@kernel.org>
Content-Language: en-US
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
In-Reply-To: <20261202165724.GO43081@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Jv1kP84C c=1 sm=1 tr=0 ts=6b12552b cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fBJvoH9xoVUJs2kXBR+3hA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=ZT4s7uTawWzJdlgTruIA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: R67bEFUAxORRxtYkqweRtV_kfnq0ZFaa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAyMyBTYWx0ZWRfX+kIBrMNQvBzf
 a5u2pd1giIAXvRj2xJ/3WNOfNqZNo3GAccweSOpF6yO+kbebyk8XB3SuyTkb//r75Qf3BkSjLRl
 CSLhP3mAvitrBByia7bHyyurPK/mJk1HJvdQfJrUs4e4De8WPAYp6AsnkcxaJ5Us74a143/9wSg
 UIxzvMysEK+OHpg9/upFLK1ZFAXStMJY4h8sCdwiXp0nX3DzygRUI+9PhQfHQNB2S8fUEWqlo6g
 vYya0AcgIelHCgorlSh13G2yZPMbrIC3yDUXKdUELLKbKfq6NDSDyK1FAv8aEDtcsxB3xbQNi9d
 JCcrLYsVHOrKGQAE2FvoIfBf9XYaWgCjgztmMWnHN5R1G/hYDaVU9qsohv8D8Xmzk5P9ySH7a7v
 fPoKXbkKAd1mgOOyRq1kuIG30vO+WjLiKe0HWkpcv21CUz89kA/NMxhEr4wlnl1XTrLHkfMTXmX
 SqXTbfDiwtzVwEo8UqQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAyMyBTYWx0ZWRfX+xJCocDytuJ+
 JzB2OF4qab83QraAwOFZwHRQ6xA6r875YC4IKwy/ietiXLik71CpnRakRKxM8+VYruv2nb7SKRD
 vXzBz6qOFofQ0lO0sSHfUjJK7c2ucuA=
X-Proofpoint-GUID: R67bEFUAxORRxtYkqweRtV_kfnq0ZFaa
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040023

Hi Lee,

On 12/2/2026 10:27 PM, Lee Jones wrote:
> On Mon, 16 Nov 2026, Jishnu Prakash wrote:
> 
>> PM8010 is the next generation PMIC following PM8008 and has similar
>> functionality, providing 7 LDOs that power camera sensors and associated
>> hardware, with some differences from PM8008 LDOs. The series also adds
>> support for skipping interrupt configurations which is needed to support
>> SoCs where the PMIC's interrupt pin is grounded, such as Glymur.
> 
> 4-7 do not apply to for-mfd-next.
> 
> Please rebase onto it directly or -next.

I have pushed the next patch series, now rebased to for-mfd-next:
https://lore.kernel.org/all/20261204-pm8010_i2c_support-v6-0-55c4146e1bd4@oss.qualcomm.com/.

Please note that patches 4-7 of the previous series are now
5-8 in the latest series as I had to add one binding patch in the
middle to address a suggestion from Mark. I have confirmed that
patch 1 followed by patches 5-8 also apply cleanly on for-mfd-next,
so you should be able to apply this combination. The only change
I have made in these patches is to fix one merge conflict in
"mfd: qcom-pm8008: Add PM8010 support".

Thanks,
Jishnu

> 

