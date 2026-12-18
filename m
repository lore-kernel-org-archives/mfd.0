Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635199;
	b=llji5Ve+lV2EXE+z/fqsHTZtb985FZO93t+shyUDUO13rAywwXe1gQnfWt+KUNL+SlEU
	 AiNoGbaXibPnDlPp2rouFwzDdbIe5jjifNsHanhKRQF6jy6GLC2KUnHsD6qRgntFlN5iP
	 1/pWjWqIZrzkaDryaODHgNlH6JdqdG85K9nenjer/+yizSlc4UipMTibbgIVsNxtixLIX
	 rvjAnahHXBz3bgoE71M7HRKdixgjBZIn+exqeJnDA5cJMYE0/aCVWIFm6H5Ha1NVYmnqi
	 zO9ytdYBBnMH8iPBd1IA8MOcRd8HRl5SLef/DDJFJ7qZkt1CX7UnHa5mNC7OJ2rIF6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635199;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=aUz3Wp8Z1DKVHp9f9yATNOOp4XHJSR0T5BudNI/qZ9s=;
	b=mICGrHe00P1YtlEAbVzoxoRtf1C5A2x2ccu0BTVW1DO2uQSBkRQZWA3F+szO9GLTPk/C
	 SUirR5IvR7riHC5qhyrRy2zzjrKQOTgvONiscn4nPnMJjRp2SicmIgRuyubj/VdFK8Df5
	 vV8jOBTua9yUJZGG+f2PKVZ2MuC/3wzvFfN+dxAsg8p6N3UZxNMNjRwtKRomktpeP2YaW
	 JC3vQ6dkwDmCos1DZxMdI7QFoZnLrp2gpKscEhloIYtIEli9UBdmne9dJVg1LRTH6M1fZ
	 JqOJ6/vTPE7ZTqBjDNiQb4zliHaQ3o9WNGKwtHGKrrR4Ot4oos1WPhUlp1FVZT1QD5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=orcjrAb1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RGwqM7lA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2EC6606A680
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:06:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2EC6606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=orcjrAb1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RGwqM7lA
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQZ9L331628
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:06:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aUz3Wp8Z1DKVHp9f9yATNOOp4XHJSR0T5BudNI/qZ9s=; b=orcjrAb1wZo86r+n
	MSwZrSP/d6thgd6mR/coavvm9mtJxGHM7553eX/f76eU+pAOddZYhSbwZLnMtmS+
	d+cv0b7mENzTWIEV/oIGSRN7uyVKaY+/ZMgUDuuijgdOHK5vdN6FiZbbbyXEPB2m
	YTYLGpcqwnW7vKZIv9AyiqVR+IdyCe3IIL/nk27vwmC0FEgQx/M07eNIziwIGuQ4
	X7OV+0ms6+P1hD1vMshrYluIuq7c8ihz9ah7yFXJ32wAZLhNMqN8ErCelx2HMlHw
	Zsl7FY0Oz0hAWP1C+MY6fVOv2UP+HajObJ1+09xpdqidpQi3WLaCvSf/iUDh2Ra0
	IW76DA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfbbrmy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:06:37 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-947a607ec40so255061685a.3
        for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 15:06:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635197; x=1798239997; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aUz3Wp8Z1DKVHp9f9yATNOOp4XHJSR0T5BudNI/qZ9s=;
        b=RGwqM7lAmWrHgR9H60LRkvusg8Pt4Q3+yOOGr6RSRo03GG9kwqjJofP/b/d1Sr9kL5
         xFY+1tG1sXwS2TizKN0zsdQMNw5qmnptGZZOffi3Oakp0Tp1jKQcZTXMAxehQPylJ3H1
         ZdKcfmjQS9ttxuPR6HrQfq9BrwOufG+zyQY/b0YrPSw19vBNDueA+ZW8z8IeNnzCOjtC
         sQJXoMvX5vngVe6POGGtvL0KXRjbMSW2u2SCw0is6O6TD21eBm2fp72y0Tx3hmFO8owq
         FRuBFUZ4HjYPSBmjoPgaUL9kMtC69QA+jJc2KB/2hWe+nVdfQBcUG/Oqsnto6y6LjqRX
         ulXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635197; x=1798239997;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aUz3Wp8Z1DKVHp9f9yATNOOp4XHJSR0T5BudNI/qZ9s=;
        b=jZBek7A2l1dlO4DWclmOwN1C8EBnlV7McZr6QN/rDG5AKBCqI3K0yJ6IbXG8nGciSn
         8RE5qKuB5BWwjVa7ZJpnk1F9218oEVyyQVmBd4CtUFTkClmRSMtFDkOr1WOF5ObUuR5+
         RNcqboK7fXn2fB/oU+1G2NuepZER6gG27ljgN6CLYN1MzAcCH0k+A2dbepykBW9oowWg
         KudHAhmVSpbRs7bUOaWvTOkv0gRYMAH2Vzj52J+VTS8cR4SZJlaQwgJAs5LIsFWpFV3r
         9znxvFTi8XRRJuFVfJhLmpMRt5f/L+BeH4hLfTVahRh2efax2L3gOxg2tIaEtwvj1Ft0
         QBOQ==
X-Forwarded-Encrypted: i=1; AL+hErGVhvdCs8xpnc0h1PmaO4juLgO8gdZKvvM1PE2UbDh7mOC/8ZifZFqlvg1/g0G1rRWUrgo=@lists.linux.dev
X-Gm-Message-State: AB4q+uF1ISlQbTKoLjSsQfETv/wVQqs/cZngWgd9iarsLhg3CZKLhuIO
	CasxwuP2DFWSUk8m4TJWozK91qzrGZxmfofRYGNKwqiwGetl1K5gOE7msumgVz5DK4/badW60wL
	lwbo6esm14vJriQcgTKqWWb7NvO9Mi6tyY5gLzM9FkKUGDHz+0aDTqhQ=
X-Gm-Gg: AZFdTZd8R88ZoGRFWOmgRJCC1gQHuVQH+z/Rq06WRztXyWGukncStU5aoDoT7pE2oiP
	uKKkhZzhhE2lrxEDj/aASY05SAUVPdvo3GvVCpKKVIaZa4dh8K6KEc22ew/O74y5TAJYeEJXX52
	KRao3p102SyBCyc+x5InP3EweSOBSeOnSH2G6egAFHfkjGPCa8R6iaZqnlQJGd75QjB6AMX7Kn8
	Km0CLxjwGYxI73r9/JvQoWIYzoLpa9bsnqPiNxRmI52h0YdOtAO1vkN/wHOTgPitHC2p66BDIZg
	Q+OrxCk3aCFnJUATyPQg0Y6YX24+LiUCUteXiktjram1QJ7ORJqwe74IMeZT4E1x6d8Ej0E/D8y
	2AbtOf3WnM1tF3U8nDoWTO3FnMqZkrmn02sNvE90IJA3LWvRv0lvuyBmC5IRi/3k1xiQTJR1zPF
	6VgAdR5WPTNsAqkHJsgkgC4Dadd6RKrfzeiQyrCnt8bboAVNPLYwvBxH7on7AppPxF8EeRFQ7x
X-Received: by 2002:a05:620a:4084:b0:947:920d:3408 with SMTP id af79cd13be357-951dd3c59ebmr10554185a.46.1797635196884;
        Fri, 18 Dec 2026 15:06:36 -0800 (PST)
X-Received: by 2002:a05:620a:4084:b0:947:920d:3408 with SMTP id af79cd13be357-951dd3c59ebmr10540585a.46.1797635196104;
        Fri, 18 Dec 2026 15:06:36 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.06.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:06:34 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:04:58 +0200
Subject: [PATCH v16 14/70] pmdomain: core: don't translate a dropped vote
 to the parent
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-cpr3-gfx-v16-14-1c47a84870e3@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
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
        Bjorn Andersson <andersson@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1361;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=xe8I6x62GaWhz5V5+Q8GYyqfzK5EJsiClfbsEHPov4k=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwl00kDxRt0Q9c/S7nwXzG34IqzNdHJLGEMP
 dDSbySuD5uJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8JQAKCRCLPIo+Aiko
 1fifCACClmtBXtdySTJWkaWIF3uWcMGj1MSGM/zjwRcuov9YB7xPndhX7Doylb7cjWeQofgo+cE
 rLkD3j0Ya5K2UmyAIgFsA0zzLzAoVZS3//tiIzrIdfUd/bDJJgzDFP50q1Ycm2Y+iaBYtix0AP8
 kgI6YzhRM2SmbiR/xE+JXtXjtVLDsbgoKyyW//ah+azwNHadNLT62Gxny+m2ql+Xcsfrf2HXJJ4
 RS1zFEuC0Ip7H972p/rXLPdC0EKW3f6SPpdmqFo+7IejG5RnZViTTLghe+fVdtfd+ZCwci3WMpr
 YfnEEWLhf/Emso2VxFJ0RrS8Gk/rQhKFTQ5yys3FyZdgpnbZ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: YBbgBkAMr2GnzROds5oJQOpGP9q9K2kD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXz7nHZ2p+XOMU
 AvXcJkA8yPd33ZA5wl82/9ZkS47qJ4U2Tau0mkwBn/rusGaM7yXpGkmliYCwsNo0d/nswFLxd2z
 ZXtTGRyPrpC1eBJA4aO0omnFs1PpWCM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXwVKhzOnscNdq
 0sR8FsyT7+fGDRcYvt3JvCFPg6VTrXE5Jy9RB+jfj/Gs9pPqnW59hKOzr11LrPd05XDPoILEkLF
 toQ5syU2Lv9iDsWq+uOm7gLe5bb3X0vim4pNP9s8Vm9zCsyoxtNsBqcqysq7KtBnuzfci7ehuQA
 KnmSwUWsOUjN377XyZwC+Ppw2vk2dpbmnThxbE+jScV10OGfVyJkdE00WnxnA+Di00QymakHdlz
 5m57MCBxdl93wzGXXGGAPz3UnztWyMiylBfOqL48llfGH/9qA9CTsdJf6zvbCKCTQ+jQ3xajdOL
 lPQhz/X6Y6tvi+GeP16873l2qSz0pmuRDZkv0J7cez21fFEa5mmDcbS39A+b/d5TMtzntBL0H1v
 /S3gSRk33qLQMMOoKejip1+DFCQ/bGK5cK+xUjCUk9kd8Yaw0gCbxRFifq24rPrlQIkT5LEGu57
 UwIE203Qnade2acoBDA==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b25bc7d cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=F9ctnXQPxG44Sn_I8uYA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: YBbgBkAMr2GnzROds5oJQOpGP9q9K2kD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180092

When a subdomain whose OPP table has required-opps drops its vote,
genpd_xlate_performance_state() asks the OPP core to translate
performance state 0. Unless the subdomain has an OPP at level 0, there
is nothing to translate: the translation fails with -EINVAL and the
vote on the parent is never released.

State 0 then means no vote on the parent either, so return it directly.
Domains with a level 0 OPP keep translating it through its required-opps.

Fixes: a5663c9b1e31 ("opp: Allow opp-level to be set to 0")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/core.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/pmdomain/core.c b/drivers/pmdomain/core.c
index 9c362b4faa43..0545d5c68e1d 100644
--- a/drivers/pmdomain/core.c
+++ b/drivers/pmdomain/core.c
@@ -453,6 +453,15 @@ static int genpd_xlate_performance_state(struct generic_pm_domain *genpd,
 	if (!parent->set_performance_state)
 		return pstate;
 
+	/* Without an OPP at level 0, state 0 is no vote on the parent either */
+	if (!pstate) {
+		struct dev_pm_opp *opp __free(put_opp) =
+			dev_pm_opp_find_level_exact(&genpd->dev, 0);
+
+		if (IS_ERR(opp))
+			return 0;
+	}
+
 	return dev_pm_opp_xlate_performance_state(genpd->opp_table,
 						  parent->opp_table,
 						  pstate);

-- 
2.47.3

