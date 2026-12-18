Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797563586;
	b=h80UHnPfG8L0j0ycb1WK5kcZvjdcEbMEXeZpI2iUTS7pPZtPdz4M+N61w9AzbR4n85lr
	 VBrJK3BWymfKLjtZDTmw2x+hFo6+kWPTkC7aX3bWi6bXzKtjOqLDpA/bTIxuXUQr+6wGe
	 dfEDV+GYkEWefFp9SjIT9d3g3TnuZ8swY8w17jJryQcoZ4SoRZGEhpAwz06SI24y4BdyL
	 +sMwsZOrGrPqj7ssmn34WBkby4kQp/0wsLJZdjlz3kg5aDvmFCvfxceWdJR8xWFPLvgfg
	 lIF85WWE/s6nej3hLGIf1ihcvmJtUtWd2ZnCN8UPfHX58C21A2WYnWaHA8wmP0tPg+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797563586;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0dRs0di3tCfETKBIb2J6cFUoaWB3QRhcYHtdL7z+sGs=;
	b=GmiHsUXgX/spV6fL4PamVxlisPQT2LQmcRfr2uwku5KgFN1Kgk2Jq7JO18Cmo8rlYoqw
	 EKEzOnfgiPlCBOqek5Dzx9pdQZAMlY6D1Nq87XvA1Rab5qo/CuFY6QEkIAme7P0LkTeHR
	 R+cwG/vegCVpKzJjoGKzoKqaL/vAftZqawhiWRMXQ7zmb6MPeA/DHG1luI63es/WyTHo1
	 36I6L6SXsfoqOtENINPAPLlhSBniQvkYk7CNyev/bSJbvMl4FMPtJc0LVw7e4cWeih+Df
	 jVn2Frl90X8OvOgioDqi0k4rHPxkr+wL6ASJ6nLkRbYvW+KGx5WcVkCElydAqA7mNeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hZlzRiGt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j4d+w9yz;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF6ED606A31D
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 03:13:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF6ED606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hZlzRiGt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j4d+w9yz
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHNuIhB813278
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 03:13:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=0dRs0di3tCfETKBIb2J6cFUo
	aWB3QRhcYHtdL7z+sGs=; b=hZlzRiGtKb0RermkZu50v6kmXXFCkkEA1ZCzxyAl
	phEKXXkCAerBrZxI49bxi6DbZh+yg568O9f3AgmifA7IJgA7SUI4mX+hVYKR8m3A
	BNrfEea1eOWxsMbfwRXrhipxjoZieaf2DFZGhfIUHpa+Vxa7LMjk1AsGbmV5IF4a
	L5S3Cj84h7xT/SBOPackDcWYA2esqpj8rYwH6OPYLlG+zt3sSNB0CLWnVJ3YtwHu
	FuRfhMgUUqXvZvDSmaczlGUljAZ9wfd7WJflGsV3A2b1nqexLVBVFQAjg7uIsD3A
	jkb242unP+GU2i27NmjB3xPZRxEPadM/RLE/cmGrTJNk1Q==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmhq6av5h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 03:13:04 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921161ab1a2so5772896d6.0
        for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 19:13:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797563584; x=1798168384; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0dRs0di3tCfETKBIb2J6cFUoaWB3QRhcYHtdL7z+sGs=;
        b=j4d+w9yzJ0G88K40SQp5DV/1LkPJ8ZLQVuXZfl0QdCkyJeLInwNZ0T86mhD0ib4WRI
         y5vFU2qDymg8FttBORu4VbFKqRx+ZPNeERKQWnAlMXfWeAcJzskjpMK/NVpQkiKwZ0yg
         sp0QIt54Hz3m2KJ8C9VK4FeoEzJEvWbNFB7kg/WMcnWSkkGnR9Vj59LMgPS9wS/mwbVe
         pIqD98eUGep4dEj3mxMhLGNYbEJ0R6wdo4rnKNT1i7A3yPoIUEOLrJbguFUk5NU/pP8X
         t+ZxzZDPFgX4mtA6V800nrIxY3nkiiUikOYMZwTZUSXThdvuZwJz5s04f0J6yXfQNduM
         I9eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797563584; x=1798168384;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0dRs0di3tCfETKBIb2J6cFUoaWB3QRhcYHtdL7z+sGs=;
        b=Ke0QEcntfY/vWJT6RCs+qmjShCFln886q5fsZRC9mGIosrSaeq6/gavscNNcLNH30T
         2Pp9h0PeZ4xRWnzgl2trs3nQqd6LvhsY8wm5H7xcF4tJWwbGSwG41yUaxJDpiml9ar4g
         9HcjqIA+/ViQrC6s0m16L3W0fHmXrmQIiAOvJbWhIFhFBkRqL5MvNEki6SN/nu7t8R38
         GGL7zGURgvbvL5T7NgRHLDVxIZ6fG3tZx779REwXUTXLmYS4nI6jhYTr7hBneYtQg1nv
         ZEs/uqtdKAngp7GyfM3va1+AO0Bvx9rIohLSDa/btnjdUkWyEKpIjrauEdQmWD++l957
         mcHg==
X-Forwarded-Encrypted: i=1; AL+hErE+VcYj2gWDm1lnJ1s0MTJtFDd9n3jeKVUwa+1b67FB2Sk/rqMOjDRLG1YFPC0nreayd8c=@lists.linux.dev
X-Gm-Message-State: AB4q+uHvK71V+a2kM9SgF5XtEtzvfF6LiuoS2t/HnKp3qAmD+SImlz8E
	Njh3D5RD8DlCozcNe/Q4OpKTAE2ro+GlgYxvZ8G2aumYrTkYFxENRtcgx1sv5nJ5IKtZG+DZp5l
	B14PqEXoysSoBuf9dta/esKe26ajE3loydlMljyaR7j/JDZcFCS2i/Z0=
X-Gm-Gg: AZFdTZdK28djezuUn726ZZg1VTBDs/orFTn05T73Nin4Gt5kT1CUdlwsONk41X7upFj
	JlkKIXarjPFDld1+4eD/QxSClJusVREx3p5PIv4Ba1M/B4Vtc7SNIekk1gXq0wY0t3Tg3Zoosej
	CyVY1ne/T1svl0z7+LX7HEDNYJj9mbK2lyTO4s7GGI7YdGPMwV9NV0ss+nqzjTEPQ5ee2so1Lyk
	HJOTkzW/Hj0txwUJpxqH1S65FNJUAwbVAZglCyJFwhtlEVjH9DDnJVTzIarawpFPu8LN6NkfKBI
	5EYBsYeFskqDkpzLgdknRqvus71njg+YxdT0faoMm5+Y03FAmSTsuX2cca8PAxVl0cUKUIPvQEp
	QILCkymB/hKNKr3sQjE4Pa3A0F/0LwEbLuOlVB7Lj/W4ZIy+HS+cUXHfASboVVxC+jAvbOwGM3R
	QOSFrgvVS8LTUSM8de/OszoiuWB8FdvAuym+HfCF3iQ+PVQ3bXhHff8C85Zmb/10ozb5c3d8Eo
X-Received: by 2002:a05:6214:76a:b0:923:d391:e113 with SMTP id 6a1803df08f44-924535db3bdmr74106836d6.26.1797563584090;
        Thu, 17 Dec 2026 19:13:04 -0800 (PST)
X-Received: by 2002:a05:6214:76a:b0:923:d391:e113 with SMTP id 6a1803df08f44-924535db3bdmr74106276d6.26.1797563583495;
        Thu, 17 Dec 2026 19:13:03 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54d8b541dsm1418643e87.71.2026.12.17.19.13.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:13:01 -0800 (PST)
Date: Fri, 18 Dec 2026 05:12:59 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
        Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
        Kiran Gunda <quic_kgunda@quicinc.com>,
        Subbaraman Narayanamurthy <quic_subbaram@quicinc.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev
Subject: Re: [PATCH v3 2/7] regulator: qcom-lcdb: limit short-circuit
 restarts to ten per second
Message-ID: <w6aipi2y6uyyzkzv6dpzcqxkzypzren6kjn6vnsrfwiniah6pj@zmleuauhcgjx>
References: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
 <20261217-sm8150-display-card-v3-2-19c16f1f2afe@oss.qualcomm.com>
 <e20b1fcc-5ad3-488e-a1d0-0db0a8034130@sirena.org.uk>
 <4hfjpprl4k632op5y3lr2qoykkqdyialfcg5qq4dqh26xdz4is@u5wllvvcqw2v>
 <aySi-B5VE4TuSU1M@umbar.lan>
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
In-Reply-To: <aySi-B5VE4TuSU1M@umbar.lan>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxMiBTYWx0ZWRfX8HyBpvs1bHYm
 js4/SPTSO+B0lUy+rppaeq19r+XHCmcg+5Zza1Q/1IOlURpG59opa+5xcmw6eskRh8DP5zRHAqf
 DSRqfkEobV0yMdomyY08GJXOFfW2VSXA85sgZtlfTq3st/z2/5rTRCJtZSf5T8cKcSZPP/i4nHc
 aCxMQ8k2fAVCp0UbD1QzixPS56X4/3btwMsBy3v20/dZwsCNie+Xcz7sP2mGWxEzBLD2/X+Tpxw
 1ZCoPBrwl46oarEUMIevUk0oEUysQmOcafl6O+sh67MDbD62HCMG8ThvKbYkb7sXzYBQrxITYo4
 bCp3v5OLuDV/x/zwwrYP9PJNkalIP+a9jPTPM4NJm5MQU3u8AIB5SN7VcDHMKk7mSMfJ2ASbBIW
 FoeCJG4/gMODMhdHkoZ2NOu2ComG88iUobjZ8erjSAgrDp6NiBckKjdSjRjwayxoKriYMPK46Vz
 hXzeEBKUMaQoe5hongw==
X-Authority-Analysis: v=2.4 cv=fK+sTpae c=1 sm=1 tr=0 ts=6b24a4c0 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=WaJMy8BZJBJIDuFmuO0A:9
 a=CjuIK1q_8ugA:10 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxMiBTYWx0ZWRfXzImOjJdkrjpk
 3xDy5YkH7eqnmyeTN/uRx+Uq50NSRihmUy0p+FKnCASwYzss3yGKIEE2+T60hgzj2pwQ+DQYKTc
 gIq3tgWyqdmMXV1kc6uhyeFMpX2lTwA=
X-Proofpoint-ORIG-GUID: TT_KUfhA89AyhDzkCxbXCuw-QEllvh8h
X-Proofpoint-GUID: TT_KUfhA89AyhDzkCxbXCuw-QEllvh8h
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_07,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 suspectscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180012

On Fri, Dec 18, 2026 at 05:05:33AM +0200, Dmitry Baryshkov wrote:
> On Fri, Dec 18, 2026 at 05:03:53AM +0200, Dmitry Baryshkov wrote:
> > On Thu, Dec 17, 2026 at 12:51:39PM +0000, Mark Brown wrote:
> > > On Thu, Dec 17, 2026 at 12:08:58PM +0200, Dmitry Baryshkov wrote:
> > > > The short-circuit handler is meant to restart the module up to ten
> > > > times within a second and keep the outputs off after that. However the
> > > > window start is moved to the time of every fault, so the handler only
> > > > looks at the gap since the previous fault: occasional faults coming
> > > > less than a second apart, e.g. one every 0.8s, never reset the counter
> > > > and eventually turn the outputs off for good. On top of that the limit
> > > > is checked with a '>' before the counter is incremented, allowing
> > > > eleven restarts.
> > > > 
> > > > Start the window at the first fault only and stop at ten restarts.
> > > 
> > > This looks like a random fix that's mixed in with this series for some
> > > reason, is there a dependency I'm missing?
> > 
> > Sorry for the confusion. The LCDB is used by this panel and it was a
> > part of the series. You merged the version from v2, but later I checked
> > the Sashiko comment and implemented the fix. I have been testing it with
> > this panel, so for me it was easier to post it as a part of the series.
> > If you prefer, I can send it separately.
> 
> And FWIW note that Sashiko has flagged an issue in the fixup, so I'd
> need to send another iteration.

... Or not

-- 
With best wishes
Dmitry
