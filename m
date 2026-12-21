Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844515;
	b=CvS9OJF6aXVIepY1oraPWo6To+bV5osAQRSuXXtLGbYtIkfBpp49otFuX18kIsKB7shF
	 dipJ8sF4CpvquZK5Kxalxy8vxudRW9NKuS+JSAtGHscl72xqs+F23hB0uwVFkcIWfD2QK
	 z/UCXzZVXtnUZQqc66/Wt6K+u2wl4BS0YZNrW/Jii+qpsfTFKwvlo+er1FBqfhNTW4blO
	 dxf6+e8xjkQ/j0DHH5AfTbtUdyzsYlsreueh0HbeI6YYXU9OnxlTgGmPykIpN2yQut5pM
	 ZLNGMJ/f+PTmzRpMWQHKujTUy6r+Nnz9zMRriz3oFFp8XLaxi6a39rCL2TIEIzjs1ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844515;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6akUJ5bGNZa5fbrIffI+QB85sjS0738eFDX4SLXW/mc=;
	b=s2UVNOV7hS+fsTpRqZ9cyzL9IICgeuucTqXNmd4irV0NnNFfuBXTnF4JK/HWvifsoHFk
	 XuN2dTFgV0w2bo2cSFpaZ6HICCpyhITKxiFogXRKf87Dc/gmWn/8+OYNg8v+StZLjm50r
	 SjVuzasVCNAPe+2CZtcCbYSALkowpqebgJqVUxRoa3wVtuK4qAcJjZZMgCrhGo+Ky9IiA
	 lHAdONAE/yjnxOrt5YWYSh9bevm0WAbayzb46vWKK9nj7HEasO7NFEqbHWNsOSNOKhmkG
	 fQTWSVJ7jblR1uJ1d4WjKFmrmYe40PMUB2EZ4CMfIdDRXVkxE48/pUWXDZc8iYYhKIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="eLY9UU/X";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="kwVyT/mb";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39E86606A336
	for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 09:15:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39E86606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eLY9UU/X;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kwVyT/mb
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pgTZ530500
	for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 09:15:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6akUJ5bGNZa5fbrIffI+QB85sjS0738eFDX4SLXW/mc=; b=eLY9UU/XxcCharKn
	NJJCwLUZFNg+zcc0kt6YZukjW7FRklZZFr6E0055By3zGMNFTB+mvH1vxmGJDzox
	53JBBiJdSFmY3LbuaMTH3RqQlwpTie0nsCDdF1QxdegGlOJXQxz+bt4dZa3sE205
	snWe1c13LH4Ymd25wJsNycuvgtJ3LqMSeVDNFWbiJHiqmeVQRw5Ecg2kjwnw6HRU
	MPCy7pbmcHSDC+SEre5W6TBexJvpz0QSCrwHEzBvCzmJ/HQUHGwsir6xMrLZAyEc
	8oHotLqN1JGkrpH+iW+mq5OzZxtZiRDX8n0YbpL+pUZGXYdgmRwutXcN09yzyspB
	to4WMA==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3rggux-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 09:15:14 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-92494a6bb50so1419106d6.1
        for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 01:15:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797844513; x=1798449313; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6akUJ5bGNZa5fbrIffI+QB85sjS0738eFDX4SLXW/mc=;
        b=kwVyT/mbhDQFt6oTxcfwauc0Pgq4PvnZpAO0uoDR20hsD/2zoxSEbcSFbPG5KkM5Fe
         sdONXPARLN8l0SHUPxcD4r2Qs1vOWUQAGlOus7smEsu/k90MLDEYY8AHav/1mzOGs2Z+
         lanxivYxYtiBMB1JEZ5nlXcX8EDxKTNalbTWxQyIms+4Jo4qDwrOzy5uY/NYLVZdiPEt
         GZhqf70UCtFkKJMv5F/8RmEheBE+2GijCHV4/vspx0DNbFsLw14tmA03B8B0dma0kdUe
         kWqeCDvYx7laFcURKevLUlucOfXh9FNKXIX16P0MKtYFY9FWhFCsgU3XwSdqVHZSrAb8
         lPpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844513; x=1798449313;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6akUJ5bGNZa5fbrIffI+QB85sjS0738eFDX4SLXW/mc=;
        b=oAhWqPxAsyTC9lx0/vJCo6gO737w8um0zds8boiG8jKVh5agOISdBr9vSFW7XzEVI/
         R00a/Wo/G/SF8io6UyimPh6ZUuhxwW09IFwyBJ6gOR9CZcVmC53Hue98fhMA3/YREh8v
         ba6i65vmxGLD8KEUqsOo4W379+eGXSQ86B6carzRSz1YsbLqz9vSw3tW/vsEHVtVt9Ti
         2+VaqIz1rhyBn6TL+JorMNuyaFZtnZpooRjZyB9OznwWmYD57JyPuO+ZDgpFknDgZugq
         tC22MkhODt4uwVQC+7ZW9xgxxuvny5ZdatzLuFMG9GtFKd9UBurbHitbbdRdICJz/4H1
         FCHg==
X-Forwarded-Encrypted: i=1; AL+hErFKMJer+fJznrsNDH/9+JcEWquLjlf5Dn6rMok0nbfPlvm7Xk4hBOJTWpaccIXGiJeXscE=@lists.linux.dev
X-Gm-Message-State: AB4q+uEuT8lJTPxa9Rd+x1ABAYcrrwDuEChJ0UaoOqX/nXmjYq0IYV7S
	4esQVksMQ6yAzsoOsFhDSXatr/RU0tNLnWfD6R3y9lJOVEtTIiRj0z7EvcEbbIchToSCL80mO3+
	92xehP3Bk7ca+mEVBy5BH0wNYyfg411ynVldLHm7kHE/gpDFTsmFi8V8=
X-Gm-Gg: AZFdTZfyylj+GT2mBGdSNYCHBDRR5rgmxzWGlbqsRjM8BVTt6bBtBWxdtW+IBymaUEr
	gJ+AIB0DQUnM4D5+gY86MACPF9HgqVhY9OG0lw/scdHVf32f5K+HDVTT5P4LE6Dn5MvtPEV91GN
	PUREkuLWiBCxNYfRTb7NE4bLLMhvkwU/TezXgrKvJ/ivqCyFxQ8mV0JdYQu9RLBik7LFXbMAoos
	WghsVpGxzo97KReb91R4M9rdzBTg5ztRhDdu8ley+u2WCz01Gs6z8YQwIEacyegRshIGBpgV1hU
	aQdcjFbu0cZClSkuqTI9aikmWNNh/o8uc2Z3LD+1yDIqa0w1BRcrECvjPTjuTNMIvglEznvufJU
	fAXuAXUqj5rOuzzthsA/pZq40HPkbJa1x1XYwzQRBpBpwgGUFtjKwJVsfsE1hyUakVgCSqTTS+K
	Dz+Ytgtw==
X-Received: by 2002:ad4:5f89:0:b0:924:9470:5929 with SMTP id 6a1803df08f44-92494705a5emr35479896d6.0.1797844513431;
        Mon, 21 Dec 2026 01:15:13 -0800 (PST)
X-Received: by 2002:ad4:5f89:0:b0:924:9470:5929 with SMTP id 6a1803df08f44-92494705a5emr35479026d6.0.1797844512725;
        Mon, 21 Dec 2026 01:15:12 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d05609ad59sm764591a12.16.2026.12.21.01.15.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:15:10 -0800 (PST)
Message-ID: <85434ac2-1f64-4539-a7ba-a1ffee82d2d1@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:15:04 +0100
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
Subject: Re: [PATCH v16 57/70] arm64: dts: qcom: sdm660: use the SDM660 GPU
 bandwidth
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
 <20261219-cpr3-gfx-v16-57-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-57-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX2Em0qYW4QoQf
 bKYEId4kWIhVX/tKCDIOpw5k55mw9E6Tnt7XB77oR++FNiF2xUxGydrj91pZqHOEIt88T4fis0m
 2/CF5kKdJ9D2W/oEU+YW9rkF2CauI8PDWMLgX5DDwu6TVPa5eQXKb6BJICyd5nlJOmMB3GSBOTb
 8+BxEN13GI6IwV2jKGTXPcUeogf+ZOTY2+GygBNIm2+bfxTl+fCbGoaFWPkoHgkHGhwo1g0XTt4
 YyJNC06ZDGylGU0texnd9hWL2zXNP2kMxic6kvl5mvS7Whuzw3zuTQ9uVOzz7+QaQcdUd6fJNod
 S3HD5rId5sORVGjyZjUJ8SIYjdZUtucBBSIQeYM/tBftb76xxs2CBlvzz8RzYVWSH9M1f+R0a0n
 CUYIYh32jVKLlqJCEJxvnRw98vR8YkHSwmJh+fiY1e7mhSxczFJH1eOIBZfWEnqDpjD1D3dPHQB
 y/Pf6Yzp4PhjXhDz6Wg==
X-Proofpoint-GUID: tUZehaNka3SwNlA0wGY4MBB0T01jgXmQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfXyOSlninIEy7Z
 QxE+ArbhHKf2GhIGQDfw0juekREfzoxBXwOsBdZdSPBVLdB4CFU4k6t6CHNHWpDHj22bFDuWXPk
 lUnsRWnOp7NK3tGiVQ/Bvqo5Q1avmGo=
X-Authority-Analysis: v=2.4 cv=GYSCDgXL c=1 sm=1 tr=0 ts=6b28ee22 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=MOXV3xAwKPKYcOz0CJwA:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-ORIG-GUID: tUZehaNka3SwNlA0wGY4MBB0T01jgXmQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 adultscore=0 suspectscore=0 phishscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210025

On 12/19/26 12:12 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The SDM660 GPU OPP table carries the DDR bandwidth of the SDM630 GPU,
> which sits on a slower bus table: at 266 and 160 MHz the vendor kernel
> votes 2.2 and 1.6 GB/s, but the table asks for 1.6 and 1.2 GB/s. The
> commented-out levels above them carry the SDM630 values too, up to
> 5.4 GB/s where the vendor top level votes 7.2 GB/s.
> 
> Use the bus-max of each level from the vendor SDM660 table, for the
> commented-out levels too.
> 
> Fixes: 05aa0eb325c9 ("arm64: dts: qcom: sdm660: Make the DTS an overlay on top of 630")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
