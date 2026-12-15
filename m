Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326557;
	b=5VU/d27vv0A4RXJ/Gzp1Wr6YV+lj3e1DE/CTNZLsnUrIjxop3T45LFvNCFRyYn1I78pw
	 YDJoe4XjTmFv+LD5z2wzgjOi3XSOmKtYvFq6vwF5CmNoWFtuBYsVXZx77++HkS/HDlRqO
	 33rH3SQlOxVZLaRagJqQ7h3DxLPeYwp62Jxqa6jfs4WNOlm3Y9DDn7ZGLLUs5ehDFYx8z
	 XBRM4MzPOGHcap1L0az/Fev+zF1EmdwbCZMHgNvOE872Z/oeUhsOt4J1WrxhqvlIFNKcq
	 DROy7c2IKGbpnkzW+WPWuYuOiZP6JWyeMwuJBolvbbOIbYGCSd6qTsEHzPQ3D6q+JMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326557;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hNIdgS/u4SBvOrKM1qXn63VjJHgIzDwtbneAiNzEwb4=;
	b=5AzbnZSWcspfrixOnX2qGnGiv6BtPFqo27SU+TrwX+73U0U/OMmxr8uwnIG1YJVYgdCj
	 e6ct+ArPKq6HjnPrqdQbNy779ZFpqlgnQmoqOMukjxzH9S3u2p09e8LKkiqMtHFMeJOFw
	 guyd9l1trSm2xO3Nh1C2P5bSRvan7elEyA/UarCT77Y3Elt/zsSIBIaQ7IWga8PfumwMy
	 zSQBzob8TBMQHy7uCwzVq0hxK0SuJ03VJ3BHOUwCmLtXppVuLHFWXKG0M4JNTGWzXU6PB
	 CxhozwrfmbJFvv8RkzP1hyHphtW9z5WsmfUoZEpjX4SBadHVFUY+hf4WssxeJU1n1gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=auFXEF3h;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="eTGn4+s/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2BD1606A31F
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 09:22:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2BD1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=auFXEF3h;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eTGn4+s/
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7cqHK3917663
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 09:22:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hNIdgS/u4SBvOrKM1qXn63VjJHgIzDwtbneAiNzEwb4=; b=auFXEF3h69oWH2AT
	HT2dm9twO9eiXNz+pKxWa+XWb1jOqavdhP/9RJMfxUccHzwwGlJCSrInmUmR6nbp
	IdAkz1yuQmR9itSZSzxFxbZbXYGIg3TvQmbeJVwlorRuVg0b3Qo81Dzgs0/YaapB
	gtDxS7KX/ZZ4oiMBhVN1FX3jw2CY8VuFUKNvuVAfmpbCXfKcZwn6QT9FN3Y0/mcK
	hDmTKcazOyqmiREYrNh/o1OZQFYtonFAJm542zb9xB9NSoxyKa7UskNk8OZw9UwS
	4PN27ji+GbUxS0VpXa1Fn0d5gAc0wslbUE8uz+huAR1PFqMinBL5xtd+M3mvHGoo
	jO9P4w==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgrf2q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 09:22:35 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-921db6a9009so8148376d6.3
        for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 01:22:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326555; x=1797931355; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hNIdgS/u4SBvOrKM1qXn63VjJHgIzDwtbneAiNzEwb4=;
        b=eTGn4+s/LiyLsYBwKs/tl6xPIuo/nO5vTPy6yAZdaqNCS1htg5znFCvHyH2dbivIvi
         5l4VAZElSkwGs1X9m1ALGLW2xCzuvkRPfQCzq4WnJLdNPdu6FgtJT5yK/p1iv4DOumIm
         y6UkvQJVu4lU8WW6kVkrQifSfUoCs8UGVVeD+jGJLoXEo9PKEiCs+cHUkrrDI0RMpDa8
         dthfLBppEcDtUV+SsU3RNmEIpqIFCrjhPykbIDNHk9qYwthJtVDm7xHKecELbuR2bZkd
         dYl7LBsDUCRKqKIjV6CJ2E9yJzuOrQqNo2AaAFA1HZWPtRMh+DdUXI1NGdtRpxjjpNfd
         Xlvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326555; x=1797931355;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hNIdgS/u4SBvOrKM1qXn63VjJHgIzDwtbneAiNzEwb4=;
        b=RLRkevzMKT2U967s6KzeP6TJX3gMoRo5i8sDCItKofg6nSNLB9Eemp3iSpP8PqjBhG
         INm0udV7WjpXU58StNSeCSmx/AcBFi2GeQsWg/7b/8iRqHLZ7EkTi3nK0jqEZYBpLglr
         1843uRXqAJPqjJLoYAr7ZnmADbgGG5YkCRFn449OPTro6NY2oqXE7Gq/3Bk5e5V2Ptih
         4aeFW4tiUPJJivlojFoN/awKL99XLZj+C1w62yySdoUYaEvkl1G3zXQdpML/zA3P+fFe
         Q6TXxy43wxkfXms648gq++MihiSEMJmjLNbgVtZ6KKT/vE7rdkO/mpC+GQeVYxtx7jP6
         9OSQ==
X-Gm-Message-State: AB4q+uFsZ7iwZle6bo0k5hsVvc/esAjcXSoFAf1qfW/8X4n7+/cPK1qj
	oTTbYd+r6x7L54v9FvWOrCd8qWvbK/4TAUl4TvD41mKD/oy/4tGoNB9hen2HMwB5Ke4wbAT6OXC
	TN+7jjySVqGB/ofnx/h0Dh70SNu2a5vVW3vmOraL8PVJ1GBlqQ97sJ8U=
X-Gm-Gg: AZFdTZeCO9mnn6pUHzA4W0ugIpxiY3G5m3UACVJJF2jB6T67kz2jvmbO8czYjWx1Mub
	3MrMFadIoJc+R94HSUf799h1Q+8DC2gioJCakME6eOFOp5dpZIUwf4evoyWSsjpsl0yvlHKY9oz
	nm/ljlk68R5qJ7qDSHWA6q/vc9ALZhXTU69yoruyLh4FesSYMS5TonE8ZLfmAPfYV35xpHL6web
	neLYG8rbvLjY3fQRT+3CBozF3f+Fw/+GBcW+zeoc3/afXLAluwASFoignAbpcq+HXOmrsgYB5IY
	4XW6tD22yAQ+fTy5t3hvAWfb+7R1AxvVjngmGnCXBjxKgxHhYf/b7Qfi4f557nFeHpyfqVQdPmj
	KQ6CxUGqgbglQdbu9y/pSdawB9yg4iJ1DSj97f2GLswqMfZhTMqCO3VhwB6teDoNeavfySTT//l
	q/K4HjWfyAUvnk+m/4zMeQTle1z3uS/dkyAg==
X-Received: by 2002:a05:6214:328a:b0:921:6595:a2c6 with SMTP id 6a1803df08f44-92423bdb55cmr24109686d6.21.1797326554996;
        Tue, 15 Dec 2026 01:22:34 -0800 (PST)
X-Received: by 2002:a05:6214:328a:b0:921:6595:a2c6 with SMTP id 6a1803df08f44-92423bdb55cmr24109286d6.21.1797326554396;
        Tue, 15 Dec 2026 01:22:34 -0800 (PST)
Received: from [10.38.245.100] (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92426a3f197sm6728776d6.27.2026.12.15.01.22.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:22:33 -0800 (PST)
Message-ID: <7dc23e92-32cb-409b-95b5-47148d5f7efc@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 17:22:26 +0800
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
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Lee Jones
 <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-i2c@vger.kernel.org, vikram.sharma@oss.qualcomm.com,
        nihal.gupta@oss.qualcomm.com, vtumati@quicinc.com,
        bryan.odonoghue@linaro.org
References: <20261105-ccu-v1-0-3accc4b901de@oss.qualcomm.com>
 <7dba69fe-5548-4855-9cd4-151c254c60df@oss.qualcomm.com>
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
In-Reply-To: <7dba69fe-5548-4855-9cd4-151c254c60df@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: UOwuNRUtt1grvfMfSCeXKnEWq4VX6FRc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfXyLL3IaZYv8y6
 T8XLzUsGoCaW61uTdh2YzWUns+YyfzI4olwvaFjePCN3NhfU6yFIXIBP4xg2m9QoX/+DEAAUYov
 pEUPmWitI1xp8HBM77JQU6HizGSV5wU=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b2106db cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=SgoanK2AN2gc5uhRNOcA:9 a=QEXdDO2ut3YA:10 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX9xo7tb8Tnzig
 26rSdkqbvjpFJ0Md3SsrR1DGUGQkJiYTTaHb3fTtir2+29dBndsRlDoN0Jdvnk5n8TbMIHnR5r2
 g8N95/JtvnrOc5M0LR4JguiisY0InyvkM1GuKxUSdx5ST54/A6r5r0I3+e6j8+a+Iq/V2nNSC2H
 iyj2KiL/4HWfydPAoXuQeg4YSOV2SLYaXi1XJnCAO11kihYLS2UnELCl5nl6SsdIY0V7UWHYcg2
 1hDEPIOWmdODxkTwVtVNspd+Mt9aVzIMjBdAUHbewv7SHE6CopyuuO+1N/daLaOut8tmZXZQoBh
 L5+TlmCxMR7tfZQrnzZ3tbv6L7r3FcarEtHUpWPX5I0TVJFElLO8JPxuQeTMZH6qYwHoE1jZ8dI
 u9r/Jcx3PpEiLMHOfQjT6sAZxx/dDNpGarAE40SXgG9I0XgHwVxUW61yq6tcInRAsUVNN4xv07E
 CYhydRjzRPdg8INEKzA==
X-Proofpoint-ORIG-GUID: UOwuNRUtt1grvfMfSCeXKnEWq4VX6FRc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150037


Hi Konrad,
On 12/11/2026 10:18 PM, Konrad Dybcio wrote:
> On 11/5/26 12:10 PM, Wenmeng Liu wrote:
>> On Nord, the CCI controllers are wrapped by a CCU. After reset, the
>> CCI I2C ports are routed to the CCU, and the CCU output mux must select
>> the CCI before it can be used.
> 
> I think it would be useful to explain what a CCU is here
> 
> Konrad

Sure, I will add to the cover letter.

Thanks,
Wenmeng
