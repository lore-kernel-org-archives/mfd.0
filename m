Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635229;
	b=IoiCUixeLDbRTl6Nb5NTT2Zh62IUzOv0OfWK0iJg6E1iEM+UKLb9SK5b7BnXz6Fvr6Lg
	 cx0VzdZcFJTVDFd3JAe43Fg72TbY0VECz0Hr93zS39UnyCrU0Ex3aItieVDkqo5Yy+FTg
	 96CjIxU5LwLTUDQBFzr2pEyHvemihQ5ETUuTmh4muSm8vA2MpOx2xl+iEx5dWPPtSs8Xd
	 4ZUbQZAISQpeeYbKEMULvnVNaPK+8Wu0LtkpPDI7gw6yYktorThHNIVgNYg8hywFVnAyQ
	 RDxVBwvyj5zG6Rs1aI0QoQMzLBAioagvZYLWfW+WdOikgZ94alGhlvPw1s7TYIr4E6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635229;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SZDdb2msq5zH75ZYdmK4owbCkyXTkClfeZEaHr1HyXE=;
	b=Qa0ObRjRKld/0PinxIfOuoU/WeRcADET31xJCG4yjJ+FyN0FRfmq7Vgdd/rtavA35IBJ
	 jS2HqaYLbY1fwWKXeXoWTUH4W1+GVFH+2ncyd5k9LhptjkGGVEoo4OEARxXSiXsi4ElOD
	 X5CdAeqWka86QW0RvhYrVnwv/3AtaRvwfchAJ/7Q3JNlt06sD5pODuPrvkduTJ/iagdbg
	 UzpXiFnfzh/Qzb3wK3q2moA/G8g/UcPCN7RRd1Wlfyg3Z3HyxTOjA+39QLlTX/4Wj00Km
	 swjlCzPG03Nf+MVprCsMnfdYD1Ws8syDQFzcjP5EC2/F+++HWliWKARRqie+RYQx7iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QQJi6DwE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KYH5ZEAc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EB4B606A680
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:07:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EB4B606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QQJi6DwE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KYH5ZEAc
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQ9Ri3498032
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:07:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SZDdb2msq5zH75ZYdmK4owbCkyXTkClfeZEaHr1HyXE=; b=QQJi6DwEQkAvOJmm
	+fzHVNBgxhCRVn/jkV3Lv2I+YzQTTeeHWEQkGCbLaj63C1xwBMLnVIaLSLzVIj0c
	Cbo+pI1bSHTXxUtdLUsuazoS/xjaIIGiT5kP90nB9GQariLTU8nZNvYxjnDKd8pi
	xYUzpWPtinURmr3AAihPc3SwbyQ7TqAVONz06/VE8RTufVRvKjfmPEQ6UIhshzBd
	AcCTdgAx/sqLB8hvCozbJAaKbCfrVaSGD15bYSXbgjVuw17kJWSoWhvs5TJMZDUj
	HwfZ7e0DcR1wsutuVr9MLtUO55XPFB/c2uYDvYWW8Js66HQIu4mD5Y7HUOfymOPS
	ngqtyg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jna2yrvu8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:07:07 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f5844cb60so213250285a.0
        for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 15:07:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635227; x=1798240027; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SZDdb2msq5zH75ZYdmK4owbCkyXTkClfeZEaHr1HyXE=;
        b=KYH5ZEAcErdnGCI442fP25F2UdrY1TaWKwOY/IcfSxOlJIbzPh1/0xAdgSGX1MMZZ0
         pz2Eq035+JQmWGumDWT6ueiYk2palGtTPQeL7+W83FVqTTt7UKjc2aVzk2dq92lNA033
         NMmBSI0An9CO2Qj/8JJ4fEW55mDdaWlOBKO2JY0FFZlf/WF+c/sdMgdeerN37n5fX6a0
         gNRITw9Te1/7DAdxL+8wkUXX3uTTwZKG7Joz4zTX5ZPQ9ubsvtFC1gvKGvF/V1+a8Fuf
         F6IZ2HjSrvTEoNvN+vLpPMda8lrc5fC2SVYtwHcOtTHKd3OsLK5BHaFHe3qwdGGB+FAp
         79Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635227; x=1798240027;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SZDdb2msq5zH75ZYdmK4owbCkyXTkClfeZEaHr1HyXE=;
        b=cesKSygRxc9jyChZ2hD1UBZXLcT7WyqSfYu+fhX+IVasDGEYp9tLIXxVjSbsd6mf2l
         UPvfke8l4vu9ic9Esv0gmEGZy3WuC5U2HQn0PHYFFb8cIgD/UR4FeTLtUwuhJO05vFrL
         zi+5Qeyh8ZsQ+97gXRJcBvaUgb+ga0LnDHYjxDW0ie5rDrQJGWZxY/4FG/zuxABDz9WD
         mAdGa4/aU5mlrq3PQCyC4l2SBLg6qne+L9eqcOv4pelNUNi69PXVx9c6h3GN4eLZt1nm
         o9MH1ZjrfTTQK4tSPpdm4UBnWgUTpO8vj28u0mBosijmzyXaPyZ4ddkaasUy1dEdU2mt
         LfWg==
X-Forwarded-Encrypted: i=1; AL+hErGmk0VCgpCElOHzzymAYEXVzhSQereTVs5Sh0zP18Ui28zCF0cZn3oOvTl+QxEoDoAI3LE=@lists.linux.dev
X-Gm-Message-State: AB4q+uHOJkxIyLciv0E+ARxh3A5M6dToqguegUgTIWCoLQ/eYoFbFI/O
	4DVDtyrvQ1hOP9Eo7c5iXCKHLAD/7dp7wcRkR7lg2pdclQYWodQaAqFidD1fcFMY9nqGVJfOtiy
	d3l+KjTDHS0CJMlK44rUHcV0oqbplAASKHOGudDQvsXM9um3wKvjHEWQ=
X-Gm-Gg: AZFdTZe4cKVayuRgwWZCGrt8wwa76guY7dSDw3O4kDfUgrJy4t0XPi2fM/rdFgKZ/Ke
	HrzEyo8lebzqma0tFvsLODOygHcRD6VfT/t0EwHmD7sQLtc6YWhHo1x+GyymnHpwxDyBFlGu9No
	kvgNs4WbOGIeOlPmgfch3yqctNiPriII1X8D1wt7X7blD/mcq3Hi/jzMpyQPc4mebneWg5RSrs7
	cd4q6HJLO3KYuzIAbk7aafNVBODtF+ceDGniOktLcJuuwVwVKMbScZLK5zZOahDyQ3vWR3UOS9i
	9MPMDtXiK62aete+ogCWUY+fA/exR2G9EcbM/e2LFHNgmPlW5QrTebbN4PU7ycEZSus3eJdQpaB
	y9XQMNdTEEBqXlsUyrFRvHSQNBVLWf/aXUWpPuBbfDFhZeWBnKXIp6bhFLGtXIFeJO5GhK17ZzM
	Ik2ZvQ99c3Lv1fplt6p/UVQgVRPqqlyBETIhdn2stDJXQuW4CLbphvpTp/LRygm1GA8ZB0RhKE
X-Received: by 2002:a05:620a:d85:b0:93f:4a02:ed99 with SMTP id af79cd13be357-9515c3458c4mr293890585a.20.1797635226851;
        Fri, 18 Dec 2026 15:07:06 -0800 (PST)
X-Received: by 2002:a05:620a:d85:b0:93f:4a02:ed99 with SMTP id af79cd13be357-9515c3458c4mr293884585a.20.1797635226329;
        Fri, 18 Dec 2026 15:07:06 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.07.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:07:03 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:08 +0200
Subject: [PATCH v16 24/70] pmdomain: qcom: cpr-common: look the frequency
 up in the consumer's speed bin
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
Message-Id: <20261219-cpr3-gfx-v16-24-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2311;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=8vd9lwMdtsHcTPHaayDFX+UxBcde7y9vsUETTSbh7W0=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwqKVi6iYO7aUSCW1EpBa2C7uf6xnCNBoIs/
 LGvChsGABCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8KgAKCRCLPIo+Aiko
 1ekWB/4i+szwstk+WvV7DDh+d+etWRfz8Dw73FCXBmKFqSsTsvBFn+A9/Fl+TVX+7rEPieZw61X
 uV8SRDBI3LNslG35dIZSZb/kN11i4iNWNfg2MeQh0W0tHBoNP22vCu7lu7nfqRJ6Fayr64KBvGP
 N9kkRt6GZ59Z3D/7tTe3iOa0QdyH6kOfnBMMu0QDPPSKDS9DBU8tRL9enS+d4czAeBYwdSvKDYv
 9kqrw+y/XkjDBGSMRqI3Ys5YkBRNmEw+lVPkiUIIzTUd+vjEDAMDiIo/cKpW0yzSXnWVGRFI60J
 TVrkOgELWv0mIxGb5sTAdCEncR1NqvDIqS2lVVqn9/py18yf
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXz3xyYsTDHRSI
 Mqrqln1l2Xy9WYCcuOKUAfxyTs99pU2tbkwt4G6rYVwuUWZwqG+lipQ6lguQk/uhYK+rvP14Ecx
 aDT6I985vKrO0AxCx2oPcxAsCpg76WM=
X-Proofpoint-GUID: MlA2tQNDWqt73W5t4UytzCRKyDdZQ880
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX+x8fUpdBzShM
 JgP/ZhlcSurdhI/4RXmaMLLt3QxzNGJJoRDbX3KQtoaq+OYBN6nUr71P/5RSjJscMcAD3+Oo3hh
 yoFcrHletWQ4E4UphgonNGu4eQ3IS93fgvp9vXMmRpKSBd0GdvBDQubGBMv3xfzW2hML/m1XACW
 f2AhdLDy5tobtLIFD6xa1/A08HYO1MeCFmr+YMMy6ju6LbNP6caaS3Lt2mKAuqIkLNceS9po7lv
 UVmzfxuZ1txexA2fhSmjsZto3IXZX9mT3cNY4KABiMvx23P+bRrkxR431Tlq50RsUvIYd5OVzhh
 RW0l6CVWA+f+zsWFrJsu81p7NtjM+Z8VEHzfE39VHtjZkI0SXWCC93ea9dZEKF+2kPkAk6jCcgB
 sXp7zXSLG8AGU8M+ON6ZDL5Euhg3DrRMTLfF03eVQReuf5WPgto39ov1daXPGHgaJn1md8Z2zNv
 W6sAhfpFnx5B526WQMQ==
X-Authority-Analysis: v=2.4 cv=H7dOUOYi c=1 sm=1 tr=0 ts=6b25bc9b cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=hroLj8mE8pEiJD6meUoA:9 a=0bXxn9q0MV6snEgNplNhOjQmxlI=:19 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: MlA2tQNDWqt73W5t4UytzCRKyDdZQ880
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 spamscore=0
 malwarescore=0 impostorscore=0 adultscore=0 bulkscore=0 phishscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180092

cpr_get_opp_hz_for_req() returns the rate of the first consumer OPP node
requiring a given CPR level. With per-speed-bin CPU OPP tables, the same
level can be required by OPPs of several bins at different rates, and
the first node found may belong to a bin this part doesn't have. The
corner then gets the wrong frequency and its interpolated voltage is
wrong.

Only accept the node the consumer actually kept for this part, when the
consumer's OPP table has been populated.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr-common.c | 29 +++++++++++++++++++++++++----
 1 file changed, 25 insertions(+), 4 deletions(-)

diff --git a/drivers/pmdomain/qcom/cpr-common.c b/drivers/pmdomain/qcom/cpr-common.c
index 35724815147f..af8d15355ece 100644
--- a/drivers/pmdomain/qcom/cpr-common.c
+++ b/drivers/pmdomain/qcom/cpr-common.c
@@ -234,6 +234,7 @@ u64 cpr_get_opp_hz_for_req(struct dev_pm_opp *ref,
 	struct device_node *ref_np __free(device_node) = NULL;
 	struct device_node *desc_np __free(device_node) =
 		dev_pm_opp_of_get_opp_desc_node(cpu_dev);
+	bool filter;
 
 	if (!desc_np)
 		return 0;
@@ -242,16 +243,36 @@ u64 cpr_get_opp_hz_for_req(struct dev_pm_opp *ref,
 	if (!ref_np)
 		return 0;
 
+	filter = dev_pm_opp_get_opp_count(cpu_dev) > 0;
+
 	for_each_available_child_of_node_scoped(desc_np, child_np) {
 		struct device_node *child_req_np __free(device_node) =
 			of_parse_phandle(child_np, "required-opps", 0);
+		struct device_node *opp_np;
+		struct dev_pm_opp *opp;
+		u64 rate = 0;
 
-		if (child_req_np == ref_np) {
-			u64 rate = 0;
+		if (child_req_np != ref_np)
+			continue;
 
-			of_property_read_u64(child_np, "opp-hz", &rate);
+		of_property_read_u64(child_np, "opp-hz", &rate);
+		if (!filter)
+			return rate;
+
+		/*
+		 * Speed bins may map different frequencies to the same level,
+		 * or the same frequency to different levels: only the OPP the
+		 * consumer kept for this part counts.
+		 */
+		opp = dev_pm_opp_find_freq_exact(cpu_dev, rate, true);
+		if (IS_ERR(opp))
+			continue;
+
+		opp_np = dev_pm_opp_get_of_node(opp);
+		dev_pm_opp_put(opp);
+		of_node_put(opp_np);
+		if (opp_np == child_np)
 			return rate;
-		}
 	}
 
 	return 0;

-- 
2.47.3

