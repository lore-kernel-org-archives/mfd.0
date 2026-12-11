Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999668;
	b=AqU9InlBiuwZg2nAuQpx1HZAcZDtYhOd4mBhURzB5zK10FTZYujwOM43mxZ/VyNmIYnR
	 L8/mpv6ddpwkX9TJEDXs1r5BGK/D5jymNDcxTxtCuaScHL4yCyKB55O4mjFGjLP2aJpfm
	 CC6H+o4VM15y5fDC/1om/AfTAxMbN877uuY+HqeJP3bBHuXLoMkPsTe88qTEnjIWHf1Rd
	 OaKN9iFZVfmqviSSv9mYan8hKQoVpMgqgLPOusChCz6fF19dYRJWMgqvk2fndWuagdbK6
	 HOiGGo0asBWMcjPb6Q/XVWmVTNyW3SJRxKnec6eu5DYD2sxSohyXifi3WyPhgN9Y9iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999668;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hsczPvYB+qNx9bG5c52jlhry3Eyt5u1iYuLwXRNLdvY=;
	b=qYi9jzwwONdynZeHoG0e2UtTHVB4HIm+2dbfWFP24pngr0XUeovlQek+R7QTMOiJeFxe
	 BquWLs/TBrgZ77fEJ12mzQKKOH5SP6alaXDkiU54hvYIv6+aDohPW4MJpsoJjg9YyP1UO
	 9ID+yfxbBsYBa8g8mCQodi8x79P3yGijNWl3Oq0xBRNvsDlZ7VV+e2svMRneAxk1rgQTo
	 83zcTwRYga6Uo2ggWr88H8JQQlapJNMtHPtT4FQcbIfNUF4jxZv4KhNWr9G9KJ9Pdp6OE
	 f/HUeHIHlN2uFIC4waGlZPs17IBHpOHcj77pwzg/WaE0GGNV2V7NxYesxrkEq8wQ3oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aGFKzSsj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LzTc18wG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BC9F606A681
	for <mfd@lists.linux.dev>; Fri, 11 Dec 2026 14:34:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BC9F606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aGFKzSsj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LzTc18wG
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pDlv2380375
	for <mfd@lists.linux.dev>; Fri, 11 Dec 2026 14:34:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hsczPvYB+qNx9bG5c52jlhry3Eyt5u1iYuLwXRNLdvY=; b=aGFKzSsjBv9p0zyi
	9NKQpIyvrvs0xvzeDM6Vw7UQOyJiqKryRODTi5cc35nAR4kJGD7C0EGhdiQ0GouX
	6d7Q/+RFAR9HLOvbHWkXgz052ehSSaFHYKVTe3jM65JWqfibcaTm/SZv1Eygg4Yw
	01HRkc3yc2vZ+Tr0ZK0ZXDeCtSw/1T1Vpt13gO/qcL9Sr/XGX4kDk52f5tBlllDx
	ZRVrDrSBj4RK5ia15wM2YCBxju6iQTA0jxRkewkEZ3i2X0jB7ouXFzLDI+0kYwYg
	CSLGbdpl14djofQdyxzuevCdEYg/vF7ykH/MCheYtu+imvrXs5CaPsQNdUM+6tBs
	vt36Kg==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6fbasax-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Fri, 11 Dec 2026 14:34:26 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7cc450e6e1aso33038137.2
        for <mfd@lists.linux.dev>; Fri, 11 Dec 2026 06:34:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796999666; x=1797604466; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hsczPvYB+qNx9bG5c52jlhry3Eyt5u1iYuLwXRNLdvY=;
        b=LzTc18wGe/Z76VfJzgi2wYug3/CA3/5puwnaknUXGn4idGISr29Fr23eFSFQU/7b91
         D25hQjwQdAiOFKk+4CBgd0w617jVump5YTqSOjn8IbSi04AeZ9iQY98xdq7ichwRIHNO
         Enn8NkjTfR0UUNwtqxpfCKemGKw5+wZ6ztTyehcn5L7eqPmQ6MPNtRAnGiYk0G+4wD4h
         /TOqx3IAMT+NbVgHun5GdN9ikzV9+egV9GLJS9ydByUZgto8uR+E22nppDNm638VklTx
         jbHh37oGalrLuVio2P7/pkkXMP/Fp3jDJUElKmcYSCFHUP8KZiuD4YX14ntxznCiYuDI
         LwqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999666; x=1797604466;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hsczPvYB+qNx9bG5c52jlhry3Eyt5u1iYuLwXRNLdvY=;
        b=JB2WxirVO9QsuFknCnVKTG2FaEAii0IvqQ5mtHWFMmag3qQsjJfwBQ//w9Nn51vzOM
         6UFt+OtsihlY16VYL7PSBHGBIBMW2KhlEBrVQ2xK1VcNiZLztDtkNoKWeZQz7B73WQff
         iVfSGQFcKbW6kPxEjMkfAEke38K8EYzRH+dOJUdv16YilKnZi12k0obheLQx1zxdORNg
         azS87Hn2YS1m4ZlnlfWiyjU+uUIek1pUbjJt/7Q0lp75kD0zrhS/NYi3qRHwT6O45aaT
         H8CWt3yyRmzXWUh/ftyL5GEpgCvKNHc7rOVcJgA9FVqCDwzlDnJU+IQo8siOXzVU7uxk
         iqdA==
X-Gm-Message-State: AB4q+uFAaoF2Uef1OSoz5FnbDKDSX+xVE8iro2V6oeWa4xb25mPtMDHC
	/oKQHGNjNV52f+2EGwvpO7ro5ZXpVTUy6I85KKU4jw8VY7Y6SCBGcLIcM8RzuMb7xDnsf/hbumh
	S3DuQ/fpxTv7SIhHEjfXPZzptQLqTxQ1VXauz5u0hmkRQI7EpVI/Hzzs=
X-Gm-Gg: AZFdTZdg2H3z0c0GpOj8lKWL2QcAwtEcIL+t0gVBq9sl35z6C8lHnvOJcVzeSwWTFPt
	MPsmpYceJUz14AUqa3l5VyPFuZVmkkCaHnQhQRYbrdPNgHt1H2fItGJDBL5rjPL0AWLPBe04RKz
	l+HyOSgJ1NWIF9jhAu3PMufnxi5jTfX6sd0JSyQNr+XVedUZ+G119v69tzoNWtvYhz60R/qY9g+
	by1ZSQt2vW8sk63FBfazPx46RGz9VWxtarNjP4hEsXYrZZStNXbU9L996uKoXo6tKm7l1Z6jtOq
	IMxK5PfuHkKFkdaSErexHN4RlLEaeedRtg9T9G5f4+weIA/YLDYyyfpF7MAnTN2F+mtgzHfF0eU
	dggl8TifHmdR3KnwrI+uNNfvNX0PMN9vItTRINhZhsKAlBbn8hm3W46qcPw5WoXyKSS6pr8Y=
X-Received: by 2002:a05:6102:a15c:b0:7db:28d8:2f0e with SMTP id ada2fe7eead31-7db72d4307fmr1538556137.1.1796999665615;
        Fri, 11 Dec 2026 06:34:25 -0800 (PST)
X-Received: by 2002:a05:6102:a15c:b0:7db:28d8:2f0e with SMTP id ada2fe7eead31-7db72d4307fmr1538515137.1.1796999664988;
        Fri, 11 Dec 2026 06:34:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c504a389basm569968e87.48.2026.12.11.06.34.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:34:24 -0800 (PST)
Message-ID: <ca83b1d4-1f2f-41eb-bbd1-32bff95e002a@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:34:20 +0100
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
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>, Lee Jones <lee@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Robert Foss
 <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-i2c@vger.kernel.org, vikram.sharma@oss.qualcomm.com,
        nihal.gupta@oss.qualcomm.com, vtumati@quicinc.com,
        bryan.odonoghue@linaro.org
References: <20261105-ccu-v1-0-3accc4b901de@oss.qualcomm.com>
 <20261105-ccu-v1-2-3accc4b901de@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261105-ccu-v1-2-3accc4b901de@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NyBTYWx0ZWRfX9qTpMlgt8P98
 nWmACL3bSjrRAKSgGTZNjlKCUdXt7LarAGJm2Bt0lkScMF8LeGkegiO/wJJ4OjLCWx3a7EB4Vt0
 DvzXUQErEe02L1WZqvJ2AAny39QAmDw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NyBTYWx0ZWRfX2J4DqKaLz/nr
 P8/d7ibiQmfWDc7P3t0As3fcermaRqFeNc2Xfs6DElVifeseZvJQuy48S+E/gTRfBIf5Co5jSJ+
 HyDyWcBoBjKdEN11FK6B5YOR1LgYk4geTLpQMHW91htbX9KjckPT93M5cKEXRQRqhXD3TYuQDy1
 PUgPHTjOy3JgSay5vZzwKQlPNlcuKL79S5tBoWI9RTC+zWbDQRKFFsiEwyBrZaKtNNCj5F5B9aR
 G0QWpx6kCRAuvHMI3g1TgsiirJyzvMaBSMMiYusPtzRcfOUpfz1ykIRrM+u4pfMiNCvdgKTCQMq
 xtBRQPrhPFWQteKxwcWpwg8PpCtzqiNHx0ys2CKEqIAzjKHJcoYdxRIm+vHuay0TcxpYUS+tlZU
 tcAxRsU/+So2yVmkExKbCruiBiepoyzUxaAIWCiJC8L9CX7rrEF8Zs+Dh5FuIwlxAHWfiLi6nYO
 CUX7ip+PBrdtUaqQVTg==
X-Proofpoint-ORIG-GUID: wrjn5BWfzLv0wXS4No3HEm5e9Al_AVqF
X-Proofpoint-GUID: wrjn5BWfzLv0wXS4No3HEm5e9Al_AVqF
X-Authority-Analysis: v=2.4 cv=BvoIUoX5 c=1 sm=1 tr=0 ts=6b1c09f2 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=gNKNBjcraVyFTjPa_3kA:9 a=QEXdDO2ut3YA:10 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 adultscore=0
 malwarescore=0 suspectscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110057

On 11/5/26 12:11 PM, Wenmeng Liu wrote:
> Add the Nord CCI compatible. The CCI is based on the CCI v2 core, but
> is wrapped by a CCU. After reset, the I2C ports are routed to the CCU
> and the CCU output mux must select the CCI before any transfer can
> take place.

[...]

> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: qcom,nord-cci
> +    then:
> +      properties:
> +        clocks:
> +          items:
> +            - description: Camera subsystem top AHB clock, needed by the CCI
> +                register interface and to access the CCU output mux
> +            - description: CCI core clock
> +            - description: AHB clock of the CCU wrapper the CCI sits in

It's sort of my fault for not paying more attention to this discussion
earlier, but I wasn't aware that skipping CCU impacts bindings.

I see there's 5 CCI hosts and a CCU next to it, all wrapped into
the "CCU wrapper".

Unfortunately, the CCU wrapper's SWI seems to be CCU_TOP, which starts
AFTER all the CCIs' address ranges..

Then, CCU and CCI are mutually exclusive, but in my reading of the
doc there is a usecase (gpio control) that the legacy CCI is still
useful for.. do we know if that is consumed anywhere in the real
world?

Konrad
