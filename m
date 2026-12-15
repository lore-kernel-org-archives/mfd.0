Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321837;
	b=fQAOrHPAyga/ib24jvprArmyiM1BbuX6wNN35pBxTP92qFd+8ZtUNO6Hi9+SZ2lC5+9I
	 fWrCJu13aIl1URTso0J+xE8+HB8Osm5JP6zctRFxenA6kdBV+5mc1Vs9MQTiG0vJQfEQq
	 QO/bWBoe1px4u34KeFylrUyfYK7kRexx1v9zYRlprYK/5XWCkhVQ7UnRI+v9qlqG1ilxT
	 oOnXr0HhfOqGP2FIMJjQFAlwYo7hZJ6x0ypj5YLIAIRs7Jl/aKYQP4phSOesec3l6C9A2
	 0Brunl5kd/GiY2nqHrdHlUdrHv7gYtOQ6nakTv5NSBPniBMbI3ul8oRZpnwjFlnth+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321837;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=i1E8PxZvIAcaq6IcPxD2ZPTU1j7roJ3pjE+63QtOYy0=;
	b=ymBFGt5VnmfUiXobOxv5IOAj2Z+q6o1rmefSOCF3EZHKAysW3e5skIq/V0dTukyeFYuk
	 bpRGxJd1rD5WN98FZonqnU+Fp1YGkusaeJ8rttm6Vm5YhKaptG+OgNCvZavJg6dE2mns1
	 YmVL7gLVfsgsqwcEEL8RqTiGnJhCAQVzjhqHsY/6mof38lR0rYkitXucLlTcaFmU9ezdS
	 KUJu75pRVB+nlO7Sh+i2vC++W/YB5EbHVf5lqUTkzS+gxWkTdKoy49xqihCOfqPpjXAKY
	 JG1EWmhDrpHVQ2+PwfxS/iUPszeGdJkhUQDIZ6F/lmoHBk7K5twt/YPZK4lCZF+F6yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SopomI+J;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LVLZtnNw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6F33606A332
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 08:03:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6F33606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SopomI+J;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LVLZtnNw
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF53KF3144823
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 08:03:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	i1E8PxZvIAcaq6IcPxD2ZPTU1j7roJ3pjE+63QtOYy0=; b=SopomI+J7ATtHLgI
	euPhPocybHZKXdoUAh5hn/e4aIrY7iC8jIRiHowiu/MTcRsCC50yxQLUQ+22b9jP
	GMarmOzfzOSWRFJReQQ7MJONFM37ExVNXH/7e0ZAEKYE1fJJMlbLJnmmOhLOjLkU
	0U+GUhHK2hzeOds2DlkdoUy59tOjl14jp8PcteGx4zDZM4BOfc5xd0WIvaEyvZWt
	kqkihZP96G47KUwbUECcfMYiAak9P2pjOTsbooBvTVTv1mYMpXq3u5yaIjohrF66
	Ch8+4koiCwkOwSKVwVlx9G5gmiVdNN3yKmRcDrO2lU9dZGjXmGJEoc4xTbixMewo
	xwC94w==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mgmc5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 08:03:55 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-3869865a304so1084640eec.0
        for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 00:03:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797321835; x=1797926635; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i1E8PxZvIAcaq6IcPxD2ZPTU1j7roJ3pjE+63QtOYy0=;
        b=LVLZtnNw65KKpoU32vPne6D3iw/iJaeFLo6ynGgkIcjSakSKqezHi5qn8Sc/n5ljFp
         Q+wh+2E63ChW6YXkgslox/vOSmDcjuOBb/lRXZCz2aJAHN99llJhDb+SRT/Gv2SwNAeK
         9GahjFJOLjVFZ8/Q035J357Lzna+dPc2H9csnMR9Cr1UdQQM2E76miy2RK63rkFsPDuU
         qcdrdRPD2+tTe1XedoDcFtBaXkWX/MdD8sC4K0gtgHRUhkRi8yQqRjAfjgST83RaF/wg
         ZwSuFn4P24DEztSIDILcVrzTXMDRjAtNjLmACVy0CgkYypJdolow91R95xESErOo+z3L
         sBGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321835; x=1797926635;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i1E8PxZvIAcaq6IcPxD2ZPTU1j7roJ3pjE+63QtOYy0=;
        b=FAl0j8YrLpsfw1Sd7ilgVk6yqkcQucdKXNFuQevU87LWzg4bE7aJzIkAtFgxu/rf4a
         8wNXR0GR+HWPWiEDlLbpUgxXyHt5JageeCFuSqqwoXIi8PlWJEH9KmZ9Uj1GHaLGErGF
         ViTvz24qk7nkaxotepNbaJZmAXiQBDZgdO4Zb+Uvrm50phokMLHhniZHB8Jdc9Viv8Zq
         T5eAX/EhTlF2ciPUlHN1BQQH7p+lpDtRbYhlkKcF7rnj5uDPo1MKGTpxjSxDMOW/sQZL
         a8OyW5G5iBLfifZqGfuyoOfQLNiNkooTpFz4Py5YJsKqk02zqixuO65RlIQacxUmTbl1
         UAUQ==
X-Forwarded-Encrypted: i=1; AL+hErHcVoz5Q/jMrx9hQ1TuNUBeg3KrLbX2wFShnv9QjW3lgXm9g8C/xLOc+kyR0AHAdEqFJMg=@lists.linux.dev
X-Gm-Message-State: AB4q+uF0tdC8c3uM8mFirlisaLQGbd4YduV56Km6H/3G9zjs2pN/FsjZ
	c6OrQSBw3ztUl6mVRbrXpO/huxhdQa23sRYYItXb0rCKgsgfT9F0RDAuEcC3F69rHEmjbrltd7J
	kW5bcFsQdIdXwh43Kx3HKtxh+qQ4oA48t/envZo95sPB9gLiMu8y4RdQ=
X-Gm-Gg: AZFdTZfg1m6Hwt3wHA+AiyIEuwZcdfxSlRdUSyRX4pM/mQ8S+tTbFP8rme63Zrzk9Cc
	lE2DuT50E8Zxf/nh4p50x6xovY8NraoMohz9XPGwqqs3GOuyXC5BzX/qK8jve7pKdXL3l2g8Nix
	FiHDXhCztSP1SD6Zh9WJeIBhxtQh4REvMeY0klhHoM9jvzkfqYzOvOcl7BJXsrMU9WnRImCcJ/b
	YWot6/550+7+dd8X3D21SB617XCjc4Ut7fkkZOs2d+0vgckAQSZQQ/eV/aLxMiEfD5R0w8tDBvX
	F71ZOUp2K572cUypYFK5Z88vsXhWzTm8vD1lGieOkLrHiuCAYD+z+LdEFMfgXI4CKDZoEqRZJZ8
	sshJptZYhBN/0gcIKAGiw0ApPyYbYz/YGBth6+T9fWLQwcBQ6yP7xS+YjiLRKdQ0mXyTgDAAqOg
	uS
X-Received: by 2002:a05:7300:c88:b0:389:e910:b742 with SMTP id 5a478bee46e88-389fc97569bmr10841787eec.32.1797321834593;
        Tue, 15 Dec 2026 00:03:54 -0800 (PST)
X-Received: by 2002:a05:7300:c88:b0:389:e910:b742 with SMTP id 5a478bee46e88-389fc97569bmr10841730eec.32.1797321834063;
        Tue, 15 Dec 2026 00:03:54 -0800 (PST)
Received: from [192.168.1.57] ([76.86.21.108])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419c9ee9sm2885529eec.7.2026.12.15.00.03.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 00:03:53 -0800 (PST)
Message-ID: <fb18b912-fe75-4596-8cf3-9709a4c3f537@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 00:03:45 -0800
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
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>, Lee Jones <lee@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Robert Foss <rfoss@kernel.org>,
        Andi Shyti <andi.shyti@kernel.org>, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-i2c@vger.kernel.org,
        vikram.sharma@oss.qualcomm.com, nihal.gupta@oss.qualcomm.com,
        vtumati@quicinc.com, bryan.odonoghue@linaro.org
References: <20261105-ccu-v1-0-3accc4b901de@oss.qualcomm.com>
 <20261105-ccu-v1-2-3accc4b901de@oss.qualcomm.com>
 <ca83b1d4-1f2f-41eb-bbd1-32bff95e002a@oss.qualcomm.com>
 <CAFEp6-0V2iickyOVUXeD0N49mP5dvaF2EmqdBVbZD8JBKB=D2A@mail.gmail.com>
Content-Language: en-US
From: Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>
In-Reply-To: <CAFEp6-0V2iickyOVUXeD0N49mP5dvaF2EmqdBVbZD8JBKB=D2A@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: oLqEyM53Me8gcA-EDH85cKCajNFtwYYj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMSBTYWx0ZWRfX+Uoni7WCI6Y1
 yqLt8DN68VfCSdpbLbi8IpGbCLPvhbaLns5Cq98Qiq6Tj6fBPfUyGvzkGBohZtzTY/GxIc6K9Xf
 ewlgexUpKS4auE/AjgLTYHz7em4m9wN/cJVQJnGUp+calkunoKL521MALTgaJhcbLNhT3vv7YUe
 v7DdvhjOGhrSGxRvUA79QXGkzcUhcmP/rqogTaKaTZaEiz6l8R32nv/nxH4ztTFL2ABPg2QXKP6
 NklQoU3fh1cTjFGamJzJ56QMe8ckKrepqokz/a75Ai8zrc9mEAsgBOZffKEw34a61zcsviNAnMq
 BC3au6X23+piOt8sl4qgKHH8+duqASSRAGGPg0Eqlhm6n/4ya0J+H8oOfOBuMKPdqNdFb53V+cU
 fL4VhD4kFBUL+1NNpmYdhRh6sEMUJEcWPl3tHGFzMXTYhOgHxP4AIl866nAzxAsxKE1inllZ2Yj
 JU++S6/gkR/KG6IQmLg==
X-Proofpoint-ORIG-GUID: oLqEyM53Me8gcA-EDH85cKCajNFtwYYj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMSBTYWx0ZWRfX/jH5LBlc4UjZ
 vNEPiUk3d8RnhqluCVGm1dXa2eM7C+ZSjLqnCzsBuPhllPHTz8Mauy8UeGC6Jy5/c0MKm8Yyh2d
 ZJBMeyRPSohTNGQdEBiPWZk05mvJkMU=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b20f46b cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=0jxUCcn++d1AQalQnBt6jA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=2IdAnljYjr3WpeGpE8gA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1011 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150031



On 12/11/2026 7:08 AM, Loic Poulain wrote:
> On Fri, Dec 11, 2026 at 3:34 PM Konrad Dybcio
> <konrad.dybcio@oss.qualcomm.com> wrote:
>>
>> On 11/5/26 12:11 PM, Wenmeng Liu wrote:
>>> Add the Nord CCI compatible. The CCI is based on the CCI v2 core, but
>>> is wrapped by a CCU. After reset, the I2C ports are routed to the CCU
>>> and the CCU output mux must select the CCI before any transfer can
>>> take place.
>>
>> [...]
>>
>>> +  - if:
>>> +      properties:
>>> +        compatible:
>>> +          contains:
>>> +            const: qcom,nord-cci
>>> +    then:
>>> +      properties:
>>> +        clocks:
>>> +          items:
>>> +            - description: Camera subsystem top AHB clock, needed by the CCI
>>> +                register interface and to access the CCU output mux
>>> +            - description: CCI core clock
>>> +            - description: AHB clock of the CCU wrapper the CCI sits in
>>
>> It's sort of my fault for not paying more attention to this discussion
>> earlier, but I wasn't aware that skipping CCU impacts bindings.
>>
>> I see there's 5 CCI hosts and a CCU next to it, all wrapped into
>> the "CCU wrapper".
>>
>> Unfortunately, the CCU wrapper's SWI seems to be CCU_TOP, which starts
>> AFTER all the CCIs' address ranges..
>>
>> Then, CCU and CCI are mutually exclusive, but in my reading of the
>> doc there is a usecase (gpio control) that the legacy CCI is still
>> useful for.. do we know if that is consumed anywhere in the real
>> world?
> 
> As far as I understand, CCU is a QUP-like controller with additional
> features for specific automotive use cases. It's not intended to be a
> successor of CCI, but rather as a temporary solution until those
> hardware features eventually make their way into CCI hw/design. There
> is no plan for an upstream CCU driver, so CCI is what should be used
> in mainline, it's a bit unfortunate though that this is not the
> default config/routing.
Yes, CCU is a QUP-based module with I2C masters and DMA engines feeding 
commands to them. It shares the GPIOs with the legacy CCI instances, 
hence the need for MUX configuration, as the default ownership is with CCU.

As the architecture document states:

CCU Wrapper includes 5 instances of legacy CCI and the new CCU module. 
CCU has 2 instances of QUPV3, each supporting 5 I2C masters, for a total 
of 10 I2C masters.

However, I am not sure we can characterize CCU as a temporary solution, 
given that it is the primary mode of operation on AUTO platforms. It is 
just that IoT projects based on AUTO chipsets do not require CCU mode.
> 
> Regards,
> Loic

Thanks,
Vijay.
