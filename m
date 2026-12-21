Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844392;
	b=5JK1HA1twgput3uuEPwYT/3K+qv2xObbF7ccJk0zep38zRVHEd0LXxACaz6I4JfGQyDv
	 /+9aOW1MqZL2A66+Ocj5XY7Lvxp17YQU32YK6UwQQ+U+rXAbaZlEcRXjqM9bTT/RbnMrY
	 9vbLheRGMIIuRgCdmUdoH4oT1SqZX2e86JjppBpas+T2mb1jSsGEay8yunOypDKwuOB5Y
	 75LMElYGxoD7eox4TFTc1bvlL5zCtDvsvD+zqLUxVex3YIxrwlxku3tHHM824F0fYD850
	 thzEFQq0ju+HQbX/15nPSzmODZJI7TJhQBf1H3nTlPA02lPQ/G1L3U0EnsG7hwUtnqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844392;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SLvI5LcTt9NDazYxBFZFaiWjdKU7EmjVJlBEaWkAo04=;
	b=JYAoBeoftczheU38JRDWI3/3aGwpYB6IhyUG4KSuEQg79MaaH3KXckh6/wtymvD+Z3I/
	 qGL0gbGHqC7E+Ki82rV2kJ6iPOLZB+/sghSVXKZjpzNGVevc3rwienb0mAQA0QDGYIzDf
	 tm7lmDuLD96UGRMkVFqQZ6rzNZPSSrY3GNDotRpy8hOmwlQvmCsZt+K56FrXFnvP/LlQK
	 15wCkWwuzw9XT/D5seLks06l37Y41FTEcXwn7y6PGTw/QkWQxIuuY2hMqZg6xZ/pi6Wsg
	 zSgUYEDxWzk+Wg3jTx9ML7w+hGCujpbNIVUsOnK0dcrXGMex0FojcUiAWU2k8O1wZSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jO3FyhDK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="kp+T/nZl";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C06F7606A31A
	for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 09:13:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C06F7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jO3FyhDK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kp+T/nZl
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pBhJ1846826
	for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 09:13:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SLvI5LcTt9NDazYxBFZFaiWjdKU7EmjVJlBEaWkAo04=; b=jO3FyhDKeaBYMwnm
	4PeeSAz0oQVbHnW+hk1ZlfdYoBUZN4/z6OrAcZHFrJkJ6MvMVe+bS2XHwgpjdd0f
	pyr9fwXYWQuOMx77gdBDK+vQEe0T3+lrxQQXZSzfBRUB740hPLW58ch1kk1OTOAw
	ra6CPFQPRw+r/2CL5KnvJeDBq+R6bCKkihmlR7wd43ohfO5PFjHSOmX3Zt+sMqQS
	PjWr1WeM7dm8LDPyGUClHGP5LdU+S3kwsdRXefz6FA2RlszLRnHMQ8y9PiAb2XTV
	b8VwF4nCd3RiBlok5rYO/p81bCnsg4bEdvbaaO2WZb7gvDIaehQJGssr2Si+mBvD
	UeCAQw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy1j8hbe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 09:13:11 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-945e8a244bfso33218485a.3
        for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 01:13:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797844390; x=1798449190; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SLvI5LcTt9NDazYxBFZFaiWjdKU7EmjVJlBEaWkAo04=;
        b=kp+T/nZlZwKDPqo1vrDFXaShVBdBzLA6pm+DzCo4z0fvZiPqs4rGuCM+AvxMJgNCI7
         U7csKYACJlBkvHF+kyQ4MsYQWfMlwu2OGJwh+n8L/wCGsfZ3u5K0dB5TxsSS5aeBtwUP
         DUpEA+TzdNrCIwdGuWXCKwv4vbKH1S8vAcyi4dcJaBwrgYLz003UglVjIM5emnvz3fzN
         2LF5m0B8kxtxXYzSAV8meXJ3j4AvuQx3NU8RoB8O7IPeu4PiAAIL8miUrJaxyYxhMqte
         luPDdsl6UIfRxXO+1oVzGyW8XMd115TF8V8eN3EipifqgGTSnRiWk0+SSGz6F4Lbpr0f
         wvGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844390; x=1798449190;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SLvI5LcTt9NDazYxBFZFaiWjdKU7EmjVJlBEaWkAo04=;
        b=ziQ6cO8NwG8aPQa4/yIN6d+5NvdQf63XzM18Rts0K/tYPYTxyrEs+jCBjsAov5L44k
         RLw01MaI1zjD8j89ZZyAo8sF1lZfRpjrl1MTpnEh9eZIZaSxauIarXjgplUfVojMyYCA
         uS6Uwd2c7JcsihsCQtAkIqDkx5Dd5A96uUhrZCBBWyklYrN3Wq90Tyh4f9+DPOFkTrcu
         89nMCCCYGx0sWTOP7I39S1zHtItuxs5ihqFPNffve6V+V1cH1zPJeF1vnjmN1rWgQO/v
         JGjBFvPlok8NaBz44kk29e54zNVIkHXFSe8RqGByxFdqCK/yDphZolM56al/Z2X/6AXk
         0AkA==
X-Forwarded-Encrypted: i=1; AL+hErE6J7JsQEIIrcv3Ihk42No7/mGRB2zaMYwiDC+Ca1JSiDcoXbGOMHjaTmLHL1UGNVHL1rE=@lists.linux.dev
X-Gm-Message-State: AB4q+uGYOcC60h5L6Z1doFfjuEBiUNZcsecuf3eA7jUqb39rioGdELz1
	Lvp1aBA7bjDugPxGGgpBkgEBa/IVaioMQGxntoyFeriN+cs1JgepOdlo/A8wmTcmraM4wbiVTCm
	UYMyQL03eENW+tDsaf1bfi+L5Os5PIxHmILE4ElFpLm4zhYOLAcJhSfg=
X-Gm-Gg: AZFdTZfHM1+Xd+NjjCgxrZXlSk8J3w+CaTEo3XwavRkTgW/fHi6m8Nq8tnOQoJjzhXJ
	vCpydc5xnKDGhduuQG3Yw5vUfc/U1AYzyokxOBS6bOdDoJyqdEZ2m5p6SjS8VDCILyRxML1roSe
	DbRvAG8LO+QLXMMqMR5sikTPQsMi4P5rh4S2fJp26a3mP9Ym3kHYyFFHgBLzPU/JKJ8H35nCh2W
	Kzya2r1gu63QsSW2bWqDLz6RxT5U/aH9eRcOiy0h8hDqzPIt9UuMBwcVWVz8guXKOs0hEfcT7DF
	X7VprZJ9J2R7VnZv2P5pSH7fNEBiD/3XF0GIO+/lTXnVmTToJC7vPAfEniO+VIZFJ9JhJlq8/uz
	/fPe5qNOxLb805RIK7uEktz1h6VShNIanyg8a+iPwBFGrGn6b2mP8YVO6Ot9eZv3wbV75EbNglx
	ssbU/6Jg==
X-Received: by 2002:a05:620a:8a14:b0:94e:49e3:9f2a with SMTP id af79cd13be357-951dd4bdad9mr1086927185a.1.1797844390089;
        Mon, 21 Dec 2026 01:13:10 -0800 (PST)
X-Received: by 2002:a05:620a:8a14:b0:94e:49e3:9f2a with SMTP id af79cd13be357-951dd4bdad9mr1086921585a.1.1797844389429;
        Mon, 21 Dec 2026 01:13:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce4434e7acsm1734540a12.14.2026.12.21.01.13.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:13:07 -0800 (PST)
Message-ID: <f344d550-03cf-4494-8f2c-d574d5b2d570@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:13:01 +0100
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
Subject: Re: [PATCH v16 56/70] arm64: dts: qcom: sdm660: don't merge the
 SDM630 GPU OPPs into the SDM660 table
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
 <20261219-cpr3-gfx-v16-56-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-56-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX19i38o2KixjJ
 E+BGXWUwEeHn7kmk5rRGsAJC04yTmrHVIDRnNe6LhJTGCSaJjgjyeJt22h4Sq2EpFtqjyM6aLn4
 jsldQs/1fjiGocD1OelLe2PZSCoBtc8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX3VgwdS5wIf2G
 mggvgyo0AmtPnIegF3C9F2NOdBNJv3V07GtbFB2d/pNd7+NJVuJZysLn80qfIqnE/VDaTHwTkPv
 8ldS3fGBXtE0+bxWZhv5ykGDLM/z9ZSeo1GNztvyCi2r64lA8KZEwKKUl4QBjA/XwuVScmhC6S7
 DF53f9s1qhcfr3mserqM5coB8ruQXqq2Dr6J4NBvpOSkvxPsZa/m5bDeJk2FGwWe5DqS9CDn6T5
 iUBBCIqxrWy9DtEWlHmcpkIlhqAPlRJnCnzfseoYknj/lU80rBi0af9dojnJVWelRxsoXhGbw7c
 KQeiTiHd4+/+79kVwv/lDJbTGR58nF/yvAjm0zEL9x9d3H9v1mUSJfM7bpPjTfQg98JWRX7NWWA
 4A1W7lmzdU8MAJqNiRS5deOMCjulWaMKfPyFZHKOxJgOhXrES4aPSFukFvTcJBMApaNMy8TVyTM
 twY97fIe1Cbemvze4VQ==
X-Authority-Analysis: v=2.4 cv=Y95tIReN c=1 sm=1 tr=0 ts=6b28eda7 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=fdpKfRzaL-APqVu1oT0A:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: QjOitxwl-0IOEFmb5yBQ4GFNtojMn6X3
X-Proofpoint-GUID: QjOitxwl-0IOEFmb5yBQ4GFNtojMn6X3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210025

On 12/19/26 12:12 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The SDM660 GPU OPP table is added under the same node name as the SDM630
> one it is meant to replace, so the overlay merges both: the SDM660 GPU
> ends up with the SDM630-only OPPs as well.
> 
> Delete the SDM630 table first.
> 
> Fixes: 05aa0eb325c9 ("arm64: dts: qcom: sdm660: Make the DTS an overlay on top of 630")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
