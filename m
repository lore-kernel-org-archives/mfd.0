Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679069;
	b=Ke4WjqwtgDtOlDlePHAv6ibeXt9DQh+5cLaIH6gbfMbDB5nJAj9P4xaI5v2cyZG+CpTp
	 Znk/A4KrK41Vgf2yh7DLtCTIeF1WpHQDwBNrahTNTXY/ghykNg4wN9T79Ccxpxp2Z135K
	 GMpLXuOKBEqvieVrNF0jSq8o0Gu1oGfimPsJ2iscoTt+Hg/LmwQ/c9TlSsydp8GuRKY/p
	 bqqfLw6NKkiSTF7/z8WEanPADTpmMc0RnI+Td13KID2Gq69UKGw8dGh9gOo/dplUnALaw
	 6ND8rTyBwGBJ+H1uZI3Qd+9hrN59DuR6BrBj/TiNV9KRCgwn8L34WEkaHLqLZkeb+ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679069;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hdNGm/WapF70LXf0V9gN6OtrRjnB2wgzabJyHQOUTsA=;
	b=VW6FRjMX2kwJRnjzDds8LETRZB9JW63lRleTiHbO0iFoJIvhNyj68ERLaKVH9LIDKKpp
	 7ul2YEgdd1lwYL5rutEPtYgIyuaWS32nFI8GBx9BbquI5X2QFKSIAAzZkl7UY1IbbZ9vY
	 odLgGmxkH+62GHiFK5XTSofEdH3bkTl2GtGfocZ0trqDX5QPsVGq2QcGm2lnZZN1gavrG
	 C31Oi7nRR+cZh/Ktt0z3bp1zzNL8RZbbIZ6pQYwHrX/Fl/Fb65LhJr/Jzn+pPiFrKOVsw
	 TiLuSXzHXnGNpcMryL6XsqatwOt4sf7ZFB4AEuf1ogiFHnopj3wsiXSf9Ayd7r9jIIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ohcA7jIn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ElGlvPPv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC1B4606A332
	for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 11:17:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC1B4606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ohcA7jIn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ElGlvPPv
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6uDlR955444
	for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 11:17:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hdNGm/WapF70LXf0V9gN6OtrRjnB2wgzabJyHQOUTsA=; b=ohcA7jIngBc72mAx
	qmG0Y9GpZrPy5hOKkuO7J2Vxz+Ek9h7xSaaDjSe5zk8pd33csT/4WgFyfSJT5npl
	6Cze6fHB55j1fDI4hS1foTQacyED/rR/bU/lk0qn0g4zeQkR8bfav2E+NP4U2G8r
	BF486a4Xc7gzDBlEOJUu8NLZpNef0zUHQqSovOsa2bgkinbrc/mF/0tnFmaBVYkJ
	c3rvmavugUBcBtqsmg0soHtgdai9emAEqiujX15z6lEY5w7ozcZYRTXBeyyj1rv9
	T9ksIuVochMaDiFZJ141xhdJsTDqkdiAr00xW5ucoc5+nCXJguQ9aoepWxLdLheh
	yPIGtQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnh8hrwj3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 11:17:47 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f1f1f2ecfso82267085a.3
        for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 03:17:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797679067; x=1798283867; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hdNGm/WapF70LXf0V9gN6OtrRjnB2wgzabJyHQOUTsA=;
        b=ElGlvPPvq1ZUhx8Mc7k9r0VTZQO7iGF26mvy/Ql2fvPZH1olhFgvKpQeHUZcOerNLW
         HLx+nhysL1DPf2IiR49a/x399h4o3LKKCvrI2O0Zf+t2cgzgBDOMvf74bhCtMyl8cgFU
         0UHFqi74o64PP8Ahdsuo6cmVNtq8AH07p8mnJNK8hlZkZGIusvPlCNUf30qqNX92oAFb
         nORqcXi09ReyhPMSxEWwsExblgwGGYZdt3gyRxjdsQTTqPKIgBmRyuDgKm8ShdZvFZyM
         JCODUeTEmiqvRQSEiwE3fr6j95wSbyXVLyF2cLqHDVCPOE6n5H3XLsLf8Wpw4QSrNckM
         i+6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679067; x=1798283867;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hdNGm/WapF70LXf0V9gN6OtrRjnB2wgzabJyHQOUTsA=;
        b=1Fr2Rqh/bJUFk5/kaITAgAPjff92PQ9FEiNJPDVUrPibvCZGv3W4ElA1Mhc6KH0IhR
         3Mw58Nj7q/owaZXEhCZBNoZhmmFpj9IrRjQiiYyrTEFHvLbqaTDaAVn5f5OenGOGQ/B4
         K0paXFO+VwYgao7hPNS5wlUawrNmPbUOIJZYtx6MGOm9zyw9U6lGKD/4/whsP4lzhEc/
         yH8CvlIB7sTMvzhUCRDuvR9NFKCEsrP7ulOLjwFrIefIQYapIz+F/5fpKLKkQG67tWlt
         TlYI/fvvB4o9jq77OzNXpo+ds2/7z04xMgp7+mflnVX71okPytTgNz8B/ln+Yn49YOZh
         ZsEQ==
X-Forwarded-Encrypted: i=1; AL+hErF4AycLbzd/2KdU2UoagV3oXNydlSxtlMxCUWB9Qg68ryDe69miUeQTS4vm4zl/WZxqjEA=@lists.linux.dev
X-Gm-Message-State: AB4q+uHtmoGIhqRUy1yQyxQUruoJWApKLsJzm9f0wYEvlJ8yT0WMtV75
	MLo3/eUt9XRc/ZsVeUScMNYOqDGRQgB4Wk3DW/Ahp14wG9VMhzIwPLMI/UDBbH6T2n0A0d43JxU
	a3U3lmK3qErxGixiztlmrxl+TL+uZ2S/O4pt43/SnRQ7+l5qQrlMMLY8=
X-Gm-Gg: AZFdTZfhPgV3DEVUazJM9jZN5NDmno3O4oQk/sbbt6495Xee9ohnhFdAg3lSuEmxblX
	+qs3Hn04Pjw+qDU+nJwZ3cYrGkgl3n8J3YWPYwPxwPsxD6BlGhnDtApD9PTkoa3tVfSuTAjP89g
	bC5sd3FEtQK5YhOMuKjVFxKj3Kza75gahWC3VDAHo6LWdeG47RjBTkHpJT5eF+1lg//BNgRxbID
	sbpDVr5F+QpJWSvr2JBjP2ynLY0VjKwrJoEJGuU3ygyaJUMNPjAsN/34RWeXHDC8Bqeu9BeR7El
	LniHrfJBhxy8YaNnm3BDut7dh7my9MkzBcOmZeRvI/utNBa3X+JxWDISfFFZIurhqns4U7S9ptD
	t1yY7UK2m1wa/i1/fqQExoJQWf/qRBuH4RTfxzdl5onpbf3ofkub9AuxMkPhvg4+kDV3ag/QQcL
	E6BwOk5g==
X-Received: by 2002:a05:620a:a194:20b0:94a:fdd6:11c0 with SMTP id af79cd13be357-951df04c60dmr222036385a.6.1797679066998;
        Sat, 19 Dec 2026 03:17:46 -0800 (PST)
X-Received: by 2002:a05:620a:a194:20b0:94a:fdd6:11c0 with SMTP id af79cd13be357-951df04c60dmr222029685a.6.1797679066406;
        Sat, 19 Dec 2026 03:17:46 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a438e2fsm34087666b.5.2026.12.19.03.17.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 03:17:45 -0800 (PST)
Message-ID: <a53f0283-526b-4add-9309-b6a86f236a9d@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 12:17:40 +0100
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
Subject: Re: [PATCH v16 01/70] drm/msm/a5xx: power the GPU down again when its
 resume fails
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
 <20261219-cpr3-gfx-v16-1-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-1-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: jxX7sx74a5tNo0H_B0B1MKHJcnNF1efZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX3giU12j33ddf
 aprKNHsxNoYYqIQdW42RIL4INeVRcW/VABzG74aXgScPw0fcTYfHZTXvDOb5zIHRvcDIN7ejle6
 cxIBuCId8GozpDG64azNFaT/dGt5jmM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX5plWzxBkCygL
 hNl9a/UT/cVKE27hMDbvMO6x2nZNs9WLPXH+otO3+eeOHrbGeHIEJzAybwdYmd4kjxf1rehQqKR
 y7pXdkdGo2oTwKtOdpuaKWbrcs05dDn/Mj35JaKAjUaV4Gs6pwTDUvK3rtB3pvrEHxFcOIniXO5
 FPnWrdJIwTC8DWlLyzV1c1xMX1y06nSAVxygW9nJgQcrJT8nMJnyAs6cURaNkw2Mo4n+aiMQk2d
 3wt5H1Nx1WgPIiptTbpg8KQz9jXN6M5UxcTEE8Oi9IwpgNqPj2z0u05LAk/YKjH/BQaz7Cmapd+
 oW1YkXj4v1Xs57PbgaqaYd1uFDyvCa3SdjjGZKY6w/48qx/PPxmAfrgiD3D74quHOfWXiDlqlCU
 ViLVXDIWX8g5QwFxpzg8vyW6kVxEnh81mqWNiyshnSGhF2hEG0Ey4AOXc4eZ4xftXttBvYCjzwh
 BG0LipqnL4u32mHSR4A==
X-Authority-Analysis: v=2.4 cv=c7w+0h9l c=1 sm=1 tr=0 ts=6b2667db cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=dWMOtqYE5K2LGFHnKUcA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: jxX7sx74a5tNo0H_B0B1MKHJcnNF1efZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 bulkscore=0 spamscore=0 suspectscore=0
 impostorscore=0 phishscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190044

On 12/19/26 12:11 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> When the RBCCU or SP power domain does not come up, a5xx_pm_resume()
> returns an error with the core clocks and regulators still on. The
> runtime PM core then considers the GPU suspended and never calls the
> suspend callback, so they stay on for good.
> 
> Undo msm_gpu_pm_resume() on these errors.
> 
> Fixes: 2401a0084614 ("drm/msm: gpu: Add support for the GPMU")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Sashiko suggests we need to fix this harder

Konrad
