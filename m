Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502599;
	b=Vn0Ut5sX1II+2cOUSDHZavOyd4m5BR2Obx9duWxIIDk3EcBHg3ZZ2uh6NS5fhA+3gq4e
	 rqNsdf7q4bMIXwTYrOfXsf/59MuwAMOhrn+TedxZbGTdNfMrXrrKJUxK8lgHjs0nE+mRp
	 RontyM/Vl7xTH/bKwN3/q41wM/ORfWm6afchlCJrwm/8z40Oxn+lyMD9n2FaraUZStXY9
	 c635pTaTJEOOKYr7IjTTGsa/GQShl/GnmFuJ+jDq+9ZYkrqKr3RSob8XdZgr+pTniMsli
	 SG9AMG3so2vzhvYb7KTeL2r4CsiA3/VV5Zk+zKzDMGAwLEIxfSG2mvMh4WFNjxOIfmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502599;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fO3fkTuyDBSwAZ8xSwDTefznyvxWhmzSx5Yc+PHjBiY=;
	b=wnQjh2vfmzSQNuI4fIVBOUYHUpY45Jm5B89s3kWoWYUSH+gjo6UvODtCeCXRKsZAnRp5
	 00tRJcd8FIl9K3Nh528TQ4camEk5r1IlmdxE2up65sWKHTfefZuS3ezy/vftdkmyZUX7m
	 ajuKpg/ieyp8Xm7DeSx6ICbLwCVqTWaI/7o1Isx5Knni/6qIiWRsjJW8yRWsYsGq8sl+G
	 DKb7+GE6msUPIkalJGcx2WNb0fvcyByRGj1gs2HI8v3RP8WhDnLbfmTJQFZns8cIG/Bx3
	 1rk1UsnqbKCK05mpP3852+FUQ4GdEdY7Q3bQwbdjlkBJ4afa3lKTsvQD44mZ4iryU5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bnHgEQxl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bLGVPbbg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A252606A332
	for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 10:16:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A252606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bnHgEQxl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bLGVPbbg
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7blHX1417609
	for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 10:16:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fO3fkTuyDBSwAZ8xSwDTefznyvxWhmzSx5Yc+PHjBiY=; b=bnHgEQxl7Vk2DiUz
	TO1Fo3FIjTCUAtTBS9BfeVcGR3mIWjXmvw5ranaViePXTrBtkh8fhfABMgyFrLU9
	dvulnOrOGXZKtMmbCyyJH2ZYMKgpsa44S6J8Oy4PdDRcZSOZykSEI2w+Ve9H9dm8
	nH/hNEQWaWWXcggMxcqWkA4NiTWSpR9sQZuqbyUWGvu/EpGDc+TfymQ7+foXqOYW
	EnXNaeC0C651GRO+rBNDeUj/jcQ1R47d0guWr9LYZO8ct9nRoZ61b/OuBHtcvPA8
	2Q6gaDTn95AaTvVnKO6O8fw+d9PAh1yruQoKw1f6ikHfY7LzEPJlrB1nJd1zqYeO
	4qPVmw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm9nxs3yb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 10:16:37 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53635fe2335so1214431cf.3
        for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 02:16:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797502597; x=1798107397; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fO3fkTuyDBSwAZ8xSwDTefznyvxWhmzSx5Yc+PHjBiY=;
        b=bLGVPbbg0ZXjZltpsTigAxd6D37I4vTZnxSLIIblYICulLFboJ3jfxDTjSD+Rr9wro
         9P5G5TDhbsfWl0fiiEM7Fp9A1C/jyCeozhendQppzO1jDzWe+7hbOVHR4Bx1K5pY+CBT
         E0NqMf1Oc7MUCoMquxVj7WJIunMZsF8mLfjsgm/gNC/RAKXYUK0j3y0dMCmsWlBwGX7j
         b3RorRZYwXsB4i43IUaQvftRZYh2F67VVInhi3r4yJwyvq4MQ+JJHuJdOvXvbfDhgovs
         gyzwBGeUzJF9U4C8wpCCFDrOz6Njqp79lJiCjatZBVx0U6CAdkqVg7NjO//0Go8g1BEF
         ClpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502597; x=1798107397;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fO3fkTuyDBSwAZ8xSwDTefznyvxWhmzSx5Yc+PHjBiY=;
        b=2P6Weq+OUSl+aUC3XiBil7S0O0OYd7aSgaYdFP6gt3lm3tgahISh1bI8559Cb6dKha
         XhhND+eOPEPQ7wvPdF+n/23UpjbBlkzGob7T7N9SVaTrbI63Vf000TcjDVnKQzZWW+DT
         2zkhrRk8u7x6b1dvsBmKBiyfoSFz/RX0kvUzARjAN05OdIms7R+mG7ob9McUlJC/Wx6x
         ytbXWthqLBw8E/kMJuuvWDCaBa0VXAlJVAB+7KjxDuYHSl/0iJXA+6dPVjGFsFtlitwz
         jxiCBUpGhBqbZ8Sf4oDhYyhMie+KKxycv9I9wQDFueZaPojWNC00pDLxtuMWmUMbVqsF
         b02w==
X-Forwarded-Encrypted: i=1; AL+hErHO+O/hVedJJRlHiutZ2unzk3y7QE7RLm90YKz5JfZHcAZDbDVL6eV0ks4Fs+w57MXUXYY=@lists.linux.dev
X-Gm-Message-State: AB4q+uGgS8SwSyUrWU+Mpt9O7xsGSaEaG6jzch65sNFBmAuKSu6SbL+9
	g7q1R5G3oaU3qfjDB/GgzZ5tncceVC0tI+RksRKSFIGSFVd5E7ufJfYqHp4I9tiLqGGIaMR5EG1
	FcJdPqo2aSv49EtRI6DAicBcXjSqx0BorJ1cufQRj7cjIRmArDddriGQ=
X-Gm-Gg: AZFdTZfQ+P5BPlyHHgHcPqX/7a3MBBfOP57iHmUWVGVZMRdBRVeC1Mff9/ohq0NTU0d
	XmM92dRUCBrf5rx/WOD7ibfLH/dtc1vD0E4vTMgzd6CPPqsQX0cVw8MF6sGGLXDrqXkvb9zc9yQ
	ipKpyL7Wtafq1zxJN8huUm9RfvWJQsANotxxjobcZedrax004hSbkfmytI0fsWpBtFp/OfHfoKO
	Mz84odPVC685HXbrYW61EpNu3DkPGXDI4HNbQsrf1Yphu4AFtksr7VDHtWU72hvLqO+SAFwowaa
	YvAYVWYAi5ahseDFaT2s37oQW5unTzhvnCDCU4FYrClHj/D0DDm+MockpU6P05zu2YrOyF/Pzv5
	vf06Jl2oujxZB6s8CM7qlgtbuGDCCbH30cD8ekQbk2B/Wr+tK6PpPcz13wlkBSeb2LIsOi7eoTf
	+uBLeX9g==
X-Received: by 2002:a05:622a:a8cc:20b0:55f:df53:2577 with SMTP id d75a77b69052e-56050a29c82mr17951361cf.5.1797502596728;
        Thu, 17 Dec 2026 02:16:36 -0800 (PST)
X-Received: by 2002:a05:622a:a8cc:20b0:55f:df53:2577 with SMTP id d75a77b69052e-56050a29c82mr17950861cf.5.1797502596124;
        Thu, 17 Dec 2026 02:16:36 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cae31csm162039566b.12.2026.12.17.02.16.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:16:35 -0800 (PST)
Message-ID: <d377711c-5e7d-4dd8-91c2-fc28e2cc68ce@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 11:16:31 +0100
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
Subject: Re: [PATCH v3 1/7] backlight: qcom-wled: fix string detection
 brightness on WLED5
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
        Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
        Kiran Gunda <quic_kgunda@quicinc.com>,
        Subbaraman Narayanamurthy <quic_subbaram@quicinc.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev
References: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
 <20261217-sm8150-display-card-v3-1-19c16f1f2afe@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-sm8150-display-card-v3-1-19c16f1f2afe@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=fO2sTpae c=1 sm=1 tr=0 ts=6b23b685 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=pR8HlTViKUemitO5yZcA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: -B-q9GwQEAZQCEHqnYklEvVeOLTXWDkh
X-Proofpoint-GUID: -B-q9GwQEAZQCEHqnYklEvVeOLTXWDkh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX5/xo9HfSiB2y
 s8cgF8tQ03mHW6Cpwo1hiM9dMz3rt5gYek8PZIUo9jSEJKaCuiSw2njrGB5Twq8OJhwSgi+LNdi
 yuF5huBJbdoOs+6P88pz+LGjSgxyzk+o6Fel/gunRSsUWzf7ShHXOfxKt+6kPza33N9Jf2qFC3i
 yyMmo5V+by0Z1AllE0v7nW41b6Xfln0swo83GcWQ8m7+VcET11ZG9tzauOV0GaCSEt0ErrcW/au
 YCHu1bdC/QH3kGr9ZA02C+wGaifijKCmhbhHzJqUciD6UQvw9ARk1Le2OIBc4VF1HbSTDUnSvWa
 nGsGjF3mCWQPQ5MvyFvp2GCzr+G7WDaxOX3CKwOvSdPrd4PtY30Z3gvw6btyzv4CEjzqZAIMnh+
 uVoPHVKwt5OHiiLssipFHN8rbP8zTFDeemxgbjnwWuCmmLWidXFHJmBK7hYquEpUgTZ1EMKH/3F
 S/Cw102leqi0M3pOBxg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX23FJUJIxSSF7
 YJraLxw7+wW9xIfikGQ/igXC/sb3KPG511of9MG3IPscZSyiM4WO3plZA34d1pZYwswrNiOWSwN
 WDWi3lAVMuJDdBswxDiS0P5gwvzpvzA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 phishscore=0 bulkscore=0 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170040

On 12/17/26 11:08 AM, Dmitry Baryshkov wrote:
> The string detection sets the test brightness through
> wled4_set_brightness(). On WLED5 that writes to unrelated registers and
> the detection runs with whatever brightness has been programmed before.
> 
> Use the per-version callback. A WLED5 brightness write also only takes
> effect once the module sync bit is toggled, which so far was done by
> wled_update_status() alone. Toggle it in wled5_set_brightness() instead,
> so that every caller of the callback gets the new value.
> 
> The detection runs at probe, before the brightness is read back, and
> restores a brightness of 0. wled5_set_brightness() raised any value
> below 0.1% to that limit, so the module would be left lit and the
> backlight registered with that brightness instead of the default one.
> Clamp only non-zero values, as wled4_set_brightness() does.
> 
> Fixes: 62a1d3f623ac ("backlight: qcom-wled: Add support for WLED5 peripheral that is present on PM8150L PMICs")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
