Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797508936;
	b=ijF4+fWBLf0l8RV3DTdtJkCkakwLuOynUUCzk1r0P+IZ/80oY1qEk0qQyRUpt+yMgkQe
	 sL4U4EHrxkZ0uE7GrGcJvRxaFakWfhNPBF6Tyxuki1kE5MbtPjrKhe3XzCtQiAJPyXOH6
	 vAhYgQKHVk61km7bNytZf9qNurEIHMAUaZ+1p+k0BvqnYxE4rkUPxN0mdvuyuXb3jVoU3
	 qnKTWVoAl9ZyokLAM86XSh/y4CthGLm11ewVWkpjisuMrxx+dUpC0iHqawxWPLJHEIsIR
	 ujMihpLf1t5FxSk6WVFX/q6875wNsV65nVN3oxHPG5TFHFRo6PD82h2j1vlo7ohyNkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508936;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/IFiBFiTaPBel+2NMttJfqeZpZ4fWWk13vcbpP5KtIM=;
	b=hvRb3Ag3Romkgo7dUbUg9nBqwRxz3Tzd/ZFqLBPV/asn6uFrMdis7l+yZk1t7TKFK+/Y
	 tAqr92kGGaozeI66e/RpGvtd9WlitPtIYnjguk54kdDdLgLo4csECnVR7NdIL+LnbtsZ3
	 60clbZUSA9MtvDe/H3AFM3IvGTtKAhwD3wrF+foBepDLH8VA/ZyEptjcD2/GqBQHYSub7
	 AVwxWXG1bT4JW7o+MImNahOOn+jLaQKSOF6zuxLcL9LrJWxKNrZ7kNhhpS+0TmhUGDukn
	 +DwThMp4zxClceR2OBfaKhT3ArGJx0BDZ3E40/fzf5GqsZu1sCY+VpbIWK/y8LFJVTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TMcM5Aov;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=evT5LLkg;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6910F606A32F
	for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 12:02:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6910F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TMcM5Aov;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=evT5LLkg
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQqCq1023038
	for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 12:02:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/IFiBFiTaPBel+2NMttJfqeZpZ4fWWk13vcbpP5KtIM=; b=TMcM5AoveiOpCI1c
	UJI+WJadFvTqWjn2/l+0H3R672s1Nn3FIdwzez0V8RL+Y7pEwdm9lN2iClwzQ6jW
	J6Yesk/o+kYMqdNHmEH+8YpIamBPbGC8l7TsxnlaePCTqFXNh2iIFX4jT2S9bNCx
	m4rrWEsm/qH4GXPaGx2T1Yc/LxPk8vIBMe03bJQqN/cSYIg0Yz2W7+m4Y1N60ZsG
	BI05c0VvtoNOU2dum2VjbEmcQ54PTRaZKWmAXSkXq7/qp87Z+SGnr5l128kms6Sn
	mWsEQtTpXtpFaP69XpMaiQ47/HVPUwj9LUEbT/UX5Jt6z2awbox4taTCnxfqMDwF
	2v4b1w==
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn3f0y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 12:02:15 +0000 (GMT)
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-6e55fe73466so22217eaf.0
        for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 04:02:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797508934; x=1798113734; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/IFiBFiTaPBel+2NMttJfqeZpZ4fWWk13vcbpP5KtIM=;
        b=evT5LLkgeu7Wm1T5/gWG/fd1l1KlAc4AiXPgtehXYc2KOJ8x17ZGp5bFEw+51fW119
         pLEEQASus5zgcL+DrVnQ8uW96aY5W+dzpv1455iIjGBxj93PfrHr8ySHHvt5WZARYSSu
         bYa68r+Ua9TqVugOW5AjLFbqFVV8GkLNnoQMezST1KlwZ8L115Eg7Doq3e0LykVWACsW
         6VoIaNsZYMlhTyl3+X0N3uRWNZhUKHbgQQ0oib+7ATpCecMlPU3OhE8YV5qbHvLDV+/x
         gck0hyC4jpxV+mIUQiflczuKniOFeav/FRFA2dX4uvM4cS4eV4y6+FXfyr9udXd6SZNu
         RT1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797508934; x=1798113734;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/IFiBFiTaPBel+2NMttJfqeZpZ4fWWk13vcbpP5KtIM=;
        b=n0vuuJsvBAUpSPpJW4RwFtIQyfC3nx9bmslQKfomHF3JmsAgwvKNbVqVA1YEmv53rV
         SGnewvL7TFt8hpbO1kdkXH99KvE6KfVpiqE2DQxD+wZqvHUwzL5qycH8E6lOWE7rnGjN
         ODhNaJDpkJgPL0l45eiziu9NMo6sZWh2+3a2A2a8vqidVTmiBpjbL4A4ndAZA3vKa4M5
         +Uv+2fHoU7Zn3L4o+RscQh7DHi/GADyXrmNwi/aNJ3Vf0NDrNRtWJiLm7MIJeFBmfoEw
         /k+OmS5TFN5EtSrPInborhnPzIPlLOAZ7DfXw5OHLk3TJdLBwBmBCtIs9G2z+1MsAnB6
         ajcQ==
X-Forwarded-Encrypted: i=1; AL+hErFM1mdEpU0B8mcXsxpCiUW+a6nKn1NxLQjaqj9PV0yz1GEhAb04udhieYeybvWiA5OAbbA=@lists.linux.dev
X-Gm-Message-State: AB4q+uHGArqWmfzWOfH91ULqD9cZOxqaXY7FaSDMqtELKMe2DwIp4tp4
	JZXcjfwhZERGkSAG1N16ZveqGpRRj4awURDxX/S0bP4rtE7Y/IARf6WD2PqYSgiMQPZ/NqzJ9ba
	Tq9vhoS/A6vJGHGtCzWLx62R1T/myljwvHDPhnB3pr0z3+fBrk4HexAA=
X-Gm-Gg: AZFdTZfpQHj2qmomgBEPOvoxyx3o7YN8NCkYTNjJpdqFMae6g4+ovZQXUAM2+fe8Qiq
	oJvGRMcj7pfa8mZ4cQpLHA8ToakuW4vxK+zwd4yypSY9AJpHYnwH3FXXMzTbFlfbqQXu5cSzez2
	PeeD310YErmLhRsKTWW0E3jLlDX+NvMgfMJPQaaZRdPDTkutaDlPQJ+PYKlbkO3r3xH9S5eyfZf
	7ea57mZrEACMl7sUa8E11Q+QQejb0wV4KHjbdJ4O7OQA0X+QibyRNw67PvjfAqZ3XV8ZrcwJKNz
	oEPFMaLTe2YJ43nvcQ0UJi+SkoDINUWqCT16MruW/Q8LUBKDbeDTamOAP7DyT3O8bX683sKUnIe
	L1+h7py5qEAv7DZKTZQT7782QqfIX3ZvERLGiS/ZEIWcCCQVH9j5rjouzuo3MAF8dhUSvxv4A17
	hKvrAhLw==
X-Received: by 2002:a05:6808:88c8:b0:53a:5069:cdef with SMTP id 5614622812f47-58272c9c7cfmr1101263b6e.4.1797508934085;
        Thu, 17 Dec 2026 04:02:14 -0800 (PST)
X-Received: by 2002:a05:6808:88c8:b0:53a:5069:cdef with SMTP id 5614622812f47-58272c9c7cfmr1101207b6e.4.1797508933573;
        Thu, 17 Dec 2026 04:02:13 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c567078191fsm170053966b.0.2026.12.17.04.02.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 04:02:12 -0800 (PST)
Message-ID: <bfb4e80a-284a-4c47-a2ec-b127744e6c4f@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 13:02:09 +0100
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
Subject: Re: [PATCH v4 02/12] hwmon: Add Qualcomm PMIC BCL driver
To: Guenter Roeck <linux@roeck-us.net>,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-hwmon@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        mfd@lists.linux.dev, Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
References: <20261005-qcom-bcl-hwmon-v4-0-50b9a8c730b7@oss.qualcomm.com>
 <20261005-qcom-bcl-hwmon-v4-2-50b9a8c730b7@oss.qualcomm.com>
 <b7bc5c82-6812-4df6-9820-122a4c957036@oss.qualcomm.com>
 <f51b9be2-acbe-4d4f-9f81-bf5b289eab0c@oss.qualcomm.com>
 <5397149c-5ce0-4519-975f-fadd8d94e2df@oss.qualcomm.com>
 <f63d6b11-3286-4c5f-80f3-7c756da83a76@roeck-us.net>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <f63d6b11-3286-4c5f-80f3-7c756da83a76@roeck-us.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: hFarD_lvOpEWyqY-jYH_g2FPyf4DAqQf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0NyBTYWx0ZWRfX8rOOTu5BwdNA
 9wLq+Bhmr1iML0vaXvwfcPWS9nIycfiZEH8k5WBw2gvZMb1OclW+ggAM8qWgnrVt/vAaOkwt0iI
 hFcfvYbS547fFhABP0j5CdjTvBnyjMJA5EHMzQI5ChMOD0Zb4yIOpCa/XVe/h7XlTL5D92gvw7L
 knJo1qLk4ruHkqfa88qn50EO/n1j9FnHxMkexj1533FQ7LtVnds6E2qOb/IMhndfkQOE5fRxwJ/
 qaoxChoL6NdhhQcM0HF86QJYGugzikQuUXzHs8dLWrB32RFfMQchf4SjQOB3QmX/SairvYWm0Yd
 E9aN7SGzL9ESMycKxiowj4rDd0pdWlAxtf49a0A8ecaYsnDka1VWTOl7NyKVRpKjud/kOwlr//W
 8aKeLP8x6AdeG4LzaCQaNnO9K4N39M7pDj3qLzE5H5f6jSvVceGAKTYnEFzjuCAKgGye3HsvRVK
 c6gGxiVmp2JgdGltJ9w==
X-Proofpoint-GUID: hFarD_lvOpEWyqY-jYH_g2FPyf4DAqQf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0NyBTYWx0ZWRfXwsAIj0xmhP63
 UeVKAUqh7N2+7icIgXuYCG52Du/fp6F99ipS4lEm0eczZj2IENFmlrzbB9W67f3Z4biFIYsGKxI
 7saIYBo0fSJUntINfJ7PYtdrUHkVfIU=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b23cf47 cx=c_pps
 a=lVi5GcDxkcJcfCmEjVJoaw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=DBlh3qYbkfOjP6_FUZ4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=rBiNkAWo9uy_4UTK5NWh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170047

On 12/17/26 12:42 PM, Guenter Roeck wrote:
> On 12/17/26 03:02, Konrad Dybcio wrote:
>> On 11/4/26 1:26 PM, Manaf Meethalavalappu Pallikunhi wrote:
>>> Hi Konrad,
>>>
>>>
>>> On 10/12/2026 4:59 PM, Konrad Dybcio wrote:
>>>> On 10/5/26 2:24 PM, Manaf Meethalavalappu Pallikunhi wrote:
>>>>> Add driver for Qualcomm SPMI PMIC Battery Current Limiting (BCL)
>>>>> hardware monitor. The driver exposes battery voltage and current
>>>>> monitoring through hwmon interface.
>>
>> [...]
>>
>>>>> +static int bcl_hwmon_write(struct device *dev, enum hwmon_sensor_types type,
>>>>> +               u32 attr, int channel, long val)
>>>>
>>>> Do we expect userland to program these, or are the default limits
>>>> sensible?
>>>
>>> There are some usecases where userspace needs to modify these settings
>>> like in different ambient condition.
>>
>> Can you elaborate more? You're adding an interface to let one
>> completely reshuffle these settings, so it'd make sense to give
>> some background
>>
> Opposite question: Unless I am missing something, those are standard
> hardware monitoring attributes, which are traditionally writeable if
> supported by the chip. Why would this chip be different ?
> 
> In other words, this is not an "added interface", this is expected
> functionality for a hardware monitoring driver. If writing the attributes
> is supported by the chip, it is expected to be implemented and does not
> require explanation. _Not_ implementing those attributes as writeable
> attributes would require explanation.

Right, my point here is questioning the in-driver presets to make
sure that this hardware is reasonably configured OOTB without a
need to defer that to some bespoke userspace daemon.

Konrad
