Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679790;
	b=lkotRtC54nNbABeACKAg4cIjP6+U+/29buKnZMDOs160QrEmbwRSLRgAVrT0YqAxnHEM
	 YUW7EVoFpD3lUPEEy2Bdnvn3TRDgbDt51eYHwRjUBOZLuUv7wK8nNid+j6qxnsopicHFS
	 LXOqtuO+C6DYcIX55ry74Gs9VHYy22cX0SD7l3lbMnOo3AIDG2gqRjVX/KezJaZMyNy6e
	 vYyqVp7PdwCJXSfKPS5ukc13jSjPeO8QC4s7FffX9C0ftPaZFS6hvnKnkTbn6AENjHbEy
	 lbgBkcPXd5xDb3NxJz4GBGNhlT68vOsEzcL+o3+XWEVrNIyugLZjMRbWmKA6E8jwheQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679790;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7zopSfeV5Qhi7W36D7JcUAmCtR+dhGP3HWniH6NwadU=;
	b=Zg1Y04ldVwSA3/Wzj8uK87HBRhfBbD2mBTZ2oA/LelwA0eXIRQezu7F/+WmJ+v8oD4La
	 nua4HqL4TWHwM8ozGUnTOK8Ud53scJUVRiHrZnxJDRBuQPaZ+mpa0V3eVmxAFstKNXsXU
	 uIPbUZybMKQZDRqMa574mIE31U+PDb34IUWNxxPvlAKdxzt1StblH8vnsmek06bgLF3d2
	 i7YCV1vEJ7muZUpcMeE/1TwqVJG/AFkUP921cdj2JPwDaDpbaCvKvCRRqNAOcsVQLbH0M
	 3X3oh+B8tpqIc1BfZ6wLY3b9QBtcJrzHlrVi12nKZhaVVpGJokZ0cgjS1Yt1aItjwag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d6K7xRwL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XS0rqzKn;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5076606A33A
	for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 11:29:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5076606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d6K7xRwL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XS0rqzKn
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6uAUO2072046
	for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 11:29:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7zopSfeV5Qhi7W36D7JcUAmCtR+dhGP3HWniH6NwadU=; b=d6K7xRwLlAzlfxrM
	G+pYuYDfyN3kCzIbBgQTDvsvRwlpv3OrKLni1NJv4PjcGbCzL9XQIf8g5OlyGTkC
	9FBG0VjVSyudkxTKCySTZDa0x5TYhxoSj0dTfGGaUiH7PRUfTlodtkG7xg02fU+D
	PSdt3/o4+tSysUQEUNsxIR8lKjOKvVdKitkjDPP/FzKWWJXd4Nrh1lnbOCqjqi+c
	hKe1B926bPGdavum4qLb+dtrXGJsWHXM+34aEoyYCcxWrYoovG74lQJGxCMbN2U4
	6T2vtDlf8fS5FjV14NSg/WCW8zyVQEtxqfIBj1ueoVwkL7jcCKjlFEGTlCWEXfhm
	I/QgHQ==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk3k0na9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 11:29:48 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-921de0e4f44so8068526d6.0
        for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 03:29:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797679788; x=1798284588; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7zopSfeV5Qhi7W36D7JcUAmCtR+dhGP3HWniH6NwadU=;
        b=XS0rqzKnuvAQXiXAfS0WmmJGvQNyUX61OYbyzsD0CyYatYX+e3ysNpqAzK/PRDpIFu
         IdQfB8SQZ3SJ40wuzZyRTnaY8R0swrdfhkaM3IeyeLpmrTBX89Wn/YJeNoY+f5OwcXYD
         enq9nZdSvvxuY1APHHkoOv7W/EfM7g+X/mbl1WrKMxjgrfhI+jZYk8rBQyKmvgRDHPbJ
         CgsrCG04rzltca4H3QXtoqKgi5jszU3+AqGk+3rIWCZG2JRI4d3qefbpOItChv49FLhc
         JXqnXx+0/b6I+IAEBKjxKFx3Cvb32kg0Vqg8JmdhEdNp4zMBp8lB/HbIS1Gc8HrHhLuw
         UMSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679788; x=1798284588;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7zopSfeV5Qhi7W36D7JcUAmCtR+dhGP3HWniH6NwadU=;
        b=boOdbQ/MkbHFkLK+I7XshkerCwa0q+YCSWvh0SVVm33mDRpNObM3qmVFK3INEPfu/v
         Si3EoajXDOov5YeVe6sX7yjJ/Q/z+E2Sc60vHKzPh7sVYFKfEEs26yt6SNxeyZdq2TG1
         cLY18FKdvCv70qHprIWffDcm30EludRKIvW69hGQL9YnRW9ozST9pKjghk6Ncn+BdPIH
         tXZHzaEpHSnda7CA/rrwNjMEwJe1Sn4x14ZLhIyMRhh0AzvUozhdj892uNu9iEeVmv3V
         gTn6hKF8IKNB/KvrfezOtY83ukq3GRJLLegRP01bNOUstJcKtQ0mKYRYafG/SDggB1bV
         XpUA==
X-Forwarded-Encrypted: i=1; AL+hErFDWMKSdR4458cG11kkY7vuXBL8CaxX71i6XD9evhUhx+JTjQyWI17fetgMeUK9xi8TKdg=@lists.linux.dev
X-Gm-Message-State: AB4q+uES7tSAFwzUfHNSQWWElcr4ipiiHfZsTKC8rrOEyPheZL19Dd3g
	oOfY2UjfMmcriuQclcw8HnPlP/uKZWP+YWvXLfMBCfgLPGhAeM+mSNNjyfL+PHVjSvw/T7XUkJu
	kPqbx10muTOJQHMNF5FriFAKrT6YJGVslicEl+9kx2x1EHD5ZAeTA2QQ=
X-Gm-Gg: AZFdTZdFU+st33Klp10GFVIhuZR8iGUkIbD1tzvmh3qMg6xf80XW3ZkSIu0QiAqAyyT
	1PXXkDCe7Zy/onWFbV5rjfjJc0/8vBQ+Ba3RZYeFSEMJq2L9f4412jMThECdWyVSc2pJ72kus18
	cC+hsBiLToJpDPTu1JdiHNjal1XyP0eAQYnT7rluHt7tiAGkgNx5XZNK/qLuisaGk3OCRUlX1k9
	cQyqlf5PdMfiWb6SIx5QiJccInbpxs+rFQ+n11Hnd+80bvjpUCDVFkPy9016yJbKiryHNqTNQ5c
	vOJ0U7XQq+UgA2KeMht7Pps52O3zaI0mcFTOGbm7p2UtYsfDpkxIhW+I28UhHwDOvs7WG9U9nPK
	KS6xeSd/0gvVPFQs2AOoXCcOsJrxdqhCHt6H0r2NFvGl4RJckYaup8LxFKvxXa/ybIsf0uCtK0r
	bVNZ38lw==
X-Received: by 2002:a05:622a:7bc9:b0:55f:fe2c:92ed with SMTP id d75a77b69052e-5606a47afc0mr25097181cf.1.1797679787875;
        Sat, 19 Dec 2026 03:29:47 -0800 (PST)
X-Received: by 2002:a05:622a:7bc9:b0:55f:fe2c:92ed with SMTP id d75a77b69052e-5606a47afc0mr25096311cf.1.1797679786968;
        Sat, 19 Dec 2026 03:29:46 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5ca777sm34411966b.17.2026.12.19.03.29.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 03:29:45 -0800 (PST)
Message-ID: <710a5f9c-caab-452a-96af-f7805d4b47fe@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 12:29:39 +0100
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
Subject: Re: [PATCH v16 18/70] pmdomain: qcom: cpr: Constify the ACC register
 sequences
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
 <20261219-cpr3-gfx-v16-18-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-18-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfX4ickm6g9z/o4
 I/8rS1Jvm86HXqrEcEIZwDGAFF6P9fVdKXemsSuRi9YqRGer5JrzCmrPbQ52VFX87s9D5tHX9b2
 kssrzkxee0bfauHO/0xfrv4SEtGfThI=
X-Authority-Analysis: v=2.4 cv=c7Q+0h9l c=1 sm=1 tr=0 ts=6b266aac cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=QUhLDBbEkYlL_dhBqScA:9 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-ORIG-GUID: P5PnMSbRZK1VzttfwkqcEYoOjFWp8YjE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfXw0w1w2pSjuRs
 r2Ep5Hu+Rtj0SYqOYBi8CFiv49BFz2e4wOUhUU0sOSzMKHOXce18lDioVekX1WaDUEjdDZrnviy
 wNzwc3VKsqZ7RL6PKAS7HBbqqMH6WweLDDaF41DfqoKBFqyKrQYF8urZ5KbER9z/7YXIZz2Myj2
 Ee6sxwZMYFmLV9ISky7gsjeYeOpvIbKeG3h+6wLLs886rI9JUcBMYD5a9TtNEu6tye+7iYysSg7
 zS9Pum+0SXAQdC2vatOp59FJasFDTAZfJbsYfJhEBDAAFuqM7MnBp0Hjlf4rPbRjvuph1tdAjOW
 bmUg2/vgREGZRJHlOoRLOnvJ+41b1KO6Y7DDHk+8o3fGjCJg2hVKN9pC2O/sOwy5EOtjRvYWjuG
 IcSQ5kW1Wxo1ZdFsvm6lUl1zJnPr0AHMkySf4mcc/fp5Vgn2Gr0Fgcnr2WOP51Wp2eQXHqkh2b5
 tXI30Hw/VlAgH3Sws+g==
X-Proofpoint-GUID: P5PnMSbRZK1VzttfwkqcEYoOjFWp8YjE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190045

On 12/19/26 12:11 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The ACC settings are static configuration tables that are only ever
> passed to regmap_multi_reg_write(); make them const.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
