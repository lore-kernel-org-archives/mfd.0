Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505374;
	b=r8Bj3L3SLT1SJ4YGGlBzoWTI1AV8L5JRzINYYW0juoycs025sG5aYlmdhRrPr9dDOZpE
	 wGtJt8NaWE1Y+iTRbJpbDDL+brex9vFvUbAhvDNDEKoDYRG4MSWbPXcIrEQHb+kV2AbVl
	 IREK0u9E+QPpeMKG+aJMP9zgfGTDp/tTQ3pk2nBHuovFl6QnN3U9UF3koTgILD1bCyA0D
	 vldD5qQ2SJRKL6mIcUl/JzLaJSa88fbH9LRjY+96jz5t4DxhMGSS2Me1smFUYfoSWF+mU
	 RtX8BxLq7DmMuFhGdHJTtYOAn+VV/aoIuFxP96BoY2kwBJPKGSvRJIhyT9urztf7zqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505374;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=amMo1IZ8rsF4RqaA5ci+QKDY0hx80fKp+Po2XGmfelM=;
	b=4QXU9gKVMru9kMFOjkDCQ2s9Jpl5o0FLOPg9QnQLSXOuIq2YXBBZhqfly6qpAzI6yoty
	 iIZupR2i63PZUo+gUNO3f83jGUCTWg8StKLI5OumwDUpIudoqSpqlIh1+eA7uig9+8PuR
	 qqpxAuqedE871TSwfseXkw6pCCIYsa8J98a0de8Blq89c4XlF7/mGyVa7Ly/fC8pA3S+Z
	 EmHBejOsoTNsmwqd/O2RaPOM+qU9gaHwHpjEcQ8UJJogsYrcYuGhgnYmeF0fu18jw+Jga
	 D9n2hBTjKVkafqimXiCV3FUke8P3MXXqaFkQ43mmvWLKQ4IXuqtqHXkTjFqa0Oqab6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LMzSs3QZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LnybduaJ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEC9A606A31D
	for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 11:02:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEC9A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LMzSs3QZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LnybduaJ
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHAoPWl371757
	for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 11:02:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	amMo1IZ8rsF4RqaA5ci+QKDY0hx80fKp+Po2XGmfelM=; b=LMzSs3QZKqe8z+02
	EQ5joH8Kg7dPuS9QyIxj2ymCLX2BzaOVKeic/Ik8uSSiHjPwQC+GJnw7clTQS4/T
	q2fcNoS49+Z2NhvyJDZC2yqFf6zhvQLD12oizxabytp9SV7DiBGTS6qvOr6Q4rIk
	ujJbJ2sAqM6jb54Umky/+LXQO7hwLEc0RTfh4fExG5FQfvkHZ7UdcLUSCvqrhwzj
	oT4dESL33VClF4B8u8x7NORMNdguOuzKzghWw48867Mf7wfPwC+/F4L9SswmVEjf
	VZ0VlzMRw4lXzr3/horHxKDiAzZ6kiQRFy7yEbp9cn2Wr+Ae+I3gIbSUeWIplpUe
	0V2Cqg==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmbb2rtss-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 11:02:52 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f04ab90a90so18190e0c.3
        for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 03:02:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797505372; x=1798110172; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=amMo1IZ8rsF4RqaA5ci+QKDY0hx80fKp+Po2XGmfelM=;
        b=LnybduaJPDT3Bo6Lq2NBa57SsZTBARxXYYgpu9rjaChAW4xRSQ6FHTnZxR4Py8XI2f
         JA2Vbh73p7V71yaZWOoTiIkogG9v2FydytIfUIRa7MbBmehWhhQ6hNQG/ktZ/AlSjxTq
         7OWYe5/PD00w3IUvJ8eGqz3B6LxD0wyH1nIMr8ln9L45GqvGGIofWNIZeTnZfsD9t36D
         WlUgmqYFVbaOmAE3+AAiZvv7B0Pe4Zh2x6qMeuGlh7sHU6Qe56A2rgi+hKdJE5ZYG6Co
         WP22EBCvwjYkCLijjKbLrv8xE4Y+cunCkfIC4FlOvrffjAQ261/u96+Auq4tI44c8KBp
         A3kA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797505372; x=1798110172;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=amMo1IZ8rsF4RqaA5ci+QKDY0hx80fKp+Po2XGmfelM=;
        b=LkgTKonyGBS1AOXDrp4pUeZZBXNo4l5EHvU2g1HfhyhbwUOBhQAUyeVoLbq58OlXh0
         IylI0NCEXHvm4cXxBhNUjJh/T9vhYU4QyVbgpmgBPfQg/VBRrYXNwSPev8r1ZbF9O0MU
         uUHL9NbPRKAAgDXQcaBQD5sx/wC/YiBtu2cxG/89xSSkU95ZMZlIPjlZEJGzRqPJPKWD
         njXoFjFQwLAJMk1y+PQiwMc/nnmbtrMuXZ4XGcT5vuSDKuae4VxcLThFxvgR6bAe9sle
         zmKfTYSDDe3bS6Daly/KnfligTIoQpc+4QRtUECKnsV8+OQcv0yVe3ZckZFZnzSbDf2y
         oJDg==
X-Forwarded-Encrypted: i=1; AL+hErGtFTwYUEVoivTc4tgEVCu4GXJ4OqK2lJWiACf4iEnIkYcrye7d/ZKQ/WPgjc9lBsLzEdI=@lists.linux.dev
X-Gm-Message-State: AB4q+uH3s0kbLv0sx67Czl0kHluu4F11s0P/sAw1Yo3eZJGXrdqa0nhM
	Vlm7mhw3bwh3XWsvUlyZz/dyxkF/LC2JM436kgNO2hQvMsqmSA5BnFyUZ7Nh7/zGVG5mbg3Yja0
	hCJGJT4kegs7EBZhA8A2sGmFAWUXZ/HJFmYqZ3UTrtAvhx3qaRMlfPMM=
X-Gm-Gg: AZFdTZdgR1KG/WRNUr/A4eSQcgjE8MjRMDkwSpR43UanJfcRQYt3eDR4f1rPEsIRmlh
	J6I+wM23gUrS3G4yybj6r/WaZWfuoI+cd9WjSn33yp7L8BY3X06T49ciA98ABFaORT0X/BMxZtq
	CrK/y1jGWJxBdQUaM9hXj/0uoF7oPZcyiZ5iDVJXkQT8xxeYGPnEb2w3oU+ydtkfQM8sk6gC/uU
	lGGnxqt5g7gcZccJJkmhf766GoegE/CQuCDukLU6+eGzMJFbazD7o3niz1lwpaFqvYSFAhvkyBv
	W1aKl6j1/8byT4fRna7mliaUM1ugYfaObCwmWBQYBaZg6IZ1/PCwekv1vKPpujm78DiL92/7doG
	0Cdiv1ByIINXwjrDvkci7SKrbBfO7UXunrp5H2OQcdCn6AVHO4ie9FBnmbbqubmwYRNs81SPyKU
	i3qL5YNQ==
X-Received: by 2002:ac5:c7db:0:b0:5f0:394c:1d59 with SMTP id 71dfb90a1353d-5f1bfb65112mr245348e0c.5.1797505372154;
        Thu, 17 Dec 2026 03:02:52 -0800 (PST)
X-Received: by 2002:ac5:c7db:0:b0:5f0:394c:1d59 with SMTP id 71dfb90a1353d-5f1bfb65112mr245316e0c.5.1797505371624;
        Thu, 17 Dec 2026 03:02:51 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada42sm165025266b.10.2026.12.17.03.02.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 03:02:50 -0800 (PST)
Message-ID: <5397149c-5ce0-4519-975f-fadd8d94e2df@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:02:45 +0100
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
To: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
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
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <f51b9be2-acbe-4d4f-9f81-bf5b289eab0c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: 3ZQUyo8cbeeZlqxyeJON_3o-FCrtCntH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfXwR90OeHaT9GW
 Ibct3I9EKCked/5lcwvQR/8m5Py5c6S+IkvoN8zB+pTx26dsT51VResGc3MZvHdCG7qFIc0Oou8
 uHa2KOrU3NeITdFCR/URXg0FgLyC7OU=
X-Authority-Analysis: v=2.4 cv=WrW+otfv c=1 sm=1 tr=0 ts=6b23c15c cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=hG5dBH4lKWRV_VhdSXYA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfXyWYo8l7FFr6J
 g/Z/MuQ3WndXgiCvVR7OB2OiVnln2rM851KIZjJm3ymQG4NmoyDSnLbZdLwh8h4H6EFmvPM89Gk
 aw5k4WQI8kciqA+d0npmT/4pT29Fx0P4t4PJ+RjSEAqLgOksqEuOYaQJmXfNLindzqHaOXlBeKv
 WN0QRO24m2p5bIMLYmrkg8G++8Yt4iKx3hYakwnU6N7lmWNSaCYt3REBOZRMZ0WZiWfYnlMaAM5
 TTChxIHSEHDSmDxscANuS1+cfzdYItvZNkLqaiLvz9plcSZvbvS0dt3WehO4PpKW7zDb6/YvCcK
 H6b50iSsDC/DI1oRke0jm02eez7tT0CcLRBTxfNEt/6qItzMNmvp7YM6klufEclFF7h5tHWzguT
 ab5NZaixfzTxYtZInmvQohqPNhBYzR1B5FMDl2QwGm+UW2eKE7wpaLlfUFtfDb6gb3u+WABvEKf
 UgNe1jUuZBxORgF/MHQ==
X-Proofpoint-GUID: 3ZQUyo8cbeeZlqxyeJON_3o-FCrtCntH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 suspectscore=0 bulkscore=0 spamscore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170042

On 11/4/26 1:26 PM, Manaf Meethalavalappu Pallikunhi wrote:
> Hi Konrad,
> 
> 
> On 10/12/2026 4:59 PM, Konrad Dybcio wrote:
>> On 10/5/26 2:24 PM, Manaf Meethalavalappu Pallikunhi wrote:
>>> Add driver for Qualcomm SPMI PMIC Battery Current Limiting (BCL)
>>> hardware monitor. The driver exposes battery voltage and current
>>> monitoring through hwmon interface.

[...]

>>> +static int bcl_hwmon_write(struct device *dev, enum hwmon_sensor_types type,
>>> +               u32 attr, int channel, long val)
>>
>> Do we expect userland to program these, or are the default limits
>> sensible?
> 
> There are some usecases where userspace needs to modify these settings
> like in different ambient condition.

Can you elaborate more? You're adding an interface to let one
completely reshuffle these settings, so it'd make sense to give
some background

Konrad
