Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326832;
	b=zarshvtrIgcCvfH11z9dpoyEpXCwwJu4tZUylQLhhSka3MMHzmF0SHYQ1wNpQwww7kUt
	 e3EKrazLRhd3BuPNUZavD3UVFzc4l5iFNgU9HbAz3okeiMCLRC5puzQlyyOjG4MMijAye
	 2RqctSih+bCKqgvNBCiYIFOCWk9UMMgGP/oKqvUHGqWbmCE/5HlQe9ydlJPSsQJraluZO
	 hOzkhMjy9qY3VajpHV+S/YaFIYtX7y4pcJeSzrGCV8SzGcUX78j7sXmOU6bF/Bri1F340
	 N0/Ooa/ZlEPG+QzMNPdzmFct4cADhG5GnxFuxSpqIwDw7SFYU7VzLKwBksPCf8eaT3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326832;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bBu1sPye5i0mZqNCFTDfHboOq8FzY2Yr8tA5VTVKhnY=;
	b=QZETFb9naHzh1/9p3znpb2BbWgLlwWiw9YEqEuryaWxHEFecETpx4xhuYYU1cBhaB6Sk
	 Qn7aIOE9xXZk8H0+Kjjn5H4s7ajJ7MWw/7+BrVhIJKyuNueipxUZvweI5BTYJcvef0Wjg
	 u7JLW+p5E9C1AmZhAjLpdJimvOWWwhzFiP/+Qz45gxZIczbEt/4RNb3P1kLBKMVkDHgxE
	 9mdRsmmewR20tjmtoAOL51sJEKgB/k39eghpLRerqRF3/bV6ueyZQUSZNt4zc7WtMoBRw
	 Vo0p7TNPpvaSaJH0Wy3RquQRgKZZhrXp8oEH2izRQyhGAq6lGSuckgrp3jo1eR9EjVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="AKGW+/ZL";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IFSVwgUH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C5A9606A33A
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 09:27:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C5A9606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AKGW+/ZL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IFSVwgUH
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF5Y04R4029536
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 09:27:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bBu1sPye5i0mZqNCFTDfHboOq8FzY2Yr8tA5VTVKhnY=; b=AKGW+/ZLgvpRnCXP
	lxFNwXAWcBlL6jdADKZDbdmNDOvDKw2hd9YcSmAbfr6tO2ZqNVV+uQ4dy2cZ1YML
	StCR8FMEIyuwlPgegxQp4dkX0ddW0B2XorFD1Sus0+lfLxzfFJjGmb9gzsplDejy
	H7L+kqauq0UEZ9TDZfvFTdNwMXlg7AozQeXrM6Cje/EnjT7lvE+kfnrFSEM0+CRg
	Gtt4JC49XR0favB1mpeKbGFOfv90Oly5fRd2djX/tj/O5i+Yb7U5IwMbi7hWGKp5
	uuJLGQBWotidq2Hr0N8mFgrDsR+sDY1cJMNLh1UleD/YTL+2r+ahYcRZUD23q4fl
	JeVIhg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh08x5q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 09:27:11 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5602d358163so5219561cf.1
        for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 01:27:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326831; x=1797931631; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bBu1sPye5i0mZqNCFTDfHboOq8FzY2Yr8tA5VTVKhnY=;
        b=IFSVwgUHsJaAzwASAUk9GUyQc2A6nMU6oY42iG8gN7Pw0tOgoQT4N/fQAxIS2QSXZi
         bMaSszucankFlGxKx/WlYvhU6fOP+KuxwSVTBEKSRxNk7pcS8Z4OT9APBcK4gNtfBvSi
         lYVbjvOmsiCX6si9KO5QYOzsIWpF/2HnwR3RKfnEe1KeJVCnyKb2lbjjwSTuDnSmE0vZ
         2rYqXSPLDXG6TuE6qX9hsA6rR5IvHtOnV5E/8lNo/IJSpc3KWYHBDS3+7W0nw52Gm2GM
         WRIQSLp7dFK8srgI7KUV047AsmJ7v0JS5QEGDyz1BehBRBcUyTCom2imro5UrQo2Kupd
         mHaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326831; x=1797931631;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bBu1sPye5i0mZqNCFTDfHboOq8FzY2Yr8tA5VTVKhnY=;
        b=0m2VcMxNPFLeXZ1v9aUR6brmR2nzE0WH3aLjYe4c6hHX+TowUiRlvWwswME1fUtELm
         rj32eopr+WqIv/rUgc8B0Hw7SEfb/f3x+wIWm7Z42/QPWGA8kk+7PQhFnlMvwqRqqnmy
         IhUZ2m6kdKhoJ9WCSc/DJuQWTsz65lWAjBx4kjLO3hBw6k+G/CB7VgudVQvVOUpvDHuJ
         QAc3WJ1otWNRoxdeV9+EUhCoIRuDPsw7RryyO8Tv7ypYdDSFGNAg5bUcCqBmzSlB8lwc
         II4od8K/3kvI3XJzinj+P1fLyDPs/ttcNPUBQkHDgfxCLQq5WDou/pGP6XEeSR60/E5M
         BIRA==
X-Forwarded-Encrypted: i=1; AL+hErH47VF5S7WHDgnwpkGXbqWGr5Pn6dziPXW/Iotbrgc3t8sixVXEmMuE9B4yHEHwv8FF6y0=@lists.linux.dev
X-Gm-Message-State: APuU4Z8ezgloAa5F17GjVmZUE6aP1CvW/HXS8dFQIWDAZ1LMpjIB47Hf
	RN8I7VxEXgjjbU2ZUB/+DU4w3EkASQK4B9oISTEJw/1h7SZ1PqHhXGOOlP8xgrkSRpzka6QXvwk
	EjJSmdxNAojmfHZwL0wrRNlJRAxEoidMunVQAFP8lpFIatG/WObMcyZY=
X-Gm-Gg: AZFdTZcjE93+NJgijXX/eClfMsg2dvI7VZlhQbTOqmKJgjKHt5kK+7iNEtjAbwM5fIo
	8hJieG4eJBzChSx+A8K8W2cg2NSO8sMCVtwRyrgJ4T3LUvefLZ2Uk3ZlgMwtUxYV5YTRRmkrH6g
	0/BFniED4ghDBcqTUUyrLL5f44wp8KcP9PuNWfmrdmgAP3PUO0Wv5ccl+i6J9N96G5ExtQcLy2/
	LZfXKeSkMp9HTfkU6LZiv2eHMgm9HLBKBxbNx+vhdb+JkiMOqARlrq1vz+mxSpnsDDvLUEu2gb4
	Ws8gjspWDH8F3wd+3c6puHlmEz/ib45Qf5XLqUPVa/QH6iwkav6vrWyFirsCL1kLPxLb6ASjpVH
	mSmMuZZNJeODt4Q7VC22xNnAMjL4V6aBTpgninzil5QEV+EWCoLza6v0DCl4xDGjP4+gGQ82TmP
	dV6yq6yy4omrGWUiVY+SqTcOcEKQC6Ut2pivA=
X-Received: by 2002:a05:622a:3d3:b0:560:3663:52a with SMTP id d75a77b69052e-56036630b99mr4238081cf.32.1797326830459;
        Tue, 15 Dec 2026 01:27:10 -0800 (PST)
X-Received: by 2002:a05:622a:3d3:b0:560:3663:52a with SMTP id d75a77b69052e-56036630b99mr4237661cf.32.1797326829920;
        Tue, 15 Dec 2026 01:27:09 -0800 (PST)
Received: from [10.38.245.100] (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603319664dsm7543701cf.22.2026.12.15.01.27.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:27:09 -0800 (PST)
Message-ID: <3a10e6cc-b965-40bb-8d13-b194799c1196@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 17:27:02 +0800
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
Subject: Re: [PATCH RFC 2/3] dt-bindings: i2c: qcom-cci: Document Nord
 compatible
To: Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Robert Foss <rfoss@kernel.org>,
        Andi Shyti <andi.shyti@kernel.org>, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-i2c@vger.kernel.org,
        vikram.sharma@oss.qualcomm.com, nihal.gupta@oss.qualcomm.com,
        vtumati@quicinc.com, bryan.odonoghue@linaro.org
References: <20261105-ccu-v1-0-3accc4b901de@oss.qualcomm.com>
 <20261105-ccu-v1-2-3accc4b901de@oss.qualcomm.com>
 <ca83b1d4-1f2f-41eb-bbd1-32bff95e002a@oss.qualcomm.com>
 <CAFEp6-0V2iickyOVUXeD0N49mP5dvaF2EmqdBVbZD8JBKB=D2A@mail.gmail.com>
 <fb18b912-fe75-4596-8cf3-9709a4c3f537@oss.qualcomm.com>
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
In-Reply-To: <fb18b912-fe75-4596-8cf3-9709a4c3f537@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfXwTmJCT3cCdyT
 tvUhayarRTjicCpg4mUlBuRHmavJ4btqbI2neH9DSundH+1KYLnypiRifreHSV3QditgOvNqy8v
 pkqmPDJVS19OcciYFI0I3TwzawHk99YJo2FmEoXwrTo7ZqpOpsLgDfkLMgCU0Sxn1EU/1qz8h1T
 dn1gngRrOyFNcSo1djI6zHjwcJg8dZ/Nw1sGUW5LQJuFn0eLUAUMVwMLzNmhdRgM7+WAJoX2tzB
 MfhgUDw8vvyF0jO1O3EyV2bpuX48oS97VB0h8mbiqM3xW/ZnmpVLqQCMTHqjy2Z3KJG0h3K3Tps
 qow8lkE0PBd8cgZEOWqkinsDL2QRkMvgMOHeWHHAmtA87Pco3ng0SdA+l6ECfPj7S3gihgKlH1r
 qFWVqtOJW1/6kPBRkYKRnbtMOZQavuIy3HIUXliTutkLlVshogbEbLCdNHrpNjQR/Gg+ax5Eyod
 xWn/och6Z+k08WjPU6Q==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b2107ef cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=_ebDTS2nnpSsOu64jS8A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfXw4sd6D/tePmX
 y7m2zYM8kLLZyyyJIzRvEyRNF91B2hAIIv5no+y3Fzh8Bp7HnHPnPa8vag6nc4oB6dfKNzQ4wue
 rSQYnI4SyF246b39amDF2tjdsSuqS8o=
X-Proofpoint-ORIG-GUID: 56OcKVb9Noh_Kk1udZwoXYbWa530dJrd
X-Proofpoint-GUID: 56OcKVb9Noh_Kk1udZwoXYbWa530dJrd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150037


Hi Konrad, Loic, Vijay,
On 12/15/2026 4:03 PM, Vijay Kumar Tumati wrote:
> 
> 
> On 12/11/2026 7:08 AM, Loic Poulain wrote:
>> On Fri, Dec 11, 2026 at 3:34 PM Konrad Dybcio
>> <konrad.dybcio@oss.qualcomm.com> wrote:
>>>
>>> On 11/5/26 12:11 PM, Wenmeng Liu wrote:
>>>> Add the Nord CCI compatible. The CCI is based on the CCI v2 core, but
>>>> is wrapped by a CCU. After reset, the I2C ports are routed to the CCU
>>>> and the CCU output mux must select the CCI before any transfer can
>>>> take place.
>>>
>>> [...]
>>>
>>>> +  - if:
>>>> +      properties:
>>>> +        compatible:
>>>> +          contains:
>>>> +            const: qcom,nord-cci
>>>> +    then:
>>>> +      properties:
>>>> +        clocks:
>>>> +          items:
>>>> +            - description: Camera subsystem top AHB clock, needed 
>>>> by the CCI
>>>> +                register interface and to access the CCU output mux
>>>> +            - description: CCI core clock
>>>> +            - description: AHB clock of the CCU wrapper the CCI 
>>>> sits in
>>>
>>> It's sort of my fault for not paying more attention to this discussion
>>> earlier, but I wasn't aware that skipping CCU impacts bindings.
>>>
>>> I see there's 5 CCI hosts and a CCU next to it, all wrapped into
>>> the "CCU wrapper".
>>>
>>> Unfortunately, the CCU wrapper's SWI seems to be CCU_TOP, which starts
>>> AFTER all the CCIs' address ranges..
>>>
>>> Then, CCU and CCI are mutually exclusive, but in my reading of the
>>> doc there is a usecase (gpio control) that the legacy CCI is still
>>> useful for.. do we know if that is consumed anywhere in the real
>>> world?
>>
>> As far as I understand, CCU is a QUP-like controller with additional
>> features for specific automotive use cases. It's not intended to be a
>> successor of CCI, but rather as a temporary solution until those
>> hardware features eventually make their way into CCI hw/design. There
>> is no plan for an upstream CCU driver, so CCI is what should be used
>> in mainline, it's a bit unfortunate though that this is not the
>> default config/routing.
> Yes, CCU is a QUP-based module with I2C masters and DMA engines feeding 
> commands to them. It shares the GPIOs with the legacy CCI instances, 
> hence the need for MUX configuration, as the default ownership is with CCU.
> 
> As the architecture document states:
> 
> CCU Wrapper includes 5 instances of legacy CCI and the new CCU module. 
> CCU has 2 instances of QUPV3, each supporting 5 I2C masters, for a total 
> of 10 I2C masters.
> 
> However, I am not sure we can characterize CCU as a temporary solution, 
> given that it is the primary mode of operation on AUTO platforms. It is 
> just that IoT projects based on AUTO chipsets do not require CCU mode.
>>
>> Regards,
>> Loic
> 
> Thanks,
> Vijay.

Thanks for the details.

On the binding side, the CCI does not depend on the CCU wrapper layout.
The only thing it needs is the output mux, and that register is not in
CCU_TOP (0x9c1e000) but in the Titan CAM_TOP block, at 0x9a01000 + 0xec
(CCU_O_MUX_SEL, two bits per CCI). CAM_TOP is shared by the camera
subsystem, e.g. it also holds the Titan version register used by CAMSS,
which is why it is described as a separate syscon that the CCIs
reference with an offset and mask.

Thanks,
Wenmeng



