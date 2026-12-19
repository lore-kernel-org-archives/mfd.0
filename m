Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679833;
	b=mXRdc6WocUEBrPquZJv7sNA1/KFF2FcNtUwjmCz3IWj2tUluf1o8mge54oaP0hGHcr6R
	 u5f5IqsQ9eMsHrpxwFmG2lYZ/XhZij60P/CIXaXV833wpfffDfRCIsexVQy/rEmPAFZnY
	 NANYPj/gL3PUItX4wxKVPl17N5rlqWszHCDK3MgFfntonTY3cDAyXnSLB85LytRnmPgvA
	 aHvLRWaoHfNgY1815Vp9ZFxfSJARmSqa4MmwsTMCdigJ9xvT/TSE3dTIL2CoW+vpFncDy
	 urChic0hJABcMGynbNwClJUEfAwsETvJAcK74eqDul/224oraQvUuaZJp2O39X6bH0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679833;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YjqXPajprL0Dp0Wf1U1Ve77h9wgubfjNNIXkrHs8P5Y=;
	b=j5v60ctsZ9ZFpu8ZwcXsSlTS91Wdvw7++qjRLqio6IDeiZKeJZ0yJcmwfd7O8z+OjFTM
	 7SYeg0P81dgWKPxh4y3c1IpHhHSFAqjkPjdgv2g1UZEjRG0kDSKqzVrslNe294kY2Visq
	 ZymQ0WADlesTETva7LcY6rWU5R1DCS2Ftz1sStkulxcha2pE5fcOSU2wP5Y4KMhuTDs/4
	 bR356koyCRiyGiALfEaLh1lJU8sMWB1AYeL6W0Q4KtNtDRf5pxD3lt0MQMmVDCjaNqQtu
	 Ce8umOIpg+4vrvvgIcBfLtmtB6FlI9wgkVmFuoxFtMvGCWFZoz2bAeoY2j4F4qS5/LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LZkq2Eps;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f8KHO2KT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4717606A337
	for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 11:30:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4717606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LZkq2Eps;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f8KHO2KT
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6uXbZ775663
	for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 11:30:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YjqXPajprL0Dp0Wf1U1Ve77h9wgubfjNNIXkrHs8P5Y=; b=LZkq2Eps99vLfWri
	Ik9TUKFVOMCbP7AUSOFkRGDRYpckatHKCDFE6IvExpVnKMe/1FHsf0sqt2zp8AGn
	23SlzDrMgyekN7elfV+aBWx8IaO3Av7pRnBPKxVIVvKd7isQ7X7wxlhWBYT+R4+/
	fk9VcDnUWrRdNrQcjh5UNlcsw+Ht5RA1jh1bkyGTAzVnqvdpC8wB1Qat/v3ceBsW
	zl0TJ+KC5/qYiVdw7UMty80qAY1hcyJyM8gKYUd/D7do6PdGv5IDwU9LAtnCAfxw
	lavFCGWXi53Nsta6FQa130f7nXtHqWkh4m3hWk1hitoT2j4q/ync9g7dkwAQXQ0r
	ZJWdNQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnfmes5t7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 11:30:32 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9524467e85bso6482885a.2
        for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 03:30:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797679830; x=1798284630; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YjqXPajprL0Dp0Wf1U1Ve77h9wgubfjNNIXkrHs8P5Y=;
        b=f8KHO2KTDUrVjWHmHjZ+GxMKO9NSiZHu+nZa3Q02AmExxRFyq9G6uRpO5z7gB0p1Xp
         fJISYMxoD4PhL7ux0Gw3AZG/s0nF0JcUOhJr+Soieb8J3NupESJlx7WV7GhRi7cUnrQV
         iefS0lWTQ6TpdMgidQj4fpjk90/CV5waP8OX/lCuzko/eH+lYBIt1vBlH4mMglHKnkSp
         W0AFoLiNLJBVu5wXVTi3JefgSKBT0N32E4urHfRLMmgZfMxXFlFuJeZypvhrAV7LPtmw
         hFosoHSGz7yb8ohCB6kldfwG/gERUOZy63rb/VGRQEktVar9FpU571g3Mb8B6RF++7de
         mcPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679830; x=1798284630;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YjqXPajprL0Dp0Wf1U1Ve77h9wgubfjNNIXkrHs8P5Y=;
        b=Z4pQrj56IHXCi7N2SdEjiXi0A6/N2QIWcq/BjU4BeznQQJHjQPpIqnHXwM3xZD+Oze
         WeT8xT5lBpDlEBDyQhO7H/Cd2kg7JMdzEwJOWDA0KZoBvKt/UAy9xsw/b5tmiOus0S81
         BonmTsASffIskHNbgWMFxq2bM78bJD1SnyJZBMLCCfLmoWqd7tcqQxyiZCLiXIc/eK8X
         E7f6BFx+CGNoGMcGIb/B2BGqlOd1FpLuWrzFnimjyNLviep4q8E3eyNwzuAWOTudIlGQ
         oNyDoOunQiEKijTVjBMVq4ec1UGFFxL3B5dewJDTgpu+OQeLTBnoUtfdb3r1vuxMJtoi
         DLOA==
X-Forwarded-Encrypted: i=1; AL+hErE093CvZWjoV3yeeeFZPkE0tTfX4q8qhSg+ZHJ9nrCtSJZXHpoXV6FjyHnFrEp6GHPteMo=@lists.linux.dev
X-Gm-Message-State: AB4q+uHHvn8zBaGeWU60vsVLjNQVYUhWXTQV9rWds5FDd5xbcdSPkn6G
	RF2yUXmc2qk1/AVxCSx0KuEsDRwlZCA7KVwFNReJPKsnMGp4Wyp28Mk8mkpGzyoIdd5kmy4JtGq
	eyfdwdsKW4azvPUoCg+5K+3cnrBseXVkEQ9CK6Fp3a1au69t4OJx5OmY=
X-Gm-Gg: AZFdTZfCqlnYMJGjTqVv4YGqUOxwnHxmUQ308hB+AeFMpHN3lIMJo5LbBf9lZZDHYzF
	bOYpOZELqWZGRp9ThxzXdCTrgNgF3V7cKwSCRFpfidnevbztRpB4U8y3chT48rsMH5cEj6GOjQr
	8lfD3G3GPilKKZBnt5EFCQNTj1g9/aASZZTdKXHUAHMiwpsjC81E8Yw3slhuUxkmsMdtgI/bMla
	td8Hj7fa5VmHQalfyAUpJHP6URsDvwPJrhaoYoVnh/qlZyYntLj5VmkeRRyacr+swwQ+y7D9YSM
	KgD9zlfMGEzBM8itVQNbf0xqGxl4vwrREWEN4KM0aiEvsK8a3UgJ+FK1FfZURYrjuXtvS1ojPMz
	HiLYuUR/FbgGp7IEm6GwRty695jyBH2ieRCCtrVTQe63ibYhL3OvpabZ8j4B+ZGTvHKp7BjNE3g
	sjDWD9fA==
X-Received: by 2002:a05:620a:574a:b0:94e:49e3:cc15 with SMTP id af79cd13be357-951ddda0c7emr280369785a.2.1797679830097;
        Sat, 19 Dec 2026 03:30:30 -0800 (PST)
X-Received: by 2002:a05:620a:574a:b0:94e:49e3:cc15 with SMTP id af79cd13be357-951ddda0c7emr280364585a.2.1797679829625;
        Sat, 19 Dec 2026 03:30:29 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce4434e7acsm344781a12.14.2026.12.19.03.30.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 03:30:28 -0800 (PST)
Message-ID: <ca42ab2b-dbe9-47e7-8e94-1c0f22e712d4@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 12:30:20 +0100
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
Subject: Re: [PATCH v16 23/70] pmdomain: qcom: cpr-common: Make the quotient
 fuse optional
To: dmitry.baryshkov@oss.qualcomm.com,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>, Lee Jones <lee@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki"
 <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-23-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-23-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: -9sZgri2uKJ1EmPBfrdZPpPpQJeIsgIF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfX5GSko18kiSDc
 YfnRJ8rbSIQwwW6lVEtj8VMcFMO0KUoXMNLqI2kMKPg+1iQxliCu8EMSxpeEUFHJJief+zgcpvm
 s+7hsQgHRHNt2jCC4ft3O71/hDeXWMn9vEk/SIuq5ovrMgWUMOpmXmJNhhKWeCVA46Bv0MzOmm8
 JkxP2HT/AnPB/rOhHAK+Kch6UIbWpJDHeEb3f+dJcOVOmGFCrNCJl2G9iQRluyJdOA2cJl6Fy+2
 5cbJoAUVHyJVvXDlrt4s3O3TShZIos0gZP5OILctjh6euHCyjAUyKK7U98k9/H2ANcJJIdQAlMV
 pufCtoULBUopmNAkMnfYeGyJJw+7G07/0B+7e0EaeYyumKRM9RSV/1H8J9fWt8zcm+HhlEoDroi
 Cz9A94Eox5r/Yetzxdivz4CJKdhcd/ExI9nnaO6H0wiArRM94aQoicyJBCfBfm2sks6Iv1CtK/7
 XifVKI+AJEsurDCh0Hw==
X-Authority-Analysis: v=2.4 cv=V9noQuni c=1 sm=1 tr=0 ts=6b266ad8 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=QUhLDBbEkYlL_dhBqScA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: -9sZgri2uKJ1EmPBfrdZPpPpQJeIsgIF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfX9P7aezPVQOgA
 eouigQNTJVww6WhWseuqMLc77yZ6YUAPuasoX7nL0aQEk6r0qZibOJKobV3LuatjLgmbjKf0Xg1
 ZsvbWOrKneDuZKbYXRdU+Qq8OKrn/Fk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190045

On 12/19/26 12:11 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> Not every CPR rail fuses target quotients: the MSM8996 GFX rail only
> fuses its open-loop voltages. Skip reading the quotient when the caller
> gives no cell name for it, so such rails can use
> cpr_populate_fuse_common() without declaring nonexistent nvmem cells.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
