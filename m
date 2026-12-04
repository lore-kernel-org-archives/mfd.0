Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363463;
	b=Htm+tAA/P8KOeQhDyTt8fzhsfOKo36/J/5jcitkj6RaH0myylPHLYa6/ZJn7uyw/tiEg
	 xne0XutrUe7qTvC015TNJiTKO7+wR3pocCPXgbtqNlMYJaLjxf/iXfrTOrvOnINdmLz5k
	 DPpCdIKkF1Ish+EL9guDJBdEzNd6bK9zXIEITS4dTIMyshPAOOTu/5KKpwNtZVQISz6NS
	 puGv06SAb+imJgTdjEUAoMsCRl4U9IOtd5OGJcammORUSTDuAD3zOhFyh0bs+JgGb9YVg
	 07AgTwnzNL4XdI1SrhjTxw6+VU/kOfCFC+lx7b470tf0oZ2ZzS+JbSSjVXjfI1PytVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363463;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EzQsAzCskEEeKeUVGuteFTF+aKk5PXVdk+8qwZvX/fM=;
	b=I/TEBLi8YD1Ijt34sAU4si4HORdGae9sLa0/3pBFrKjRtdAuNH9k8dhbXbI9Jnip+V4k
	 Z9LPzhSt5XCIPvgej5kWws39XW6HsUwtij4TdV793lVUCUsfkLtlft3aphA3o1uoFl2fM
	 1sOJEcPtSYMG5PQOzjLv34hn7y5Wm4HuuqthI+djc54uhx+JEYuXCnNf2t2YxAM+QYQYB
	 Ka7ok0qG2gtBsZdrSy/+6l2ol7m51ZDFupTd6fhYep9opuQmERaU+x6aKo9igFqK+UrdM
	 BitUE2iOsMyyfcZS0l99QeQcgIpirfrx2UsOUYKwEhaoeTdaGPW5j77ChNOdBhYkgxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T8tc8kFD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jmw+0wmp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11368606A334
	for <mfd@lists.linux.dev>; Fri,  4 Dec 2026 05:51:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11368606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T8tc8kFD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jmw+0wmp
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45GVTv2075988
	for <mfd@lists.linux.dev>; Fri, 4 Dec 2026 05:51:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EzQsAzCskEEeKeUVGuteFTF+aKk5PXVdk+8qwZvX/fM=; b=T8tc8kFDpjX1rE6e
	8SvZfrAke77ok1nZIXdKBtsLm1tEj0oaLyjv3iSVQa0XNjArmy6kiXGduCqnnooz
	E2VBh3QQY4pNyO3t78ckICNETgcEXpCpHV+MQxQOLvjPogTFRv00HG3JRvHEq0oW
	aTgh6rYCT7W2jEwuBf7Clfps21PyhZsS59Jp9PoqH37mWDc5c3Qsu01JNMQUAkEO
	Vr6rYLohvL04WG/DLLMi3JCqpsT9WnN5v2jKUqrZnIzz4Su7GF3mUwaAykH51NTc
	2YaX0E1/B1pdrbp7tHycRdhLxUF0KVueIHnPNYUJ6ZAjhu2s+TjccBpFMfnxWo7j
	+Dd8Pw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7qg44u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Fri, 04 Dec 2026 05:51:01 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b3fd219d07so583612a91.3
        for <mfd@lists.linux.dev>; Thu, 03 Dec 2026 21:51:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796363461; x=1796968261; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EzQsAzCskEEeKeUVGuteFTF+aKk5PXVdk+8qwZvX/fM=;
        b=Jmw+0wmpduLU+2nvZkUOCG+81cEkjz8KHJBDqY18BUd7jGD/4QwuLlGka01vPICKnb
         3ZzxXPIqwfsuVK6VTlgNroBO0pbmpeJUZJpimAnHnm26uOaAd7unCKlfaAr6X/z7TKbr
         Kb2vP4KACIvEfuzfMODzzpBFaEyJwDIoxlva5g7yEThIDWttDFfVjowJVthSgp48yAxK
         nHlTxeZw0vGRguhG288Y7IRO/nHcArtXTTyTyHmFP6eCUttR6wLrHBCl3VovS/GIK9ia
         d4dQgUeMrB7T5otufSc75ykU4R5xu9pocRPZNlSj29w9xt37/g7oefvdeZmrrg0zkWvY
         EIpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363461; x=1796968261;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EzQsAzCskEEeKeUVGuteFTF+aKk5PXVdk+8qwZvX/fM=;
        b=ZT0sa5XUxAFnWA5d18w802SuuC3HE909wWkvcS5Uk2CmV2sSwe1mzENZKm16Oqtx3E
         7e0B0YKvOLv/J10aFFsZzzW9b5VXcUSntkw4HGAIYFPG55+LKkwyNNWBNRlVsea9WNhU
         6RBFYPBxtKukYAbqF6r2kJcIp3XYXQodRlrjPXnPRo8vxKuIYgB/zW6YDl2856mX0gfX
         rUPtcjHE8hQgdHh9zlugz9XtMhTS+RlRNJXmUISOARCLCSWDLVSbPSe6RjdfON5upsWW
         8QZ1GfnH0ZuqH0JpnI+4zfGyHwvQ+GJGT3eaCu28KOlZ8XOWNQW5CqH3NjnaunYLBbWg
         vubw==
X-Forwarded-Encrypted: i=1; AL+hErFShdrhl9KedhZlGBRcrzgRCGCkisGUaJObeBD2OshRuIYXj674VM0XyRvtekathAMSH+8=@lists.linux.dev
X-Gm-Message-State: APuU4Z/+YvqFntNYUVyHvOaaD0PfKnzTYp88QtLwA52Em1tQkguTwo7J
	S7vAj/yl6MlY5X5IwntREXmze+QF+n5AKdsi9+niSM29HgfIaeoQ2zGL4TYhdrZEBXkIHBfGqcd
	4d8sLnWrhsfWR9OzCFyM9QX2YPY/vUkZFjM49ZLC5Ud6180ayufA6DOCPw1z+05s=
X-Gm-Gg: AZFdTZeQ8hLLFmY+RYs9djAtY8ui1Vivb4Jm6D4J9Ll+fuYc0Xbuqb0WSdncZpFWfJc
	pBHs8Ri5UO0XJj1VPogBEpptFY6lEy6jSb0XGTlYtRk40FvFPhIot8cVF1Jwiht9AeEXpiGAcjL
	GO67PtjaLZCdrCOk2ajS28fr2bKKioGS1wzS1tiIAVVQoP2Sokf8duvxdF8fhEHxGR/6ethgHns
	La85u57gQeAqIBSrXx/epl2+99Mk5Zne0ArgeINd1lUyvT2NJ9zrsCsxydVO4EwOBr+ujfIQDyC
	G5qzGwhDca/YrILlhzbd9N7UUZucYi6slP/35h6EeiFANQ58gZs7+/hPKA4pAzU7WK6vaIiQcUv
	Srlk5O8Da0NK79C6eF5iiEQvVsnSAFps5CAAvltUW7k566oMqimmn4wWtoa7sKVi54Tjr
X-Received: by 2002:a17:90b:4b8a:b0:3b5:7edc:2f7b with SMTP id 98e67ed59e1d1-3b5e0688960mr743841a91.45.1796363460700;
        Thu, 03 Dec 2026 21:51:00 -0800 (PST)
X-Received: by 2002:a17:90b:4b8a:b0:3b5:7edc:2f7b with SMTP id 98e67ed59e1d1-3b5e0688960mr743815a91.45.1796363460159;
        Thu, 03 Dec 2026 21:51:00 -0800 (PST)
Received: from [10.213.109.130] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843c25sm7584988a91.1.2026.12.03.21.50.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:50:59 -0800 (PST)
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 11:20:05 +0530
Subject: [PATCH v6 4/8] regulator: pm8008: Add mode voting support for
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
Message-Id: <20261204-pm8010_i2c_support-v6-4-55c4146e1bd4@oss.qualcomm.com>
References: <20261204-pm8010_i2c_support-v6-0-55c4146e1bd4@oss.qualcomm.com>
In-Reply-To: <20261204-pm8010_i2c_support-v6-0-55c4146e1bd4@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Dhruvin Rajpura <drajpura@qti.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Oleg Keri <okerixx@gmail.com>, Burke Cates <burke.cates@gmail.com>,
        Christian Cortner <ccortner@gmail.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796363431; l=6657;
 i=jishnu.prakash@oss.qualcomm.com; s=20251014; h=from:subject:message-id;
 bh=ZjpZrzVFwAPUF8PJ/LfMjRBlOvfyWorSnWzYxCBz4sw=;
 b=X2twX7ufL6nCthyZT3FiTWDMnqrZGMPS8cYubZH4umZQMPHR5zHnTlY7E/s5Dfl04GNuG6GKy
 k07b+FMFFVjAmKuesn0lX4SMawKbc7jtpRi60aVv85CSISBzmdWBKBx
X-Developer-Key: i=jishnu.prakash@oss.qualcomm.com; a=ed25519;
 pk=g89pXdLVwRjdTeQ+uX1QzvBO346E3hQAc1N7fcTXgmk=
X-Authority-Analysis: v=2.4 cv=Cpsq4X4D c=1 sm=1 tr=0 ts=6b1254c5 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=hgPl9QUGtXEYX2-Y5igA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAyMyBTYWx0ZWRfX5665syRb0hSY
 Gt6XHGdbnOBac9fJ/Ul3eUS4ayEjMYAIt9ddrcyQHpUdUHAAZizF+mRy/iqwJxnAiRiZRRua7YJ
 H21wU49Z5wxTwhwPcyc5jY6chIOLYWI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAyMyBTYWx0ZWRfX47IoOIKIHIVg
 EUlnZLwr8rcV4A+mr8lQxLq2nIhRYMozLjtSL95XTFYSkcsQkNxS3iIWtJJdwpLF+RFoYLcRC9R
 hQxFF/ALdj0ZuaYIeKiGwX4xySBf6yShd7r5tLQPeJQ9z/338DHRs7h4JUDd1LiSrdXQuy1HVtq
 UAUVtpSY1gdu83ywKnKM3RUPCP6WhBtgMhHGQDufSc2aZFSzTPRW/ml79Qi+TuhaYQcm7NAuFhA
 PW4CyOvlRE8zGXH/cF1C6V89GKmZCy+TijIsp0rkvltKgYyqnCyo+gzI3C9/nc80cTuV8pnOqBq
 0G5/sF26bS3sq4GpYnzpWeKXX+ppV9JfznPL3yeuBzFX3VivQokZlwYyx5um6LWDJUOlHMQhNEK
 kstuTYH7wnh036u3IxeeITagVAJv9/L3zSSpq7DV56zVS2cEqDKbaqVXkjT/mzKxncuatRoZpR6
 AhBLBR5vi09P9iE3rxw==
X-Proofpoint-GUID: W60MCzXAn2pMHkaJBf1bvF2q00-WkEC3
X-Proofpoint-ORIG-GUID: W60MCzXAn2pMHkaJBf1bvF2q00-WkEC3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 spamscore=0 phishscore=0
 malwarescore=0 adultscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040023

From: Dhruvin Rajpura <drajpura@qti.qualcomm.com>

Implement set_mode/get_mode/get_optimum_mode support for PM8010 LDOs
using the mode control and status registers to allow clients to vote
for LDO modes. Mode voting is supported for L1 and L2 alone of PM8010
LDOs and not supported for any of the PM8008 LDOs.

Signed-off-by: Dhruvin Rajpura <drajpura@qti.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Co-developed-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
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

