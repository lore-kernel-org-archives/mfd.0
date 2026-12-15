Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345512;
	b=qjtbP0w716v/naw//ySEUeqBqTrO5xgkggTcRXUexTJkemN4g1JbfmLCbUehpNAqpp8w
	 nC8FUjM8L0DoChITIRnpHWa63KP1KNiwIA1ONu8PKrcpSPaouiAfIW2zYXC6L1s2Zi8X/
	 MkSfk2i5NrXPP0sgYoTEF9eaqvLiK+/7TVHGMMG0o5FrN/xlOs+a9uv5agJ3LmLFENt+Q
	 vbeagkIhvzrzTKPnzfI+OhjA08ScNbr2BSuUH45XofOCJY+ZC8oVkLKsEQLrEIXPOki1V
	 +D4GDjxyyGCRU9DmWuze6sVYVXuERFIZdKAXdnC6OZ2kEcbtAV8bWZX9O4asFhHU/SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345512;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=laKJ6aa4XmzdyIq6PjlVu67HSXWflOvfQSYcaUjuBUw=;
	b=R0cz7TS6i/xipq6uelWBVE4kJDdlamsIKclh8A/Z0ZYQEqiVVVNVfcqyyT6+sa2c0+ig
	 TGsTHZW4Q2s3oV+legv9gSb8YIjgj9ykwGzCHPawImZmzowzk1WxShYw7hm3qn/dH+8G9
	 galn6K8PghdOdoD1TDz9BJTkB/1osD9cgCzIgxlMr/Gt3E2eusGkKH3v+O4hvZSsKlt6j
	 fS57KufHxUoAs8VzpMkaEat59J54VWaMVVhK3hzLLgzEIlu1W3XoU4heFDq6Eq9+51lEh
	 xc4fDZ9Aelax997IotWGQ6VmBMojbYcDsYz2QVfF2XY1cF923kQYc/s8kMsUmzrksQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Kc95d8sv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ph1jfmCs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE32D606A685
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 14:38:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE32D606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Kc95d8sv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ph1jfmCs
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD190M1238304
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 14:38:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	laKJ6aa4XmzdyIq6PjlVu67HSXWflOvfQSYcaUjuBUw=; b=Kc95d8svGvK74pzV
	hE5/SUpvEC3SJQQDWjBkL4nOLktnSxGsbOAFhLSrBgKLwIkI0nVIRo2mMytV8rCz
	dNT2lPVRkSDETS5PzHg7EAgfkj+dRVupMco6CnVSKGX0uqVZ7OAEdzCt4I//qKPy
	83nZdMKYfwxydDlBCJIbKlbYp+07OYl9+aUoJRFsDogGy+UHT0peVVrw+avVZH4q
	K0x1J1KzZPBJuRAWwCK02a3FCiXBIIVWCaWkV7xz0tuA7RVEO20HJ3+iATMCQAx9
	4XuzcLzYMd6xEZSe8kirCsgdmq1qPTW0QL++sWyhRvYHQgrmlYmGYYTDj/W2PcEp
	Lmj3Yg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mjd79-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 14:38:25 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8b930598cf0so1367053b3a.1
        for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 06:38:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797345504; x=1797950304; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=laKJ6aa4XmzdyIq6PjlVu67HSXWflOvfQSYcaUjuBUw=;
        b=Ph1jfmCsz/iw511BLDnfFo8xOJFqT0XstoWxo4zghhQ4qE3OjpyIwP9Gs/KPdnur1u
         59RhJe691aCbh+t5e3MX4v8880Ov2YCE8toCT7qr5b8TSt2H23ZfpuXL3S52tc48xNJl
         lB0Ac7zJXGbmVs5/nxnc/rYX6DOtTellWTEBa7Lk2ZgQxh6hCc94MJNuWsx1OCbUS2If
         2UtO4sYNCTKysYCMqZH4Wp/I+E7UhpBfXhBHw8PUOQH8awMqwDLUWoY/zN3T7UNqDjTq
         4G0g96nZ93N+6VX+SGgqPy1ctScRy5uX4xtnreRoYf2lx+gQWUa3Ms8FqHd+n+cNfmeA
         72Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797345504; x=1797950304;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=laKJ6aa4XmzdyIq6PjlVu67HSXWflOvfQSYcaUjuBUw=;
        b=j2yez7dietY/VMSBchvEOdNlauePuS1qrKtNcE+W0m7W5j8ix9Ymw5I5TviB8ydsWm
         Uwl3uZQ2Lt3602nKHY707YgZhMxIhdkixz0C/9X+Q7V1FEBwZjiLUOvzLYtvzJYMo+Q0
         pbYMNFQPftkegFzNZ3ay7hApbA/KjWcgxhUkGdm8LDmbKI49FBcqBw/ac8gPhIB2dF0X
         /G3eVAK194U6FxuD7BFPUBnVizjVgQPgPNL49fSuHOM25tj1C3FXK6EYEqUyz1ZWrVdM
         BpVw95525st+qI88W25deRx+2+7sFcUb/u9Kie9ygnRBpMcZYB/UvMj92Em3dUmvJkGR
         vKXg==
X-Forwarded-Encrypted: i=1; AL+hErHoqWfydWZFzW8EM/yw3fyOHM0C2ObbZzdTx945ThykzuqYVSIGDzbgRm5USwnaKGNR+AU=@lists.linux.dev
X-Gm-Message-State: AB4q+uHWjWh83OUPjS6I3BgxoRv0nIKWB1m2xiMP6tO8Z4bNWsVeSi55
	/LgahlR+6/zisxPSCHytmgMZ6GXIiaUy5k5ldFNmzkKuyL2fpVI22OE5YBoIp9ihL8z5LScFxCK
	B0IWYs9dQ3zjTHHgPQHPhmX60yg3Po42pmVIPrIsvGE9U2ND+HG8FgqM=
X-Gm-Gg: AZFdTZclQ6jOSjv2P55IWJfCC1SAcodTn1EfppskR7thPPHCaTqhF/GztLJe4nsjM+k
	3Mgd7ENgvVKcgyZ6asRIasHp6eWREkrEQ2RbGHk5CYGXcb3/iVaRhPPADJfQ+fzRAJV77rILeNw
	zLBHIHKUSA+JI/9MT6M1BAm6aR9vhrw1WDIZp7mHBrs1L9k2u3sSudyxdMRlfVbXPkk9JdQ6eYQ
	tweKbvWiUSmgX4vEffEKRDhWVM8ZiW4ZssmSmt7vn3Qao+2Q5Mq6EB8gTbg97dLgHW7Vhyr3eAk
	dTsMPFzuZWUgDRB5WPLl2BG7r07Orb/mMlai0N+OeoJ5R5Y8aaGque7HSBH7ahPRs9C8APvA/S9
	N0+BSOQeHomwYOdkFSzVSKQFGlzUMnbidXwekGq7PmhzxR/iH8bF3bjhmIWLup6nz9pOI3DRV5u
	kZMuxMrmCWMuEf7A==
X-Received: by 2002:a17:90b:17d1:b0:3a8:185:cf40 with SMTP id 98e67ed59e1d1-3b8e9fe1aecmr8640152a91.10.1797345504428;
        Tue, 15 Dec 2026 06:38:24 -0800 (PST)
X-Received: by 2002:a17:90b:17d1:b0:3a8:185:cf40 with SMTP id 98e67ed59e1d1-3b8e9fe1aecmr8640094a91.10.1797345503833;
        Tue, 15 Dec 2026 06:38:23 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b90bc98bsm15292878a91.0.2026.12.15.06.38.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:38:23 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:07:52 +0530
Subject: [PATCH v8 4/7] regulator: pm8008: Add mode voting support for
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
Message-Id: <20261215-pm8010_i2c_support-v8-4-bcc15d4e5c75@oss.qualcomm.com>
References: <20261215-pm8010_i2c_support-v8-0-bcc15d4e5c75@oss.qualcomm.com>
In-Reply-To: <20261215-pm8010_i2c_support-v8-0-bcc15d4e5c75@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797345478; l=6726;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=SMniNFimxAsKvnn7/y7haIDCh6vkcbMd9IGiKZYuJrw=;
 b=vjWKsFPxqIxjn6aHbEKPFsX3qws7i30vLVwUwrLICE7v34A2Rsn0QSjdEugz9bgPdOOUp0GzO
 xg1LlWzOd84Ahde7aMWQqd2sUWps+ypJpCTo8lDc8ejr2/Ha98dEQn7
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-GUID: drKDjJ9Gstrq5AuWGKyH2SsEoWc3jJEL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1OCBTYWx0ZWRfX/laj/dFDcSaw
 7XkHIJrIcjx8H6bQirtPxD02GaMsTNYVNdgiSTF2AlsMKLdnuqMddQHXmCRIm5+tZBuffy3CEwp
 EzQv+zPcLjDq+YRZo2RF/+7zoV186pJG9lohVl5V++gh7xgSV+HRAZbt5+q0QzEoQDoN4hz12fp
 b4PUh/FJbzjdEYy/1GFv2eU881QpnnSAvPtzL0cJoK8kiK1hG/GkE79wwCL8O9MgIR2tFFltITZ
 nC/wvyB8YfURp5j3PUNZAPfhJD8Q0toGK0Tz4dMvp8e9VRZCBj1pUPaDfTBxov4hwcSNYhzq+bC
 rw1SMdKJ3LJsHlTy+qVEtrSm5r1R0uLQekn8SOvC0HRsGr7R6C9/ECgIxYJn+p5o2EZgDw7h4Ur
 iwwwVT+pWw7/hlNUjEO5oWGIRaq37yz3jIPRJQ0I7aFYD7meIJbHhA0G04ibX8J8LL+1kGlxFUm
 Q7yt3FMPbfsaKVpi4Mw==
X-Proofpoint-ORIG-GUID: drKDjJ9Gstrq5AuWGKyH2SsEoWc3jJEL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1OCBTYWx0ZWRfX4/Erg3IZh2PP
 KK1OMbOLqRZhT7mWalXfRW0HM1F21M+neLNjeqNubUaNCxVP4wID/ef2PnK+rSDAC3aBD0R+zJz
 q7p7fVydar1QCLRYijhv1Piy9lOIjEk=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b2150e1 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=hgPl9QUGtXEYX2-Y5igA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150058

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

