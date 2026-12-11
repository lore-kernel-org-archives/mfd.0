Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998690;
	b=kf77ak2G3Q7plDsTdFQXYi/mvTBjKnIuQ8ybAdG8qi+BgXOXg7XO56juZXKgqvf/fw2w
	 hNxAid+Rml1iUdzIMWWiBfwvGbQvobYjlFNZGRQzLMWbX/V04JFStcmp+BVK9QDGqh9n9
	 qJJoypObQ6lS4HveJFwjsa7A7GYIbUtqlJbBQIzcyzUqJek+ZU9eACofxD1STh3pMABS4
	 6yppiLig+nEEhGTj15aSxh+Ej98o9pmlGa1GdoeoKoCVWTcjaG3AQHPTSaVPYLSR7nprA
	 kUnGmaiiYKdIETh1W5J6lRzhql4aP6v6x1gqbOhoIzXi9uK36SYBiUIwVGAuGCA8CXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998690;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wukckpgEvCghUZznbqnpK37SuOxhz4iZ+AM5LCy+o14=;
	b=nFi5UknTzzEbC2Lj1JTIoWHVc2XxvRn8dlWliZyFvoOzvn7vleoOzGo/QBOBGKPjTgRv
	 3oXI+leqi2PLIrvNXNhEV6PcwwNuiHcBqY6p/sf+PAbGlmfezi+MAWMxPPvmCOjNw6ltu
	 mVxEck6Iks/Fo1VPKh6L+P3YJnue4kGPP1xHowNzEeYle/BZ7DEjWEGIGFXxO2vepELVO
	 bg1H2wyCzWpWOjcuvKW8TWRp4lLAoXAr5rXDGvaKggG8Zo/g2lDPWdDVCivl4rvcApYcs
	 Zht7u81YJm6o5xpZnxXHvLMOgU7QiGZMNEDF3rSvSk0eABUR4y7Eoov3vwyApNVK6sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZFbH4THu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fYzlb3I0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DAA5606A327
	for <mfd@lists.linux.dev>; Fri, 11 Dec 2026 14:18:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DAA5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZFbH4THu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fYzlb3I0
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8qGSN3115560
	for <mfd@lists.linux.dev>; Fri, 11 Dec 2026 14:18:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wukckpgEvCghUZznbqnpK37SuOxhz4iZ+AM5LCy+o14=; b=ZFbH4THu3sM/8+Hc
	qnw7ANFUPDSz1f69ISDXn2I/PHEbTY7ALCVPZ3/4DrH0CxnWpSZu4ixYuI5Q2Jg+
	DLHr+2LnxealF1Q57uV/GbGzptm0dMBct9CtvansSwOIRMVPALCAcCtQnOW2iWvU
	AxOzBqOaSDkDsUawKj83pLxDVZIsuMcfdt09+zbd0JS620wlkF+WVttHm/kBf6/z
	ONfx1KkufE13geWkyewDG6xJyaV33c4oI0IN9agsSGcgFXM0T38MM1fqbPc6dkeA
	2YWBuJCy++Msl8hzwI1u0e0rFoWeDRW1qeCXBZfYSzHEUoqqYvxWdriv++jE5+W4
	qblUIw==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3htka47-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Fri, 11 Dec 2026 14:18:08 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7cc450e6e1aso30449137.2
        for <mfd@lists.linux.dev>; Fri, 11 Dec 2026 06:18:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796998688; x=1797603488; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wukckpgEvCghUZznbqnpK37SuOxhz4iZ+AM5LCy+o14=;
        b=fYzlb3I08Ds8udjvZ/PMVPBZ4v+3vxmDce2bLywdQ8PmZYLEzpXskgyMZ18O3Wjg7q
         x2spJrp4TkPPYhp0cEMKXdImTEz+8XEaR2V103WlyQIL23kf+Dhg3ixXjBfpnWXjsZAl
         SFSED4eaF+fodSF1DOWY1qDb//6njxtCnIqJAoIc+MKcDQ+5GM62qqnps301fgZUUtSr
         M8PjiAjka1t94NPEgMEbz85bMIw7+6KhN00RO2G7lwkpjtRn+BPHIBbxB9rl/VfDpX8C
         UKkBLpgrQWEQMot4vwNFHTf/3c0VK+vkLvd5qBrYRJfnBUzU+/heYPk+oDM5prcEW/9j
         LGKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998688; x=1797603488;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wukckpgEvCghUZznbqnpK37SuOxhz4iZ+AM5LCy+o14=;
        b=hivu5BBC8eiqMIToHRJ7FyX5ht1bKSnngNgpWxQpO3UVQ1/hu51f7jo7PXKi4tTKnM
         e+uI3nux5QVfdtM3Z6vucnk9U5JpmVU04LRUNKjpIA/LGC9cqa2xWMGZBHXYwvBDhqw9
         1+2YYv2zLqod2Nm6VhLbJAHcPrN6JIPuHD9EoccRe74Vul2QeQTkR6qIW1tm9DqEMmyu
         RmaJVeeth02C5xlTz6fI5Xwb564ZczSWG+sAnYPhsIuHVW60lzziUfojO4anojPbdwjx
         jgPe3i/Bpo0VTjJ7+bxROqf8HWEYI+wXl1s5+pB74juBUXSn5OXvQpWc0lg7e4ckdzCf
         2BFA==
X-Gm-Message-State: AB4q+uGYJfQ3uO3R5K2Yoz+hP2fFwwSmVWiVbGnWFf3DgJbNNUL775iw
	Q4M6WTA/eXnJXspovpQawTsgUNyTurCBTf2otnoeSJ3cwqpJ7l8egOhc4EvmWdEcegstkT2vnUM
	2k2F/LRx52w6qtTKwsz72Crmy9xWgJ2ziugb9TyybP56Z6h7u9PMk1M8=
X-Gm-Gg: AZFdTZc4I/SHVUh6G+o+upZQzDGpKtD86FhQO0tv3T/dJ5YWW0kPc4kGuNzoGBKaec4
	HIu2yKgUoLttaGCHwFx55RpaXs+6LTi2xhiN6ADiPe4LmsQVOgFUa+Pay6M2ei9ep6Y/jubLvj9
	IvZpYBUtrgSAlGrxpEpUneSDudRnEPMHf6PcNRZUSfW0dwrCjCdVFqrgrm93UVfceU6SwDdFvNR
	dk068TghZENjuZP9USLADn7m09OiSEWfothUMPMsdLRGStY8pLzvan2BdLLIL8LgUachMOyvi0y
	a614jfeAD1CV6ApfuoBT0t+qlLvG+HzyZueYj6US6REqa3BjchX5WvdXg+sCEtDShD0mSX0r9Cn
	SO+LdxIyHiR0UMD0cDsG9tFO+gVJ0F5jiGZ7TepS5VyENUKdgr6K++YmiRZQE1wy08TfO+I4=
X-Received: by 2002:ac5:cb51:0:b0:5f0:4838:5672 with SMTP id 71dfb90a1353d-5f06735d776mr2148700e0c.0.1796998687913;
        Fri, 11 Dec 2026 06:18:07 -0800 (PST)
X-Received: by 2002:ac5:cb51:0:b0:5f0:4838:5672 with SMTP id 71dfb90a1353d-5f06735d776mr2148638e0c.0.1796998687334;
        Fri, 11 Dec 2026 06:18:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d094f9bcsm85672466b.13.2026.12.11.06.18.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:18:06 -0800 (PST)
Message-ID: <7dba69fe-5548-4855-9cd4-151c254c60df@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:18:03 +0100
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
Subject: Re: [PATCH RFC 0/3] Support the Nord CCI CCU output mux
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>, Lee Jones <lee@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Robert Foss
 <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-i2c@vger.kernel.org, vikram.sharma@oss.qualcomm.com,
        nihal.gupta@oss.qualcomm.com, vtumati@quicinc.com,
        bryan.odonoghue@linaro.org
References: <20261105-ccu-v1-0-3accc4b901de@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261105-ccu-v1-0-3accc4b901de@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX2lAJsel7y6Qh
 OfFbyB9rugIWD+GRy9eW+Nn/6uPsauUX9Wfcx4ih2nAJXpD/SZpXc7nIodHSgr1BZxMB2jZ3kbk
 mdLPoBx+dDn1dZIMiuK5/QwW+2JO62g6aWW3i56LitryMp5zWizcudPwwDMDxm7V3Em2HWcaWJu
 HP2kT+GCTAAgs6VG3K+6gJFHa3yoiT3V0XAvpMXC9PVz+4s6AO8WV1e8iF+5dtWsfnOQ6O6sbgU
 b96e2ZSm2cOR1MZXmF1lt6AfMcLBeJkzVkn5VB1bE9eugcJ1+JOb5+0+efT+VeHZnaUgz1arBN+
 1fU4/5WK74idz4cxxL4pRRDK3/plgVDbh56MjPS405HXG4G+XkAWhSvy4gZhxGBsCR34s/hEAt4
 rJ4Bz/C4h3FMU25KAhnzfwmFn5Oen+haJTcPSD3lqq4gG0ujmHGeM3UGzSIpAsJuUFBbLmMPb+T
 ltTJiySGrOUQqC2FYHg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX0Mc4Pn5P0u5B
 +OP7hA3Gtg5j1sIgbLNHlrBS0izwpG0R3INdkCINO0YsSQzw6vOSnldaHHACGwP/O9Q4NW3C287
 NyunhYhlYbiUs3SH1O7H5wAD0pL1gq4=
X-Proofpoint-ORIG-GUID: jnZRTign_jOpHXF9LbbT28E9Gt2RtjRe
X-Proofpoint-GUID: jnZRTign_jOpHXF9LbbT28E9Gt2RtjRe
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1c0620 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=gIUBf7DKTi6cb_oZSvEA:9 a=QEXdDO2ut3YA:10 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110056

On 11/5/26 12:10 PM, Wenmeng Liu wrote:
> On Nord, the CCI controllers are wrapped by a CCU. After reset, the
> CCI I2C ports are routed to the CCU, and the CCU output mux must select
> the CCI before it can be used.

I think it would be useful to explain what a CCU is here

Konrad
