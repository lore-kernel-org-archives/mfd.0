Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797856288;
	b=KdeqFwMmLceCY1MiVfzg153Yt2EEu0QV4mWZ0Uo6g+TIs3z9eD0ZbeL6JsBgnut+RgXA
	 7O7B0gtiEzeJhJWjUVQFIY16eTKif3fw1bY4ylPhwyltcCvP0ZTI22zoKyOImlYBP/qLr
	 4HjeNEt23SPd4mjErIUnFt5g4vmMzPour6cl5qMpwVqjisHBc6qCXoioBpao80LqGUcn+
	 8y2gXKsI6zlJoJkjO+iNaTWeo9r7s/PqvNJqgJ8RtNLHgQKRXh+M7MR5iWG/NxvYC4s2I
	 jOs6c3vbQkFQ08b29N6HxjlwJlj8zVX0vGoazRcQfVi6zBGIvN2FgRVwLAgPJd3ojmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856288;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3d8dS8Tgb1zOXwmcEVLZp7ZombFOCdGJfzSDsvzfhEM=;
	b=GX851hJGJXhSJlHYgHyFZaSPTVj+lLVs4v2bWuffjWgaSGtNNx67tNwknshLa2tZGDIA
	 4SzjgFfzw7uXcUVyMhiZsxsvYZ/VydzxvQnOuZ/17rI1JE4C25kfJKqlbQeo/H7tBV2wh
	 IH9+rqtemUkcZdbr5epu4yrqfiHBTBzsp2qGw1LwNlDnUJkTUYTam0cvrPW1HYanWXmTq
	 XxBKk5+Nf1Abch+alXV9ruO3h7tCRC0Lq26P+mjQX1/roYsw8whWpNx325ixUf2N2UNbi
	 Xfhv1SAgLrO6PVQ1/lfH+vu+l9DslIsWGajt8w/DU/qnrb8o001DdgrO+yL/Udb1mNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YLL4cfEH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zg5STZVU;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 485FF606A335
	for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 12:31:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 485FF606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YLL4cfEH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zg5STZVU
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVHG33464572
	for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 12:31:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3d8dS8Tgb1zOXwmcEVLZp7ZombFOCdGJfzSDsvzfhEM=; b=YLL4cfEHjzsk5xRN
	xPDMB3kT/KJB94BUrdFYR9Ydtqq+Fgf4IldSBtB4YbIbvJgeIOq6twotI38zy/yc
	tpgGXwfwz7qFYepU2XvwjPV9oDP8eJ09KUiTLPccmAA0ENNtNRRO2mZBhDbYOzIq
	msx7dRzJpC/07NOJZGcquw/49NnRszIAkGw5d8ENgS+9SpGC/UU01ZEFBcpr/mwg
	Ry6hG7vLPllpMAPJWVtpKBeS9kAZbHRKEEmXuoSHfOZEnz35/ciLXgzDrPFsMaMa
	lDtq7LgXpcKTzpK9GZQ4FbrxTvxrOeP+HV8K6xA80ZUTXmrotG22d/1JCBfiKAlQ
	Rq9bhA==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2wyg8c6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 12:31:27 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f17b5dea10so167365e0c.3
        for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 04:31:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797856287; x=1798461087; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3d8dS8Tgb1zOXwmcEVLZp7ZombFOCdGJfzSDsvzfhEM=;
        b=Zg5STZVUPQF30XVbNIKxmb9d09NvqQIOqv2jx86zjn74RYQskd2YL+1zIXsLCQqZm7
         ZdIqVgkshfsNp//+5MLAP0tIYyrhfsk33W8L80d40w6oZSGC2YpLc4fWzdGqtqy4/6ZD
         fx+++Ks8Gl43xGi1V5N8YHgBiXPhLcXHkv/Z4UfwvIVLueIB/Cb+g8Wzd3nHjAqlLtQZ
         YjshJV3dg7YVQHb0FiaxtoQH7RECRTClUDVgdKRy3jilqELbdkkLnoVtLFoD+lewza66
         QVHeBPvvUIc2iQr7SbV+2q95meWa/FyZFn2Uyg2jmvEn/nHi9UwiQLOHGKB4vfYW6mX1
         ay8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797856287; x=1798461087;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3d8dS8Tgb1zOXwmcEVLZp7ZombFOCdGJfzSDsvzfhEM=;
        b=jiKN18+DI/sRotltE9KEa8Bi5Hx0WSjYX5g2tGTjmtJgmWFVkvDj3mVd4AKAEgRu6y
         yPlc+p5/IN0ZH7Kck5aLYbnnOyJ3x8k9JhkV+XaiVf0Z66mR1Dw2uN0BmiYJBSiDAczM
         schVBcWvSQqZU9LuhowdNCDdX74OlWZ8n59NjWAtAAQCq0Z9Yy1uFfPvh0dSInApDWQT
         a3TlxSMMT5tYDRTA9W7jJWba+Dgsoq4CabzMIUYUjukE/t9zF3sck4K8YQ0w8QX0VoXr
         G8v9K8FvB94gU7POg1Fk9ycO1LuHvgUDryaxK3yLYF66Z1hYhBTYkuFEZPNY76es5chh
         VGyQ==
X-Forwarded-Encrypted: i=1; AL+hErFQrbDSTXV6usTYvGK4cehbsXexfmtB/evBO69xz8dHqSYolv3M5S1ckwTGLAP7+M+Jdus=@lists.linux.dev
X-Gm-Message-State: AB4q+uEtHQFa1V/pQ5jlZB0jaGPkn3yuhuqrbQMArYyhenHFLdDGysjy
	iqgWm+Jz3uFX2wW+RHILL5SLPpXiETAwoY4SbcInPapc3bIzri6boc/h0LfDNmTqYJjNGt5ulwC
	Z7y0fF+gwLV43OccgEtK3jSJ6Fdx8gk1Rm8qL5VQMOXASCY/BP3kT3fU=
X-Gm-Gg: AZFdTZepQQ4i960uaD0GZquGV6kpfKsV80lEy2gbhV+fd6V72YXM++Iz4DA1HNYBPTZ
	l/JLBVXwxTtlfLnnbjTsvs0v1VUXwvyIi3V3b89DyGY9AZ4IqdmQI27hiFfwbd5dOsfQmcZdA5q
	t71i5ta56UfV5FcDZyLOS9M8e4LPymw6OVNxJ0ujJe51zqxBM6fkbGCHuWU9ER4ab8ugkQtB8Og
	zxgER/mixe9TrsbaYyI/ymkMEuFH80yMVxr8NB/f1CTmZSenjlVsUGE8CGh0SiwGEavlTVvUE1g
	xGyBPkkzpWKGRDnXAszJM4dtM1VPvZhdTT7PFJMFKpWWowk5AO3gsulg+cVtEVhYyNGklTI9hAy
	zL4N8QVEQpxCSxfupSAeME6Q0QUbRF51OXhiLdVg/zNMbRXpV264IbY6dl4UN0FO+1JEKWG1ZVa
	ule1di9w==
X-Received: by 2002:ac5:c00d:0:20b0:5f1:d75e:cf63 with SMTP id 71dfb90a1353d-5f1d88bece7mr1483619e0c.2.1797856286611;
        Mon, 21 Dec 2026 04:31:26 -0800 (PST)
X-Received: by 2002:ac5:c00d:0:20b0:5f1:d75e:cf63 with SMTP id 71dfb90a1353d-5f1d88bece7mr1483538e0c.2.1797856285942;
        Mon, 21 Dec 2026 04:31:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ec44sm164757366b.80.2026.12.21.04.31.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 04:31:25 -0800 (PST)
Message-ID: <d415e1dd-831a-422c-bfb2-e0d3757e1955@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 13:31:21 +0100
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
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <c43cb8fc-5cfb-4237-8746-4d5ae7cb6389@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX/Z3Iova0rTjF
 HPd+utM7mpuBgJ3WVrlA1pujXm7VTduoZ/imlU8f2GNPzIiKtsO3s4adeLAjMRXdKOzALSsWXzM
 DummbiHgXa9dvFPfCwb1EJyePsdAHQ4=
X-Proofpoint-GUID: jfTpFcmwE2rITnpYGYDp_iX9VDCcC2JU
X-Authority-Analysis: v=2.4 cv=Wre+otfv c=1 sm=1 tr=0 ts=6b291c1f cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=6H0WHjuAAAAA:8 a=5r7Jmcao08ynBwTH8FQA:9 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX498xVGM4+ebq
 yxtQ8OUI15etKHZML+oYraUeyzR5E+KiF7QoiPMGz9sHmz13SaUhud833Kwcfwf6SxX04A7lR7e
 bVMgbHVzFaC2lj/jwagHIUpfF0tCjmeAs1+RBvSFv+W0KhLM7Aljtvhst3O7X2VGfEF08g38jw/
 OzkRvY5pI/i38AnxB/zq520H5Ttq7DSEJj33JvOygEkcCp8qIU7vE0fDTF0qVol0axXn+L6rjG7
 NeVdhkUFJckThpNZ+gB5t3mr3HYIGS78JX7woeMEOLXvkBfKHdibuh5d2JHDYQDxV5dQh5N96Hz
 daMHlj6n0QC9p8iLYBhJnsMAHavHnjr54XjORXgRA7JoAzzzVbld5OA4z+hzZhasFnC4Sjyh9br
 Oha+k4VxpXsHaLKkjh3pZE5zTXYRRJrBiWLpJw4s2B83ST1om5wQSZfF+SthqBKg72rr7BDE6eU
 MBcuJBwjoibe6qkkcuQ==
X-Proofpoint-ORIG-GUID: jfTpFcmwE2rITnpYGYDp_iX9VDCcC2JU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 spamscore=0
 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210031

On 12/21/26 1:29 PM, Konrad Dybcio wrote:
> On 12/18/26 5:39 PM, Luca Weiss wrote:
>> Add a node for the DIV_CLK1 block found on the PMK8350. This clock
>> output can be muxed on GPIO_01 (special function 1) or GPIO_03 (special
>> function 2).
>>
>> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
>> ---
>>  arch/arm64/boot/dts/qcom/pmk8350.dtsi | 10 ++++++++++
>>  1 file changed, 10 insertions(+)
>>
>> diff --git a/arch/arm64/boot/dts/qcom/pmk8350.dtsi b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>> index 565752af2204..b846af3f5ec3 100644
>> --- a/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>> @@ -68,6 +68,16 @@ pmk8350_adc_tm: adc-tm@3400 {
>>  			status = "disabled";
>>  		};
>>  
>> +		pmk8350_clkdiv1: clock-controller@5e00 {
>> +			compatible = "qcom,spmi-clkdiv";
>> +			reg = <0x5e00>;
>> +			#clock-cells = <1>;
>> +			/* 'clocks' need to be set to XO (rpmcc/rpmhcc) in the consumer */
>> +			clock-names = "xo";
> 
> I think we can skip the -names here in bindings
> 
>> +			qcom,num-clkdivs = <1>;
> 
> This should be a hardware fact (# of instances of this block)

Or put another way, we could do it like SDAM and have a number of
node like this, perhaps

Konrad
