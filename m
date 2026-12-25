Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798222677;
	b=Br6sGZQ0GNdDIegeXBan4WvYJeHK3LcZJDmJqtOHH2SERSwBQmxykzToyBdDngfMqHfF
	 yqh2B65eABsXUZ1zj7viLL53R4CsGqlDqGZy8CJzfZifMvWHBe+Rd+Wo8u9WRvAYQDvmQ
	 17ft8S/oihQcwneDULebH+Twmsk6fxOdtV/adwq3dyLYV3jC93gTzp79xuiubjqKC95mg
	 dyRNOWQlghzXZXFa3JMwB4+82Jpu4hfdoV2PsajfTG/CzAcZIRTG9zW4MSPV9kCWfn3VT
	 XHO1kG96YYWyc0aBwU2ekUEkW8Fkq3FxdVozXoEKlIU1Qtw4Po/vtgmeJ9AYyY1JDNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798222677;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ibGUq7MGpMtF7CYpm+tlt7FgvrizsWQrS+6b8Mti7Ps=;
	b=s0/d2LwsZ9u8mmwD7VzO6DBMrviSdq02zmHnKeaqgHmBbLOaqaoTzC59sDNCe+h9+/W2
	 EfsSFHFAXjWyklNKxP6h24RTnqEJoUOynCefNWGBCeyF5OaEqVwULppJhGgxqz30WlvHm
	 u8+mV0rUcDGhWw2ckRH74L5hGhRfrDo6a8+dgyL514FWz0wMPmBhqYc8+fb/j7HUQ6WeS
	 gE6rzx1gefBILaeUPonp7X92kcIGoCF3YikycGR1jBsMxX2q0qsJmWUjOEd9TPdwP+6Lp
	 kwlal4+gJ7pxwCtf0KLpvJPzu5/pNwYFWRwLpZOaXnQ55tWxIsdm0mWiA4bqVNN6Ahw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Swxv6dkA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TylK6wR6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C24CF606A320
	for <mfd@lists.linux.dev>; Fri, 25 Dec 2026 18:17:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C24CF606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Swxv6dkA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TylK6wR6
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPG1BQ91040613
	for <mfd@lists.linux.dev>; Fri, 25 Dec 2026 18:17:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=ibGUq7MGpMtF7CYpm+tlt7Fg
	vrizsWQrS+6b8Mti7Ps=; b=Swxv6dkAF3nwDd2MMIahxYpm57JLa2Ziz+cnsxhu
	b6yIY6Q0BqOYw/LHh17vydhYzung3PUvv3gqKdsUdbZmXKfDD395C5pUb7Gjg72c
	2QVg+mBY0mMSL2VXOXYWcyBqdUvI+IM7p3VF18z4pIRtu3JPtNemcYhDDp08+hal
	vv8+Dtif2R6ZHLhVWP5KoWuLBrJgMTrIomzIp7iYB/y41g4YL8pf2ha6/yW3LsCl
	arcMyfP4pu8h3Aq9vv1gbg+aA3SXXLl0cDIM62S7HAJpagmOM8XDlJkwEHeEZm5g
	aV95mGrUWjPodYT71l06I2QZIbWGlGI87GbhanzpDnyX2A==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js278bt57-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Fri, 25 Dec 2026 18:17:55 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94c91069873so702169585a.2
        for <mfd@lists.linux.dev>; Fri, 25 Dec 2026 10:17:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798222675; x=1798827475; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ibGUq7MGpMtF7CYpm+tlt7FgvrizsWQrS+6b8Mti7Ps=;
        b=TylK6wR6/4UHsALXae7FF/+NkVFSRnOQl3dfBwhAnZ4sfD5J80cobQAhmfQUiYoWlt
         XvfgvLB7aoOJEcadHe88v5HtgQYSPs/QYgkAU2DmFJgB8m3nhXPQbHudnGTRMrVOAmVP
         8CtxDVaQZYuiVwrErMY55XwjcrF5e9wmjckLgba3el8ZTCPmKmXg4IrGRaPF3WwLsEqH
         /p2LPXcsFInlajATSoVIVStWN+d/AT/qJhsQWS8IJl0wDeaYBQAQwr8HVUYNuL0c7Itp
         TCwEBjiZ78ayWhHp66MAEJ30Z7/YGUrEDcbEO4wQZzILiCfq6FPD8YPeO5IBGw4PoXfS
         CZDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798222675; x=1798827475;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ibGUq7MGpMtF7CYpm+tlt7FgvrizsWQrS+6b8Mti7Ps=;
        b=oXoAWIF8uvqPyKrDx1/f3OFbJfarWGwXpN0Dxd3rsrw/hM/sDEfx6mLLfpiAHrZTtJ
         DTGNah5U3ko9m3P0mHz5d3XWK+dkkhBAbx3k2mbE9jFeCE7xCwO5AkTxRW0Lo6k8aVFf
         ftHCqc+PpVFampBJv1TrOk0hmgRdGS3aGveXJLxWX2+8D0E4AD1zhqjiDhDo/mCWXk1n
         DW6dQOJrmtAvPkg7/g3WazbquELhsO6c1W6rZGOHRNaLpc1JG9e6HKivzRtMUhSlyqcq
         EBV0OK+GvrbvYtGqyddZsB0PsWan6aqXnlkQQ7IYK7+vX6adr7BfAmxAp4CwfibAlXI0
         UOYQ==
X-Forwarded-Encrypted: i=1; AL+hErEcl0LvOQ1GxcvHj181KCHNk34EvGykN78wWuR7YUZ+w2CFq+cC5+KVzKgnBxcbZcRKX9w=@lists.linux.dev
X-Gm-Message-State: AB4q+uF2BzVT/e3AdL3jmercrkZQkZJk+7JXkzgmZvhnNBZT5XJvl2UH
	FNX5FXx/Qp09e8MU9NQrMkB0cxsnGgX3MUcP9dnKk6+l2wWdHHzqQNsYIDignIy0ANyg1zzsX1f
	DDSS4EPjLjbQh4AVg9hvfPFNGWe4i4JIh52fYRWuocZpJpX6tiktquAI=
X-Gm-Gg: AZFdTZehoixN+FnzOF52sjIM+Ku7l52LjD1j0hZbreNpwv98C7dwQTjFnLw9S1ndhIf
	RRUgccguG+xb+MQDMX2zomkUZ38Pk/o7Jfsadd6dOel9w3IGH1jdVQgwX68kvnO8gQiLno52miL
	iUHb1NVr9wo3OIGLz7bxxjNHQ2dBQciYKRNR1l60JWSa9H0KdKn3RvtkKqqVyOS1uJHZWT7YFLH
	pXM3EoFe98i/cfFZ+h+AZ3dS4foc8k+UOUWkbWYUXXUyXmkfPIqKUVcdZZ4W0c5ZKucquichmhF
	Rfa/wIhRNqQhQN3RnbFnHS7TM37hEomDVv1YM5ZCT+dVZRbn9YKgRTIjMzmkMo8QhdoRp2vRVRD
	ZeUobtcTQ07KJYMNtDFLRExxJ4oBjRkCixAEwVN9QdWVAqjj1FSJjI+IuTpqt9dC5tBHJO8PGXp
	KfgFQ+8+qQmtnlTgUult9WXPpeNkU4rizlTXlLLrN5vDsEedUzNkbP9dBz7ya3kBGH3DrGBTfO
X-Received: by 2002:a05:620a:430b:b0:94e:54ca:2d4d with SMTP id af79cd13be357-9562d36e0b7mr1790301085a.76.1798222675076;
        Fri, 25 Dec 2026 10:17:55 -0800 (PST)
X-Received: by 2002:a05:620a:430b:b0:94e:54ca:2d4d with SMTP id af79cd13be357-9562d36e0b7mr1790299385a.76.1798222674680;
        Fri, 25 Dec 2026 10:17:54 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27baf0sm46779461fa.16.2026.12.25.10.17.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 10:17:52 -0800 (PST)
Date: Fri, 25 Dec 2026 20:17:50 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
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
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
Subject: Re: [PATCH v16 58/70] arm64: dts: qcom: apq8096sg-db820c: raise the
 GPU rail limit
Message-ID: <4lut2jhxecojshrkaxqzwpgzvwsdvapz5k2hetikxl5l3rn5ly@uhnwpw7iqsla>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-58-34de6f321794@oss.qualcomm.com>
 <fdd3ef68-18ec-474c-a907-0040c42f054a@oss.qualcomm.com>
 <09265fe8-21ff-42b5-94c6-bf0e001d1a5a@oss.qualcomm.com>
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
In-Reply-To: <09265fe8-21ff-42b5-94c6-bf0e001d1a5a@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA3MiBTYWx0ZWRfXzFqpy01U1TwM
 fBnx9B+x0CdyywFfhcZLKfyDQQpdwc7w5GvFRKKpkeS2dI/zZeooO5NhZEDwQZtIHaoUJWDww7L
 abLVWH9NP7m7D7LsCM9sG1FP3fbRuXToIGk7d2tcw1L1o/zIBFS/hCkpmR8Hhk24lOCWnjARDN4
 00SffbOrCcLmZhdjA2A6FZQLObs7XVVyT7bsE2WXPJHCqpc9foALmNRpyrBtuNpvXrstJnOk2Gc
 oDSr09GroFYYPRIyWnwkHGaMwREuaUrtVZZdfe6tZ1KWBwTouY/tfcB+3Kb2C2vUK+toiCog86i
 bPmHeoyeGJEhsk8QxoIz/frQLLhGez6Esc0i8ACnY/MTDYoUyqQnP+4DXZvq4AdalA4NkRoTnqG
 MgxndLfl3Zf6/6k/rDVywEW7HAbr6G1iGeO3CX3NncJprkNcy7hY66rbW0Lbmc/CcG3+a0c2n5H
 ubu6fWCABAgCC7POgSA==
X-Authority-Analysis: v=2.4 cv=FP6OVOos c=1 sm=1 tr=0 ts=6b2eb353 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=JtnVyXTW4uUqAZC1aK8A:9 a=CjuIK1q_8ugA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA3MiBTYWx0ZWRfX/InqOG9NsNA3
 UJVnYlD9JPlpbWBMWqo1sHrIWONwHYLiSEy1/y5nsqngKX9RomKU1qPoGlY9fWLOIIePjT/DyiC
 4BKWLnfe46dZm3P61aOtmjtveIhlQk0=
X-Proofpoint-ORIG-GUID: VW6QfSIEuInJ1NjyUyeoDGfaWyoTHCXE
X-Proofpoint-GUID: VW6QfSIEuInJ1NjyUyeoDGfaWyoTHCXE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 bulkscore=0 adultscore=0
 suspectscore=0 impostorscore=0 phishscore=0 malwarescore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250072

On Mon, Dec 21, 2026 at 10:21:54AM +0100, Konrad Dybcio wrote:
> On 12/21/26 10:21 AM, Konrad Dybcio wrote:
> > On 12/19/26 12:12 AM, Dmitry Baryshkov via B4 Relay wrote:
> >> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> >>
> >> The SG variant inherits the 1015 mV VDD_GFX limit of the APQ8096 board,
> >> but the MSM8996 Pro GPU is characterized up to 1065 mV for its 652.8 MHz
> >> corner, the limit the vendor DT uses for that SoC. Once the GFX CPR
> >> scales the rail, the top corner can ask for more than the regulator
> >> allows.
> >>
> >> Raise the limit to 1065 mV, as the Xiaomi MSM8996 Pro boards already do.
> >>
> >> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> >> ---
> > 
> > This belongs in pro.dtsi instead
> 
> Oh hmm this is a spmi regulator.. perhaps we should just create
> msm8996-pm8996.dtsi like with glymur..

Or like msm8916-pm8916.

-- 
With best wishes
Dmitry
