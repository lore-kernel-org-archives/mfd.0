Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798722361;
	b=keEE2czEem78NqDodFbTbhZEHX4cEqurltn2Fkq7NgxfizNdmI0E+R7TDmQthc4ipCNA
	 b0NiprGPu6qO1fxZSbKU6LOiP9lND/YJ4ZshnRngfwE63gZUaZCApWQ/IoDhvHkQ4nEhf
	 xLuCIciyzIom8DmFpuET8Ai4TCAikWEHycJVI22miaKFm0JyA8ZAIOFQdv3y4JG7E9EzE
	 UXPFR3X+th29OD/EvQpP0KsfPhwKP50ZrLmwGXrsTKzgM2H6ozEx08sftrzovqAy2IZoE
	 YRT6OnAFHPhL8mRBtEBC19FraiqdqjKlr6oSjsF2gvL5VOOcMFHoLv0x0I3LzBzdJmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798722361;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ywowfMwR0RbXKlkUOgsfTJKtNBz0pH/Jf3ZLEVR3a9E=;
	b=IOj2gQzoxoB5zmS9MQq6p4aR1oT2KF9P8gcbt5Tk4jQD+M2Q/d/xxhFQGVh3I4EMn6Ba
	 FromiGmnEykgp3iqe4dX/JQjoOYekWV3R05R83njMi57iY4HcWAt+bvfLYTpLa/AUibJG
	 A006gmejU4o3jLgBTn8oxuhJDXelVPYQWb4JqU7QoYNJADxyjP1LSd2rwZ5AkDi3iBCwg
	 Rv77u8e0n0mDJFtkkjoyWmgnavKf+8lIBMpwjyLnfVsd3G2wz/uvJmNvtXFX6rWGWCPhH
	 mfUYahTVsuV2doHb11ESZCT+DOA5NG6JGlVmEz5oH43Gcq0n3UO7N4EFCF+BLCJ15Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W9z3t8vz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IPv6lQQJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E87C1606A31F
	for <mfd@lists.linux.dev>; Thu, 31 Dec 2026 13:06:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E87C1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W9z3t8vz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IPv6lQQJ
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVCfsli2172852
	for <mfd@lists.linux.dev>; Thu, 31 Dec 2026 13:06:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ywowfMwR0RbXKlkUOgsfTJKtNBz0pH/Jf3ZLEVR3a9E=; b=W9z3t8vzjYz82hLG
	Fwj/iyOgjA7JItay3xwP5l2eaRJTyaHUnExZCYB2QVRaWTleLSZP5u8ZPvIPpLlE
	UXa+uh3/cKX22darMhrW1ry7LHXdUgQ6MWG+OnzOv5rFvIGv13RhZOzO/LOSAALZ
	hUVXRhELwIyks181gNNtbbTKodyXXjl0b4Y0swisT65TrThsD8iAwE3YzC5nlp+j
	vZB6ygE+J8IxGctRh1xS8KJ5StP2gV1r4PZLZCaz9HejwlN/qAJ+m3PNk0gQWkyE
	ogeiLLsPagaNbzAJrDTyo8A71H5QboWbmNnwXbTxTjJM4MT73wAMtKv6EyQQLcGy
	zU17pw==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwcbfhhb9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Thu, 31 Dec 2026 13:06:00 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8f24493769eso4119768b3a.2
        for <mfd@lists.linux.dev>; Thu, 31 Dec 2026 05:06:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798722359; x=1799327159; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ywowfMwR0RbXKlkUOgsfTJKtNBz0pH/Jf3ZLEVR3a9E=;
        b=IPv6lQQJwhcJA4PmP+TMr4mRdIxOTBafVqf9YJD6x6a8dEjtfg4NbMbfiLIHfO3gvl
         35lFZRcaXRF+tF8OiyoeGCi6yvGb0Hc91ykiZ1kU4Uqn7UjZHk00osvuACkV5Ns51/ex
         MzklnHcqUHn2rP/1VSF4N8MZmicoXhqr2tgz5li+MgZcY48lFxsOI9J2ZUPzzDr/ZSny
         GZfLbI+iguHXs/ruiq/wLRo1ujRW4UhIubxLg2PCax7jJASr1TFKCDbGbUpAIbxAVPrZ
         t/3BSa2BgA4rBp9+mMDo0x/z2h8VL+y70aspzdGvPvZhb6EUviVngUFPmB0mIdHI+I2b
         O2hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798722359; x=1799327159;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ywowfMwR0RbXKlkUOgsfTJKtNBz0pH/Jf3ZLEVR3a9E=;
        b=qJhvJuShpPJKOxRA7QxaEH6HbjnGLpzcODbkk2lcmU6TbwQzJ8R9GkrG0Qd9SdbY1/
         IaAkkLRjJTjA0F4BXXCjQ/wXZQ6gTEM71mnRwuVXq4xtXKO6hd3Qjw/1qGv4orNBZr6h
         cmjrD7hmhxDeQ7AQ74d9+4h1pHxl5edlgt8YiM6pFke2JByYXfKlaxl71sr6nwRUxsTX
         rX0/LqNVW8dCIZiqPLHHcH54HUrWEzai7N4sdr+3mTjtTGevVZ+fWosPtwOxLRLOrM8p
         hbJUl5q0klGTE5Zw4gBGPGOriYhhCNBqMCD0lfFZsTxv7QKqHCJp478zI2APuABZesTa
         Ivfw==
X-Forwarded-Encrypted: i=1; AL+hErFQaxk9o5wK2KYYZaZOrJm6He7GUONBVtmUgv8jzc8GyNNrJAzrbN8wzoLPh7SY7f6Bw0Q=@lists.linux.dev
X-Gm-Message-State: AB4q+uFBHXhQVWhZ6jr4H8JJm15zG8QCcrm63uGdro6qzj9J2OG50zrN
	tgzHXfS20/BfEmvSZlx98FIyeU1fwclJ7gHvb3zXtK8g3R5JfDTd9nSKTiu5pXtrZHe2Hk0IB0T
	z7VJUeAOfLgJEa7vz9nnLu9iI72JWJQYa8nW1XzjhAPWJspFMwuCsWtE=
X-Gm-Gg: AZFdTZf6FbQQnhDgCOpxJqzfFoNg/oFx/Qr0s+du9tIRBTvxbfzG+nlB3GnY62lvju6
	45YVZr50/13rGKyIgCo2u/cQEGov8LUoZOnL8h4NrVnIJRr1tNriI1AWpCfTBIyrupKMikjlwnT
	i32hHgDTpvgbdIT3H44K70WDerPO9HzryWN0D9PBba81XtT+qkvjixE7CnC4kmdP7xiA0mXqeg3
	HmfDfQ0pfN3qFiNan1dX3HbaHRY5EhOM8YMt9bIp3KGWGJPDk95+8tKhuKfBgdFohlg44aHRT20
	SSghOmTSvgmCq1H8Y/yGi8pza6xcWxrxwFyERWzVqX3CdvVcvDBA+3pLHX0smNBDNh/+QeUcJLB
	mgJyr5vjqwJ3fR7Z1Y+MyvBM1PxTm6sG5h8Nxgoz/UyL+7e6r+ZLuYx/exOxa5mtF2m1xiYlUn2
	I8q6P6D9rAmQ2rYXrP3244gBzCBeMdJsFkVXAMwjSnWwBGlq2vez4KFNe8mImvtgpSViOrpw==
X-Received: by 2002:a05:6a00:4c12:b0:8f2:3e79:758 with SMTP id d2e1a72fcca58-8f274da8e09mr22068650b3a.45.1798722359444;
        Thu, 31 Dec 2026 05:05:59 -0800 (PST)
X-Received: by 2002:a05:6a00:4c12:b0:8f2:3e79:758 with SMTP id d2e1a72fcca58-8f274da8e09mr22068632b3a.45.1798722358933;
        Thu, 31 Dec 2026 05:05:58 -0800 (PST)
Received: from [10.79.113.96] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246287a43sm27298289b3a.43.2026.12.31.05.05.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 05:05:58 -0800 (PST)
Message-ID: <359ae927-5b74-41af-bdac-61a8fc1e489a@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 18:35:52 +0530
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
Subject: Re: [PATCH 4/8] arm64: dts: qcom: lemans: Extend TCSR register range
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: devicetree@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        linux-arm-msm@vger.kernel.org, Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>,
        Komal Bajaj <komal.bajaj@oss.qualcomm.com>, mfd@lists.linux.dev,
        linux-kernel@vger.kernel.org
References: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
 <20261230165239.3626774-5-ram.sargar@oss.qualcomm.com>
 <20261231-peridot-butterfly-of-advance-f317e2@quoll>
Content-Language: en-US
From: Ram Sargar <ram.sargar@oss.qualcomm.com>
In-Reply-To: <20261231-peridot-butterfly-of-advance-f317e2@quoll>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: iBOSnSmQ6v0eq8svzARjNTdL4rm8PEZQ
X-Authority-Analysis: v=2.4 cv=RrRQvymK c=1 sm=1 tr=0 ts=6b365338 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=0_mLQttnLq-U1Ce7aO8A:9 a=QEXdDO2ut3YA:10 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA1MiBTYWx0ZWRfX+pU5pro5XA02
 KaE388w96Rg/XXCw2i+zczxvyI9skIUnsJPabFIc8MnSIu1BYJM+N146BuD/kjvxhDYV4TiXs+v
 axL2nprqzfxnWX/ZwFIfK1wtEM8xyjQ=
X-Proofpoint-ORIG-GUID: iBOSnSmQ6v0eq8svzARjNTdL4rm8PEZQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA1MiBTYWx0ZWRfX+zpy3fx3dBwh
 ciZCcmTLtrOgrUyvuJnYBHEA7M9/NWVemJj08x+IcWZV/2k9203WQm6q3SWJcV9/37q8cDjvL0A
 4QCEynz4ps7CzSpKFfEIaO3b8uB178Uz+kqRjfCgBSEKF07KspHdQmleEOgSBGQgYOGLpazO33K
 VQA18a5hd1ApOPK7vdNTCoTzSxBLX1qhbqeZfPiVn8LbuJwvK9fsBcI/VMpu0DT8NfoBbvkFgCz
 tFVy2cmakTV/hjEmpEedtL3dT0IbVM+n+mMf5r/SzshoWQX5sWExbabmzKeo1Ik8IYEFspFFz3L
 3gzjYs4oWtOlLi6MaeX9R4shJZ35Qk6er2oJcyHkp5rqrOeuYn3MKBDh10bWXa341k/iiuYcJsz
 mDdTx2+rljgsPidTUE68A2gsaoKR8DFZZvc1HBEsvdvS9CZyLr3mB78vCbcWGx28LYvF4zR+p3D
 pv8IKWBUkvSE7Nq2uBg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 phishscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310052


On 12/31/2026 4:04 PM, Krzysztof Kozlowski wrote:
> lemans or Lemans? SoC? Please write consistent text.

Agreed, same issue as the other patch lowercase "lemans" is
correct, will keep it consistent.

> Additional or simply missing? Then fixes tag....

Missing, not additional. The TCSR range was undersized from the
start, not extended for new functionality. Traced it back to the
commit that originally added this node:

Fixes: 1a82fbfc87fd ("arm64: dts: qcom: sa8775p: Add TCSR halt
register space")

The same under-sizing exists on monaco (patch 7/8), originating
from the initial platform commit:

Fixes: 7be190e4bdd2 ("arm64: dts: qcom: add QCS8300 platform")

Thank you for review.

Best regards,
Ram

