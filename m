Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894926;
	b=IItjZDH58N5zueBQfYpjGKWNKs0MUo5Xezp+nshhcFGZItOxxRjTIbQ0AsNLkswe3Rt3
	 QYyf2FdVskjEuJZ7JjqKCxHDRq/zu/haz8jzlxwHz/kglpxwAHHbj4FdM4lDtZVA5jOU8
	 Mvu2ygxE0SVEtwCDCnF72xC30EPUNqV639JVkkpq432WTApvq1lmxwM4uGHG2ntc9iYWj
	 QLpDnj1AM6VmwFvaj58NLbUZm5T/ioJBO4zLeqao5aJgbPF+jNUGAOyg9bpclOhyhZFqy
	 TXU4BPsy0ibdhJk71fh3B9vAfbL2zvGJoQ2TZF5yh1RiQM4muycSJl2ehmy4305VPcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894926;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ARQlQ02FaMHOaTFD1N6F/jJyMG8Go1eZZH1KK+76TtY=;
	b=GyM1Xlzf0ugJ/W5BWJh6en+kukmGb/tQ2jLhQByTzGsl/FLnG15yIZS6IDBWED1vDSf/
	 Ke5Zx1YkMmsbfdYfOmF4gg0G9wpKOsGx43mXvjUzpiEKN2GmeUt0dG5cpUHCOpB8S2GI/
	 CCPjiF6boHVp04MTGWnNvhKy3UzNSW7oStekuGHpNLp0vJDMGOgJudGgARehSTdb3ZdI2
	 DFC0shWOW01QQGdHe1+e8z0IMMbgFo4u3RVRI/CMIeWgtYW28tjX0Uj3Has2e6uzn6SHC
	 MeFZDvIPhIAjV362GFSRq+3kB8NkQe03qKEY4YOaJDtl0WdDGuRIYNgaDyymYElJ9xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="G2R/ruIH";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aBSfsklu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73B2E606A31D
	for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 09:28:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73B2E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G2R/ruIH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aBSfsklu
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7SCKP3900564
	for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 09:28:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ARQlQ02FaMHOaTFD1N6F/jJyMG8Go1eZZH1KK+76TtY=; b=G2R/ruIH0+dmkjKw
	iePbB7osz1NwTeoMsRgucQbLj+5Aw/ClguRsEZlB2n3BEeRBGDfDVjSDAe3ngv7A
	w/Qj3VkpFz6nC4s6r7l4y5qZ1iPqwRd1vrb8eeHe7fZa/Ja1HSccIKUNrxRCSk3m
	2QhKi8CuIQDTktib++72XzfiWxKLHd1reVeHJ1TGbKpDxOzBHWl1NqhZBn2FC6fj
	+Fl8nh3Yf0m40bpWJoOu9vLopN35jxZPi/t02DpZPMoSsDZFSpZuqs38Qixirf7u
	mXFti16+rBYipxajDqnDqh/Ft6RkV4ya2q1Hw3c7i98lbFGfmI7Q8OFimF07oCHF
	KbMZaw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqqjget6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 09:28:44 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a82728c30so39147685a.2
        for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 01:28:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796894924; x=1797499724; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ARQlQ02FaMHOaTFD1N6F/jJyMG8Go1eZZH1KK+76TtY=;
        b=aBSfsklu6nYcD7uXQah6Um4pg78Calmka+QWHhz2XH8LI7Ui6x29oR8mTIj7BHI/Li
         DIdixEQfJGHKW2wASYQmHLGP2fFLMNnbQQHcNjJy1Q7aGjST196e7E6uIQe4cS+TJr0P
         xVIxRkw9O777AvgN057hsDPsO8iVcnmnwX2MxE9SPuzsvt0uQ1OapWAKXSves3mIMvKH
         pU70mJeXx2kFepEXimjt+nAWAyEmr7BTdHYhoTYhhb1KZlz2PeaGKkTpUdtdB+Hm6a61
         GK9/LL2x2/PXWY+5dq0dFTOkL76G+5oi2Sd27B9zdAeG0Ko4JC8XGYcifKUnBB4XSgD1
         fEUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894924; x=1797499724;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ARQlQ02FaMHOaTFD1N6F/jJyMG8Go1eZZH1KK+76TtY=;
        b=zXQp3kiFcCVT4op6ae/vAfuoGe0nPCB3eqI4fbZONMB1cF1/1o23VL7WIi8Mm+cFK7
         S4nCEhG2wTTx1BUuY0PXG0rg5KbJckeMXkHc2ybCh7efAtYlM0fynGtSzTEK/SDXPTC9
         piYC2NYsqJM2Ca10FIRTcUaTBJt8qyoygQIWG5oA+Igns27xwvfBSZJgUOt2esglZ8uY
         GnopRVIZRtaxtuTLQS32aeg2t8TdvModowKwTV15O1pTqlDSmlJKmfZ1h8brn+skHnBu
         +sbvZ5Hk22PWF4aXOMF+Kc5L46TeUtE2XBCYnFQeIfm3vhBRNWeidysPi2Fk5TORUwO1
         VZmQ==
X-Forwarded-Encrypted: i=1; AL+hErGmARPHrALNrsGDe3lw/KZktpDrr6fr3I/5lX75UDXVLm90AwXHwGj1g0NAOuqwJdyAMn4=@lists.linux.dev
X-Gm-Message-State: AB4q+uHxAX+PSz69c/13ciWYgNVIZJI6f0bVwaum4pkiolYplNcOPmjt
	8btTD1A85rvrCX139Rmh6LaAJBr1/KHJUUI9mvcg7edSw2eOsGN24C2npOWkDFw+R46jzBjYdnS
	7R5WSy66F3lrad5bGyEKWt8uokE86ne1nUwMU6+Td7v5vmaiWHYJi9cA=
X-Gm-Gg: AZFdTZfRjQjNYPmzcv5qLZavYDYgx8ijswSIbb2wGTCEPDOJptlirOZ09S1zp/THhmz
	PQ/xguA+mxrzgOqYim+fZxlPpQYSOPxGMf8fB3PPKYuUcY1Cd6KHYI9v4A+dvuF9OPSouZZQTE/
	V8yU6U/GVwU1C8FjBN2iMXjSWZN6/QqEpxga082r5CSuJM5sP3XCMIYtt4bxNX2osSDNPpYAUOz
	tfUAQZsXx8IL6b96EgMITQM67TcEfNz/tyWeMvwRODikRUD0EL5bWPMyVeLEkX2s+P7y1vofwf7
	nFEm7zTC3FzfjVAkJPLeuNyLGS6Vo/AjAEW8kipwUxfcnVgdpTvmr9kQ6ICKmS1B7jHexNrd5/2
	8D2U92djo4WafPBSfgHmDrZXJu3A7hYyiYfwYzUO9H/M93pZjptqwD9Ki7C/+SnPyLGWjJg0=
X-Received: by 2002:a05:620a:a7d5:20b0:949:afe9:5539 with SMTP id af79cd13be357-94ac9346b2bmr603427885a.2.1796894923577;
        Thu, 10 Dec 2026 01:28:43 -0800 (PST)
X-Received: by 2002:a05:620a:a7d5:20b0:949:afe9:5539 with SMTP id af79cd13be357-94ac9346b2bmr603425485a.2.1796894923159;
        Thu, 10 Dec 2026 01:28:43 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66640960sm1551009a12.16.2026.12.10.01.28.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 01:28:41 -0800 (PST)
Message-ID: <994349f7-a759-49b3-9095-2faea7d1415d@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 10:28:37 +0100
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
Subject: Re: [PATCH v4 03/12] arm64: dts: qcom: hamoa-pmic: Enable BCL sensor
 node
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
        mfd@lists.linux.dev, Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261005-qcom-bcl-hwmon-v4-0-50b9a8c730b7@oss.qualcomm.com>
 <20261005-qcom-bcl-hwmon-v4-3-50b9a8c730b7@oss.qualcomm.com>
 <43a57f69-caa2-4943-90a5-729e0f378b21@oss.qualcomm.com>
 <3463f5b6-e498-4d06-89e7-8b0fb873f3da@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <3463f5b6-e498-4d06-89e7-8b0fb873f3da@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: sNuwXbzaQZmOvizrAhe6uTEew7TcPumV
X-Proofpoint-ORIG-GUID: sNuwXbzaQZmOvizrAhe6uTEew7TcPumV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzNyBTYWx0ZWRfX6MJlvIlhCo+E
 /62umrmYkcM1c6WYbfB7WOB7OOOl2HsZxgVi+zq0IJBJOVqEewGQTPaVvMg7OkLPjHyxlO7eCyY
 s2lCM5GOUDzCyksyk5vKt4985zaF0RI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzNyBTYWx0ZWRfX+b+k37m6NJHO
 qGrdDWabC5vYeEz/WC2PmkKK7BhwTT/IB6cb8t/r8QUvLkepBP0Atog7wqMISxeWIAmXW2YQVdq
 9qfYKZ2D8zP449skWEkxVSe7qZLzCIM+cXChO0o3OWz0iQ24OEbO5R7mPU/51cw+QDlFQK3LtBY
 uy9MJh4hVH+XNtRZIqDyZe4s7IhVitBjIMqKY730YS38/IIUsbGo5Ur+43CaXqcRG8iDTN+vtQC
 7zICGYvmdJiE3a93tR6EDZ93HXN0ntw+wc+Xf9KKDaRSNcC7cxw08JUIpe2lJNAXW427YQAe+NO
 bgxaYjF3qPDqPbDvi5OfdMwRWJX2fMgl95DNRPtrLkDZ1PKJdNbRzjfMhN71w9aAUintmyHx41/
 gl1nnhjEz4TTj+u+9ef05wsP2eoYlA3/EtJCuetxq6m6NehJ2t0+KRL160anIod19IaR3DCDqo9
 gjNn461lbD9lfBz9hqg==
X-Authority-Analysis: v=2.4 cv=aqsnmiZV c=1 sm=1 tr=0 ts=6b1a70cc cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=AW15i_MncHusRlzj4UIA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100037

On 11/4/26 1:40 PM, Manaf Meethalavalappu Pallikunhi wrote:
> Hi Konrad,
> 
> On 10/19/2026 8:21 PM, Konrad Dybcio wrote:
>> On 10/5/26 2:24 PM, Manaf Meethalavalappu Pallikunhi wrote:
>>> Add Battery Current Limiting (BCL) hardware monitor node for
>>> hamoa-pmic. The BCL monitors battery voltage and current, providing
>>> hardware interrupts when configurable thresholds are violated.
>>>
>>> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
>>> Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
>>> ---
>>
>> [...]
>>
>>> @@ -674,6 +685,17 @@ smb2360_0: pmic@7 {
>>>             status = "disabled";
>>>   +        sensor@4700 {
>>
>> Is it not there on the 4 other SMB2360s?
> 
> No. The BCL peripheral is enabled only on the first SMB2360. AFAIK, the other four are used only for USB functionality.

But the hardware is surely there?

What decides that? The hardware topology? Please extend the
commit message

Konrad
