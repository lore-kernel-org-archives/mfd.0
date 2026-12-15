Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326829;
	b=lccno0c//LvHEhU64M8orjTuUQ6Vrq7WgqQlp3oN8uXUmmy3LrTWsGr83ycRZr6TVk9f
	 5MeTs4csS7SIYTCjNoHyKb+qhdQDKtwy+iLjRm/z/RaPok7ai/Y55zqawpbQWBMls0LHn
	 kXRtg2wOjL25UhFY31r+lHoINxcJCiv71M2ytH6uPqjiaLtbvdleE3kSk08FhAkkZAPJt
	 33JcFBHkueiJlh1f9CpJj49+h1B0pBhiOun2+2O3Cah7BkklcxVN6r9RlOJzqP1TFZGwZ
	 dE8PDlDaK0XrBQ1fwkn2sAtjn7WDghnZJM4Lyu54PVfTm9LhfZBaULU/cR+ZpS9OmqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326829;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=p0GJOhd9rVQz2PtP7XSU8TUOQkwwL34MosaJbBJnTyA=;
	b=5Xz6M9rEBAITAltcVzOWkGdID79y7KZXXFjU41dQKB/OC7H+ifAYYCqod+KCeJU41zWM
	 4BomBSNQrBFITN+5EJmj9uq2Xj+lbdjg6DxCw7uJCujrugTdYSp3OCrSe6QXMo/bQDMLr
	 WqE1sSJXj+u6RprttuJldp2O4kTZpqCApRxi/SdduozSrGc2ZQZdvmLuKqwrlwowl8BkF
	 wq+nh+qMsvLoyv46HVZhqWeHHHK7QEz2+K4m762I/16sRSvIcBuFYE3e1anBtv738RCWS
	 p8FY3Egh1aEQtJ9gpZrRbzwdLo15H24QPMpvYS9KfoxjIpXa4jmRpANYVzdIXLj4X9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DtBpXbpf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aam2vfb2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C5D5606A324
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 09:27:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C5D5606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DtBpXbpf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aam2vfb2
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF4twDL1465479
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 09:27:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	p0GJOhd9rVQz2PtP7XSU8TUOQkwwL34MosaJbBJnTyA=; b=DtBpXbpfaxtdgFO1
	8Ru0Oo53uZXV+mTQe8ZvpMfMt6RZnVE6j2TF+UxUgfc7RSzwSRG8greuA+42lHYq
	BPTJGKIxumTxHV//z172f5Ys5rkjkc51CmLsW0Xrde6ROlHJPO1m56ExEql6lJRs
	i+3B3epBTYf+tttZYFkOAx9C6ESfgVYBfj8PTEQKctm9MMk2+wiLeDQ8f4sT291O
	r9pXIHdcmxQOkTujquhulG7QYNNLcKGSXQ12KOYpTaBUWDCwmBW3QsgMF7UCJrC4
	3nt9epZHS6xWGazV2bWxNnKwIEhOGdPcQ0OaD/WrP6gZ8kaFkMoEL3Ao31pDv1WH
	XTNM4Q==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy411qw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 09:27:07 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-536540909e5so1184001cf.2
        for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 01:27:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326827; x=1797931627; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p0GJOhd9rVQz2PtP7XSU8TUOQkwwL34MosaJbBJnTyA=;
        b=aam2vfb2yLx79Ye/iRTQy9BEcsmHWBnjq3O0h7TBeZ/RVFhDZhopAyrg9VCIJIwvez
         r3frLSWSK6+8PYcHuRVl5hvlXQ+SL2h8RqwDv236E1MIOLJ6+TuFtmCwlzqpb57Mg3R0
         U1ElBfWO/oZ9oU9/zNQfjKfvvMvJOXf1gZc+UPS2C4IH1AgivznGpsCBgCf0hy9Y8lnG
         bghevCQSCy90rou+Wb2fb5WN+zMtGd3ZE99Hxy+ukaRkvikL9M6FStKyUQrVal+RNERL
         K25acn47CaPF+CiwMjzwYUfDr9H5ihHAdXHEkqH6CSYK9bCQYWv6e9dAsqRV8P1Pq4yG
         kpPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326827; x=1797931627;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p0GJOhd9rVQz2PtP7XSU8TUOQkwwL34MosaJbBJnTyA=;
        b=cG97L94D8Y5GvYxrM3ot/hNG0PJnEOFbgijbejPXkj+qOSC431qBQQwChmPGl2m6as
         X4OwiXWMztGuIvcC9nteSM1EtHYxkN3OskfVLTnQkny+d7vXtihTLqxjJ3cqm0cdGrlB
         +BcZgw7uqNNx6EdUeUh3txoxbbNGwWkWhXgEEcdLQNE2Dhdx9bjdbjQPCYu4I4Xlo5tN
         m0Q94t5KEJv9jLZUYeilqlUln3WBwV0qEdgkh8ZI/uNic2A7ZmFDFTQAUbZWn2sH2HLM
         iwPFTMaNN91t6WlmKfFmBDXuFQ4lQjP8FRVMcmw9RE9x4bBCUlXhFLbV72Rvk52RtzUJ
         CiYA==
X-Forwarded-Encrypted: i=1; AL+hErH+amngmxEvKxXNZ22Ub9xS19UvnfLOXOmLiB30sTdeGewCP3Q2bXdiLbRj+Z7G9rWkeJY=@lists.linux.dev
X-Gm-Message-State: APuU4Z+TfJxletn6M4/yZzSu7JWcpVKmNtUZsKWQp/VsbJ7/kqiXgvQU
	faS/RM0te0gxfA0Rd6kDT5z0+DZXuQSGReZmQGc2J67eKw8x8hlVo01aEuw//rdIIE7Iqw1kkdW
	s87eaIUPPXpeykDogojYf90lOy8tMMuP3cn0vB/8z9keAl75+7aUfOM0=
X-Gm-Gg: AZFdTZcPyD96Br48AVKJGQOsOIS0Vhf3WZR2YafY33z8Q+p+QTtxHcTKxDADhtaWtJp
	4XMPuh8e0itcfla42/x4eDx1livN1wKjfYw9+ZRf544TGNPa07r23R5GC1tuzuDz3ABSxQ5z8jY
	zBKZH1B0Ys0M3hnqbm2JZlG2JoIZSzT7FSkr4V6Z5sGd8FPmA6M5c8zrUYBdyPj31teYwwhNAtj
	tkeuKBTL7lUyRIhJxHyR/LcujCv1zy3pf1kRWS2fXDJ4tso8MsI5Wub44+H9BWunTOl1/68C8Ac
	nF5hLC0cp5QvodSsYTSdVoHmW5q3d9NKcviB9rwOa/kRiwJZrMjeAOa4SW6SKvVp5WOfGGKd7u2
	R/2rfspo0DqXEPnmJGptMPoQFsx0MmE1OJocIe2lpJVORcZBbO22EORwXi156NSFUaJwtSJs=
X-Received: by 2002:a05:622a:17c5:b0:560:32a4:1c46 with SMTP id d75a77b69052e-56032a43d83mr24218371cf.2.1797326826738;
        Tue, 15 Dec 2026 01:27:06 -0800 (PST)
X-Received: by 2002:a05:622a:17c5:b0:560:32a4:1c46 with SMTP id d75a77b69052e-56032a43d83mr24218051cf.2.1797326826308;
        Tue, 15 Dec 2026 01:27:06 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578d3914sm35863466b.69.2026.12.15.01.27.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:27:05 -0800 (PST)
Message-ID: <55bfc221-ec16-493f-81a8-645ef0eb402d@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:27:00 +0100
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
Subject: Re: [PATCH 10/10] arm64: dts: qcom: sdm670-google: Enable fuel gauge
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
 <20261209-qcom-ported-fuel-gauge-v1-10-44e9c345ec53@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-qcom-ported-fuel-gauge-v1-10-44e9c345ec53@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b2107eb cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=IhuqfWBl6p22UXEeayEA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: giG3MiEiXPuk6tpsds5pkB3ON6bRf6oY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX9aAjThzRq4/G
 q+d9iiABVrSYYq2eU9lyd4gjiAjnUhuM1sgR3DHY8qA7WZLjg9kgLDNszXqlvsvAAdDg0kzeXgm
 xkLZSkDYCwtn8TqpASEtkEkjxpsBC6uyBOnazWsgDV+Eg3wD1kS3DnTyhXuEO715dczcbC+toNV
 p6MU2iOEAi4EWAopfx1VlESMnn5yGq4iVGDY3Kru1wiMj7NJF4B7Bi+YvaUSRUy4IHB0ziCjMW2
 ZP02etVl1pg1BJppTwuPvYdCAXWRdoWP1SSOR90RZ3p+l1VwIJrfWbclxmBA1t0fzB7GDucptik
 Nyv+2CJxjNbOqevoS6Rd1rz5WK+uxNv9Udr1+sg1tLgFFYphH/A6JS231O8ai4cdRLOGhBL9gpe
 pkQIjm+UjmUN2OXxw2Ho0Z0YRP+BQ61ofDFxC6+cGC5/JsdxeJGMnp1gQMDLlrmR+NQeLdlXpB4
 FejiMYolYIk2/7fWilQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX7CvqTxMfm0ov
 Q6m9rgGXQuLmjaZsGWcdm9Zu7P9dJJ5n33aaT92loDFY5a7pAs3weNK7jV76BFyhqnw+5fnjBvd
 lc8ZA6b/3hmTXeCKdxo+unbkvYzNB3Q=
X-Proofpoint-GUID: giG3MiEiXPuk6tpsds5pkB3ON6bRf6oY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150037

On 12/9/26 2:15 AM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> Enable the PM660 fuel gauge on Google Pixel 3a (sargo) and Pixel 3a XL
> (bonito) with their NTC thermistor coefficients, BATFET current-sensing
> configuration, per-board charge termination currents, and JEITA
> temperature ranges.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
