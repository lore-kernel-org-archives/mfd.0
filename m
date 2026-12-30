Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798606669;
	b=BGmXFOOgxe7uoWAa+2LPagFyDQFpBgJLCgVq+X2wEPF6gTJ+rLsL38ZFt04z0FE/8B/T
	 dLzIF0STO076o59Y0OZz6qBNY75CfBuuVXekeB2egZtBtAO05Q2N+VDaUD7Pf1m/k34iV
	 ZUcjXvj2umPhbhMXffaghAO52Oin028/RbOIsk6/GTdJmgWYGHgFogUdFZoHrzgejjmOV
	 YE+kJ9kOspu3+1Ki0QCrFP2etffBrt+We5xDy0PrvqgUY6EOTgkGdlvaG7ee43nUVv1cY
	 FmV5oaFNOPkhZQB43AIQPFy5wDqQv7HMWSwEhQ2CPpirbfOEoV//WKKONfiUaMgFSvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798606669;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=LInYKQHsRwry4lu6YlZfFbK66VzafyEEFuXxxi0EgN4=;
	b=26qePgXKDq3qIzqcj0FMzsmlPAD2fEb75ayb/EG5uxlYsUDBaRNNrQiL7AJJtx2JMkwl
	 K2kns5Yrdbmx01ieAnpnHQ5CiMXYAXKmuFFyM07eCA9xNnJBjBFfv1uCwh8dn4ROAQ5TG
	 RqYDwMVmMXmL+GI50xcwxdod4rMkSV1JmYemGnHEoS1Bd+QznRVQXBr8q0eMg1O1aHPfd
	 9wxn45Kx8pAMnISWnYDMGRmu30Y0Kr9m8stzqpVgGuoAadwptbhwb4HPf6zJUBr9Sb9iB
	 q0LrpL/2GqNXL9+MZUjqZMmBLD9qhJIYBm4YZbplWPm0cm008SYplEcR/JnWI4RWtXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b2GnUXfX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iLfclBBR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62885606A31F
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 04:57:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62885606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b2GnUXfX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iLfclBBR
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNbCrA1617293
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 04:57:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=LInYKQHsRwry4lu6YlZfFbK6
	6VzafyEEFuXxxi0EgN4=; b=b2GnUXfXeecu5QId8Es6MILMgjvF1HMQ+JZQ1Ll9
	Fdf7uOkRN1KuTPoSues4YoybqeRsPHLbIJVv4Ou6GSOBA/7rQlUaTokkRDnsVLmt
	bb4CrZO4AhruZg7dDsFJUOMBqRxNO+meWa8p1frf/OapT9O+6RWg8Xi/44DM1Mjk
	jyruxjoCPOUr5TUN1ckhnjhviPFWbMbCih5vQyBexDDwb54kqEbqVA2gJBQ6Xf8p
	0es3N1jYXRqyg2xYVra7AuQEfdU0VNlPuep5B++qsLz3IArn22twZS7mTLcdgMLA
	vPHM4as25+0KXoeL9WF32nLnhlDHCFEroKW1unuB8iBX7w==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jve9xa86y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 04:57:47 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bcb14c6035so1289504a91.0
        for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 20:57:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798606666; x=1799211466; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LInYKQHsRwry4lu6YlZfFbK66VzafyEEFuXxxi0EgN4=;
        b=iLfclBBRCjc+Jy3wSmpZ1yVQJeeBUbkh5xsdBdDfUhribsq/ycBI+wf1TYicQfNypY
         k6begyzdsXSt8p2k+mkc0ga/L6T0w/EylzWJt08syYKGgdNYHNQ7xSZ8n2lJ79Layey1
         mMs/kqu6pRC+voACy1QWRADtKp/UNUhK2bkZcIvb9L+BW6YZjXaddsX3VJTDZYEVPYOT
         X6KJLOy2IaVdVPsnIptb49q0Vr5B7ULq7cJq/S+BCE3w4Gc2EeRJAdrqzabXpfNG/Yss
         mspCrnF48WHxDOoNXchQIuP5oOKCm+rkHrmI/kPW8iaWTzWJpyM2q+13cDKO7/dJ3gzk
         evLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798606666; x=1799211466;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LInYKQHsRwry4lu6YlZfFbK66VzafyEEFuXxxi0EgN4=;
        b=2K8QjIKCYJKE4GpGl1i61H0HEBVvGc+6ca+H3yIp1pMRQ8QotRSsndImLwsNze7wYo
         UTD605tdcEuXyEjwxe94ky8Bcmj2MXfr3TQZuQnZimYnfaRniWlFnHeyWVaaqRSeCyY5
         bqX9fr9OiXYww0ojqsJXlB1hRQic1FIhkDdN62TP9A7nRFu5O+zjGDDjPPJsggJ08t8R
         iFS3qwNqJ5lKr1X5GWPjRrhgXWWJWHtGhT7Essd5Q+WhzuaiP+T2IEId57oPQzaNBbOV
         UqHcVPgxZrIU9olzHt4ztGY5lLW5IY+pb7WYLMjNRoRacN4/efwRatc3KeDUsGIZSbHV
         kYeA==
X-Forwarded-Encrypted: i=1; AL+hErFLWF5OpSzRdjgOPyVJnW/OF0oYeYnjUgFC4ll8Pgfmyufs66ysqW0pBBq3n6whunp+wrI=@lists.linux.dev
X-Gm-Message-State: AB4q+uGywpVvmBdMddBB/Mqx+Bna8xDVTXWb4ppum/8PV6101l4v85wd
	kp6rpRAauzqT7aGAx/4fXa2YTuv1ikzJBfwOsMPQOQPmQUvCuXQRZAogHT4w4UR6CEb2a2IUwzD
	eGPoDsj/2Fa2620XzzMD2Y+gN1XzVBiaBC9mu9hJ66U1bggFAsQnE9lQ=
X-Gm-Gg: AZFdTZeEIhWoUZ7TKvoQuEPCg4lac2Ug+D2+1fUI70vwL4wzwl77o6MCYH048Vd0yEv
	42xZkHmKrK1Gr6LLVuI7KIZbw4cvfOU/V0pahoB39G0Ti/Z+R6uaAEfQ0VwbOOxwmdDbj9wwdzW
	gNTncqZSq3u7DXvQ+Wrv7ZYCND+O6kTFOOVrGmcDFNAOFo9U+tegA+PVhWax7UreHY4ZMzF7EZ2
	Yp0u+wFTSE3cza5NkmR/FilOzyLeuX1Xcn9LSTG0ubit9G4kktXvOj7yhog4i3tLbmQ1MNI6HFz
	A+QhajWfR8T8oadBFa9EL5QdgE+bZjdGVQR8xzJ2XsdTQ6OUDI01M5NQf3BiFGgNniu2YcLpoll
	vGohl4BFaR1bHTNwvsUz+4PU4iV8Fmq6V+N4GkN6ptQziVh+6qZWYoSi4S82J7l5wcqNKSkP11O
	1m4ZRNq7GULg==
X-Received: by 2002:a17:90b:2ecd:b0:3bc:6eb0:b97d with SMTP id 98e67ed59e1d1-3bc6eb0ba7emr8069633a91.59.1798606666226;
        Tue, 29 Dec 2026 20:57:46 -0800 (PST)
X-Received: by 2002:a17:90b:2ecd:b0:3bc:6eb0:b97d with SMTP id 98e67ed59e1d1-3bc6eb0ba7emr8069615a91.59.1798606665726;
        Tue, 29 Dec 2026 20:57:45 -0800 (PST)
Received: from hu-raryan-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcdd41d7d7sm3543032a91.16.2026.12.29.20.57.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 20:57:45 -0800 (PST)
Date: Wed, 30 Dec 2026 10:27:38 +0530
From: Raj Aryan <raj.aryan@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Lee Jones <lee@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        mfd@lists.linux.dev, Rakesh Kota <rakesh.kota@oss.qualcomm.com>
Subject: Re: [PATCH v2 1/2] dt-bindings: power: supply: Add
 qcom,pm4125-charger
Message-ID: <azSPQhl1lX2tBQSo@hu-raryan-hyd.qualcomm.com>
References: <20261126-smblite-charger-for-pm4125-v2-0-20656509518b@oss.qualcomm.com>
 <20261126-smblite-charger-for-pm4125-v2-1-20656509518b@oss.qualcomm.com>
 <82fd01b4-af5f-4ef4-9448-ece058522bf4@oss.qualcomm.com>
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <82fd01b4-af5f-4ef4-9448-ece058522bf4@oss.qualcomm.com>
X-Proofpoint-GUID: O3GJuoDiqmJ13r7Sha_GHHPZTN9gmNi2
X-Proofpoint-ORIG-GUID: O3GJuoDiqmJ13r7Sha_GHHPZTN9gmNi2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAxOSBTYWx0ZWRfXwJwJjJneKM76
 DtjllVTXglz+MUff9Fos3nmkwDCfMTRuctXDyIFOT+h/IXUToyS2+FBjN4dZiSrmmygWezudoxY
 B8O0MdInWzaJkhPt76YQISoZosM4vM5Gho1fX5DWhzLHqhiu2+cTN9RK0lPpDiNImj1bEV6cg2C
 xlvGzj/YHVdOJeEZOv5VUCzrjCyjhiy4TIsKAB1XBjwuaVA58zOViyPOIy2ioagwDjpL6erVQGy
 71iUDj+Q+V6J+2VpkKWIu1OYwDS/mZ1NeDZ+Pg4qh+AXHmLOOOQE1QQ8wjaWX3/kTGxcZe42aWM
 lP9vXbJchSVoezgJP7aKBjPYNxeikQvLtDv1dguDE7znDz/WDE7gjEg2pL+EUcoERciqKxNCGVP
 dfyA5oJgke3NsBSFIDl/7qvJcvXxA+Q8vc1npYgv+4bgP5oHdjRVqsXrVJLzODdxPp4FubEdWZ4
 TCbwQXV1FMysBK8ScJQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAxOSBTYWx0ZWRfXwN1zBN1RK2Rz
 1Qr1IF+9h3ljdnaiUIXBy5O4G3P5+0J5vwCdJRcnpkFtqhQ1RoIPKcmAEPEStciVsHVFXdi1Fhk
 I9/Mo8j0Vd5TnRI/StvI9fFprsop8v4=
X-Authority-Analysis: v=2.4 cv=KYxHIgYD c=1 sm=1 tr=0 ts=6b348f4b cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=9oSqxT1CEJnnbRxnmFsA:9 a=CjuIK1q_8ugA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 clxscore=1015 impostorscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300019

On Wed, Dec 09, 2026 at 05:23:33PM +0100, Konrad Dybcio wrote:
> On 11/26/26 12:00 PM, Raj Aryan wrote:
> > PM4125 integrates the SMBLite switch-mode battery charger IP, which
> > differs enough from the SMB2 IP already supported on PMI8998/PM660
> > (separate SPMI peripheral bases per block, a different interrupt
> > set, raw ADC-based JEITA thresholds) that it has no existing binding
> > to reuse. Add one to describe it.
> > 
> > Signed-off-by: Raj Aryan <raj.aryan@oss.qualcomm.com>
> > Signed-off-by: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
> > ---
> 
> [...]
> 
> > +  interrupt-names:
> > +    items:
> > +      - const: usb-plugin
> > +      - const: bat-ov
> > +      - const: wdog-bark
> > +      - const: usbin-icl-change
> 
> Downstream lists a whole bunch more interrupts, plus the USB ones
> belong to a subdevice @1300, please describe the hardware
> completely
>

ACK. I will correct this in v3.

> [...]
> 
> > +            interrupts = <0x0 0x13 0x0 IRQ_TYPE_EDGE_BOTH>,
> > +                         <0x0 0x12 0x3 IRQ_TYPE_EDGE_BOTH>,
> > +                         <0x0 0x16 0x1 IRQ_TYPE_EDGE_RISING>,
> > +                         <0x0 0x13 0x6 IRQ_TYPE_EDGE_RISING>;
> 
> The second cell spanning multiple IDs is a red flag
> 
> Konrad

ACK. I will correct this in v3.

Thanks & Regards
Raj Aryan
