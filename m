Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796313227;
	b=KtSpmDCOfuA1IqMGW7PeZXBTZL4+SpGlLXoSSknMwn4GizVnioIHeFPQ087bgcYKvi4P
	 wtE77dg5unyTeaMymwvEaQPim9Dz5v/ZgGwuWvxc5SNfhzldSDaVIjGOno18PbCdwdAqB
	 DrX93N0foq/UeoO/45VtcudrNvErvaQ1y7qQxggJaH+ZzToMhLygZ4UrpwKtX7gJ1FWpl
	 1WgRbqgreqahVQ3VREBt0jkx470UZPowhKn0p9u8AXpMsedJWRNQjV6ygVAQB5SJt9ZXU
	 frKJ+h3cxQrVIXMxQfLHHJia5kN4zxleIkGsBQmjrgJEAMKq3aWlQvnjlobyhXRerTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313227;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=11L92Zq5PqKzIv6VegHZPsStONL2Xm3Q3yWsJgKjL5Q=;
	b=bQtRw+dY5wJl6Y8g0kQ9CYWXOYgJnuYuJVKc4JQlNo6hJoA1DIfUPIOj+pT6AWeUyqef
	 b6nIQZi1sPOjUMGgX0M+ePxstPg3rOtzgQpBmwC6UqejVnueb6Jm3dOmoOLPApyWUyyZU
	 U2/vHGhflJ+3JbcnarAzRXiOo5y2sffGZhzDqbqeIWM7LKiq9/8ruG7vV13Z9jO1VyycL
	 /BhqBWiSc3y/OG7K6d7RWecCBlviWyxqAlZsnle3PhhM3oJ8i7iSfk9aXIf0nkhn6vEOa
	 TYmppAQor1K4nM0b2478SKX0GkufSH9ca05Z0OLXvKOi1r6f3n9gdmnanV0oiXZhnzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ViUrK+mX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=irg++mtU;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7F56606A322
	for <mfd@lists.linux.dev>; Thu,  3 Dec 2026 15:53:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7F56606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ViUrK+mX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=irg++mtU
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmJu1165196
	for <mfd@lists.linux.dev>; Thu, 3 Dec 2026 15:53:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	11L92Zq5PqKzIv6VegHZPsStONL2Xm3Q3yWsJgKjL5Q=; b=ViUrK+mX0Zmrx/am
	syqnBASB2OH/Ir+6cS6UFWTA9OIDLZl7XBsHqHeVD78/3sXSQy4gmiK1X4etarvf
	zjVnSMba5Efw21v68UKRuRuXv39N6hWl5GBl+JuqklvTuBHnftfWgdJUr8ESQCls
	hmx6e5Snb7lyWPxhu03h90gFU+2o0KXRE7O3pcpg6ATc4LRHb/43cuWmWxU297yO
	HApbSZUUOltHTczrlwr9eQ99Ei63F6csObd/uh0C74qDn/DeHmJiCylxA0uAGW72
	bu7OVo8H63WbfYaqp1Tb+kdHTyddJuD4lky2mrFkuHnmeQNc8vVBG8SyVXO4k564
	L+IKGQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb4c9a3hg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Thu, 03 Dec 2026 15:53:46 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b59530b9beso3864549a91.3
        for <mfd@lists.linux.dev>; Thu, 03 Dec 2026 07:53:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796313225; x=1796918025; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=11L92Zq5PqKzIv6VegHZPsStONL2Xm3Q3yWsJgKjL5Q=;
        b=irg++mtU+HEFXeYgnaI8Y+1vcEA7F6Unz5BpczUVeUUe+C0md6p8daE+5KKW6fvAGp
         VC35xabABzg/SVIOzie9h+jXQHu+GUEM6xiR9eqKuuXZlDjMyzjkL/HKYy1Peq9SVr1+
         hDsn2IXtc0NpN0lWHrxcj1qykg7SgLO5iWK7kQoEuxl9NJmMXEbM+DW/hMYGiMAe5NJ0
         6nYowXMTqd81ANJZYVM2oP5p8yQOiB+nmi0pWJS0jDfXUZNCXCD6OejsdltjXd4nHtue
         jl1zAhnpuxWom7qRBldyR4sbZ8yGzvPgtIuCCOE70dXfeXMHbeiFSABdEtYX5H7EYijW
         a3/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796313225; x=1796918025;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=11L92Zq5PqKzIv6VegHZPsStONL2Xm3Q3yWsJgKjL5Q=;
        b=1ZhvGKoV6wsUjmZ3nkinbtSd8OQJpD1GahAaBz4lV1sDqKJWk0G989fQalfs+SVj1e
         Gb0n0bwfIxBDyN3bF6R6mydnyV1JpDCpJ0mrfORUG6ASPGYokHf5wqGmJr5b89yZ88LW
         R5O8lXptvZSx1OVGz3pRvpe3uWX0JU05f2CT33nCUh2+CH/SyqZQRVeDkFJ/DXeKVA0p
         bxse44bm2IGptHCJZRWYDI0G+GTFAKkprhzsbcsLnZzwBdyaRTe1f6Wsb6ffN6kw2LY7
         wzu2XVN48cRgC0aJXRjWI+TOjVcGPjkbYm900iHBLSV80N9RAqxP+JN8I+I55ZkzDKqS
         ysNA==
X-Forwarded-Encrypted: i=1; AL+hErEoeqvwuT81m2alt+D03tYZ7amAT386aq3gOi21o2qN+UjLLIw1tHKTCwtjOw444cFFKuU=@lists.linux.dev
X-Gm-Message-State: APuU4Z+ulju5JN/SjILUhCsdgxwHPPGYRr4XQGlIe1tdBSKyEGrIGhkh
	3I09QN+7jVm90PL+nbaGiZNRNTb2KFfUElxRGlrUYhh7Jgh4jWbaPaDBQFEXHXFFpQT+zuOM+Cu
	fwaKIxclwqPY8fAUP0u1doYSwobe8TkYBc3xobwgSBNnuUJUmUYFv7B4=
X-Gm-Gg: AZFdTZfeHtx43AjbqaXAcltG6CeGR6SoB6BE4gYFXIAf9ktFxAB5F4SBp/YqkWhSBCC
	ZPALCVHnfSgJm53hd5rUp9Ntlh8EnzwXYXc9grqKRVs2H0SIQ78nQsMjwEkzOE6rjpnH6QGF8JE
	EgnLdzbxgTjtpj3TxCtH2A82A7JiUs8of4Rrx3UaacbcmsLOTXgbOa0ltTs/HsoMSmEfxS96IhX
	85Tc6HhsSqTZH7Fc8ReMEd0cqjGkCAr5xh3fGkUc3BU6WZNYmxDutCxCZmGz5QRHeRPTWl5weMn
	2QslK0HJibmDD8WnrbleFZGrANlEpTC2rJ9xXUvRi9KQf1VcjPikoZUX4ek8FRiGclo/JbHjTZy
	6a26E9ygmxnVifcBpMHiKu+z/AaLQrwURU1X1VsFr1CWN6dAy1BuCTMf6DJRAMcP6nM6tBdYGRg
	y7oHsVKX4=
X-Received: by 2002:a17:90b:3e81:b0:3b0:a9de:9884 with SMTP id 98e67ed59e1d1-3b41c92a389mr39917451a91.40.1796313225270;
        Thu, 03 Dec 2026 07:53:45 -0800 (PST)
X-Received: by 2002:a17:90b:3e81:b0:3b0:a9de:9884 with SMTP id 98e67ed59e1d1-3b41c92a389mr39917420a91.40.1796313224718;
        Thu, 03 Dec 2026 07:53:44 -0800 (PST)
Received: from [192.168.1.102] ([157.48.158.209])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d11sm4926819a91.6.2026.12.03.07.53.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 07:53:44 -0800 (PST)
Message-ID: <e674cc25-756c-4c99-b5a1-8bfaa6dc4406@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 21:23:36 +0530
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
Subject: Re: [PATCH v5 3/7] regulator: pm8008: Add mode voting support for
 PM8010
To: Mark Brown <broonie@kernel.org>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, linux-arm-msm@vger.kernel.org,
        mfd@lists.linux.dev, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Konrad Dybcio
 <konrad.dybcio@oss.qualcomm.com>,
        Dhruvin Rajpura
 <drajpura@qti.qualcomm.com>,
        Nihal Kumar Gupta
 <nihal.gupta@oss.qualcomm.com>,
        Kamal Wadhwa
 <kamal.wadhwa@oss.qualcomm.com>,
        Oleg Keri <okerixx@gmail.com>, Burke Cates <burke.cates@gmail.com>,
        Christian Cortner <ccortner@gmail.com>
References: <20261116-pm8010_i2c_support-v5-0-5626ba17c0fb@oss.qualcomm.com>
 <20261116-pm8010_i2c_support-v5-3-5626ba17c0fb@oss.qualcomm.com>
 <179572311835.838304.3101127250585330182.b4-review@b4>
Content-Language: en-US
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
In-Reply-To: <179572311835.838304.3101127250585330182.b4-review@b4>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=HOVWhYtv c=1 sm=1 tr=0 ts=6b11908a cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=aDZQcBGyHTBaoMaea+J5cg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=KEgvAH4nosCLr4WuvhoA:9 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: WYnFWW0j7UwBPSfkGAi7tWjP0ir5Xkcp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2MiBTYWx0ZWRfXwqtpBS3yxiiR
 kEqQ2mZOhG25c7LLMZoykhlal8ukBgCjcxxBl8IcTFM/43xDIAmOPDLF+PpY9LL4Qd3c1kGe5J1
 UNDJXL9/LxTTgAVpOcrRBsA5RE5GBJCNAiYOZg3MPw/7tuiTOgDB8yra26V3ECTwHI1O4jFicbq
 ChT2hA8Ox80H1FIoaImGPNd93MQRWEPG02gfkKuE9eGdxCAlRK/Zr6BicaF4cMXpTXlhf4CtI/e
 kHGvEReE3PAa2UPgJrHV3Oyv27ZNYhMf1fUBrM/6JOh/0FKgI54zFgaCG+wKr18VFzX7VUtBKqP
 0ioO6Lpvzze7ok7giT2fUDmeYPaWWbgQY8qnDu1TQndqhauhdFW3u0P9N+UEysd1VYyCqXG/zLw
 v/gDYI8NNV3w5mWgGmPCxeL0eeWs6Z8ZoDnAzYkGe1oCYsVHvvYQecaT8mo2sjlfZc5Ez1cpPit
 KVz8q+5O93hVMy3Hz6g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2MiBTYWx0ZWRfXzW3mlsdnozDy
 v5CDzclJG6/NQpFKXsEY5Js6Md2v25eaAl6YbPtlF20emir7HvrGGMBRVDVnJFqDd7aFz43EsRI
 Ao5N0U/KT0g7lUZXcGwHo9t942uxWh8=
X-Proofpoint-GUID: WYnFWW0j7UwBPSfkGAi7tWjP0ir5Xkcp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 adultscore=0 bulkscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030062

Hi Mark,

On 11/27/2026 1:28 AM, Mark Brown wrote:
>> Implement set_mode/get_mode/get_optimum_mode support for PM8010 LDOs
>> using the mode control and status registers to allow clients to vote
>> for LDO modes. Mode voting is supported for L1 and L2 alone of PM8010
>> LDOs and not supported for any of the PM8008 LDOs.
> 
>> +static unsigned int pm8010_regulator_of_map_mode(unsigned int mode)
>> +{
>> +	switch (mode) {
>> +	case REGULATOR_MODE_NORMAL:
>> +	case REGULATOR_MODE_IDLE:
>> +		return mode;
> 
> These values would need documenting in the binding (or use the existing
> HPM and LPM values and map them, LPM at least looks appropriate).

Yes, I'll add a patch to add new dt-binding macros for PM8010 modes
and document them.

Thanks,
Jishnu


> 

