Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797951215;
	b=E1bpaHa5N1x3zXAJExzSlbKT7d445Yjtk+u8SqyYzGhPoDTwSE9j7KhLEf9IoowyvUub
	 c5e3qXcgfjQ1D6/EvO9rKPnHMwDe8rsXRVkvlXtbLesK/HpC+nNXyLNvLC8N8DuOjVGTJ
	 EsK7CyLxHD25PSRAKtRHlev7+BZuHXOnEm9S/IUHByWEH3eIdCNGIvshBS4GI1o6lvOcV
	 T+YElfkkbx5sVNbjjl8WQjSLPZmGHmzGHGvzbS6K4gvuzdyMHxXm6D9cPCrfGq9chUWvw
	 7l3zMTAxpz2eHtY7xIR5189n4IUfLxf7pRBGXgeu9RxmTI1t6miLOPbEcfvy2kx5I2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951215;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tuvlMJs6APm6eJWNh6dqYduwHHku7MR9K63QZGqdbnA=;
	b=N2mIUb+mTsJuUHu0ZXSqt7r4f6df0pkR0Y8gaAdLUkoCq9MrDhd3eznG9XZJdqg9UDZR
	 mKOq+2pmxNgoL07AEAj0khroHdKfxyJPwtTj3TQ0gMWfca23Qg+vmO5zpwd+NGJ+hXon4
	 F+piIOJDORbBaEcMJ2vV12EeFzw2zetuCAtL0U3jOhM08tEBtV33Dt+UVhNeFj7wfl2Vc
	 QhGyrgfWHxv6QEwWRU2Uans+ib8GsNbRupDgqCmyje4wehBEx7Da+r1VBtyxkfLniKuBz
	 a758ngr8enU8+wQZNX3LlqyxDoYCiA29RVA3c95Iv/ZNIAShBalM11f4sE/RTVG1DEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T50sZ8qK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MjgCO9AJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48E3A606A334
	for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 14:53:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48E3A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T50sZ8qK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MjgCO9AJ
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELX3p465050
	for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 14:53:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=tuvlMJs6APm6eJWNh6dqYduw
	HHku7MR9K63QZGqdbnA=; b=T50sZ8qK3ICdv2NttM3vSp4CpNFvvJszV8lEI6e5
	DitHt1F1bDN38LC/+iNDufkMaoWA6PpRDbLEP1QxGrvDMkyapQdHXfdCJLpQf2Sy
	c/AxwFhZNoeG0Qlly0o9/nlFkkGUWCZXIv4b6xJVbdO2yQ5+ccOr2SA2y5JQvg7D
	rgEVWIhYncyPCfjyoM7gAn6OusgEf1FFvg1uy/1osdAxHfBHgQkNS5AkFpB4ceOD
	gMZxwNbI7Abqaj88pyLKxIvk0+l6zWrZdKkRo4T9NrcIBW0waw5+c9eeLghBhYje
	KX0nSbE+cRiuFxsEurgJ2GwznyZ9QkxS/FdVhxE5dd0lBg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqm1thn7d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 14:53:34 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b075c37d7so184196085a.2
        for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 06:53:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797951213; x=1798556013; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tuvlMJs6APm6eJWNh6dqYduwHHku7MR9K63QZGqdbnA=;
        b=MjgCO9AJ7ctrghHdobvNkGH2T0+1WHOODS56BBKYDQfAO6KQRqp4UxHPgzYO8Q+Y0m
         +mEjiSf4Ay6L7hV4rwHlMasm6Cfshe/4mtNREYffhEI468vfenaZShSEvv8P8EIOWeiX
         Vq58gGV3vYYcoHDd8RMW0XjbbFcbQ5A+JUlM24M/ScpeSYsYy8boYfpCYxhaDwa6pSAg
         kJiE7LROB5XW/LFdPewPkpNYOuvaGlpDrXxMOcIZOFbyB30T0kNvZtKp03ADdY5jyuWk
         ekUZpCNauvUgtAwihrdicMEfnXWWk62WFyfbdMznoXEhWwQbIWYw1ksMZSOulaM/JpcS
         Mg7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797951213; x=1798556013;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tuvlMJs6APm6eJWNh6dqYduwHHku7MR9K63QZGqdbnA=;
        b=H+CGjlarjvodta30UJ79b7albus7PlNd1/OdlgadQQCH3TC/IS40SfJ9ugk4w7GSUI
         BW0F8LtOjGLj92ayM5aiqM17TpFnTLSMXBjvPAL/bmKenKALdGdw10JjVj01zBauydM5
         r/YhwsyzvCv3LadDgh+3LD1ya3qVuemurym5JkEkw0Vpl8KAqAkpj63Ux+ZShkcmabhl
         t9+wOgwsGnmT/MK3OxY7h6CjCzoC8aosRuql25F0YLIfVWSK6DGvSVthqRgZXvtbrPxY
         DQ4k1AuCEHrSLGQN5Ie3LwrPeIvU1qg9koYW48KLilPeed1AACcH0b2MO4itFaRyKO2O
         PZmw==
X-Forwarded-Encrypted: i=1; AL+hErGPhzlm5/TBYGzYRMxAaFs+XonUeucu316Dzf39k9b0EDSQI/fONaLfnD5VR1Lq1c4Hj/8=@lists.linux.dev
X-Gm-Message-State: AB4q+uFIL/OENM4SMrixOJcjD9nfuy0eSd4RB0fsOxeC/mvxSImqvpof
	TFn30hmiWnlufsUJY9oek6ijXW7abMkHuia4jfjqpobuJq6tw65Fx5ZNbc98jLtedk6HAiuRuoe
	OXqcHcRk9+BJxMDWwH859aiIgjrQgesEyLSLQggTS2aI7OHTtkht5vek=
X-Gm-Gg: AZFdTZeLCevOqwZcvNufuBr1pumulURwEmx5eWe9DUyuZqt/GbZO6rB82Y/5Qjj43fl
	4nAnlEK5a9d7cjEN6xcGxD7PJFUb39wSc9Mu8sa+yxP8RmMsUDnmkTvXT6zylGwkC4jSNybbG7U
	g0uFt+nfn4uTJAB54TF9VZMFQupC5ngrDPu5R4xMlZYa+n41ocIO5e2ucG+Zw2sb4RLsvVtWO0y
	+jg/CtijKajq1BSYjX5Z1bJn4fFQ/L84G49IfgRnoSkdCU9AlrVKBBLB85IeU4DMD/GAdTeksZV
	L3C7P3jxrFEIRh6usy2nWVJ0Rf6EG+sS7YYwwDyowPBkGlfWWW9YxxA0o/UKnAnWUZocnaurC0/
	MaosKhAoXARWIm7+3Bo0FBxZCgiZcQc6m6W+jI+wUr0/p5wr9g5udVkPUdWasGu78lVyzIwGttr
	W3oXmgzxJikQRqCOHLNU7MwGxAtatb5wAvQX8CjzcogS0RMXsFsnrkx4MogY1JsMPvVRyXBVU4
X-Received: by 2002:a05:620a:400f:b0:94a:7a0f:e844 with SMTP id af79cd13be357-9562926436amr356089285a.1.1797951213585;
        Tue, 22 Dec 2026 06:53:33 -0800 (PST)
X-Received: by 2002:a05:620a:400f:b0:94a:7a0f:e844 with SMTP id af79cd13be357-9562926436amr356084885a.1.1797951213087;
        Tue, 22 Dec 2026 06:53:33 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27baf0sm26247811fa.16.2026.12.22.06.53.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:53:31 -0800 (PST)
Date: Tue, 22 Dec 2026 16:53:30 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Luca Weiss <luca.weiss@fairphone.com>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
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
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 7/8] arm64: dts: qcom: qcm6490-fairphone-fp5: Add
 Pixelworks PX8618 bridge
Message-ID: <hjn2pom3t2vw2tz54y5tdu7bozft7ixfrsaiqtibwbi3v2qjus@pbynwr3j2xco>
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
 <20261222-px8618-v2-7-5b8052d07339@fairphone.com>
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
In-Reply-To: <20261222-px8618-v2-7-5b8052d07339@fairphone.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0MyBTYWx0ZWRfX9I+24a5kIvoS
 YbNvxSJbQikmS9ihpD5sZwYJwawe3kun4tkgETZs+08m5m36bVuLkERXM3p/16r0MZAAT9MYUnk
 gEZe5c1y0AQMCH0NNe1qjnOq3yS6gXA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0MyBTYWx0ZWRfX3DEfm02JJ1rX
 8rzYbcbV8YPOiYRmydvkLP4fc5qjbzlVD2Vy88WYGcTFd1QkYeCP/SeDset665Y17jKZNFpiQz1
 81uoRbNt0Q23xrLgx0/Yu/hFtLh1tjndcw9w99pz3GC7+Oap+3ug58eWjhqfmLBeLS2sLmQC1l2
 ExrMwUwZKBiF8jqxT1sh/OfzwDBXkeESVgnHBi8PURGCp/k50wbbTg1sR1b2ty/5oFYzx+3jQO0
 14Z53VMuYNanjHs40LbRiUU/2ly6q7NzMP1Kvo6z+696Hy3T9MeyVvZ7K/SzmiYC1ICSA4OEMsI
 U250yvAJKSAA5Dw7BkIaL51EvagBQ1oClm3EYseNMR0ezFqPYBgwvT1ZxEV4fh6Arfn998dQupx
 TUsqMW4B4qa0TDkpFWIc2bgb1iPwxQmOXWtg9J44NKFa95WdaX4E63m1ruCm2oqVACt+pwPlnPp
 hw46xZgeHg+f0KAFJYw==
X-Authority-Analysis: v=2.4 cv=FpuQbGrq c=1 sm=1 tr=0 ts=6b2a8eee cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=6H0WHjuAAAAA:8
 a=EUspDBNiAAAA:8 a=09Yf6ZCghIuzbm9d4P8A:9 a=CjuIK1q_8ugA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-GUID: Q__kX_1mi_AzPLVH8jTl_mdwqjlgjR0c
X-Proofpoint-ORIG-GUID: Q__kX_1mi_AzPLVH8jTl_mdwqjlgjR0c
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 adultscore=0 malwarescore=0
 spamscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220043

On Tue, Dec 22, 2026 at 03:32:22PM +0100, Luca Weiss wrote:
> Add the required regulator-fixed node, enable the PMK8350 clkdiv clock
> and hook up the Pixelworks PX8618 bridge, which sits between the SoC
> and the display panel.
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---
>  arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts | 103 ++++++++++++++++++++-
>  1 file changed, 100 insertions(+), 3 deletions(-)

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


-- 
With best wishes
Dmitry
