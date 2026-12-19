Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797677549;
	b=enVgB69fGfNCWVe/qp2HgqhHr7s5Bmf5YqnidZLNVU65/F6Zf17rVjSLNBm24tPqjTR6
	 uRaHtJfIfEwkiIqqkD9IzQyUSkk502gi6u7U+NLzS5vK08SdpEsf95qjAw4oIw6JAAqNv
	 f0B/cyObsb+PEd3k4miNP4OLqllMWVOtuK/J1gAUlD21bZdXr1c0Pq9hcRZewUbbo9Clc
	 K+7zdPrJ45ZmJnllUNhuRuEXS8e6Wqzpva2mmaiGUXXWhq1mMijsi//stY38UMgzx72oi
	 v4pmgstGnMbSknLs0EqxEnuIKxE9wBw3+P4qLySVVCnxepVG5sc32PB7Yv6yoPI+Lng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797677549;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7aKLrzeNxcieu67DflWoJ1ScaxKsbz53ezbeOqMBlVU=;
	b=nNggPL9qMJJYUe4cvwK6vfdWDZAzfqDqe99hc0nWJ9/JbULtRi6+DsGhbpbVL667hqRM
	 +ddL4WknycNfeDa1ZftcSD5m9g3LABeCiXHeg0S7LcyKfj5bbwRVuAdBBStaOaZIB1KBm
	 omTiYosF7Vqh1RHAzRsgCSTujUIyVOybNVljL9gJJTdx0IHDID7lPnPiCABHvIH1cAO12
	 bHKAok3s0jd8+q/30denSCzch4qDP+0VF80IgG7wpJaYJ0gWztpXLwxFs0fzBIaV+Pw8F
	 RyO3liFtIksfskXf9FG+jItnEcTYH1glWk3o+5EXKf4T+CRV/65SAHPYLw59OADDQ/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TvtHtfob;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ENR2s98T;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75A85606A33B
	for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 10:52:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75A85606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TvtHtfob;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ENR2s98T
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6u5OA2132616
	for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 10:52:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7aKLrzeNxcieu67DflWoJ1ScaxKsbz53ezbeOqMBlVU=; b=TvtHtfobMutwfuY3
	yJZqf5XV4v7XxyXHl58ULoHgRTgl04OJrXb8rjiIjfClpm+oyRjeOovdSFfzxwFy
	C+P198dKC1RWDbgjwoLNZz2M1oTVpGiDZSDnEUVEebtG7OAIgd0h3LJPZijXNHW9
	0sNDoOb4M6xqRRPVPf0bmk4L6s6PKeKqr2RrVOuNErJM/wRl+tI2qpVkWT8b8PM1
	ssjNmw7aV4Mba4ki/WzCHVn25LbqO31srY8OxgCxps185XA5tejgm7EnvSWinzH5
	xt3cCe5h1zdm95AxyxaO7oBWBDXvr25EQ1Q9ZNxfQntxBmupUyUXj/R5LxOT9M6D
	5vZHPw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnf9ns526-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 10:52:26 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9528b850684so985085a.0
        for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 02:52:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797677546; x=1798282346; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7aKLrzeNxcieu67DflWoJ1ScaxKsbz53ezbeOqMBlVU=;
        b=ENR2s98TF/SJHE0abBtEHH1jmH//7z243oEGEaz+BL8vFuVGMpt5SPOjY2wSVsWp7D
         GpNOVhokSSA9sDDoVVjMPDMp4U/SRIqKGFFyaqHlL5fwhM79XHwUc0HdyNwv6NOoaEj7
         j/rw/xNW1SsI9OHvqgiSZw0V6/XKT4DG6LBA1Ueoo6Jf9tJ2blhljuhsn5JvUml1HgqY
         mAuyzlH6Ma6xuKGxrNxAe0mfPkVFUxITrD5jE/k7abU4sP3wHRtyGl++XYvnvhxBAZPo
         YhA7RHu4mKsMvNIYoS1yGJujmciOZ8S0TSAahbHiNgGVIR/dBTILEYHkczbijIo10PwE
         BSKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797677546; x=1798282346;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7aKLrzeNxcieu67DflWoJ1ScaxKsbz53ezbeOqMBlVU=;
        b=zRdl/fqI9DGjaYNkasqsA3ouBvw2AeD5ZMJtHv8HMj7WWs/PeInm/PAln3axZckJAZ
         hwL1Tkp1AT6AcJTZ4yOTn4i5+3zMEJLc/BlViGAIWH5uOfGfI96yvdY3eKLRIMb4o5yH
         2Vr63/qcjRc4Q/gnGfaeAj1QL0SXnkwemJk/Xi/QMWQWNrjXSOo0iE0y/8wx7Nka6Egq
         HLDmN15M//enLk0/EpICW5kU0cpRIgoHhdSGQndKdeuY9UeEX6/JmTMhMwUe5vFFw2DS
         1CSH/pavMoz32lHL8V+QKmDkyVDJ/IsZKJLgcExwKoz0b/cP6VUdfX4NWdUeU9UfpW72
         /eCg==
X-Forwarded-Encrypted: i=1; AL+hErHfYbXFQFQXJn9OMpWglR+3X2zY3uvglMtnb2V8fJ0QJy0MeIya7CDtqjHrt7d3Unf6Yg0=@lists.linux.dev
X-Gm-Message-State: AB4q+uHCJHWlhopL2f+vYkTQpQuN2S7Vv8jV9b5uXpgM0uYNlAr2XSOl
	ERI0rGsExDGW0COhPXjAKkyKDcocYYkjmO38FCMjcu0VbaizaRS4wERGbgHCbu/v/H32hREUORf
	PF4pxMTzSp8KcEaD+XgoZMUE2FGgVhghVr1uMsoABGSYkcnZ4sXwiQdk=
X-Gm-Gg: AZFdTZcrkAQp1YnzwmA9XoDYEqsqIjA2uC+Z5YPXq4ezvdsm2p5zE/SF7xZdHZ6nloK
	fPaVKZwf0yDuip6sVM4ldO7GJ/9TBcdC+sibJAw5XphK4f39XvHGuadi6sxz2lBYeZHssUwoPEe
	mlS2mh0pVGqpwGu56L/tdZKCRdQSNM4Qj/8taRSmftTIhZPhs4IXbmSPOD1e4i8uUki1hinOXjH
	HqltiLoirghY0IwkjRJj3dV0zk2tZZHIuHRwvs9NYRmbVE8xMjRwYX+oXGgRei8IV0B8I4/vsPT
	zCkoHLx31JDiXFQZdK9nXS858omYmSRU50xGLS7LH3UW4OthcZViVdTZUPVBYkjrbSTKfb/jF4O
	8Gnc6HOzaDDgLDGCSQumQpFXd05fqSFY5hCGhHzzoDBVJzWPNN/Cceu1BHuzvHahH/v3miz1Frk
	2IHK37Ow==
X-Received: by 2002:ac8:7653:0:b0:560:25fb:d98a with SMTP id d75a77b69052e-5606a639e75mr25098351cf.2.1797677546100;
        Sat, 19 Dec 2026 02:52:26 -0800 (PST)
X-Received: by 2002:ac8:7653:0:b0:560:25fb:d98a with SMTP id d75a77b69052e-5606a639e75mr25098051cf.2.1797677545713;
        Sat, 19 Dec 2026 02:52:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65cfdcsm31976166b.69.2026.12.19.02.52.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 02:52:24 -0800 (PST)
Message-ID: <de37765f-3436-4a2c-a708-01853d0fccaf@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 11:52:18 +0100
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
Subject: Re: [PATCH v16 11/70] soc: qcom: smem: add a helper to read the SoC
 version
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
 <20261219-cpr3-gfx-v16-11-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-11-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b2661ea cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=QUhLDBbEkYlL_dhBqScA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: YJnDRQqEws2raXOw8sBwoPEQSpW3Weyl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0MyBTYWx0ZWRfX2/LrEqQBLOiH
 tCxJHWij7vzCo65BiGePdGwmbTzbno57h3tT/o4mVAyo4AJXhRLZjbqWYKgiGblFGP8bf07N1Fy
 w0qGjOEu0OYRjIXmm95S2kNOx1cKREbn7aF604TPRrtShTHsxqlYH24Qt9ajm7iHa9kjXlstHGX
 vnCZLUe4hg/zEeb/uKduSPv4oVNiwE6Z3NzseoVcnhmAGukY6n8abZwG7eOksd5AKWYjjkgOneQ
 ByPyDeunKBNXOuk0LL9l3d8q4YzIi9/NGEA0NVlIweck8xizUMLFxBDEukQijRISga/BmgmmUj7
 xYE+Th5fXmr4/Ivpb/0eVPaHTtMHda7h8WOurU6E4x3xec+d9/DBxGl2z/F7w6y2Pd9ltY1cnkW
 VRgRU3owjkNWBVRin8B2dBI2qgyZdKwC538kE0YLWlI7yurqWkJsGZ7hwQEWP4zkWRcNs7l/yxO
 FrJ6fJ07sCG6c1ddDLw==
X-Proofpoint-ORIG-GUID: YJnDRQqEws2raXOw8sBwoPEQSpW3Weyl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0MyBTYWx0ZWRfXxCEoqHd5EaZY
 00WNUXd0L5PBX/HWzfQzwqDJwHdZGETglVppQCROXiTAel31IAeLUfyQPG9V1q6C6U7XYBN9Olt
 uKlawM1aY2TGIuTgzG901QQ/k4P2hPk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 bulkscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 adultscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190043

On 12/19/26 12:11 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> Drivers can read the SoC ID from SMEM, but not its version, even though
> some SoC revisions need different tuning data, as MSM8996 v3.0 and v3.1

I believe 3.0 is pre-relase and we can drop this

Konrad
