Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502073;
	b=O2pv/mXve6Qvw0AqXPPYz8ubr/ebgiFPImq9Eaov3Tqld6s/eUtmQI94w1uqjGjn8HR+
	 sN9VfHv6R+H2tWHM0YuSdlowUJrM1NnwtWcO1z5FEPGbgKOhE9GDXOUH4NLlJJw2/HuQF
	 W0+2kKgKQFn9mbXRszBSnUHCbnkVzVsqQ968nsSFWaUXO818zBOjLpQ1lKraHFuQhQijS
	 LfSU1oNcEpo7c0VD8lxM0zXVFsnjstH2GWTXAVtM+48cdIE2lSLG3GdWexiiBRT3ejUpr
	 BKkK/c4KQt9lqfoBcqEXXPjASfIvZ+kzjTZCVrWGDAP/liUGSWaNTRx9ZQHTFrzMo7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502073;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zP6jpxqVkqN5ENUEavkfyC2loqF06d56JslS2gcK6lI=;
	b=RX8hXAswAAcWBWGVpCL7O1fYPmJSNwfwjKrJKtJvjsYsqt+Q01dikYFGbTjVOpJu3d9m
	 X+2LLkL2zfqCrENK/DQzN9G+w9b6flJqauih7FLjOPmEoi1IHu1FITT5TfHnZJEZXb0wE
	 C3OvPHURuE/gUOPXsbcAG7DqsLuuAtsGQ0YgkZGwKpULEiEBLGVaw+g6zOVLJubXwvtmv
	 EFEij0T91gfVtESE2RH/waAgMpTs5w5H1kAYl6eQCjNjOocRnDtEy/3Ub0d3C+oCeiUff
	 Blg6NdGVBchx0y0Hcve5xbEVmNnM2Lx16ozrw7nCKq95aASa3J4YTyeAmAFWAs/UANw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cj9Uv6xc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YO3ln+iu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0470606A329
	for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 10:07:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0470606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cj9Uv6xc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YO3ln+iu
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH9iRDQ3859801
	for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 10:07:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=zP6jpxqVkqN5ENUEavkfyC2l
	oqF06d56JslS2gcK6lI=; b=cj9Uv6xcP7q9QFuIYCEp7rek9Sl+Br0ozOfda8Su
	KDxJ6o9ijbd8+5DM+WSMauaEmfolxqGz4flkdoE/cTFuA4aldmeqJKvXcmTBSJJ/
	i136yD84aZ5eFMON+dPrKkIHsWhgP0vuU9bzr7qY5cMaJHHUZBR5AMBkRNclmDtT
	upx2hobmoiM3jynQCAl2yIct5FIl7J/89Er1WZkN5IHFAKm8k4wMo51wG+a1I656
	LRyv+Sh5DY7P0sYTK7MvVFt4/1ALPA4YXjeAc6dE2n9KzNsZFoiWkimAwq1N8shf
	idx+L+TIIwuzPmKaYssCSyVsGtNcJIn4OMn/ixN1MnUG9g==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdce83v0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 10:07:51 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9495dd0f07eso137675685a.0
        for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 02:07:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797502071; x=1798106871; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zP6jpxqVkqN5ENUEavkfyC2loqF06d56JslS2gcK6lI=;
        b=YO3ln+iu6lhT91sHHEnZwZgrRDX/6PSM1GZTejh0oAnqdzb2ZgS7wnduzRlCu2NMyQ
         PdymwrTRI+2URujHiaoduxPING/HIbYMQcYCo/SZtWXSOFHuqA7NcxfAXOonU7YxRpC8
         C1wkk3Wz93UkExjaJX/iJePymGXt1s6rBXiRc67A24T4fbNOcLmnxrNEuz8E6MdRvcVT
         JtVMNZ9Zk587wEQ4FoFMhRTSgMxix42ZlElAKC+hcywsXkEwGbE/z7LLPEOudBORQGYz
         B5qRG+iRY2QlXte8LbEJH3XO+ptrmt2qQ3b7sPudrWbw+L0kx6J18Cb3ol8+ZnFegyHx
         9xPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502071; x=1798106871;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zP6jpxqVkqN5ENUEavkfyC2loqF06d56JslS2gcK6lI=;
        b=Qob4Qv8urmMZKpjOJZBvWbISfO2oVoU9BLzFCaVo8tspa7AyQkmVRAR9yCVD5XhqlF
         3rzHFpsAbhjGT9l+OyQN/SzE9wMiKBSBVCVTZsFNr3zgb3Oneu18azDRWwSJfv+0iyeX
         CmmIWkv+xAvCWpUVQtER9iWRE8knnXMZMkVg7YFFoDiV57xpwd8r2Eu25PLo9vQPmZmz
         uH1xWhATjU1f4HsSauJ1EOS6xoAYc/lnViKGfcGIfphsL2EipY8VbDqday95nGXB3WQ3
         qXW95qu9ePTdu2Bmaiyd+fnjZSVCdNEpsC+prBJ+8BQtEJhjjKY1Qw+KdWgKO32csr+i
         y/YQ==
X-Forwarded-Encrypted: i=1; AL+hErFMLlaFQKp0J/W0OwtgZQgw5oIThdX6MTekCH2E3L2HhoOUFcLt6Mf+ze+VitmR+AGYl0s=@lists.linux.dev
X-Gm-Message-State: AB4q+uHfHyWn5RhjxiABWoUgfGE0ggOM+zLOIRvn4XHqOP6M5MDIHZ6e
	WJ5ipgCvEJOA8G3AxPg1yX7G4aAMmWtr3dwYAGxOg8wj3yEOIanJoE6ITsTfuiyGvXOuU238Ljq
	Z5NejhvG3SIsmvlJgFr+SKt2gyapAFbCv5Le8BmOF0umB+UZ9QRwr5sbZZefUJn0=
X-Gm-Gg: AZFdTZcmdynAwFFcnJRCJxdHJmTQBPWM+OBrnx5yrO/vCjJwip3+gPh1dMC3XtWdln0
	MVRgfPd2+A03d3eelYSEYFe0iWhXkGLGk6D9Qp0alimrTeBE/ATelzrIZxJEPZb3wH4lq+NY80c
	2YN6y0HqeCsNgSFYnUvIQRerwhs7+v7adlMCdeI7OEeGBmMZzp1CStiJVyolxyAk73GKYNgVI+p
	LICf5N5HWKVD+m8VdSdiOyk3QBkSc5iJHw09ZMxENCw/X//cL8TqJ70OkKyKGqOs4Uw2Z6HVvue
	GyTC0pTCB7ngwO5lD4ZkEgAdnlMTxGBciWd95Yj9gwbJbLj/CWmgW8VFBgCsVGWNe6gcu6iPAtn
	+BfvEdkQYwh60uoafHd0+llhUB0TVMPOetI0PYcTz9JChfQ5DbOqrY2ITvjwSuGECnDLCKrItuR
	UH8YHT6LsRx7ehXCFn2sOvqKhHqou09D6kQvMJPZy31y5nDx3uPTSyIii3GIbu75pGbUMfsZs/
X-Received: by 2002:a05:620a:4556:b0:93e:49eb:a274 with SMTP id af79cd13be357-94f11ff6c8emr222779585a.23.1797502070705;
        Thu, 17 Dec 2026 02:07:50 -0800 (PST)
X-Received: by 2002:a05:620a:4556:b0:93e:49eb:a274 with SMTP id af79cd13be357-94f11ff6c8emr222776285a.23.1797502070233;
        Thu, 17 Dec 2026 02:07:50 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de996a48sm11786991fa.28.2026.12.17.02.07.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:07:47 -0800 (PST)
Date: Thu, 17 Dec 2026 12:07:45 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, dri-devel@lists.freedesktop.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org,
        conor+dt@kernel.org
Subject: Re: [PATCH v2 1/8] backlight: qcom-wled: fix string detection
 brightness on WLED5
Message-ID: <ocojukxbpeykpe7smmk7z44aeftdry54h5b7mtwmmrfuj5iv24@ncxgwf4x7ckm>
References: <20261019-sm8150-display-card-v2-0-86c05068efc5@oss.qualcomm.com>
 <20261019-sm8150-display-card-v2-1-86c05068efc5@oss.qualcomm.com>
 <sashiko-outbox-177041@kernel.org>
 <20261028145953.GD3605912@google.com>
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
In-Reply-To: <20261028145953.GD3605912@google.com>
X-Authority-Analysis: v=2.4 cv=NrhE4MdJ c=1 sm=1 tr=0 ts=6b23b477 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=9kEsh1pE3Zk3MPBAzk0A:9 a=CjuIK1q_8ugA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: MF1FPBRYcZjdhtFC9rfiCUh3D3IyOvUb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfXwKHSY/Tt+7qO
 M0fSWStP6uWuUDjhtQfVEcF3THxypIvIMTIY/jF9nd81yf0UtvqpdEHq5lD/LhVmxEqjoasgtyM
 HDr0NW+DMcSRCstwG4LO+sipLwomv4w=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfXzC8ay35TIv3O
 1DO1yivUjl6ULOoyl1w5jTAF8jgXvst5WYVHwTx9dxlRWiZzEBOZdAZhDyup/LEHzdJmLP4liZS
 Jbm/UDussoI3s1w3Jae4nvQhREdFLWbcvT7ScW6qYkqt9NB9MDPpCL/ClaEmcoqAc5vxqsOlH2A
 KYVzPgJhnbIpvslepldE4ekGJ/mFEhdDb5L0PMZurJcbu00Ffi/L9F1rsGoIPA+P8A/G6XjsW5Q
 UUuFEhIlI9YQeW9DR43J52k/5uH2TwZb9pcvKLEwuS5WwfC+OrqTB/xIYyIDffdSUzFBsJHd028
 AgS8Y23zpDjMraJNTVhc/JC1RRGW8MRzl4x6jX8J8+XiBA5HCOUYzCiEG/FuXRF4FzhIMZr8yj0
 rL8zqobh4d36T6BX6YbZtnh0n7X9TuvO8/fxl8xuNec518dztlV0tgzG6aDOpjTv+J8Oh953zk0
 4Lxq75CbWqgjRMIzSVg==
X-Proofpoint-GUID: MF1FPBRYcZjdhtFC9rfiCUh3D3IyOvUb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 clxscore=1015 phishscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170040

On Wed, Oct 28, 2026 at 02:59:53PM +0000, Lee Jones wrote:
> On Mon, 19 Oct 2026, sashiko-bot@kernel.org wrote:
> 
> > Thank you for your contribution! Sashiko AI review found 1 potential issue(s) to consider:
> > - [Medium] backlight: qcom-wled: wled5_set_brightness() clamps 0 to low_limit on restore
> 
> This needs a response.
> 

Fixed in v3.

-- 
With best wishes
Dmitry
