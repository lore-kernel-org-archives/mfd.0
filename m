Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720818;
	b=nvpvogP6abjBT2osL+hwxgpLypsqs7wOvEAa2l8Nytj06GhvlYuddfn9t7ZQSBsQJhqR
	 QEMg5uGYuiwxm+oqbzCzGgNj41OUwCnyG+sGF8nYOetdA10dVyCCeo+lslpwWrNVm+16h
	 sJ98F6oh72JD/yrKlx3/i5uzAnYkGmC/aBrOon058B3PhiYOY8DaH5N/X4WIPKRLiOw7P
	 iJmivNTJ9KBNy0RTuj0EB/FfvKAlGRMTJgHyfltdVb8SD8B6T4eh3h+FP94160o2sFYJ2
	 YzP8+eYly6LdY3UfpH5rHma35rSXfoUTTd3vtiE9/kvzStFnOBPBve1emz8G2IZcLpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720818;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=85eZdjUou0TEUWTrTpdUY5G3lNy35sc/GJ0smhHa8Pk=;
	b=w9FOG1MCr4y3tbW8txcC8V7qkMyi/fcVYQC83nwzbZDgSK6GaNqwmw2zMWvtNWE7mJhO
	 zSuFAsBtW477H9eWzqGBOUhlygLUMQ7CH/IdqLp95s0vP1fQIImy3xs8hKdxDqSLMDK5m
	 j0ZcW5WRuCDA9pfWZsD0qDZpG3u1XxYXQj1bQIesDpMgGJsOyV7fCiWvbWow7yNdZomnf
	 jTtc/u3Q83qrZrBdIfOfkwF5XqWyW1V+9PPEzeVvuOmviOYBk2PbRF7Nyym4YjPiZansy
	 xodoePgn4X+yF4v10DA8e4IKoJ5i3U0SdZm2/lLegFTiuxwOycEFUvLFN0/1e+3Zixw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YTL24Z+t;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dUuOf+53;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 328E9606A31F
	for <mfd@lists.linux.dev>; Thu, 31 Dec 2026 12:40:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 328E9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YTL24Z+t;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dUuOf+53
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVAtXbl679898
	for <mfd@lists.linux.dev>; Thu, 31 Dec 2026 12:40:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	85eZdjUou0TEUWTrTpdUY5G3lNy35sc/GJ0smhHa8Pk=; b=YTL24Z+tJI00h/A1
	14dAzKgEf7QwuALB0y+oHAw6MkJDeyUYIa5AQpoXVOetqDvwO2LxIp3m65q6jmUu
	EuI727dZvrbCygIuIc2QPYSqx7X7xRp1sFC0PiWVsxvnpWAyEhdQkU168ymR79M3
	n63RXsZZ3DYmmEvXkPj6qOiXF/lYaOT1nH+lqbOaWD4s0HPav+NVnTsiyFtTkerp
	ze6oDsSO45jjF1dnWUoqDzTPHQkN7potoMI+inniPzHLk4iLEzm7mDfe2AHyi0ac
	n3hiJ6uyQkbxK+2BaTt6lm/F8Efs/lXChiEhJPi7HszaxXZHDTqEgXOd8Gv7BgK1
	tNXR6g==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwe7gs99v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Thu, 31 Dec 2026 12:40:17 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bc0ef5835eso8262793a91.1
        for <mfd@lists.linux.dev>; Thu, 31 Dec 2026 04:40:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798720817; x=1799325617; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=85eZdjUou0TEUWTrTpdUY5G3lNy35sc/GJ0smhHa8Pk=;
        b=dUuOf+53Xwri+qmdm6lG5/Aa5EkSzYURAlMBWosBCHUYhiUCvFD94KEqgkkzTnDfO3
         wNCQhm+7Rwji1ZUm4gfKfyiUqlQSZlzi7PRXlFHI/wbS5Ui2IP3vj0PL9lL1aH0ifHF2
         n+kqRgC6dRmnAC7QJ5ABlDZ0ymRX9yVaa8C9AwNylF6LrI6p2Svq+DZyORZfG37tpIQM
         IDP+4CD5LImq9PLHDN6Gew9THgt3mYnmnTmMz+HDJqDLBm7gSerKxGQZXoawREq7RKmg
         bgblJMaY/oS5/N0yEoYRPlcotVVPd8zwph2sXE4RZWWzzkTufL1HPj2bqOxMm4KkGQ89
         AT9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798720817; x=1799325617;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=85eZdjUou0TEUWTrTpdUY5G3lNy35sc/GJ0smhHa8Pk=;
        b=v+UglDpF0ln4jqyM0itsAZ8QAWi4dzdU0z053EOWUhGbjQnNuy62Cb4ZDfSDpaK8Yk
         dOF1xllwz5xJ4LqfJqX97geGeg3fC65KyLLEF8wTcVG+Z6sIoWQKM/dUDD/BlxaaPXfQ
         B5o4pi1iwlXQ5D4KdXvhhghQLHmAlk0sj7/gEwrPR6v21tDv6C6MfOh+/0Oo2iWeoGON
         VSvcC44kZb6xwP66VUiGFAamjcq/F/sY63Dt9M/PV/r3xaEx9QgizLxbZ0AV8w5Hzwgh
         6vzihbul+oOjTMkx4sSQTXKVpHJ1Ie/ytT3AU9pX2tvXYJ1dJiJYD663jVhjHA/oSgVJ
         USLQ==
X-Forwarded-Encrypted: i=1; AL+hErGOJqDEdDNpKsJgAVAnIW7SSrOOZieRzvwcOEy2OWLjUYRtDfcVdU4aLGgqE6PXFq2n7fU=@lists.linux.dev
X-Gm-Message-State: AB4q+uFFOIo+w6dEnt9pWttm6NA5kfU5+KeKDHPALdGTY/5snL0P9P6T
	1Qrlfd3tsFzPESjLIfUjh+hnCwclPhT4vw9dqzkp+Bfm5xuA1vQ3bNS7NlP/1WEkhPbqkCEo3qf
	i+3eUMhKuZgqrdQGPlHiB/XDVQJ6YmuRVMaOkyqnsiqr/17zF9JjCGXY=
X-Gm-Gg: AZFdTZdSv9c6rk9ko7ggOeqEBk6k1Hq5wFiyzK19rtA2R40Cm5OEF4pUNOM2xQ9gSda
	+vgtyfUJ6kRdSAi8aDaUlp79+Z8/5MNx80n7Gje3Ndnd3DeOKUyl8Zy3SKOwLgr6UdHEosjYMze
	dsV0URYLRaMZQOg4jZz5JKrrUWvZ+xtmhD2gNPAqZUCAum/ixZYPXlwWLv0y+7M604MMIbM8QEy
	NBMhe+x4jVdwdTFvfZpBwg5Hg9Edhw996jOfyvgSBElSCvaaemDgRSJZTUXJfeAKLOwhj+DhHE/
	quGCwY/QEfnZkO80HuzzjpE3h7wwV/f1a84JbXEZZDT2kEekhk5Y7nhzEXDI9hie1HPfi3ke1KY
	16/EDRBWm2ODEUrz5B1+Drl2JfXPOLK4at3KiAHSKiIo9nlcQH9beGhz2rylDoiFry1LongFL5x
	nkhUCOXor3M+RzGS/wEIpvlmKlxSVOrZU5a2caFQyFuHlvLaMK3W85znExQokJRcVmWUt84g==
X-Received: by 2002:a17:90b:1fc3:b0:3b9:ba42:53a2 with SMTP id 98e67ed59e1d1-3bbbb6b97d9mr23392990a91.43.1798720816609;
        Thu, 31 Dec 2026 04:40:16 -0800 (PST)
X-Received: by 2002:a17:90b:1fc3:b0:3b9:ba42:53a2 with SMTP id 98e67ed59e1d1-3bbbb6b97d9mr23392960a91.43.1798720815955;
        Thu, 31 Dec 2026 04:40:15 -0800 (PST)
Received: from [10.79.113.96] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7c841951sm58170726a91.14.2026.12.31.04.40.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 04:40:15 -0800 (PST)
Message-ID: <dd093fbc-f307-484d-aded-93d0997c9d52@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 18:09:54 +0530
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
Subject: Re: [PATCH 1/8] dt-bindings: mfd: Add qcom,apsshm-shared-intu binding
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
 <20261230165239.3626774-2-ram.sargar@oss.qualcomm.com>
 <20261231-colorful-mahogany-honeybee-fe72fe@quoll>
Content-Language: en-US
From: Ram Sargar <ram.sargar@oss.qualcomm.com>
In-Reply-To: <20261231-colorful-mahogany-honeybee-fe72fe@quoll>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA1MCBTYWx0ZWRfX3vWBN1mFV9pR
 ubOxA0SNPGtAuhKjS/s/jyQ9FQE8sAkHugc8Vw3eVFXcfOupMtSjMZqkgW+sTDxFBq/X5DCEJp0
 nOFylYWEXpvtLttmV5TAKeE9RVdgt+s=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA1MCBTYWx0ZWRfXz5imnXwEBbkj
 whUmCqso/L+KZsn6O29SpzY+nhlD+2yFTWiFKjpOR/HZ8U9zWQTmwh0OdjCwgD7YKqoVNx65y9+
 X0c5DyCukpFhI9J2v9ZD3m/PKqLXAHsGKxlj+MkNeq5fvyXD50dmPRNlOVnvaqWoicHjddJZom+
 dLv9YLgaV/0vYArOCQFxku78GPtlHXgoGhg6fDU3H0IPfJFN7njAD7/Gt7QkMLpj4VZh8xHkZPl
 vEyN23Vz5DEH2+xp5Ll9ZvweNXnWQjCcGXEa2AojrFF487k+6ACmOfz0rIf59VLg8K1dDVpC3NE
 Hgqz3njmU8oapIhVUYY3JYGJeiqiC8RENMK6t4uIYwHSisv8/CZiUvcUBfDjaYWZuyxVQlttWWA
 EN1Ieb3QEdWHpXNF+x9FUEXbvkDNUWJGo159BKzfOWlCmag8Fwpt/T+hSE+cfp4VqZ5fWoYxxMO
 kKhimnVFbZt+hi0dQCQ==
X-Authority-Analysis: v=2.4 cv=d4hgWhjE c=1 sm=1 tr=0 ts=6b364d31 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=P-IC7800AAAA:8 a=h44Fa-ZMq6ln_qMONWQA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-GUID: h-h5aSs4jBbSrvrc-YFXRNExfEJlQ1nI
X-Proofpoint-ORIG-GUID: h-h5aSs4jBbSrvrc-YFXRNExfEJlQ1nI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 phishscore=0
 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310050



On 12/31/2026 3:58 PM, Krzysztof Kozlowski wrote:
> A nit, subject: drop second/last, redundant "bindings". The
> "dt-bindings" prefix is already stating that these are bindings.
> See also:
> https://elixir.bootlin.com/linux/v7.1-rc7/source/Documentation/devicetree/bindings/submitting-patches.rst#L23
> 
> This looks like a syscon, so why this can't go to standard syscon
> bindings?
> 
> But OTOH doorbell sounds like mailbox, not syscon.
> 

Thanks for the review.

Agreed, this is a one-bit-per-channel doorbell register,
same as the existing qcom,sdm845-apss-shared mailbox
family (qcom,apcs-kpss-global.yaml), not a generic syscon.

Best regards,
Ram Sargar

