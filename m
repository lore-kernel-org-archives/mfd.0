Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343171;
	b=PiJZ435jx5qjEEiXHppTHmGsSikDgqYdpwZAJiEVpT7s10v7j2DULk+D4aA5MkjqXwFR
	 e4vRUmyLrTUa284yROtiTFt18XDVi8xDMdoKRQk6Hi5pksfYU8YWhDyN8M9H/+yzFOrns
	 CTv1+I6A9ZLKiJsXZY7UZ+w1dMz7fah+BwbWI85IpBPz9QDMKE4kI4lAOE8gEtnUamxgU
	 lpPsF2NDu94yjmQa540NYCbTLjIOcrQ0T1Re+YrUCUM+cMpSkeJkjyCX/WxBq6qirGPRF
	 6Ys+jBW8Zlet6GhquG4iroo4BIH8w1Yq5VnXcj/dRopX7b6fcrs3oMxITwTM36GVlFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343171;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=laKJ6aa4XmzdyIq6PjlVu67HSXWflOvfQSYcaUjuBUw=;
	b=UkKb4goF0ctdnoHffcrHo37pNWnwuoTV4CVKpJwDLKIw1sRKGFGqO6s5UzRxaKVJk/oV
	 8RoUdxNu0unn1ql/EA1wYvWFTqXC3NVlkzo0kaKg1qBpTyyQiXPB/pdrY5TAptr/oILfM
	 4PyQVTCf6Al/IG2iKU488NMGNX74vDEj8in3CCFzvcuGY8S7lXhytm/03Wj/P2A/8uMQ+
	 oPA0X0QUBL1Oj5LnorLsbU0JuE29kYsc4bIv++GVwVz6xlCg9sh3/C+QAKUmpl3P10may
	 qwxIIEbtEQsNSt86OAFo6Pjst2vduZKqJYeK8FVqPehGgu6hHFkPEQJE1VsXJ3JWnOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jqZIQ7Aj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b17epzQA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6152606A339
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 13:59:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6152606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jqZIQ7Aj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b17epzQA
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1DJu2602885
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 13:59:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	laKJ6aa4XmzdyIq6PjlVu67HSXWflOvfQSYcaUjuBUw=; b=jqZIQ7AjOQLaone5
	gHoyR+tSej/NC07FoHgw5h6PxahVtEAabj7pY2SggHMb0lTET23DIAFEazP4km6y
	9Zndhxk0PAqndGLH37ISHbLc8ancD/1Zyox4fDdnxLIVEwgJhMU9yLPjuw+5oNHB
	UqIicMedWppauna+XNIDKFLSRLsm/S8u6ctsT3V9g51Q6RtMe+2DYlEFz6wu4jZL
	oDlt6T7C1WWac7SPwNe2V8AzynsxNWEbhKhRAyf3ZP9LWJ21RI0bBQrPgnJhdiLz
	HapJBvQcrCVYfGxUWiH+3M8Bi+iNPl9B9qCmU+pZIl3ieIgOsgjrQzn+B0qzKaOq
	Bg/S1Q==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma1vf4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 13:59:29 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f17334f36fso8151055ad.3
        for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 05:59:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797343169; x=1797947969; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=laKJ6aa4XmzdyIq6PjlVu67HSXWflOvfQSYcaUjuBUw=;
        b=b17epzQA/1eKpmt/2vRKlBDY863oV8I0A8IEE3mVARwJOhVLe0NnxyUFA+t3XBTyXE
         fCQ5SRLdYHkxhUADXUJu96XXyya5uaptr41SG+WcgffFbXO33pdaOVrkPh8NEODZgngN
         r5zfq7QmSAC+ENA3sf807ei5k5Eb5DhIcjG/4mWsHOnyTkuO1agwMYkSn9eOlsBo2zBv
         lrGDJxSYCjmGvslQevxvhsAg+9NBp2kP/Wk5dLuDIQN4kJAmMOVA4uBJiKF78ltjGEf5
         4KfiHD6k2npO7pgy9Po3PUDs4Adf6W6MxVL5MEbQnh9gd1F7XvQ4fSU8R580SqvlV4mi
         ctQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343169; x=1797947969;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=laKJ6aa4XmzdyIq6PjlVu67HSXWflOvfQSYcaUjuBUw=;
        b=gNH0n919ClF8uODGOKtvrpA5DqMBv+ImcLc4jAXqu7PasTl1evLuhLbzYhds3vbKsS
         AEt3HD8lcwQy4ZQ5yofgwDoof7TDCodbGF0bSF4a7JL3yQOmf6ijOeQrfkQtGUw93AxS
         AD1HESV6gK9IqH6HUggr5NGg0dzU2UwwrXAV3j3RwrclR2liAVRG7f0evLoICNsqXRQd
         MaEjy8+k1sOpFiVs5FpYbXLsUOufBnjx2Mbmhs8Etd3J/PN8dHkEQgMjs13HMp7O7tHS
         uiQ6F1nFGd1DtKVgBkvH1ducVzTCKI7nq6VSaNTgC3wAXkT7/Bwr9xNLRLyjyN7U5M/z
         /F6Q==
X-Forwarded-Encrypted: i=1; AL+hErH0owUVkysnmcg1YVRQ/LogMkU3orSoLyu+cwaVMImwvyJETweWSoM9t0MVw8svkJnyRfQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uF/uJf7Jcq52TRBvUwc7jUOKsT59hR1fmx+SNB9ss2jvC5C7gzY
	P6sEarN6L/niehAKWeYT6eX8dEmO5mYOl34fvc6zBMjhsjVCvQfJhadVUJfOwGIVR/zDL3mLAoF
	xcvKMSZE79MSKfpi1sTFXNuiJSAWrpQnLhjm7P2pHV/8JBaZNa6PUAQk=
X-Gm-Gg: AZFdTZe2K2q5vhqS00RZAuaELJUTjMQsL5C8Fp2GJrM+WrLdHqYl7eU7qI9wxpSB9nS
	ZVoueKI1gkMkKP5E0dX5VUhah0fntahzdd8PCAD/ptgXtv8QSb+ghax7KCbrFBDcPvyk5vZ8RX7
	JAd60NWJ/LxoEzfyei17F40L8HPUZd0hMCMCgPPBbELddWqwN+Z6Q/BXHd84uLSKbZOU5Ql6n2T
	KU5oB6FQbSMnJZi4JdxE8tm+VCag/kDCYy1fVlmvZ8T5ZUd+kL5DK9yS3vwsvrWoLSGpNo82wpZ
	MZQN6mrSx3NhNu7v7JZn84hUZz7RFSX4HjPWWr+7vLuGJhaNxPee9p1fet8cWpTHSkhuVwFiEbX
	e2qebUW9Z1R7pPVfWAXtYsTzoB2bsrxVKlH5/p2bIPgyFJJWCxB3OBcMwd4iYSsonYYTkwnvGhB
	vkM881McLqHQa3
X-Received: by 2002:a17:90b:1a8b:b0:3b4:ab19:ae01 with SMTP id 98e67ed59e1d1-3b93147a244mr2258327a91.21.1797343168717;
        Tue, 15 Dec 2026 05:59:28 -0800 (PST)
X-Received: by 2002:a17:90b:1a8b:b0:3b4:ab19:ae01 with SMTP id 98e67ed59e1d1-3b93147a244mr2258307a91.21.1797343168212;
        Tue, 15 Dec 2026 05:59:28 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbbe5esm4318857a91.16.2026.12.15.05.59.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:59:27 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:28:45 +0530
Subject: [PATCH v7 4/7] regulator: pm8008: Add mode voting support for
 PM8010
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
Message-Id: <20261215-pm8010_i2c_support-v7-4-928aeadb71e7@oss.qualcomm.com>
References: <20261215-pm8010_i2c_support-v7-0-928aeadb71e7@oss.qualcomm.com>
In-Reply-To: <20261215-pm8010_i2c_support-v7-0-928aeadb71e7@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Dhruvin Rajpura <drajpura@qti.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797343143; l=6726;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=SMniNFimxAsKvnn7/y7haIDCh6vkcbMd9IGiKZYuJrw=;
 b=r+UI/CHI61ddFwqJVQKDJToz931k9+748KWx0OloDrSUVLe+dRTzk2tSceYfznhOCVXUUl7bo
 H5mdDmQxm9GBC2ZfenRgNWOmPM6+i2rUbMgymP4FODT8gLUq2GSVwLI
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX0UjStSZk5k1Z
 xMCpKJVr0emXzo+gGWBBeTeEf5+xoZiDfNkFm2nOZcy2IW6KnhxngS/UxakXj5q8bKRZ6kdjhW1
 uiqyyh1wPSyzZ+LKaQiyRyUNV0J3kc8=
X-Proofpoint-GUID: Bi7pi_Tw0cycKKRQVUojhQNdvK7Z13A3
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b2147c1 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=hgPl9QUGtXEYX2-Y5igA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX0Cucjfo/uauu
 uE3sphmgCe9tOnRbWJW8CnAxRk1JekPM/S/vfB/BK2Y+5i0S4m4L0+g8kd99owQewMArkyGdnmL
 Eptdd4yfnJhMDBpI/lH81vmK7LKUVFRA7UzGtRFvePe93dlcTWv5w+IsCnpigBdTFW/UqvVvRbd
 FxcOO2vHTqZdVZiMPqNJBG1XV4Q6mwsl9QH/4Za/4wgc7QMsVpmfn+MrGqqxX/00VPSy9+UjwDl
 KJIoqEH7+uwXDaYfwyHUVMmv/Az6DlHnpZsKALajO7zsmKFQzMOOs6iWmi9fmdgLHhExJmC+XRh
 K3nS7YF7Shr05NMGevycmX9oh4ih1hzaCsKb1E8jIn7oXYOdsBdgW8sSPJktjjsy3Lwgnt3QEaZ
 uEXjcLLLPrGsi4OTsYChzWvp2rpM62RUqf81FXmtyr3OJzAqbkqunBRjr9eyWRUuO6oK4ztR60G
 gbG6QFmGwrAMcGZ1uEA==
X-Proofpoint-ORIG-GUID: Bi7pi_Tw0cycKKRQVUojhQNdvK7Z13A3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1011 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150055

From: Dhruvin Rajpura <drajpura@qti.qualcomm.com>

Implement set_mode/get_mode/get_optimum_mode support for PM8010 LDOs
using the mode control register (LDO_MODE_CTL1_REG) to allow clients
to vote for LDO modes. Mode voting is supported for L1 and L2 alone of
PM8010 LDOs and not supported for any of the PM8008 LDOs.

Signed-off-by: Dhruvin Rajpura <drajpura@qti.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Co-developed-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
---
 drivers/regulator/qcom-pm8008-regulator.c | 105 ++++++++++++++++++++++++++++--
 1 file changed, 101 insertions(+), 4 deletions(-)

diff --git a/drivers/regulator/qcom-pm8008-regulator.c b/drivers/regulator/qcom-pm8008-regulator.c
index 0ea4ac016dc2..027d8dad5c06 100644
--- a/drivers/regulator/qcom-pm8008-regulator.c
+++ b/drivers/regulator/qcom-pm8008-regulator.c
@@ -17,6 +17,8 @@
 
 #include <asm/byteorder.h>
 
+#include <dt-bindings/regulator/qcom,pm8008-regulator.h>
+
 #define DEFAULT_VOLTAGE_STEPPER_RATE	38400
 
 #define LDO_STEPPER_CTL_REG		0x3b
@@ -24,6 +26,13 @@
 
 #define LDO_VSET_LB_REG			0x40
 
+#define LDO_MODE_CTL1_REG		0x45
+#define MODE_PRIMARY_MASK		GENMASK(2, 0)
+#define LDO_MODE_NPM			7
+#define LDO_MODE_LPM			4
+
+#define MODE_CHANGE_UNSUPPORTED		0
+
 #define LDO_ENABLE_REG			0x46
 #define ENABLE_BIT			BIT(7)
 
@@ -31,6 +40,7 @@ struct pm8008_regulator {
 	struct regmap		*regmap;
 	struct regulator_desc	desc;
 	unsigned int		base;
+	int			hpm_min_load_uA;
 };
 
 struct pm8008_regulator_data {
@@ -40,6 +50,7 @@ struct pm8008_regulator_data {
 	int				min_dropout_uV;
 	const struct linear_range	*voltage_range;
 	int				n_linear_ranges;
+	int				hpm_min_load_uA;
 };
 
 struct pm8008_match_data {
@@ -71,8 +82,12 @@ static const struct linear_range pm8010_pldo_lv_ranges[] = {
 	REGULATOR_LINEAR_RANGE(3312000, 31, 31, 0),
 };
 
-#define PM8008_REGULATOR(_name, _supply, _base, _dropout, _range)	\
-	{ _name, _supply, _base, _dropout, _range, ARRAY_SIZE(_range) }
+#define PM8008_REGULATOR(_name, _supply, _base, _dropout, _range)    \
+	{ _name, _supply, _base, _dropout, _range, ARRAY_SIZE(_range), \
+	  MODE_CHANGE_UNSUPPORTED }
+
+#define PM8010_REGULATOR(_name, _supply, _base, _dropout, _range, _min_load)    \
+	{ _name, _supply, _base, _dropout, _range, ARRAY_SIZE(_range), _min_load }
 
 static const struct pm8008_regulator_data pm8008_reg_data[] = {
 	PM8008_REGULATOR("ldo1", "vdd-l1-l2", 0x4000, 225000, pm8008_nldo_ranges),
@@ -84,9 +99,10 @@ static const struct pm8008_regulator_data pm8008_reg_data[] = {
 	PM8008_REGULATOR("ldo7", "vdd-l7",    0x4600, 200000, pm8008_pldo_ranges),
 };
 
+/* LPM setting is supported for only N-type LDOs of PM8010 (L1 and L2) */
 static const struct pm8008_regulator_data pm8010_reg_data[] = {
-	PM8008_REGULATOR("ldo1", "vdd-l1-l2", 0x4000, 172000, pm8010_nldo_ranges),
-	PM8008_REGULATOR("ldo2", "vdd-l1-l2", 0x4100, 172000, pm8010_nldo_ranges),
+	PM8010_REGULATOR("ldo1", "vdd-l1-l2", 0x4000, 172000, pm8010_nldo_ranges, 30000),
+	PM8010_REGULATOR("ldo2", "vdd-l1-l2", 0x4100, 172000, pm8010_nldo_ranges, 30000),
 	PM8008_REGULATOR("ldo3", "vdd-l3-l4", 0x4200, 80000, pm8010_pldo_lv_ranges),
 	PM8008_REGULATOR("ldo4", "vdd-l3-l4", 0x4300, 80000, pm8010_pldo_lv_ranges),
 	PM8008_REGULATOR("ldo5", "vdd-l5",    0x4400, 296000, pm8010_pldo_ranges),
@@ -134,6 +150,70 @@ static int pm8008_regulator_get_voltage_sel(struct regulator_dev *rdev)
 	return regulator_map_voltage_linear_range(rdev, uV, INT_MAX);
 }
 
+static int pm8010_regulator_set_mode(struct regulator_dev *rdev, unsigned int mode)
+{
+	struct pm8008_regulator *preg = rdev_get_drvdata(rdev);
+	unsigned int val;
+
+	switch (mode) {
+	case REGULATOR_MODE_NORMAL:
+		val = LDO_MODE_NPM;
+		break;
+	case REGULATOR_MODE_IDLE:
+		val = LDO_MODE_LPM;
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	return regmap_update_bits(preg->regmap, preg->base + LDO_MODE_CTL1_REG,
+				   MODE_PRIMARY_MASK, val);
+}
+
+static unsigned int pm8010_regulator_get_mode(struct regulator_dev *rdev)
+{
+	struct pm8008_regulator *preg = rdev_get_drvdata(rdev);
+	unsigned int val;
+	int ret;
+
+	ret = regmap_read(preg->regmap, preg->base + LDO_MODE_CTL1_REG, &val);
+	if (ret < 0)
+		return REGULATOR_MODE_INVALID;
+
+	switch (val & MODE_PRIMARY_MASK) {
+	case LDO_MODE_NPM:
+		return REGULATOR_MODE_NORMAL;
+	case LDO_MODE_LPM:
+		return REGULATOR_MODE_IDLE;
+	default:
+		return REGULATOR_MODE_INVALID;
+	}
+}
+
+static unsigned int pm8010_regulator_get_optimum_mode(struct regulator_dev *rdev,
+						      int input_uV, int output_uV,
+						      int load_uA)
+{
+	struct pm8008_regulator *preg = rdev_get_drvdata(rdev);
+
+	if (load_uA >= preg->hpm_min_load_uA)
+		return REGULATOR_MODE_NORMAL;
+	else
+		return REGULATOR_MODE_IDLE;
+}
+
+static unsigned int pm8010_regulator_of_map_mode(unsigned int mode)
+{
+	switch (mode) {
+	case PM8010_REGULATOR_MODE_NPM:
+		return REGULATOR_MODE_NORMAL;
+	case PM8010_REGULATOR_MODE_LPM:
+		return REGULATOR_MODE_IDLE;
+	default:
+		return REGULATOR_MODE_INVALID;
+	}
+}
+
 static const struct regulator_ops pm8008_regulator_ops = {
 	.list_voltage		= regulator_list_voltage_linear_range,
 	.set_voltage_sel	= pm8008_regulator_set_voltage_sel,
@@ -143,6 +223,18 @@ static const struct regulator_ops pm8008_regulator_ops = {
 	.is_enabled		= regulator_is_enabled_regmap,
 };
 
+static const struct regulator_ops pm8010_regulator_mode_set_ops = {
+	.list_voltage		= regulator_list_voltage_linear_range,
+	.set_voltage_sel	= pm8008_regulator_set_voltage_sel,
+	.get_voltage_sel	= pm8008_regulator_get_voltage_sel,
+	.enable			= regulator_enable_regmap,
+	.disable		= regulator_disable_regmap,
+	.is_enabled		= regulator_is_enabled_regmap,
+	.set_mode		= pm8010_regulator_set_mode,
+	.get_mode		= pm8010_regulator_get_mode,
+	.get_optimum_mode	= pm8010_regulator_get_optimum_mode,
+};
+
 static int pm8008_regulator_probe(struct platform_device *pdev)
 {
 	const struct pm8008_match_data *match_data;
@@ -186,6 +278,11 @@ static int pm8008_regulator_probe(struct platform_device *pdev)
 		desc->of_match = data->name;
 		desc->regulators_node = of_match_ptr("regulators");
 		desc->ops = &pm8008_regulator_ops;
+		if (data->hpm_min_load_uA) {
+			desc->of_map_mode = pm8010_regulator_of_map_mode;
+			preg->hpm_min_load_uA = data->hpm_min_load_uA;
+			desc->ops = &pm8010_regulator_mode_set_ops;
+		}
 		desc->type = REGULATOR_VOLTAGE;
 		desc->owner = THIS_MODULE;
 

-- 
2.43.0

