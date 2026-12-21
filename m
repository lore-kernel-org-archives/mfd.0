Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861269;
	b=hqckaDNzAdk/4DR5rVjMCOlWBx/oq3ePtrmKuPUoY/20c9hLuRQZEF0P/cu17k+X08m6
	 PYjSSr3EhNByQV5tmlElsFDeuY7CxqO3lJWZdK5Fw/T5UQNBFJsMfHykj9LSYHs695WXb
	 tqXEZyRnPiWRl70bnzMEAVNWkkARsVGVJg7+JQL9K/5Ead4FKDgjZw58hKYKBi91OoT0o
	 QHx7hIRI7Jflvk7W6TbHumJROU8cVTt9UvQ1PMPnAGMGbkg9WpWwDqbeGJe0B9V39Uuus
	 ZNLB1tZsRbtlKTGvAfYLuPeXmULlKgVnzp1iJUZCryH7lOQvZm3KOkJJzJH9Lf8ODSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861269;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kvWRFIwQwCjBb8HfKF0cW15IrWvh5GKQOrJpJnO94fM=;
	b=UK826wNJ+xU4F+WARXVfiLrGQ13nriAtzWi5ml6XLd+vUq6g60vHc3j7hFdeo5/pRSHU
	 Z3iNYvlITz2Qf7jlAEO0WLRqZWZaQu97r9759cV93zsbioEJesstHQOMggyELQfm/3XOb
	 BDo4MsMYy+EPfa+zT7GEeegLnzDASL/d5HGIDHVBFKPCnzSZ5/1m0mHipNcOKtjV8Q9oN
	 rQjKnBkE8X0t1NbNGaFtb8BsAc0niTu3ZZzzmeIUQNeqsLp8YKketV/oflCLFacOu7u1Q
	 XYadADCnT/FIyn96LPLG3AT8ZbFhzvt/odCVIbEsg3BBZoU1/SJEjimuH00B/w4obXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U9o5nOkd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Pe1DA3/+";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D218E606A31A
	for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 13:54:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D218E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U9o5nOkd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pe1DA3/+
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVLvL1289512
	for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 13:54:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kvWRFIwQwCjBb8HfKF0cW15IrWvh5GKQOrJpJnO94fM=; b=U9o5nOkdZ5Pp4oAA
	Nur4ZMj61sfgykR71N01QezABPKdxiDiYe/QvcHUIU2VjQah9b7BItwG2X2NHaS9
	ryDzGthkgCQNLCcIw8s+cmT7n5LCFE1CqayqBeMuiMJ7NvjZ8x8cqX8C+p5B+WG0
	/x/VDy9kzucwtC2Zy46xZ2zNT7S5twsEMtHDRTkpBNL9ZQ4wLRppkCpCxKZqj608
	v58Ji+aogt4eVm0yDz4DAyLCZoQ3NiWqrbkII//RqAygFH0Xw23NHlNcZJmgjlCw
	OIqA2aX7DK3F/fvu8r/gGqsYuyNrIJFDpSB/yTMFtSYTCzCVyBbrGXPeeqNHhJ9+
	gjkh4w==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq0vx90gf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 13:54:28 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f04d6b4736so161018e0c.2
        for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 05:54:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797861267; x=1798466067; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kvWRFIwQwCjBb8HfKF0cW15IrWvh5GKQOrJpJnO94fM=;
        b=Pe1DA3/+ctmg2Qke1OmR0RM81EwYTaRkk9HM6tCk/J7Awuc6VxUHbPShSn+fD0ANUn
         0/Co8Yr4k16maUHLK+8XL/v66ZR0eSis6iMaVGbSy2unrSPmJCTn0HlxCNOEB99hL5Wb
         rXCZWozwFKwfmqEXdnl/6LQv50euwiNwRbtgkeaMQN7pXCqVAgO+QB6usgvQkb8rlLUi
         KFWcpv+mbnjD63sVr+MfexRxDPDRYCE96A6lft6JzZz8htNRlzyL3DcwpVVg/TGCD0rm
         zNY5IF6++2CVZ0Fvpvf6DkxTZDRRaRuFbhSN80KGFzMWVxeosyBkcbpUpkfz75dPNrXT
         +I8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861267; x=1798466067;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kvWRFIwQwCjBb8HfKF0cW15IrWvh5GKQOrJpJnO94fM=;
        b=CHDDuNez2so9vBnoBh3Iddq8xWWQNbd0Kyggsdw/HVz1QjFb51VwrTTbh7xDPC9Hze
         Ei6xpr10AzrP+hpvhR1nNzpYQ892ZZAVO7ewh6yWKHXsim6z4YmhcMXDSsdxLg/e2AHT
         9z8GN6R+RLzWL8jXeT5/TKoSK0CxOAvc7lujYE5RoSH9h4w+KvB93sSGmea/Dj+5DH9+
         5lwZOXX684RIFEVE7UJl9Z/7U6yB2prbiAVC0Fz5zNmO9lBrp8R5UAwLdD8K5ojmOhF8
         YkoSn3Oz8EiYz9923LeHGcfJ5EuVcwzTbOXL+AvqGeqZ5RPOi3l4nseaSNucRlhImzYY
         S+WQ==
X-Forwarded-Encrypted: i=1; AL+hErFTujZCmzpBwdSL5W1JbO8nk+QlCp84XNtaOrhoeW6VhbhOlB2cvZfobJn2tLzQxFQsNlY=@lists.linux.dev
X-Gm-Message-State: AB4q+uEw2xcmFDJB3qSEBxNL/MkSZVxFIO7pu6r7BwLMDNLiarGzFANE
	hWoRvQNPn6DaLeNFzaN1o29xEg2/SGyPKXAI5SnFjYJrd0Biik0g9kmULwyC1X79+vuqK5mN6lN
	YFDtfj4PloxRSLxEaY36OmZw/p9Bx4WibehIu5Chvv8gq5Cg5kdrId30=
X-Gm-Gg: AZFdTZce5J0mNH392juAHnWJGHDfZBD8M8m9xNO6qASVjBLor5NSV/Hb/yVZHYdcH9Z
	x/KJ9vsqlmFmOSPzkzHvjhzYCs9XziZtY0Hx0tvYr2k3gD4a+js69PQlaJLrdmhENoFFg/aSI2X
	KaoE0PQLLlWNsz9SffPe8ab4BSAdimdxilDBwidVghaeO5NspsXmJXlvM7PNI77wUYF1pWQ/1e2
	AoWAjuifDuKoFyHJD57QigYXfcvRVwdOoCrWFXkuC/qBq2rLpYnHCm2J12sOvhsVj81fqTc7Ujz
	dX56sa0Wiswv7oqMSXaV0yuZp/wTrmiftcFH6UluIoobQtTfuhrZvekXF6dJXEofoASbot4TgS0
	93JNZ/8x6XwgzylmKhlSWbMiyMM+wrJspCbqEH3XfyRq4mhRL4C4ulvVoyQC6QA5h5MzrfZGUAm
	j6EX7xtA==
X-Received: by 2002:ac5:c00d:0:20b0:5f1:d75e:cf63 with SMTP id 71dfb90a1353d-5f1d88bece7mr1658269e0c.2.1797861267084;
        Mon, 21 Dec 2026 05:54:27 -0800 (PST)
X-Received: by 2002:ac5:c00d:0:20b0:5f1:d75e:cf63 with SMTP id 71dfb90a1353d-5f1d88bece7mr1658252e0c.2.1797861266679;
        Mon, 21 Dec 2026 05:54:26 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5ca67esm174012066b.26.2026.12.21.05.54.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 05:54:25 -0800 (PST)
Message-ID: <0813f42d-5cd9-4e30-9216-dc5765da00ef@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 14:54:21 +0100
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
Subject: Re: [PATCH 2/8] arm64: dts: qcom: pmk8350: Add clkdiv node
To: Luca Weiss <luca.weiss@fairphone.com>, Lee Jones <lee@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Luca Ceresoli <luca.ceresoli@bootlin.com>,
        Robert Foss <rfoss@kernel.org>,
        Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
 <20261218-px8618-v1-2-ec6569ea3b1c@fairphone.com>
 <c43cb8fc-5cfb-4237-8746-4d5ae7cb6389@oss.qualcomm.com>
 <DNQEVQQ2WN1A.LVM12XUTHJ08@fairphone.com>
 <54e83019-096f-4b15-9710-31b92025b8f8@oss.qualcomm.com>
 <DNQFJY8OHF50.3G4H13IE2ZM6M@fairphone.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <DNQFJY8OHF50.3G4H13IE2ZM6M@fairphone.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX+fXyG/+5MvzC
 1oLeLxOAuhn1Dr00yS0c9OsX7Ywgz7WCjcuR7SFoQr8OT+lhUDYNFLBrzWTgyml/wA5j3ZZLxXu
 Bo0dkvTXiI94kM2GhzaG1y+LOq0MbIk=
X-Authority-Analysis: v=2.4 cv=a6qlZkSF c=1 sm=1 tr=0 ts=6b292f94 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=6H0WHjuAAAAA:8 a=h8cxa7mbKYcinOmVvBwA:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-GUID: 14aF-oxD0rQRtMoywmDeT_ANaRXrWp75
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX4zdcMNHMM1bM
 4x6Tl8myOkklwl+U6ovW5hsE48CffC1jrbkqtcpM2b/PXt/9gn4xViJPBMCyi6Q6EGoodU+a0Vs
 fB3gAnhDPFpzzsV2NuyRmM4VPVLKZAuVfV5i2I7tSE7VjeJ9DmHbmuesOozCNXZ5omuOJF1OAB2
 5Rzlu0sm/hE/eQFipRI0rPD5B6uvPFk2bYmzuGacgjmDKQuUNWr67yhO0FV7I4aCqd/P5cKheOX
 LYliqf9SwHxXPKdQ6yGhZLCyjnEcn9GJWIu9khIugg6bgitHuTFchTNDeAblQPCaMtxVaf7XfUv
 Q/MllKNnsAy9RC/OCYq6DL6+wy+QHwVEwydGSioAbmiyyKNixSqfplSQ1Li2VnVgTkfbLVf1ce3
 i3nzhkPNumfHBGD+tu1Q1BnpG1S53OwkBY9MGPSkDWxKpEKO5FxQlgfIh9vjhG0tNV6kQVn8nA+
 wjBb/DJE16sShxwK0Zg==
X-Proofpoint-ORIG-GUID: 14aF-oxD0rQRtMoywmDeT_ANaRXrWp75
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210033

On 12/21/26 2:03 PM, Luca Weiss wrote:
> On Mon Dec 21, 2026 at 1:35 PM CET, Konrad Dybcio wrote:
>> On 12/21/26 1:32 PM, Luca Weiss wrote:
>>> On Mon Dec 21, 2026 at 1:29 PM CET, Konrad Dybcio wrote:
>>>> On 12/18/26 5:39 PM, Luca Weiss wrote:
>>>>> Add a node for the DIV_CLK1 block found on the PMK8350. This clock
>>>>> output can be muxed on GPIO_01 (special function 1) or GPIO_03 (special
>>>>> function 2).
>>>>>
>>>>> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
>>>>> ---
>>>>>  arch/arm64/boot/dts/qcom/pmk8350.dtsi | 10 ++++++++++
>>>>>  1 file changed, 10 insertions(+)
>>>>>
>>>>> diff --git a/arch/arm64/boot/dts/qcom/pmk8350.dtsi b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>>>>> index 565752af2204..b846af3f5ec3 100644
>>>>> --- a/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>>>>> +++ b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>>>>> @@ -68,6 +68,16 @@ pmk8350_adc_tm: adc-tm@3400 {
>>>>>  			status = "disabled";
>>>>>  		};
>>>>>  
>>>>> +		pmk8350_clkdiv1: clock-controller@5e00 {
>>>>> +			compatible = "qcom,spmi-clkdiv";
>>>>> +			reg = <0x5e00>;
>>>>> +			#clock-cells = <1>;
>>>>> +			/* 'clocks' need to be set to XO (rpmcc/rpmhcc) in the consumer */
>>>>> +			clock-names = "xo";
>>>>
>>>> I think we can skip the -names here in bindings
>>>>
>>>>> +			qcom,num-clkdivs = <1>;
>>>>
>>>> This should be a hardware fact (# of instances of this block)
>>>
>>> Are you suggesting to update the bindings and driver? Both are a
>>> requirement by bindings+driver currently.
>>
>> We can surely drop the -names requirement (as it doesn't impact
>> anyone) and use index-based lookup (since there's only one input
>> clk that's trivial)
>>
>> For the other property, it seems like there are no in-tree users
>> of this anyway, so perhaps we should just add another compatible
>> (pmk8350-spmi-clkdiv or what have you) and not require it there.
> 
> Looking at the .FLAT file for pm8150 (which has DIV_CLK1 0x5b00 and
> DIV_CLK2 0x5c00), I think it would even be reasonable to have two
> devicetree nodes for it, as it's probably just hardware copy-paste. And
> I'm guessing they're just completely indepent clocks with no need to
> manage two clocks from within the same driver.

Indeed it seems like an exact copy

> Or otherwise have it like the PMIC GPIO driver, a one-line compatible
> entry that defines the number of GPIOs on a given PMIC. We could have
> the same here.

I can't really decide here.. maybe it's 51/49 for separate nodes..
unless someone else has some meaningful argument

> Most PMICs seem to have DIV_CLK1 only also.

Yeah I was surprised to see that too

Konrad
