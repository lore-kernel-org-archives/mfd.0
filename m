Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635221;
	b=vNDhjl+N38xhVgduDFc6QAn3G39zef4PMQq70tOHa2YqZoz0unQl6Otytrkw8zCCspT8
	 0VcWLt+ORsHtGXK5zvHHkAH22yGemLH/sxVBGCrUunl7AQcaFbcXROoi5KTEsBE9ACJx/
	 S8a+wqD7lZhj7k0UvjkJ8VAJydulY7m2t5Vb3lnF2HW/Jyt61Ms2iDGXAsCr7i299Nc9J
	 D08oVOV96hl93daePQqNiiyQKSdtc/a3/O8Y6vLRlk6RvNi7P/10DsO67qcxr6YiM9iOb
	 SZEBFxVFR7VfXl89NtKQcTC2DXv9D0ustp+TGGc5Jbkhye/OA7+qg3v5giqRrJO126A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635221;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Eg4x5hlh+IpOHnf2lqXyneF/PB18vRFtkQLgnNwpqo8=;
	b=zU4SyGgg+Zm4gOwikQxNqXehTtVsyM05Jf6Nmkw4yApjnuhwp1cucxpCXKQYTUPl6jVi
	 vLXw3cVNnAGlBf9vL4u9lOaMFuY3vwW7DF4lJ98Tytkad+EpT0ltXNFrPaKue9v7V8wpm
	 RF8ZMZphWqbMQ++QYqXDI10Copb0S+2WecOUrQCtqqG0h+l9cdsPv7coK3AS12m0hn8tL
	 bHAeecntg6DYKFe8o1M6kmuRi/w7412EjLAhv36rKd4nd064Qer67PVHIOwUurmWK5r+l
	 cGcmY58Z6cJ8LwMURNqlQl2I86pW585G5yCpMmIj3v87E3IrzPzQBOYktF0w59sGA2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WF0lvqvL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rug6alBO;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62E6B606A6A8
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:07:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62E6B606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WF0lvqvL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rug6alBO
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQYUu331607
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:06:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Eg4x5hlh+IpOHnf2lqXyneF/PB18vRFtkQLgnNwpqo8=; b=WF0lvqvLqz3Igmz7
	W8jfEFCIel8kmey/uNMjJKJbyi6kFDW/OSsNLSNChBdvzemSHTdphfxjOFdBKpRF
	GTxoUmVsoPHNFd+YHRq0ytb4sfBpWOL3vL5rxYiW6puvrq7VbGEjQuwYBy6hOtrD
	cTobeWqo1dQYx+xv/v46swWtOGPSZNd6aMd2ve44OaS2BYPHPTwWa191AssSZgl2
	yDJJ7iZpL9gZ7OlSQ7zTukyZYisfxPWhRAal0koV+cGXUgzGb23k1VT5P17iUndQ
	E5R0czZiiAx5UN9YCUrVLmuaikOIStE12V15tIxe0Nhcd98Z/prgmEXwg6GL17+j
	ADY5lg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfbbrr0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:06:59 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55eac9b7e31so38928101cf.3
        for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 15:06:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635219; x=1798240019; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Eg4x5hlh+IpOHnf2lqXyneF/PB18vRFtkQLgnNwpqo8=;
        b=Rug6alBOl+24uUC8xUmNR0mouKMGfOWme3mLkhEJuEW9BhAJZ9NFaSKBfACcDlU8S8
         N+Ep6ZyB2EMJyC5+6jyNRxCA7Q5i4lYubbl1Mjv2i1lchttGAvWCWx3duWxKvSIjxkmh
         CHL/2Wlu64Yga2M8iBaKIXSPoQQXFii8B5vKQZ4N9HW/95P2ukOos5C6zoswnGUurGUv
         lQSbl3qDtb+LYY9SqpMRuEkvxBHXk42EQnxPB5D9quFP6zmZSVcej+F+L53pdlOza+ki
         sSuI3SF/iBoxiTvQBYkSkFacE4u9gPrnPPB1+Vj/31ucHOTzOdgX4xZllmr0N+wJ8eFr
         +7Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635219; x=1798240019;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Eg4x5hlh+IpOHnf2lqXyneF/PB18vRFtkQLgnNwpqo8=;
        b=eJDdEU6E/DasX7+1NkJTGJKlQAGhF3pJG+wHDxoL6pStBsTrrCOsHip3D5nQo/G8np
         eR/LRyZH9a1jkjcKujCtAxFtevl4PccbRI0KENXnM1B1FUpqrCgmB8yzPkqF1yfvadHY
         qTs9v3pmGXTmP7a+0QysJKx5y3Ag9+SQM4Y4ajRtdDtQVWFykV368fF9s1r9v1KIT0s1
         C5M/guSyNF+BM06BswzFe0j3XqY5brjQXETKXSuHbfnuIHw9BclpuCaPP+ihQz8lZ5/b
         7vWrEiVe1wYyVQFKNeYHFzclbtxjBhLD7bwOtAVHayX+otHyjegX0rV5qF1Hdb+VYQIi
         mo/Q==
X-Forwarded-Encrypted: i=1; AL+hErGhqodWZtSAx2fOy3t6JFwsftNfX2Sdih97NzPJal4H2v5qB/wxt0gabT/2B0hK1Acu/k8=@lists.linux.dev
X-Gm-Message-State: AB4q+uFbqq1kUnp05MVlfKo1RAwPHAKHJeAl2rn0jgy6iPHcuVYShxiE
	Gak+AdJmEgWaGXRTeLCphanm29AWINSmoibmqVUr1f7WrTTF0mlcq8YzWsKXPYJ2FuMK2g3ST45
	9CvITO4sV6j80CMG4Xmij3dUvbEf6YXySljPMxaQJqBhc6HyGzqFK71c=
X-Gm-Gg: AZFdTZcxbnYCrrnbAzeoGKFODG1ZRzHxVfoOGxhF+z9gKBxjIhD7J2o3nBpXxWm/OmE
	f1QWW3Q+ilnHpxJfZUVqqIqjTskq+aGM8nW3Dcy7QpW6jWrX+MwdOymKpN0SbRTPfaRPNDUyvaR
	Xiomp1OugkT1YfAiuyVF+SX4aOWSe9eW3JZPWI5dYKNzCsIANz35s4JIr6BYCZFcSd5ipiV+Wt1
	G52HCpz9RtB4g86x2gdDoGabfE28fKYU/ER3Zz1rCBQBFaRF6mifjgeQdU47Xl3Dw+SoFlsP0kt
	1jF9P9pXmyEoPn1CvSjWetDDLw9J+ODJVZ+4A1Z9LDl+JViplgzWwu6Oc/A8JZ6gT/XUpNEdEGz
	sbFpBg75HMqA6ZCGa27myt9i3U3eXv5W7VPT3O3YmveJ0NVwHi0CHWNiFzBuz0+HCCbv/HcfuIS
	zbf+CHvgvheoJGNsnU4BjONXd2S6+QetGjJhsrSv7VvM3LQa7vWLISS4s0nhgqFb7toQaKfgjh
X-Received: by 2002:a05:622a:13c7:b0:55d:bd82:16b3 with SMTP id d75a77b69052e-5606a653e73mr835351cf.77.1797635218651;
        Fri, 18 Dec 2026 15:06:58 -0800 (PST)
X-Received: by 2002:a05:622a:13c7:b0:55d:bd82:16b3 with SMTP id d75a77b69052e-5606a653e73mr834271cf.77.1797635217971;
        Fri, 18 Dec 2026 15:06:57 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.06.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:06:56 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:05 +0200
Subject: [PATCH v16 21/70] pmdomain: qcom: cpr: Use u64 for frequency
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
Message-Id: <20261219-cpr3-gfx-v16-21-1c47a84870e3@oss.qualcomm.com>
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
        Krzysztof Kozlowski <krzk@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Konrad Dybcio <konradybcio@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5665;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=lI7Ezjd/xqcY4BWl0rYBZw4XjemxwsNy8UyHjHXd+Tg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwpj4W2jw0hrrpgXdK/YxDNCbKGmzwJQEYTQ
 7xvzpLihbeJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8KQAKCRCLPIo+Aiko
 1RxEB/9i3m6HHxDn0HRFAO1JPAA/7QVsmbe0TZG0h5cbgrDdOsepOOV2jbHTm1cXzhxAdTqdoCR
 tHoyhQxaZvB0B1PACbzCICMbF96VbbcEjh0mlM6sq6xv0ROPbbxw7EqS4gIdLZ7p/LuqQRmaP5k
 nJxHjwO9UvoMVcWFTA6CRNg+HHQ4Vmf/SK/L+scFverzuekIp6Ka9Psg7HYHUnHTaeV2ObAOr9Z
 8/dfIPkhIDPIc9xqQa3rbWXJonty5aR/WRwUuupNDtsSRBkpM/1VwMgd9N5O4HFNIMBVGJuHVfr
 aoke0r16+Zany2oFVTN24bSV02CERhsKBxQ72qVMOv3sx8mf
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: QDokIAbtcq5lW2eDvhWOcR55IDW9lnf-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX+P4YIVkfPiSx
 mJvRt6khh39Z79Vc9Pss7t6Z5iAn5mcz+4236couoBaluX+AHVTRezhP00CAu7MFgYeTV3Cm75H
 RxA+ScffexO0Myi/0a11z/f4vGdCMbQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX06X6O7QBrkXl
 yB0xPjVgMjfypytU2O0QXQah5RGXDSujvWEokaI1cfTSoz49WHrrLSari0thwzJWMuvbpUJVKyP
 /BvASWrboaKV9KMJElI3AcWqn8h9/BGEUooGv6DiN2RJjiP+CPXCcvVwyBxDUmfzBcK4K2HOVo1
 f76FJcfgYSgZ0AAd5Qdo2Z4s1gqD+SEOia3sE3jWIqrpjIth1xGAQIyslkgTrTWutWKR7bZJDpE
 uDEj7azHJLvW4LOYLvc9r/2pNpCQbpuaCb6xFb0301OIBdYI/vEkXccAMawsjoEwnc/h/1HZpnC
 t31as66/UKRbonY+6f6oGKQ4wZE7V2XF5O0bMyWrrpf4FGAkN84d2vaTePpvF1qKT0ic/hfTI8T
 LT1cU69CPYOCzRHQv03UUVHwSepWIa62PXIG/EvfVz15aaEfHzRKI2y6/4spz01y7AKbv+HFCJy
 4C9vQhNmCDgTle9URcw==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b25bc93 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=KKAkSRfTAAAA:8
 a=QX4gbG5DAAAA:8 a=EUspDBNiAAAA:8 a=51LZQSSYf826dxUHzOYA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22 a=cvBusfyB2V15izCimMoJ:22 a=AbAUZ8qAyYyZVLSsDulk:22
X-Proofpoint-ORIG-GUID: QDokIAbtcq5lW2eDvhWOcR55IDW9lnf-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180092

From: Konrad Dybcio <konrad.dybcio@linaro.org>

32 bits is not enough for over-4GHz frequencies. Move all variables
that operate on Hz to u64 to avoid overflows.

Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Signed-off-by: Konrad Dybcio <konrad.dybcio@linaro.org>
[db: use div64_u64() in cpr_calculate_scaling()]
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr-common.c | 18 +++++++++---------
 drivers/pmdomain/qcom/cpr-common.h |  9 ++++-----
 drivers/pmdomain/qcom/cpr.c        |  8 ++++----
 3 files changed, 17 insertions(+), 18 deletions(-)

diff --git a/drivers/pmdomain/qcom/cpr-common.c b/drivers/pmdomain/qcom/cpr-common.c
index f388263bfb55..50c27d5e14d0 100644
--- a/drivers/pmdomain/qcom/cpr-common.c
+++ b/drivers/pmdomain/qcom/cpr-common.c
@@ -218,8 +218,8 @@ unsigned int cpr_get_fuse_corner(struct dev_pm_opp *opp)
 }
 EXPORT_SYMBOL_GPL(cpr_get_fuse_corner);
 
-unsigned long cpr_get_opp_hz_for_req(struct dev_pm_opp *ref,
-				     struct device *cpu_dev)
+u64 cpr_get_opp_hz_for_req(struct dev_pm_opp *ref,
+			   struct device *cpu_dev)
 {
 	struct device_node *ref_np __free(device_node) = NULL;
 	struct device_node *desc_np __free(device_node) =
@@ -240,7 +240,7 @@ unsigned long cpr_get_opp_hz_for_req(struct dev_pm_opp *ref,
 			u64 rate = 0;
 
 			of_property_read_u64(child_np, "opp-hz", &rate);
-			return (unsigned long) rate;
+			return rate;
 		}
 	}
 
@@ -254,7 +254,7 @@ int cpr_calculate_scaling(struct device *dev,
 			  const struct corner *corner)
 {
 	u32 quot_diff = 0;
-	unsigned long freq_diff;
+	u64 freq_diff;
 	int scaling;
 	const struct fuse_corner *fuse, *prev_fuse;
 	int ret;
@@ -274,8 +274,8 @@ int cpr_calculate_scaling(struct device *dev,
 	}
 
 	freq_diff = fuse->max_freq - prev_fuse->max_freq;
-	freq_diff /= 1000000; /* Convert to MHz */
-	scaling = 1000 * quot_diff / freq_diff;
+	freq_diff = div_u64(freq_diff, 1000000); /* Convert to MHz */
+	scaling = div64_u64(1000ULL * quot_diff, freq_diff);
 	return min(scaling, fdata->max_quot_scale);
 }
 EXPORT_SYMBOL_GPL(cpr_calculate_scaling);
@@ -283,7 +283,7 @@ EXPORT_SYMBOL_GPL(cpr_calculate_scaling);
 int cpr_interpolate(const struct corner *corner, int step_volt,
 		    const struct fuse_corner_data *fdata)
 {
-	unsigned long f_high, f_low, f_diff;
+	u64 f_high, f_low, f_diff;
 	int uV_high, uV_low, uV;
 	u64 temp, temp_limit;
 	const struct fuse_corner *fuse, *prev_fuse;
@@ -305,14 +305,14 @@ int cpr_interpolate(const struct corner *corner, int step_volt,
 	if (f_high <= f_low || uV_high <= uV_low || f_high <= corner->freq)
 		return corner->uV;
 
-	temp = (u64)f_diff * (uV_high - uV_low);
+	temp = f_diff * (uV_high - uV_low);
 	temp = div64_ul(temp, f_high - f_low);
 
 	/*
 	 * max_volt_scale has units of uV/MHz while freq values
 	 * have units of Hz.  Divide by 1000000 to convert to.
 	 */
-	temp_limit = (u64)f_diff * fdata->max_volt_scale;
+	temp_limit = f_diff * fdata->max_volt_scale;
 	do_div(temp_limit, 1000000);
 
 	uV = uV_high - min(temp, temp_limit);
diff --git a/drivers/pmdomain/qcom/cpr-common.h b/drivers/pmdomain/qcom/cpr-common.h
index f3a297860c2c..e52509e99694 100644
--- a/drivers/pmdomain/qcom/cpr-common.h
+++ b/drivers/pmdomain/qcom/cpr-common.h
@@ -42,7 +42,7 @@ struct fuse_corner {
 	int step_quot;
 	const struct reg_sequence *accs;
 	int num_accs;
-	unsigned long max_freq;
+	u64 max_freq;
 	u8 ring_osc_idx;
 };
 
@@ -54,13 +54,13 @@ struct corner {
 	int quot_adjust;
 	u32 save_ctl;
 	u32 save_irq;
-	unsigned long freq;
+	u64 freq;
 	struct fuse_corner *fuse_corner;
 };
 
 struct corner_data {
 	unsigned int fuse_corner;
-	unsigned long freq;
+	u64 freq;
 };
 
 struct acc_desc {
@@ -92,8 +92,7 @@ int cpr_populate_fuse_common(struct device *dev,
 struct corner *cpr_find_initial_corner(struct device *dev, struct clk *cpu_clk,
 				       struct corner *corners, int num_corners);
 u32 cpr_get_fuse_corner(struct dev_pm_opp *opp);
-unsigned long cpr_get_opp_hz_for_req(struct dev_pm_opp *ref,
-				     struct device *cpu_dev);
+u64 cpr_get_opp_hz_for_req(struct dev_pm_opp *ref, struct device *cpu_dev);
 int cpr_calculate_scaling(struct device *dev,
 			  const char *quot_offset,
 			  const struct fuse_corner_data *fdata,
diff --git a/drivers/pmdomain/qcom/cpr.c b/drivers/pmdomain/qcom/cpr.c
index 5a679bb16f1c..dae9476efc00 100644
--- a/drivers/pmdomain/qcom/cpr.c
+++ b/drivers/pmdomain/qcom/cpr.c
@@ -812,8 +812,8 @@ static int cpr_corner_init(struct cpr_drv *drv)
 	struct corner_data *cdata;
 	const struct fuse_corner_data *fdata;
 	bool apply_scaling;
-	unsigned long freq_diff, freq_diff_mhz;
-	unsigned long freq;
+	unsigned long freq_diff_mhz;
+	u64 freq, freq_diff;
 	int step_volt = regulator_get_linear_step(drv->vdd_apc);
 	struct dev_pm_opp *opp;
 
@@ -851,7 +851,7 @@ static int cpr_corner_init(struct cpr_drv *drv)
 		cdata[level - 1].freq = freq;
 
 		fuse = &drv->fuse_corners[fnum];
-		dev_dbg(drv->dev, "freq: %lu level: %u fuse level: %u\n",
+		dev_dbg(drv->dev, "freq: %llu level: %u fuse level: %u\n",
 			freq, dev_pm_opp_get_level(opp) - 1, fnum);
 		if (freq > fuse->max_freq)
 			fuse->max_freq = freq;
@@ -925,7 +925,7 @@ static int cpr_corner_init(struct cpr_drv *drv)
 
 		if (apply_scaling) {
 			freq_diff = fuse->max_freq - corner->freq;
-			freq_diff_mhz = freq_diff / 1000000;
+			freq_diff_mhz = (u32)div_u64(freq_diff, 1000000);
 			corner->quot_adjust = scaling * freq_diff_mhz / 1000;
 
 			corner->uV = cpr_interpolate(corner, step_volt, fdata);

-- 
2.47.3

