Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797856355;
	b=o4qu0+tzsHWqGGXvgMXofxOjirctz/Yn64EkX+KWs3DSYPZjp7+SaXkAk9NnMADEOyfV
	 5VrIVgQQY4UA7o/YQUN3qNrvyngvfj7om+nZnj7rmZlrArYR9VMLjEjjlqsGHwNxogT3C
	 yYPcP2j0GwMTjDcdNbb3BNd4KXN5lrqxEUVw4gs2DzKbzpFwR5NNRTTzOR/+ms1BZAQYd
	 qDTgscVYM6ubIFOKja0Z7q6VvTWvLGh8VuanQoXqo6wYCirAzl51XDTgx2mtXyBxau9n6
	 RXztTlBnxpKnJ4l1LPZxqliPONxK8LdU2QGgtZ/5XtxaHtSZxCZsBBWZq3SMI6XFMtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856355;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ftkyeCXcKTyX1z/gQsdmpTFVy0/51ZCjV9bgvKWgLTE=;
	b=wl+dzJe/O4NAV4GcbhnAFEa1J8U2qRYAxEOGZrnR8IUJ7SpwLhrvHgb5HXYOQS3kKvQJ
	 xteGrX8paLVXgc/uf/JN9IgmTYdoYHqGfpuwFkFxT9uSaLY4ohQ2kWP2VvFo28tVQ8/Ss
	 KNNPWGaFCqCL24YGoA5XUO2oAMO/MgrM/Qq1IRg7MRcq9BdJcu9VyZa0RBh/YuiaJyVwb
	 RbteySrQCscG0BDxQTlSyd1zqp5dPNFT9HnOKtI9rqt2/hsbuhfCdRpBzSDnaSy64ASdJ
	 tBHUpfDlrSwBn9VDZcxlTsN6qKONl//EDN7EP+avrMfhjmY9aXVM+4rciw38kH7aj3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Dt/FVnuG";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CRbzZKTL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDE7E606A332
	for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 12:32:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDE7E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dt/FVnuG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CRbzZKTL
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBV9rr1289378
	for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 12:32:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ftkyeCXcKTyX1z/gQsdmpTFVy0/51ZCjV9bgvKWgLTE=; b=Dt/FVnuG/iup11OU
	hcxrBmu+j7ZWW9p7/nKwftRaG7lDHoq4fY+jMJlaaX9wVolXv1+51DnQff+19NMw
	udlctOjHwPxuuVzFpDNvppGP8nrjNEenzbXBr4kSvWEbLC/xSKLOZmmqOOKCcDgS
	QdVmKfj10/STW+qzPoZzmc46SJdluwZLhhOpMcEsvxwsHh75pdwpP3L0opgzBKE7
	iQbzkuSgt7cJtQGWf4bat4L0bHKmp3vJRQRR8uAhz2XwV5s0RDYWTblF4bFalxj4
	3PogfhwzOtkOJeVgCM2x3duIjHgXiGvvm5ANaqUsz6hIcJma6gvwuARYeKBad+vj
	bKx35Q==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq0vx8ruq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 12:32:33 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94ca150e6f0so99761285a.1
        for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 04:32:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797856353; x=1798461153; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ftkyeCXcKTyX1z/gQsdmpTFVy0/51ZCjV9bgvKWgLTE=;
        b=CRbzZKTLg1lgb9pUk0FQ8lRJlRFS9F0e23yPQ1OBrO4l4xUEW4LoAQys88q+rZEMnU
         ucKJye10snMgyuuGbE1HFVvFBEu5LZD/LmwZji/HIt8R/WKqW/WE6psYetROkpw/BGTh
         SO5dINEXh/dddRxEz/fW7E6W2TWpLdsRxWpx9LZ+i90OlRMlhNxn0cemMS89rCpY0Hiw
         yXyPHuNuLYubpYcXFMXOXIOXNHcEJY19qaMFoQCK9U3rMnzL+l/BQqFbLf5GmZ35s+SK
         SWTxMt/PgmrtyLIaGTvcvJfor7Yt2D4cFFgaMCif31KTkBIBfAXbYbQPnz7Uz8tfilzi
         Zjog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797856353; x=1798461153;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ftkyeCXcKTyX1z/gQsdmpTFVy0/51ZCjV9bgvKWgLTE=;
        b=FhMyyo2DCYssVnsRvJT7llqhALg6GSCJG3hxRQa31rIbAFv4J57LR6aVTQamsDOEjK
         8RF6AZmCMnmD3zQGONk6svU1wzMm+KeF7RraoVhNBBJ3wIskTeMYHixfOtfyp4FG0Ftw
         QWzUlMnAmbACyWQVtqvzmSQVRO6LhFP/jVW5eI3qOZsbKriqIYX0krWyvvPk/XaA7oYu
         hiWqpACYnCC7TDDiAbUyllU25WQMBAap7342S0zl0N55x0BYmdMKnzFj+tqalt+1w1jc
         tUNcFcDQyKXxgVMWNhDzDiTB+azYX0EGLCUjX8DHGJ+gSthFEmZTpp6WEBaxwwUW4opY
         LaMQ==
X-Forwarded-Encrypted: i=1; AL+hErEPfLP/ouMfJfSL85Reu+VZ4OIQn+oZChtDtkVSacRjpJu4AE1Tte6cmE+ithzXJjbBquI=@lists.linux.dev
X-Gm-Message-State: AB4q+uGdRzDbYaPCysaz4QaTMksZhXIFZQhrdHM4KwbKfGhdb4zIOqAT
	LahEyvSoe5eYO/NcS+FQyXMOh40v3jN4sTA05WwbbCzc3WPFBV4s+VsFP3meQaZ2v4jc72v1h4x
	YkAqKK8pNmjFGE3tNCzUdGaEvbakshR/ti+WumqOKCuGzzE2SpCJpSzc=
X-Gm-Gg: AZFdTZeTfkj5Oo9iYgr+yKYpm1OwBXFu925FTKbLKt9fu6qBT1kEBTf2V+yv0U2mEfS
	K1HazF7XzyQ5HsnjzTHsUj/wQY6J7efE16AWI+MnLhcqhfV739rLYNSF8FVLXmVosZsHsiszxR6
	rN6oHc7124HLllYolimyGtu2aYnctJQ8o4DgtDidIoAKuwKVn/jD8rXetVDtsv7aYnmDZmmkSSc
	ZJ+rN7+YgIjmygCiPpJ+5+6UQOBx2CknpvVrWMZpd5UGA1bC+8GbnYWBkxa4ngz9AQzNOPFVIq+
	4yxKyQcNhqUiZKgsmZFHKyxOMjbG7np5bSFAK//qRPHtz437ChyOdhOwQBlCgWEa1ZXD4XnWAJt
	Qju8MWcWkSePXYlbZL+1eB/jQZKP3StLdPenE52JDL1v9Sgdkv9G4B5SeQokeh2SXnAPWEuM3pb
	i+KMiIJA==
X-Received: by 2002:a05:622a:5d0c:b0:560:79c9:dfef with SMTP id d75a77b69052e-56079c9e180mr81145091cf.2.1797856352920;
        Mon, 21 Dec 2026 04:32:32 -0800 (PST)
X-Received: by 2002:a05:622a:5d0c:b0:560:79c9:dfef with SMTP id d75a77b69052e-56079c9e180mr81144421cf.2.1797856352338;
        Mon, 21 Dec 2026 04:32:32 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f32f0sm172541066b.45.2026.12.21.04.32.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 04:32:31 -0800 (PST)
Message-ID: <f5b268dc-f88b-477d-b53d-4ab1d4a94a74@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 13:32:27 +0100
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
 <d415e1dd-831a-422c-bfb2-e0d3757e1955@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <d415e1dd-831a-422c-bfb2-e0d3757e1955@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX5Q4shBUipr4z
 rk5KeUdi1XH/Fl5WKwbyMY3w2YPxvcf86zHnX2aIgYgaFztc06SfhJ0YpMRmFf0+0hT4qXD2rt+
 HA70wnvO/yhPoAm6kxQuXae4kwIlZwY=
X-Authority-Analysis: v=2.4 cv=a6qlZkSF c=1 sm=1 tr=0 ts=6b291c61 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=6H0WHjuAAAAA:8 a=FearJ-wFB28NQ9P2VLgA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-GUID: B5uDyfjW2iy9VDEe8Sy6xEzvWnwkKDQZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfXyvJ0rr8oORMw
 eLWK5jq09bVPJgwudCxSO+vWcJly7IOL5g/iXLwKATpwgktVA++WeQvXk8t9mZCfrlWS/0ELjU/
 tmu5HCcGKhWmfOfHQQ0EjTQGvtaBFlhFrOZdLItE9XeiaWqCtU4o8RAjDPigeeCKDk+Y+YN0Q+3
 yP9k71WzTx/rJ4x+9G7fLsKB8Ptt3KPuHnkaD3PS5kC8z8J1dCEcn7HM0N52b1M2sMuti3owFG8
 D9nkir3oUiYOuGeyeVe/ru9Zi4Z0kgxniveIj1dGebCdBYSaNoB2cJ71Z2mmIs1KjIYjKVKtHEV
 igAyptbGqV+UavV6mpegQoISHclng16WKfOZEEgJ2JDYlsJmmo6B5KsH00FmTKRVzvTKdZmQazb
 +lLePe8WsFpANQGRL91DPz1wbIfvu1d6XcNgKX9zaHdnbbx1Xy7FBV6e8bk8VyV1mcC7K9ERyUE
 DNmTbbrvMJlnpTNZeYQ==
X-Proofpoint-ORIG-GUID: B5uDyfjW2iy9VDEe8Sy6xEzvWnwkKDQZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210031

On 12/21/26 1:31 PM, Konrad Dybcio wrote:
> On 12/21/26 1:29 PM, Konrad Dybcio wrote:
>> On 12/18/26 5:39 PM, Luca Weiss wrote:
>>> Add a node for the DIV_CLK1 block found on the PMK8350. This clock
>>> output can be muxed on GPIO_01 (special function 1) or GPIO_03 (special
>>> function 2).
>>>
>>> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
>>> ---
>>>  arch/arm64/boot/dts/qcom/pmk8350.dtsi | 10 ++++++++++
>>>  1 file changed, 10 insertions(+)
>>>
>>> diff --git a/arch/arm64/boot/dts/qcom/pmk8350.dtsi b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>>> index 565752af2204..b846af3f5ec3 100644
>>> --- a/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>>> +++ b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>>> @@ -68,6 +68,16 @@ pmk8350_adc_tm: adc-tm@3400 {
>>>  			status = "disabled";
>>>  		};
>>>  
>>> +		pmk8350_clkdiv1: clock-controller@5e00 {
>>> +			compatible = "qcom,spmi-clkdiv";
>>> +			reg = <0x5e00>;
>>> +			#clock-cells = <1>;
>>> +			/* 'clocks' need to be set to XO (rpmcc/rpmhcc) in the consumer */
>>> +			clock-names = "xo";
>>
>> I think we can skip the -names here in bindings
>>
>>> +			qcom,num-clkdivs = <1>;
>>
>> This should be a hardware fact (# of instances of this block)
> 
> Or put another way, we could do it like SDAM and have a number of
> node like this, perhaps

Oh, this series doesn't add it.. it's been in tree since 2017,
somehow..

Konrad
