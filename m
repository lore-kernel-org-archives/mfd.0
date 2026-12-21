Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844164;
	b=1yavbwEJt6uWrkjgeczeed+g2WPY3YtQ6vkhFAnLIzOiC0noWc+suOlk8wrA7lDRXx3p
	 XDOjgqUzqNkWzsYLX/LU1BYEQhOeuVtfFUuzk5ReFbmhGySdL+kqGTWRG948rp/SUDzey
	 P6lYkYWV/6hhuXm14nkK+u0HLcdAmpRBvYV+CEgrdB7BZVoxnUtaauweNmf7LL7psEtbQ
	 1tfq40xIaTEDgm7MNMkZOORA1DRbSDwjHi6y5fiHStvx3ld0wZP8IaFQVeC74FcZfvO5i
	 XAj0K6E8lqZb34rNkashzvnrJ46QPMtX31BOPxR2BloVI2WeYa3y+2HnYejXat2AaSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844164;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hcHKNA8or+pJGzuhLfg6+lq1X1QJr7GPYiZCDhsKxcU=;
	b=HzU5UA2YTmX4oF6TNEv8MS7yPrMnPQTzs5xp4yL61HHfDAMhJQo0FssA+hAV7/vTQA8v
	 AOQiJmMRZgsZ4j5PZ7orizULevZOMlBdMlyPkVSg5cMZUz5GxX40trM6qkS7vPyCPzYfa
	 c3vxmVbTyhz7sbiggeS09BCqKlHPCKLy6t9yBhRhrnhYY47xPOEJZGaXdDnOiV8b8DTM5
	 MESLhsNfkkx41T96yvE2irkL21npLsLerGQPmgczqMay2Dt5285cQynogM8ikm6dzePqI
	 kcSylUlniApGRyOReYccZDQ1SSlOQt+zYzIRbPcJi3WfdUlol5VT4yOBFaI92+6k+Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ADvooeaI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NV61Wvx6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9950F606A338
	for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 09:09:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9950F606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ADvooeaI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NV61Wvx6
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pqwU3564812
	for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 09:09:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hcHKNA8or+pJGzuhLfg6+lq1X1QJr7GPYiZCDhsKxcU=; b=ADvooeaIWAIgOsOm
	C5yJppd5HWqlwrxvkVr2ylIHOjW7pa7MjMTUjE++3juP67fR3YbugDJ9Xrgmcrgi
	gOgIJ2vZdOazQ4LcHbb2jX2dUQTNgW3PgAZHX5tyfnkj8/2ke6THJFklB2gYVDMo
	D6mXWRZpnAuUqNtghRjV8MEPagzjhGARyVmsYIy9wxPDfng7X7q2P/rVyZsdvgHL
	TamBnxFqmYmpwvSzN4Q2vnAVX1/sH9+85xZHTDTovrNEs1qbxsLIBIKsYFhLzcnO
	u60dxCChtty8+QhlzA71EZrvaWXaUMO8rzvlT/XnHLHGVIDYZRSVUV36Ih9g1NPb
	NGWoBw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpxg6rmnn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 09:09:22 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-560753501cdso2431351cf.0
        for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 01:09:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797844162; x=1798448962; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hcHKNA8or+pJGzuhLfg6+lq1X1QJr7GPYiZCDhsKxcU=;
        b=NV61Wvx6kqgCzkHkGdam1JSLrbQlDRysKntk2+WP+6J+9QtUmbE02Yj21NEntF945O
         y8ljKblvU9fuePs1kfy+6L67EXnMz670kavsrtiovWaHGjQHC726jTx6/LFhbybZ67xv
         kWoZ/JtrJgq6M0DxvV7ips44Uf4BGyIXdoEZQ9xVzJNEGCMfc625Dcu2oCiz3CKKuc69
         QnQx0Gvl4AsIh+TpLPxwszksVbuCpXtR/xfiqGgPCb5PHSgZvHGjRmQdP0Nft33WGRPY
         Lyidt/VY9WJcZlwJwyCjLJtKIm6zd1/rpf0/ln1xqu3T959qpChBqHxQlNj66QfSF97Y
         n3wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844162; x=1798448962;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hcHKNA8or+pJGzuhLfg6+lq1X1QJr7GPYiZCDhsKxcU=;
        b=c4+a1xB19Plo/yRoWvxDEro5uuXPkcCGYz2I+lx8JDLxc7SPCH8vD4U4lqhq50cnYT
         I1fBJxNVO3+H3vFAdCdwU5vTWcq2D3BurSFvsvOkBhIeTGf6P9GnbczTYqyjik/RxodT
         frFmj3jlDfoS2VNkrZLuE3OMI80syigUqVMA2JwVIENfgD8VapmySBf3BOxGvjmwrWS/
         Y8M2CNrcYoBnqcGO4W650eheHf7YkBd3cxBZ+hkE7tDMKTu5ej2K6YKKRezh/JVIydOI
         VC0mDuPqHP1iufhiTBUf2cV7v0BhhC8jemIeFp7Xqe2j9/z4KDO127r2KCkN0Bwm+A2N
         ioAg==
X-Forwarded-Encrypted: i=1; AL+hErHTc4VKD1cNeb607WUa9v6ySmfqvjTnp0Z+PsSONzr0gb5vhtbXMGbTxWELIB6460pvjo4=@lists.linux.dev
X-Gm-Message-State: AB4q+uFBeT1CFnPBJgAGybuEtKak4u3d6WRnGJyC96iQcs11JtdxpgLm
	jVbAhyIL4aiu8Yjm3f95jvRcjaqWWUyR/55iC1KloOT3qkvET914WfPEWC7ABqCoxEI0ihB11KH
	Tfy5gmnJotdAmJD9kwlQdc5Hc0VkrN9QRofPCS6nUiImXWyfNex7O3fs=
X-Gm-Gg: AZFdTZdAsmvHCE6FotcN+XHci8ZlEFwfHL8XjbhKnE4BPILk1wH4j7pm9xX2guo6QSg
	HlkeKSdZk6d+1JBj/p5+Ku51WHfUyJ1NoSSDt5ExtFiO4zfNViABpsJrytfDkdaTxC+oItLwUAg
	r24J0jzhdMNs846JbGja8T5eD85c6vRSXNBnQx1e4GJnxuWPKGlcKtYsoYCXBGyq74pZjRjpR3b
	zreWIIJZ20OpNTUYYDoASzQgnpSLQH337J4M1R2NXDI3IhIYV3EVXO/sZoiB1DUou+iCkRFLQEq
	pAXsSaMtMSzfVUGnPL43L4O2X+OGLn2/tCU/AyV30bfsA1DQn6+ZSO5iKEzH6QP0m2KYp+MMHLr
	KNGiFuKVIjrd93vUcwx3lu1xexomxjGEkbsFAkEKeTV72dW3H93q884yKs0BIzYUXVnonDtI3vq
	m5bQ3PpA==
X-Received: by 2002:a05:622a:7549:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-5606a42b106mr123433071cf.0.1797844161661;
        Mon, 21 Dec 2026 01:09:21 -0800 (PST)
X-Received: by 2002:a05:622a:7549:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-5606a42b106mr123432831cf.0.1797844161120;
        Mon, 21 Dec 2026 01:09:21 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440027sm159221366b.1.2026.12.21.01.09.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:09:20 -0800 (PST)
Message-ID: <6ee4d8fe-b45e-44c1-83d3-98859ba63ead@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:09:14 +0100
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
Subject: Re: [PATCH v16 55/70] arm64: dts: qcom: msm8996pro: read the GPU
 speed bin from its own fuse
To: dmitry.baryshkov@oss.qualcomm.com,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>, Lee Jones <lee@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki"
 <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-55-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-55-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX1sEC1gMOfat6
 UVzBs41rlVveeCEETKSBzuqquFclEBUIFyRqe8H9YH2PAnBSh8imRajz4r3l2O33Uux4nJcwaRy
 zXJe/lf/W916VNwkva/kmWT7cAllXHo=
X-Authority-Analysis: v=2.4 cv=Ev5HPicA c=1 sm=1 tr=0 ts=6b28ecc2 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=ZBW92e6TXgLlkU1uR4kA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: Q1IPNd59s3gEGk_rBJLMJd0rXnU-vYrg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX6mhG/aprixcu
 Be/cx8la8sW6Y0+oZYxNBKAubqI/CvRGhoR/c9fM9J5Gea6MaandqBglwUb6kTHqJ2n3ckfrvQH
 fwD8cgciOBTGzf0AK+daf5meweXSI8z+PwV35DzssRiBhkvlTBxqudaXouJMIdQRaoAvWfiqNlc
 gjaoS+OqnwP5MQ5BBy9aLXMiiD3VuBLgWcLhzLkTb2eF1zsVIAg8qB7LYQNBc58kqB3SRCy7R1a
 pNaZwLylEsWfPUZfbjRPcRAzRlCSOfzunjQsy8oHpFCui1DY9pfqHSpVhKmPUwb5IwmLzB92gRW
 XdzeYSMXQN2dYbPQwT6dD1kLXXmrlmAuqLxdykoZ2J5ZkncExEz00ZslnzfAoq6RlJcf7qsG292
 efKWnd9KUWll7fmqv4uVVk1PhtpCOiaB+YMzHPoWYQRJ5mDMGzmuUprnzELH6jEkVTddmJg7h0o
 W39YLarqp2bVna79T7g==
X-Proofpoint-GUID: Q1IPNd59s3gEGk_rBJLMJd0rXnU-vYrg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 adultscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210025

On 12/19/26 12:12 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The MSM8996 Pro GPU OPP table is filtered by the speed bin read from
> the MSM8996 GPU fuse at 0x133, but MSM8996 Pro fuses the GPU speed bin
> separately, in bits 4 and 5 of 0x13f, which is where the vendor kernel
> reads it from. The value at 0x133 is the CPU speed bin, so a part whose
> CPU and GPU bins differ gets the wrong set of GPU frequencies.
> 
> Describe the MSM8996 Pro GPU speed bin fuse and use it for the GPU.
> 
> Fixes: 1ae55caf9e93 ("arm64: dts: qcom: msm8996pro: expand Adreno OPP table")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
