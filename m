Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833419;
	b=a69oN0DcDNL/1AYhxOmBSl36xSZ1maQw9jREkoAS+orWwsqQnksvfyPcOo/DrvDqyFub
	 BkAZPHoc3aDuIWWhg8Miw3B7WPG+6006BWYRxKY6QFkabEjeP6TUXXKIJtYOcgLgf+Owo
	 OjfmGs0apWCVR42SnbTk78wxC4gq5kOC8f+a48IE3IF82BCdn2C6EpNo8Tn5YD7Egmxn9
	 PThQzvfWHc3bkacRp27Tgty3TMrgrwrXQjBAYFhI6tf7gILpK8PPivHwbfoAwtZPkYl72
	 nYetQG/HQOVRpaZu1gF1C6DnyeXWmZh3IrHsWT0ieytN/Qfp4OOiwx73hd4SqQvwrhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833419;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0e6qTogScJYe+CtUGsE6GHMiTDx8vL/+9bwhUzUFM1k=;
	b=yiveNhEsRB8Er/ieMYdZsQH83mOzn41oYUMbx39CQ1aZKz8oJEhk6ZZ5HBGbbkHeT66F
	 3+dAamVKIHuGH/D/ILFSkzC1joHoM8ie/jV8Q3TuEBcr/3vwXDxxsMKq6nr9JPJaomnGs
	 6/fsGUvNUlc9g7maSkTWpT+6JOOIkleo+rqaSnFAW6QzeyYmbd0NQtE2PgswvMK1dYLch
	 gGumcf8rYivi31zFy+VODL4Yit3DP6GWE3X+PzucX0ZDryswz2ns12Pq1XKZPzo3/qe9N
	 tZ0acUqNLFyQaAKEiBHibzMbpWxVoe8cr+m/ykBfLqU0FGuQD1Kr/ollQzHHSdWt+TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PIYwcKvO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Yb/FsLxG";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28B1A606A330
	for <mfd@lists.linux.dev>; Wed,  9 Dec 2026 16:23:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28B1A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PIYwcKvO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yb/FsLxG
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9Ee0Cw1658572
	for <mfd@lists.linux.dev>; Wed, 9 Dec 2026 16:23:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0e6qTogScJYe+CtUGsE6GHMiTDx8vL/+9bwhUzUFM1k=; b=PIYwcKvOTRKA8/II
	uS8UKGxyGwOwX2hA+ZVjMkCeqTB3bHn+PGZzVA9cG3dfWt56RN5T0katzsiAR743
	5JqIM49E9NQ+Lh38Z6DJJOtdvP8PeyL9asOdMA+hkK0NX6S0uWkEXFrqRhwB5LbP
	+cqzKIg3W6Z7yUQNv6C/d//rUo9MAoXhy6A4b++ExrVZ+X8jWQgWhw0r1y7jLv6F
	Jyby7y2nlUgf0CrL87HVBL1jVaMUD2wtMKz6+j0Vgwf6cQ7QFpE8QKY/WuVP8S/g
	X+6BEvqlE8s9mbNtcV61tGNVlLKnKnZfjdrvXyc93ovv0o1QFYYQj9sB78XK5uVQ
	5lDaMQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8xv8jw2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Wed, 09 Dec 2026 16:23:37 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55cbd8c22b1so1772261cf.1
        for <mfd@lists.linux.dev>; Wed, 09 Dec 2026 08:23:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796833417; x=1797438217; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0e6qTogScJYe+CtUGsE6GHMiTDx8vL/+9bwhUzUFM1k=;
        b=Yb/FsLxGoSOqod6RCu/Rp3m4d+8Mlfalduld0tlbl9IkPAeqRyvMOjZfgiGSTHWzNg
         eYeJqFtc8UumogQEODCp9fciOpEasCmlHPUOoNTrwPQx9Oiu1VhjSthvv7QpIB6QWhNw
         VLaH7EGkrmuoMPTg7f0PD/Kd0TSiEkHir08bOD8ua2AIXfFqnGj9VEptLnZJNZtEJM/A
         R3X4VPYOITfhy0PC2iaQnSOE6W9sn2Ob+Wt1rEMfY9HXMyQCjgm6WazQ4nk3jJXkk9ER
         Sk1i1q4SfljmsdgrKqPQHCYdnQLumHh0ePD2b2eUZP437Bsxs9zdyQ55qmYgSZlsNB2T
         A6OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796833417; x=1797438217;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0e6qTogScJYe+CtUGsE6GHMiTDx8vL/+9bwhUzUFM1k=;
        b=DTF2tHEGkSTPu3X4C7bvmGinjfPQbzJGZ/AbfD/0Z2YKMNrFOL0CavnYCuVUheFBPx
         lO6JnZ3KyprpTNKHAXot0dumO9taL456BzCXBtALURBzaIboylIqu0C/TmWG8KJqj2db
         MReseOjXn94zfwterKVEEZ2CSx/fpdZ9tCG3Dyb7d0kbJyo8IbQXjrjf9H8SrI+PK2KW
         IisXjDHsQKpNTV5OSukZglEfUNniTTioBbzx2R4+Bxkva3fJsxr5qzoK1XCOwnQ5mtIw
         5WWzZ9EIf2kNY5aShoh4H9GDmnE5PlE0lpiFjGPEyZXK7vMJokyi2Hhjp99DpEfOvNA5
         TjOQ==
X-Forwarded-Encrypted: i=1; AL+hErEgVSs5B8fkmHA0iIFqzHLoy9zUdBelME5Uzn3crn/x5+osGureU9bS/JVlSd43AZSNM+8=@lists.linux.dev
X-Gm-Message-State: APuU4Z8e2MhKmz3Z9sqD25VW3DrkRU6POojCRMcfzffASArVnhsfZ/Gw
	m3sAfO6G3ITXNtEw8U6+hT64thY0nFiMo8wtbNCzgdPF2da6uiM+Ck2LYNuaMBi4vrouVzz9uSU
	OUcK21o2gOWfkh1BW66nknRyS43jXzse83yA2BMmKwijRXB8zL8OwuiI=
X-Gm-Gg: AZFdTZfvRiYTX+K1QvJ8fuoBzYdHpGUvTthpDny0G31aSI74DU1Y6IK8QSBoYcvjPaT
	MZtP3RB0o6ZylRM9bZDFQR3sqSg1Pu2Z31PyWpmSy0MPOJLNTwPmBxt6sDYRRFiH6OQuJfurcBX
	/bHTZZpXF40vVhkKp9Qrks1lLy92JITJM2qkkunj/oYvxjEChaIWZH0hJXCzeQMkI9T8TZsdbwb
	ep1M40q21fhnDePLeBxwyfCfvMTaJHk6mGVU0ThmTqncwIQnbY0En4tKnnx4pbQA6NHjMz3bk32
	VCMGtUAvQmb+RNeENyx+aD9YWDqW8G/hYeoJKsmM9JhHi2NtqxsTbI4vkvw2Si5HI8vDZpPk9gI
	8yJIlLFrlnGtDlO1jag/PZhNOXY4VdkfiwvhUWmedpMbwdAQOGVTs1RmXsgBxhlcJ3bQkaA==
X-Received: by 2002:a05:622a:a8c6:10b0:55c:b745:bcc5 with SMTP id d75a77b69052e-55e84f9b1f2mr27407231cf.1.1796833417174;
        Wed, 09 Dec 2026 08:23:37 -0800 (PST)
X-Received: by 2002:a05:622a:a8c6:10b0:55c:b745:bcc5 with SMTP id d75a77b69052e-55e84f9b1f2mr27406711cf.1.1796833416443;
        Wed, 09 Dec 2026 08:23:36 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c52d36sm92145066b.61.2026.12.09.08.23.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 08:23:35 -0800 (PST)
Message-ID: <82fd01b4-af5f-4ef4-9448-ece058522bf4@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 17:23:33 +0100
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
Subject: Re: [PATCH v2 1/2] dt-bindings: power: supply: Add
 qcom,pm4125-charger
To: Raj Aryan <raj.aryan@oss.qualcomm.com>,
        Sebastian Reichel
 <sre@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Lee Jones <lee@kernel.org>, Stephen Boyd <sboyd@kernel.org>
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        mfd@lists.linux.dev, Rakesh Kota <rakesh.kota@oss.qualcomm.com>
References: <20261126-smblite-charger-for-pm4125-v2-0-20656509518b@oss.qualcomm.com>
 <20261126-smblite-charger-for-pm4125-v2-1-20656509518b@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126-smblite-charger-for-pm4125-v2-1-20656509518b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2MSBTYWx0ZWRfX/QWKcsdyW9dh
 MJxafBJiooKxmrUr+Ki4p891Tmrb9usMJzpr8yz+vGUfb87WrUMycIY5XsI7N5Ao4uMVouCjqVD
 jJDmPkj5zobS/YdsdDM+8OVuUSVwJU0=
X-Proofpoint-ORIG-GUID: 4OvES4bxhXRnLdYW0G7HD3gwrxgFwqX8
X-Authority-Analysis: v=2.4 cv=Is6L47/g c=1 sm=1 tr=0 ts=6b198089 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=-Vrl9hGkI0eceBTUBAoA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: 4OvES4bxhXRnLdYW0G7HD3gwrxgFwqX8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2MSBTYWx0ZWRfX9EGk0BqqpQc4
 skb2CYLdXYs1TLW25jI/qsCTmB5TkFpr187ra3sKJoFjREpuisAlQIuJFMiLLYgV/4RI1subpbD
 hQA0dsvd7eXu5ODFQtIafkdLMmcoXhSyWA3a+uVVyEnguBZBsOCaf9lq8YryZN5kGbhg5qOo9UM
 gXGDHhtwKX9CpqX6k16LGfok+6OWHVA66Ha0fAQHIJGJO8aP4VLBltlQTgrN8C57Hw0/xO+4nRC
 gQLMQvyhDabKq8ynqn7tSUJMJV7RUgzjkqhW+VSHOnq2As3vDc5R4zArKB09HRegZfdt/KG7jjY
 SfutLmEQo+2kPZf5u/NLX0PMSQQe0i9UpB6EtM+zLC4IXerF16NfNRgT0zRvalqa9enwNPkidAa
 H6KsICOXRbWB85WayNHNZU7/NBf7pYqIWXldM0i4Domd/HatBkhuSM8iS8OnSnx13vTCmEigAQJ
 YcMC/WRk7PKBw+ziHYQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 spamscore=0 suspectscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090061

On 11/26/26 12:00 PM, Raj Aryan wrote:
> PM4125 integrates the SMBLite switch-mode battery charger IP, which
> differs enough from the SMB2 IP already supported on PMI8998/PM660
> (separate SPMI peripheral bases per block, a different interrupt
> set, raw ADC-based JEITA thresholds) that it has no existing binding
> to reuse. Add one to describe it.
> 
> Signed-off-by: Raj Aryan <raj.aryan@oss.qualcomm.com>
> Signed-off-by: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
> ---

[...]

> +  interrupt-names:
> +    items:
> +      - const: usb-plugin
> +      - const: bat-ov
> +      - const: wdog-bark
> +      - const: usbin-icl-change

Downstream lists a whole bunch more interrupts, plus the USB ones
belong to a subdevice @1300, please describe the hardware
completely

[...]

> +            interrupts = <0x0 0x13 0x0 IRQ_TYPE_EDGE_BOTH>,
> +                         <0x0 0x12 0x3 IRQ_TYPE_EDGE_BOTH>,
> +                         <0x0 0x16 0x1 IRQ_TYPE_EDGE_RISING>,
> +                         <0x0 0x13 0x6 IRQ_TYPE_EDGE_RISING>;

The second cell spanning multiple IDs is a red flag

Konrad
