Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326770;
	b=yW9HMxg0//ptKX58aL1ZmUOz/zbs32qQdj4I8kJ6H31au6+NE/sBlWaSjq8tU2LZJsjN
	 PuCMCSXz2CmUIHO7JNtFtkxi7YtO9ipjYCpNEo6NxonIiPsJkCJ6+VwkSmbFCEvsGqxam
	 dtGFOItSeko1sKJLbYKqozTGOJpFT9K8lPPARwfFhowtp8E5HmyqM229IP1bvVZzyFcst
	 bAiLh6RqHW4HoGq4vu3GjaWMgy+M7rs5Ri8HpzFpxjXikJF76Hn45FlLJ1JirKwAew4Ns
	 MBbVTX/bUxf6APuwiEorD7LHQpqihChHDMRzZv3ADSUAXniT9ee4YaHnyLS4+dzvngA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326770;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mbZiMknil0+IYc9LUCqi5cIkvtPUhI9UZTRV5lHmC/A=;
	b=IrHojS3tQjq6JGoiEA0fjWCKeqwoD31F1/c633GcIItcXavQz5eqC34wUDqePOQOVvVj
	 MiKY/6yEvK1T9Z+BgnjmBjE17wwRkUrsKr6VfVAijOLruSJtyswCuDkQkJqSRf0uuFZ3O
	 tnuD4NH/oiKaRdsgl5JUkZ4odgN9PuF2wUGLbEZNtdG25thEm204tEsVJuvr9SYQmxYgK
	 kDM0EpSMglw/V24zZglwXQ31DvOzlWsAPoQZAzSNxhL9eCvE3L8gcaAJI9grBAboX6pEB
	 BYo//c0hgPgZJxTIasmXvzn7XTApNRUWn+Lqc6NVshBu5gr+KYgO+Av6KicLHPE1x/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oDVtXbQe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AMy6A4xD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ED6E606A322
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 09:26:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ED6E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oDVtXbQe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AMy6A4xD
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9731M2932279
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 09:26:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mbZiMknil0+IYc9LUCqi5cIkvtPUhI9UZTRV5lHmC/A=; b=oDVtXbQeoM0oblOl
	hNn7CDwqGNcBWBteRISW+TiBJs6ItqIK5WT82wZa3Ryf/r2sWMmBtMxmUOnzeIRp
	Kb42b8FcrJUPWcdCmTSkLSmqO4UEyVo7UyFV2uMpDX3k9+isXekwhnuIFENpGBcl
	BUTK659c5MAPujyKTGxsKsw/3GVOYcuUbtIAJgQAdCAhy9716l6ZvpKeiEdA/WxN
	gU/98ymm5OeQRdIu0VcgZkqvuZr5fTdW37Pmt2uL5W4J/ht21xzhDAvrKCaS2357
	IYGIPJBpGbQkNW7v7qjW3MBk17ozraN0aBbKYv8VLXrAPCleLUsq5sddlVbOyrwM
	KFb9dA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd51cvc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 09:26:08 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55eafd730b4so675981cf.3
        for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 01:26:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326768; x=1797931568; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mbZiMknil0+IYc9LUCqi5cIkvtPUhI9UZTRV5lHmC/A=;
        b=AMy6A4xDiNqNrzweQtOTywfBRhRktiVEq7/n8MCukAcLPrtOZwS0+EVeisHYtiPQ14
         ETA6ibxO6HgVxQY0ZL0cJeVoO9ALsu6muVJtEdqEnq7+247AGB/LntL8weOL7Ou67cIj
         8LD3oC1mC24pSVfN4Vp0vb9duAzwx2qKUcL5I+XYAFRGwbnlZs7z4Kb6PXvyuz27BZVb
         f8eA8FbCgThNm1E6PiqQDHThMUTk5XYcYsr4JdVqRIWtShoRY7DEgsB2r0YredE/RuJC
         DUVzdmfFSEaV2Z09IW/a7shbcoQMgBk77JVBLKIRSksiZCKrGzQOwahgucv/1vLJmwcD
         M8eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326768; x=1797931568;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mbZiMknil0+IYc9LUCqi5cIkvtPUhI9UZTRV5lHmC/A=;
        b=OGTipMUd5VIjKXLFBVgYqhdeamLNGEh7c/hUx+3ChD8qXg5pbro6Ymex+UP28rGUsI
         MB0phurn8Pjf0PO/RQ5Ha2cfNiaVYo7b+TUr1yJboLet577oG4b6hS6xCl365MoOApV8
         beEMRkZ5xFAQaRwwpbvbCAtROFw9y4FihZV+yMOna3tZv0ldAwX53dhUeB4H8vPIdfsr
         FM7uyfHkCJHcYgqUw5kdYmsaQBqB23AffwjzCCCrF/rYNLspqMwmexlaoONDgHzCsXoA
         FxHp+WNLhOCta6IMsorhjuyjXLere2dG9ttLWXCiYYGlKD2pCbtGE+KEiLxbHIWbMap1
         AOng==
X-Forwarded-Encrypted: i=1; AL+hErHVNx6YVhY+qynmGK49Dj+vSidmLstvDt8YGOb/OzA9QYBmGGyOGw8ErJHeL7YruUokJ3o=@lists.linux.dev
X-Gm-Message-State: APuU4Z9daX2jfKzZhRPA6Djvm+6xBegSbWdbAiAIFUXgHUnoJPV84W5Y
	4CvM3ITBr5qPm3c5s0p5xpzOcCXFK09Y3JupR3V+sOffbt5TfR8z3I65UT4fe3Uxe6urBBhIBSy
	zTAbx8j10KyfwBvX7ZTGh6b7/5WtjxC7BabCGNBJFLyejQVNJH4mjaUY=
X-Gm-Gg: AZFdTZddNFmN8JN8sN0r8mvthrH3A+3F3xpI2KFT+ABM89VCnNfLpU4mhGwAJvFJGsp
	dbL80n47LkjDufC+689qdz+NtStVB1izS4u2gPodvK9lZsajEayf/fTFhaK/ra39V3aLt44CO8p
	dwrcrkKMeJGzSqiW8JZCZo1B8Sa+dXe9hi1ZVjCp+GN7iLcZkQFX5Gt4pj94z/6lJdN/mve0NMY
	VWN30JXP5SCz/VX8Wfdo5q3K/BCg3Sm45rVENG5csvNFvzuvjIKtBIxHXVCPXQxD67sN2w0ueau
	6EXoeizV0mi5q4XeITZSiMoKahIQ4iWKn2YOh/X+b8sabpA0QQg8HKFftxs4oaOW/4S11oFfecn
	5g/9wwgXLBgydpiXn13XTPMeI+wfNSnJxCiTRpLbkBIZFQj6DE49VQI//Hkx8GEFjXO0wbww=
X-Received: by 2002:ac8:7655:0:b0:55e:af8b:e726 with SMTP id d75a77b69052e-5603022d7e6mr30461511cf.5.1797326767771;
        Tue, 15 Dec 2026 01:26:07 -0800 (PST)
X-Received: by 2002:ac8:7655:0:b0:55e:af8b:e726 with SMTP id d75a77b69052e-5603022d7e6mr30461161cf.5.1797326767151;
        Tue, 15 Dec 2026 01:26:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783ed40sm36128166b.38.2026.12.15.01.26.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:26:06 -0800 (PST)
Message-ID: <3911ea27-6e56-463c-9d91-08d316a45ebf@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:26:04 +0100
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
Subject: Re: [PATCH 07/10] arm64: dts: qcom: sdm845-shift-axolotl: Enable fuel
 gauge
To: david@ixit.cz, Sebastian Reichel <sre@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Richard Acayan <mailingradian@gmail.com>,
        Alexey Minnekhanov <alexeymin@minlexx.ru>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        mfd@lists.linux.dev, phone-devel@vger.kernel.org
References: <20261209-qcom-ported-fuel-gauge-v1-0-44e9c345ec53@ixit.cz>
 <20261209-qcom-ported-fuel-gauge-v1-7-44e9c345ec53@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-qcom-ported-fuel-gauge-v1-7-44e9c345ec53@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b2107b0 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=PRGuVaguvd1y0CeYFeAA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfXywe+0nsYd676
 Hl5DZyVWQ75WP2wfyzMGwGUuhIrMbFMRif67KZeeTQ/EOeIqYwYaPYu85KsZH5o2aucOKo27xvF
 ELs/WX4gTC7dfVSPBjNTCZ2LYsfUayGWF2IOcHGOTKi6Rn0lmnOePka3ruGcxmq48xpjqkAgX7A
 A+vJ6niF8bQvarzfR57jyqnNV3xoB1J6MLyUob17R1nA/LMMOARfkDTYwYVDOKhajbs0ziAVkrp
 Lxj0H/w8xfsB8HUOwRK/i2wYL3Vj+ld7A2DKrmJWMKYtTpEKoDIlavssDZW58gUySDOvDTmkStH
 uI83C+O3u11XHBmTGl9Iivzi0aTPPf9L9/dDdSmdyYX0QE8mMP61SJ7Rfl/00FA/58rayJB6A6g
 oLWhRfIDjLBT/0DLk0mxjw3d+1v0nrkgHxp7P0fnnsqQHabWrNqghgbqNs6w7P8gZPLtbncBwuw
 Sz8mwKq8rrBfaPj70FQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfXxa1WPY0EMF+D
 odxldB6wxLX1Cvn2XaSV5dslOimeaJLlUb5JaTEigi+TL5+wBoaEvaviK0L07omkpVFbepSbGVO
 JDw16VKxMx2YUnRSjyRw2RDo/oin7Dg=
X-Proofpoint-ORIG-GUID: yvank7YywfGPvdmq8h3fn7LGef6MJnHq
X-Proofpoint-GUID: yvank7YywfGPvdmq8h3fn7LGef6MJnHq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150037

On 12/9/26 2:15 AM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> Enable the PMI8998 fuel gauge on SHIFT6mq (axolotl) with its battery NTC
> thermistor coefficients and populate charge termination current and JEITA
> temperature ranges in the simple-battery node.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
