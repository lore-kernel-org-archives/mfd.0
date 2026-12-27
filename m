Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798336556;
	b=umY3TqPGXCXujQh3t5C1aHWjolFUriCqSVDFZYqFNr7SWnmuebNJF7EblwsVoHz/AEJW
	 IUSA+7VtaLEEsqug4z883F7lzP+qUkPU8WbcsXZk9jbcEsGu9qlRxP95HsW0RGFOwCaPr
	 iZ46q+xeIkUyvnRIjvSZWPac+yAQBUeILfczsF4DFoCXPJ6W/h4E6433uR5Mos3pCS58v
	 2WC8WmxM2O2WIyCFHRSLOYGId+UW+0d7QxMwpUHTYQy6RaJlGHFnWeZXozdauG4wcPEYB
	 lG+eTiYV4c7FSKzwBn7bAgmaL4WPXJ0NuoQXZ7sU4g91jezcNnooTuYMyg5y/IAGWXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798336556;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZGjKb+lqdHe/NxGWFIkW2HaHenNGTEIVmbtEIZBn/tk=;
	b=AQPJ5dTxMoFpBzGUCK14GHy3vhc+Zz+xUoNLJX84dAvARt3MJI/cxJsc6eguiKlZSuaU
	 eCkLWgfNNh695yd1M/qOMd9zzdqjqZ/zPe/KdnvK00dXQbcXgmmxYNnIH5oDtw4XAWlpy
	 /E71tdIxwYtylh0kz+bnnHEcIl/dJPl/drwWr5rB62gZoL49kXsGLIcsxjRJIAHblveXN
	 o/ix/It7dzYntooafXeF/pWdN5F+Rtk04j+HFFnD/ujV+ezTkihij6xkIke66RT7iEIGr
	 nSHWAwNehl2pEbAOsqmyAuENlYE8y5jtnGg13zuMNutx31dkgUi9Q2vFH6m3EEG2YWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="f7/s1vmb";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cGG3NO07;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1554D606A321
	for <mfd@lists.linux.dev>; Sun, 27 Dec 2026 01:55:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1554D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f7/s1vmb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cGG3NO07
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR0kYx6426919
	for <mfd@lists.linux.dev>; Sun, 27 Dec 2026 01:55:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=ZGjKb+lqdHe/NxGWFIkW2HaH
	enNGTEIVmbtEIZBn/tk=; b=f7/s1vmboHJhTjGYgdU9BzQNFmmeGdJoTf9XVHho
	VwlEOWr6gHMgsLtSHOVks+pygrbCHpCXsokQ4TU7MMrkQmjufDIQVzkxzpxVUxnx
	N40VOHV/LOeIISU7iAN+oSpJxiWhs1Dd6hOC5o9kNA6Ex6Kzlnj4EzCFUD+r5hlk
	WkLA5zWJZ454yGovGtTZD0VywqvwJee2qe+rrpWGGWWwrauAy8tI8sNZNuXeIQYR
	QM67/nF8BAlvZcxGubvvIdFqkuuvAMzxeXzB0H3Ryx83Yw0iZ+w8GbRnfPPvRdXe
	YJbIdvXP360kDHLKtBI9ndvQk2T05Z5b0tJjobMN4x4czg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt55yhqvm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Sun, 27 Dec 2026 01:55:54 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9531f865af0so816571585a.2
        for <mfd@lists.linux.dev>; Sat, 26 Dec 2026 17:55:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798336554; x=1798941354; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZGjKb+lqdHe/NxGWFIkW2HaHenNGTEIVmbtEIZBn/tk=;
        b=cGG3NO075jVdM4eKYnq1ITgW51cDUZYSCaFD5uGoVVQ3dUd9rThNzuYivwbSZcIEzv
         iS88Nu4zyYf+juPY3yo/ohlt0znHSRpIKSfxemdqtsVDJtaR8V4ekUjpgJfrCK5vNJtl
         ftVnDD0j/17VdqCdJU14ZY0Gxro26+N7J2G3rfH+3qtd+Fmm6LUO0XFIya0Ki6/70W5A
         yBCDVJSz4wwmZLQPk9OD+JahBgRKyGNxwfjrMoYlmOZ0L45pKyLk9FJTGEIOkE9EGqlr
         BCluYWy97fhO+quWcmmZVbtPxwNAQuW5m7bkWpX4pfSPJqg3PXwHAAFssR8LfHkLeQ0d
         W/LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798336554; x=1798941354;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZGjKb+lqdHe/NxGWFIkW2HaHenNGTEIVmbtEIZBn/tk=;
        b=AjYLNQh4itFtOZcBQpOCRV5oBVcJ0arxLKg+GOPf6TjVz+0bFpIL7CkuFCCtyI8+bL
         S3w+H35AY/uYRAJVbx8UbzX5tpNS6XS9PgV+Z8kUdxEMbKuZ4tEJh26mQa9v8PfQ4gQt
         XDpR7TWJwenOcpki6PMkEYRDLD7tMkt/4aLolFAp+9QQpAEsRIzR1ib8BqVjZLCIczDj
         rFLg44AEkGeX2FzLOkhF1HvBWww7hJLJM3GG8og+htGuRooooSWKhM8BSkLBh9Wn6ULD
         sPM5I16kF9Ft1MzIpncOjpBH7YRjXy/bdM5BDbPfZq0CAbjzHBplPTg98mol4R8St66z
         hK2w==
X-Forwarded-Encrypted: i=1; AL+hErEb11LB4wJEWW+ILkNvTfE4rArAftrZ6tA4h3r5WYLhEBz2kgh2tLmIx6+wBnnVrMcHt0U=@lists.linux.dev
X-Gm-Message-State: AB4q+uEV+UO7vgnB/mq4KaeWJMd5xcI2ckcEOHhmIjn0WDUUEiRtalqJ
	hxW/pOEkCELyPMKYdnlyNO39SRUdJN2n349lLNbydZrXVUormgXW4W7SbSENTFzSxVzUs4jP1EV
	8ji2mhtt583P5AzwRxG2S8hSO9WYG/fUw5hkcj6h0anrCEz6xZCDAfDo=
X-Gm-Gg: AZFdTZeDF5jPV4uUi45ArKYuzspLFBZz3Iy9cX712HyrdfWa7OacKDitlz6UaNaVpjt
	yGuqEJie8VPsLhq42GfT9ePCoBBXJ6qDAmy7ue/GJQragqHFw1p0bNxhHMclcEoPJCFN2tMUWYK
	k6GpR3OGs7mx++qX+cWvxcZwWIF28XHRXUOq7SSRAmFoRHckUJ2becYgOpM552C1OhZrCuYMDcZ
	Glzm7yFOjjMlzpO3zcr4Z190SAjfzt73fGVJWtrI1A0N/o2N5dhe0lyiTpWjVV2U/Z8lWdbD3mK
	rcKa+Nh/suV34mxiLQpP/k/E0JeIUBGPToKtfjN1p+QFUbvCNGUCXqg1mFD8adYAo0llNwzVrOo
	bwkQTONuEwXma/gXAOXcWpUtk1E4I5ZfKu/MjszrxtuEveFmsmLUToJePrRZkKqMLamdh+ELcbR
	cSK+xg1siEGTjNi6XTqLtBsPRSjVcoZL4vxyy7jwfcQiIz0vV5dERCcAH2D9VFY2H0qc2IgyYs
X-Received: by 2002:a05:620a:a404:20b0:949:6193:acc5 with SMTP id af79cd13be357-9562b93e360mr1959128485a.74.1798336554140;
        Sat, 26 Dec 2026 17:55:54 -0800 (PST)
X-Received: by 2002:a05:620a:a404:20b0:949:6193:acc5 with SMTP id af79cd13be357-9562b93e360mr1959126485a.74.1798336553618;
        Sat, 26 Dec 2026 17:55:53 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e8d6842sm4395287e87.6.2026.12.26.17.55.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 17:55:52 -0800 (PST)
Date: Sun, 27 Dec 2026 03:55:49 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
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
        devicetree@vger.kernel.org, mfd@lists.linux.dev,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: Re: [PATCH v4 4/6] arm64: dts: qcom: sm8150-hdk: fix FSA4480 address
Message-ID: <zrqlip7em7ey7hv2kt77f2x2hvdcegmsv6whwwa4jcqbxsya2v@qq75llsanjlu>
References: <20261219-sm8150-display-card-v4-0-693ea967f968@oss.qualcomm.com>
 <20261219-sm8150-display-card-v4-4-693ea967f968@oss.qualcomm.com>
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
In-Reply-To: <20261219-sm8150-display-card-v4-4-693ea967f968@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAwNyBTYWx0ZWRfXz6lnzrWBIEG2
 9J4eBmsZwu9R04MXUFfe3gH1mZdGUKO8Lnkfu2LAJ0X/JUg4T71jj2XUW7uUiiYRBPMmmjZZVWt
 mwXimQSdGKvbJI+WOGFJD9HM9qBGtJM=
X-Proofpoint-ORIG-GUID: Tp4n3X9s6W0OL1_q9A6UUm2vEOp0agGJ
X-Proofpoint-GUID: Tp4n3X9s6W0OL1_q9A6UUm2vEOp0agGJ
X-Authority-Analysis: v=2.4 cv=c/Q+0h9l c=1 sm=1 tr=0 ts=6b30702a cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=7xGhp1MdaaFubPLcB6IA:9 a=CjuIK1q_8ugA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAwNyBTYWx0ZWRfX/aVMqEgnALPq
 Ef4b0JcZgoejUmSb40NMqc7dIa4peF4a0EzpgVxTslC5TpQIzlRYsNRGi1+qPnTJYuWB0F/6XvS
 E3Z6ryRRpoyq/6jc7WgRXLxZvhH/YBbL0yDLAueB+C+XIuNnlL0GlpnaNwALMnnJcp9mS2aUasz
 9tko5+J7SE2QAIeWBhtoNEnd4e0R/SgJQ2Nvq/5Eezaj2AQIchotxF+NLZ153/QDX+W1HQmd+qh
 Y0GK+l5Yka2dXKrDuSNKGP+Vrqda/2Gnj4v0H6dfksYBlwmNbtb5FOGQU2T9oSk87j6WC0cvrAl
 LpJ8/pV51Bv0emS2DWCuqPZ6c5rga6FwdsS0GrHa9xmiJtUptki8P7lMd0MP33DQ4ZLcjkqoTXk
 hq1OvxzglQIxOqI27lGqKibJqzYBlSRLHBt1Au+N/zfgd8DVXZulBvaZBf6sjV+ESwAGcLYsepF
 IuKGHH+oKyrCNFmvNig==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 adultscore=0 clxscore=1015 impostorscore=0
 spamscore=0 phishscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270007

On Sat, Dec 19, 2026 at 01:13:00PM +0200, Dmitry Baryshkov wrote:
> The FSA4480 on the SM8150 HDK responds at 0x43 rather than 0x42. With
> the wrong address the mux driver fails to probe, the Type-C controller
> and the DisplayPort controller keep waiting for it and the display
> subsystem never binds.
> 
> Fixes: ba712fd55c7b ("arm64: dts: qcom: sm8150-hdk: enable DisplayPort and USB-C altmode")
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/sm8150-hdk.dts | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 

FWIW:

Cc: stable@vger.kernel.org

-- 
With best wishes
Dmitry
