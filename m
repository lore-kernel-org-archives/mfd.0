Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326874;
	b=5FdpTsSWELmeS9IhpfrftTWpCj8wUX6Yej3o/56/hQFeBqAkA2nye84Y3atvjvh1CUHH
	 vrzF7BJhkHDEmwbqBaRY64boXhaMrbRo2EFqwBLTsN9ouxS7IPN8pHd0XLklKSZeg3Q68
	 afhcATKLuvFlMyR33rRhvHzRCxZAUTBc1HPnC9PhF1qpeRVUnyPlgwiTAPIdx1WLL8o/U
	 kQpgOVk4KH4e4RwDtHeSw8myT+dfzFO1a/7lC9+5uetaD8yCw/fay7Vvy2Z44I4lU5wJf
	 KnE+ZRobcX1LkuufoNIlI6blp0nZtkiw40HyAI20tMnneYwBJ+eRDIuSA31AW30Rb1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326874;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=taFHOW6ciSjmgyaRnPXlFDeJqlMgLrnAuB5jQr9Dlq8=;
	b=R/WNO1l58kYwF1dLK2pKvrB284+3zcQvSVOY8SK00JD7v2OsjI1xeuBwpYmOq/q4DVTw
	 ozlLhYb5YVxiiA2bcNYeZw/ZDqb8Cpwv2g7OLMqsc4d4jK3uXvXUgCj98T04qy61aDCYY
	 HjiXp3Rmc/NQ1KC7nFHotl72luSDYiPoOaTc7OXB7vHaLoXXqd6V5T4+2VgqyqwfVttcl
	 Mtp7Qj9g4gZNquwsJu6tHMLfMtkdbHjxFLDraCZ63Mx+1tv3HmIV7owYBJF5T5JRTKkKt
	 9hnUjlhv241Loilwvb8sHjXLMrIUYUEVSCteUBRw2jQgLL/EuJxwLJZCOQzyBF4h94A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dQ4YGdBy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rv3r8ZyE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6FDC606A326
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 09:27:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6FDC606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dQ4YGdBy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rv3r8ZyE
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF53rZH145789
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 09:27:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	taFHOW6ciSjmgyaRnPXlFDeJqlMgLrnAuB5jQr9Dlq8=; b=dQ4YGdByaIBFrUdD
	Q16SNFdYJke9a4HJc2n/ykwE8FA+HmxHZC8wI9PsB9E9eefNk2BSll7wQ3r6dhBO
	odU0U5D+ducIu+ia2ruYAvAhVJDMvmtIzYl6js5KeZJPBa1xGO03yj46Ywb8uwQp
	0RIRR2kBW1qJ+DW8e6FomQPs39YAaVWGss/cr9560jF37n52U5ha1PVDlJwHGdcW
	BsPWg9OEE0mReG6a2/DX5LUIO+VzOmW2FnDaH2qGYWPcWfixuIcPHawTW5lSxHk4
	4MqQRu5rns+EnFsNG8/bx2uqP8JKX73lQnSVU/fK1tfRmY25OYL74hUuIOLyXIsp
	EpCk3w==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mh20j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 09:27:52 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-536540909e5so1185521cf.2
        for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 01:27:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326872; x=1797931672; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=taFHOW6ciSjmgyaRnPXlFDeJqlMgLrnAuB5jQr9Dlq8=;
        b=Rv3r8ZyEs82d+20wA4TvR7oqNqfYgpIBgftT/GOgPOANnyIZq2PojCUnZrrjGPNwpk
         0uirejIhR6/1NlR28kF2XkIZAWpjTsurHhBn4FGCfd0/Lmq3nNaFfCi2n83Z8NM1FG6y
         UkL5JLF2sGmgB2QN/lWZkbaYFIxVjTnDXRQnwWkzgvtl1DOGNMP6t8VMC/6QIuSqf/9T
         oZMpLRtfHs19joGrTj1wbidD6QgORgDOzpf1tn/WLLdwPQ2/jw7tgbyQbgp1AK69jcvz
         Bo4v6OAksmUcIrgONbkUbXyUnJ0MXK8bG2he8r7OmKEc3+kEHTlTJI7y0k5yERmX2+NL
         WTFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326872; x=1797931672;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=taFHOW6ciSjmgyaRnPXlFDeJqlMgLrnAuB5jQr9Dlq8=;
        b=gyBZ9QHbIZjSIcOuR2jRY5XZLiAawHCLeooWtIjS5l/9pkmf/0GPmwwbai4CYb9BNi
         1jXgibpMkCCvIuCLej1IxkRIeow4jv11HL3TAr9bqj8ZwyRXT6dEJlAXX6ww/oN0bTmb
         LZPWRT7pRk6HsFqeXkEAPbOXS5h11PC65qfe59mERQoM6geoarKHGVZ61vTiKnxBL5xM
         1YK08PKHtVMuosskBmF6uH0BfFkpiflv17QxQyl5L1ykx66/CRvWbbU2wg7UxkKSQL5B
         VyPqZBVbChT5ahXrGib6Tf02p9co78curyv6uk80NtiwG+VBv0tpUw4z1UmJ7rJ87mLW
         b8Pg==
X-Forwarded-Encrypted: i=1; AL+hErH1nQT8pd2wiYbUkUW1ujQgMP5+htbNycIpbE0xRJpp3ame27uGUtUD3EfM6Zvwy2gZTKM=@lists.linux.dev
X-Gm-Message-State: APuU4Z9G/bYwZdB1Uoa26iFL0V3cXPRgDE5N8JBxW4FFla3HWO1hQYn9
	e/PxGQJgiN/07EMHeOLwC3lH5DJX4Ku2oIvmTTQ0qJP/qEqg4p5w2QclyDldzjBeZ0STjk7cL9U
	FWv4x0j0HozWSu6RJadZZWppeZ5hxHl8EGL/zUXzpqMl4Y6kh/xhg6Zs=
X-Gm-Gg: AZFdTZeiZ80d/N14Tg3TuR61ThQb9kgrSH3NOGUy7ahQx7viAhK3zJQ4Io0/pA8/E36
	smmr7kAggiaAaSsOXIZsNX0QOtH6RoH8/NLjxXWBSfSf/O2nphcAXmPFugZOUXXRJaYAdYj65NT
	dhqLDG3hHZHFT46JIRts4lIIKN2cgm00L4U1XxvLqitNGP8reul2hHtReWiraTC7rvj28nTpI7+
	F0aQojBpE1mKqPNuR+1o/uCzpsFltz/rM7BsPExxVYsmYB6yiB8+OSJiQH82+8MOpG7jkicaJZk
	MnV0Gg38Tg4HtWb3w/5UlKCMpsQTcdVhdSJEEt9+BplrDSqDzRosu1RYHzkUZ5a9MupckvgOKjy
	bioQHdWXxA0TEPpi6yImQRM4Lhy+KW3CotOtHOYJm5U6B5EBBDt9dfmci66ul8QZeWP/FAtA=
X-Received: by 2002:a05:622a:2590:b0:55c:ce7f:400d with SMTP id d75a77b69052e-5602fdd6e9fmr38340941cf.3.1797326872355;
        Tue, 15 Dec 2026 01:27:52 -0800 (PST)
X-Received: by 2002:a05:622a:2590:b0:55c:ce7f:400d with SMTP id d75a77b69052e-5602fdd6e9fmr38340121cf.3.1797326871354;
        Tue, 15 Dec 2026 01:27:51 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56577f88a7sm36747966b.30.2026.12.15.01.27.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:27:50 -0800 (PST)
Message-ID: <6c141bb8-a202-4336-ae33-1e54e79c994a@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:27:47 +0100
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
Subject: Re: [PATCH 01/10] dt-bindings: power: supply: Add Qualcomm Gen3 fuel
 gauge
To: david@ixit.cz, Sebastian Reichel <sre@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Cc: Richard Acayan <mailingradian@gmail.com>,
        Alexey Minnekhanov <alexeymin@minlexx.ru>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        mfd@lists.linux.dev, phone-devel@vger.kernel.org
References: <20261209-qcom-ported-fuel-gauge-v1-0-44e9c345ec53@ixit.cz>
 <20261209-qcom-ported-fuel-gauge-v1-1-44e9c345ec53@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-qcom-ported-fuel-gauge-v1-1-44e9c345ec53@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: pzu4AIE6bSeC3GbiS2tsX66SNK9xLeIG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX6FrhAwyyOGhE
 b5KAcz6HzvR6AdEU8tRK+0QgcnAqqIKf+7aQNJeG3WPy5gDIoTLdg5m8VaPgB2N0S6niywf/ll4
 s/txZAq3YSjevug9dgtLWwWUXoAvQ5WiLYSFd4YsavpzMX4mI8ukydqPWT0/8qd+8gnuC55hz6R
 T1BrRTCCJp/dtsM9meTaAelgd4gdj86m0Al9nsmyoei2WNrR9AR1U0mrnLTcQUtd7cGR1z/EWxf
 gSequw2kaJ7oYNvAyoCfIsPVeF6XlbZr2HA3NexFrVIqszVqYeA6iFQat9kHwnaHPrlEBya9QNW
 uEuQGhXdEu3ct6+3f6wpZ+3YQFKinv11xR9mFkarCxeJp3+9iKP1frRT6MU+APKTHdUAAmANKFD
 9HNZWU7V/Qt6XAKbLuNB4LGW7b1Fkguv6cEFu8sXp2y1twHS30gYgErJ2mq+mEWL5/75RjCL6l8
 MIjN4xoGVku0QIg13qA==
X-Proofpoint-ORIG-GUID: pzu4AIE6bSeC3GbiS2tsX66SNK9xLeIG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfXw37vyfZRn57h
 NlhEZjIRUWUuUIWGO+ryM1b4jnMXqyewFWu2kdpTNNEY+ERICvz+GL85bYMCCyXiC5B+FShAQeb
 6k0n51GMx/yq+h6fxvp9qZv5Htt3NEA=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b210818 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=aV2UUagJRzWls5HVjzYA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150037

On 12/9/26 2:15 AM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> Add device-tree binding schema for the Qualcomm 3rd generation fuel gauge
> hardware found in PMI8998 and PM660 SPMI PMICs.
> 
> Describe all three core SPMI peripherals (BATT_SOC, BATT_INFO, MEM_IF),
> the three direct-mapped SRAM DMA partitions on PMI8998 (DMA0-DMA2), all
> 16 hardware interrupts, the RRADC IIO channels (batt-id, plus die-temp on
> PM660 for TSMC oscillator calibration), and optional board-specific
> thermistor coefficient and current-sensing source properties.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

[...]


> +  qcom,battery-thermal-coefficients:
> +    $ref: /schemas/types.yaml#/definitions/uint8-array
> +    minItems: 3
> +    maxItems: 3
> +    description:
> +      Three hardware coefficients (C1, C2, C3) characterizing the battery
> +      pack NTC thermistor curve, programmed into BATT_INFO_THERM_C1..C3.
> +      When omitted, the bootloader-configured values are preserved.

This is *very* "eeeh" but I don't have any better explanation..

Unless maybe +Kamal knows or knows someone who would know..

Konrad
