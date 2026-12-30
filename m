Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621823;
	b=kMOOKi8K7zW6ddzaTnRT++NxvUhtqvZHFwiFngV6WWf9OsQJ6cEAUYOtLCVJr5NBC0WH
	 U3hOQhAUOmE6YNlYli6BJCIGeIrzjCLdtiauBakKkf+E2UhIGX8XbWLm2zWtszFztUjsM
	 zSOP7vtMnhqnRoZCvUQpKq7tPq/i90KLgpLsFyOmqlFRepBhlz/RHdZv70J07H06UbOsT
	 nJXww7+tntfy8isR9dOslANZ+ex6KCuLqvZbMxXJc8yIZd6SPx4W3POvFW/Dvru38fS/9
	 /SEfi+YtNJf+HUCU/h6/FcaQpDmwtXOYoA6O1U+GSfFl6esRPYzF+yRSWeLdXaiqymg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621823;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=laKJ6aa4XmzdyIq6PjlVu67HSXWflOvfQSYcaUjuBUw=;
	b=CuUYyYpQRRJwlV+aBNEzu4u5weZcCM0F4r/E/ykx0bA852eUYXS9kxVIipnHeeUkNXrG
	 nhCZEJ7EtpS9xdJjnUe4slbLA+WZvqtan/oK63vL7dUrg19kNR3QfXjxRrfCqnfYXGgd8
	 Q360Xg05Uhz0dcWw56horY5kOvNQqpFgh9zcvM7t9Iqlh9z67Gp/gvtJGRQB/Q/msYAVd
	 9IHbx4LQtZsJT4zM3FzO0PNh4FP8ETGioYgrsOtYJSmVu6dSdqAcJWSSphUWEQI8cTML4
	 w0f3Y/Xr36+juXNXjZTZEgggnDT5YrDO4q+SJqvOKRgKLgXEQZsePunZgGy0T0d9pNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QgzESdrF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YyJ0Yu2b;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4834D606A68C
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 09:10:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4834D606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QgzESdrF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YyJ0Yu2b
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6aEpV1325366
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 09:10:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	laKJ6aa4XmzdyIq6PjlVu67HSXWflOvfQSYcaUjuBUw=; b=QgzESdrFal1g1WTQ
	jFkryfINhOiGppy74wXfh5WXf26crrYFXrlv+WBlT6VbPO6GnvsF3POnUqzHavgH
	gdYg/KJILoAczSfQbebT9/Q6J+QIbPBqlp6hbm/bloCVz8au2sFjGrDUkS6Y5e7i
	iJnoivzyd1Xmr5xZssQlb4fCvt988C9N/RR6BvnZS1t6+lUqjYeYcaTouVr9fo5F
	IrlV48Qygqkw4SgMyGdMeb1eabho1ntbwL1t9+/FvSN9CaG7WtIQm3hJUafkU1fi
	Z7QQK/Vqdsfs8Kbbrv6M032g0T2hMHs1nUJeDqS5vN+ETNPtLzDVN8f3pXSGt/mI
	Q1DoYQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjnm26bp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 09:10:22 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f58b5fe292so72557855ad.1
        for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 01:10:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798621821; x=1799226621; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=laKJ6aa4XmzdyIq6PjlVu67HSXWflOvfQSYcaUjuBUw=;
        b=YyJ0Yu2b8I/iFoswqgk/BiITrQ4CSta6peC0pxb1CabCLP499y+QwGU3VlPYQQD0xj
         XyUN9s6mPPaIBUZ10SoxQ+eS+JjEK8FefUWrKv0jwD7IMj1m6nIVT2hefvxxWvbbO0fU
         oKhU5CDVI20Lq6PUi4It9sjHG7wdJeJVmav/tmz7kFsYmn3b8J1n6TTnugu+p4kTmbA0
         qXtXT+Tfbojd5Ha6sa6gftAu2Pgv/dAuHDnxQowL//CzjU0THad+32dF2kkb01yfbxtn
         efBMRT4mK1+7EX7qt+2Lpb2BxNq3EtNAqFnZDARo1bPSfFlWTlGsvxPXmdoppuMaiLj6
         QdRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798621821; x=1799226621;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=laKJ6aa4XmzdyIq6PjlVu67HSXWflOvfQSYcaUjuBUw=;
        b=rHsKexVgEQZv+q0Vm+s6Q3m7LFAtSnudaCHUyN/rsH2/ChHSbpV8hFhhs7PeNj/dKb
         qYoTqgrpGa/a4GbLhnzpiYKv8nDRW6a/d2mP8ABe8Y+L/KW0s+S9ZRravIFzsy5Jyk9U
         U/ZTzGJIrCGDEUa0U/B5Ig3vGUn1uN8PvQ/8Vw1DKFzqvBcWOEEgL9grYjJX89IEz68f
         oinjFyaIX4amxxBuZOshQ7uURCtuTnMJuOgzGG9GrmK3CxuGY3SyMmGthB5BRQKDyDYB
         gm08Mng5uhBeVbPax1fRvtIwLXyNQsWKn6/3oAq/S4hmV9LX8h2YRPtfN62WB2IozyVs
         oVfg==
X-Forwarded-Encrypted: i=1; AL+hErEutQqBI63kpWrYReYhn/GhISslKOjCJfRHUWRjEjRDPcgAHEVd2b/Epi8nXxKHA2MsQDo=@lists.linux.dev
X-Gm-Message-State: AB4q+uEnsPZ7A+M8xQG/vbHHZzmw6nEwnX7nfmX8gMXAxd2GfCcvtvO7
	4f6vUCo04x0u+Et5S793GEggt9IwEvpD/FKlD/dLV42+M9wXDLDzvmeDbTQtgoz0ZDIlOD2adSS
	Fn0ZP2Yy104gaxkhfryKTlwtTZVPHZitbfktgCtYDca17wKOBrYJIrTY=
X-Gm-Gg: AZFdTZf7hZ1UnlQ6phikQn/iBOr5xfPrDBpvZqd3ean6QSmLjtipz9u496COyvU/UfA
	ipgoOKv+n0IKtJ2zgF1dUSTdKeJQ1uPRfe1Bm+QDhSqDPzr9XsjzgK2OLxypqhFqL8oCSka9XBi
	SF0xsjkr2acap2qTIgWNvabgyVmQ5bemHohuEjOJziGUrjHI6kdtoHCZt7YjrshVIoWzaBVjIWf
	4sVzYkp1SvFL75Mnjl9FVxNGQlyYu69owPjEXRxra58RBhf4wyiMh8atPLPOWvG1aQ2t957UG0m
	CAfH6BJUIjxPIwqowUQM8Nx4b1W3Jc53KYayJHkirRFuz+waIIAcSHjUnkXCIKFNhPqQCm1XkhX
	JfWGCfVDYmXsf025UcisfmQzHq5fnpXwnUBhryz2pkF+16WiaSutevTh/FxZ1Dlp03Ron8nwa55
	CWw466gifDi9C52w==
X-Received: by 2002:a17:902:fc46:b0:2f7:5855:ed52 with SMTP id d9443c01a7336-2f772151dabmr148699335ad.19.1798621821061;
        Wed, 30 Dec 2026 01:10:21 -0800 (PST)
X-Received: by 2002:a17:902:fc46:b0:2f7:5855:ed52 with SMTP id d9443c01a7336-2f772151dabmr148699195ad.19.1798621820574;
        Wed, 30 Dec 2026 01:10:20 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f71c35eb42sm207331365ad.38.2026.12.30.01.10.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:10:20 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 14:39:46 +0530
Subject: [PATCH v11 4/8] regulator: pm8008: Add mode voting support for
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
Message-Id: <20261230-pm8010_i2c_support-v11-4-39427d57d98d@oss.qualcomm.com>
References: <20261230-pm8010_i2c_support-v11-0-39427d57d98d@oss.qualcomm.com>
In-Reply-To: <20261230-pm8010_i2c_support-v11-0-39427d57d98d@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798621793; l=6726;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=SMniNFimxAsKvnn7/y7haIDCh6vkcbMd9IGiKZYuJrw=;
 b=HKIovNddTbvtBldio+JUnLbEcjLmW23dJc5/2MVvSR198IqWPPrI6LAK1r97V/7S0578VFrCk
 iLiCx1uiEbcAuqUCBXdqk2uCl89zedfs2uexuxHhGu3lfWGti0cuy5s
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfX6aGZV3Lc9lRB
 asN2YHVe7KnmPOeh8g3cflVO01vVahdNYYSYTiuz93Ef20L+SZbVj5mGZsgq/xrnvaQhGmHlaRF
 L1H5B767cwLp2Yal50ujz5+OXBlCzxs=
X-Proofpoint-ORIG-GUID: paDcNBRy0m_nuuH8GnEunCrmK78zgzi6
X-Authority-Analysis: v=2.4 cv=WNDqzXsR c=1 sm=1 tr=0 ts=6b34ca7e cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=hgPl9QUGtXEYX2-Y5igA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: paDcNBRy0m_nuuH8GnEunCrmK78zgzi6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfX7E6jJ99ipOCB
 C2D3ZVzZJVYqOmqpw56Dwri/rND51pTp4Ewa/P8sRNyWxv5VbD6Qu23wo6kuxcSKF3R2sYU+fYh
 GS6G2HyIBVZm1zniyW+8LYyNEiBQysmswNsaKc7AfSWYOVdmfOiMyzklmeNSovuYEeljHo8hbrl
 EVovyzGN/HvhXbM/zKjXxC+IVKZkHkWeE9+o/gKO6dx3obNS3T7OmSmLfAh12pIe4n/6X606y77
 ufHbxONIoAQd0vW0s4WbhquOY2EOgv9B6GH9OI1+/gcgvstn+Qw3HT16zRpnqOkbo3MtsiNddzs
 QYeK2X3A1dx/WkBztC/sPNYHflWy4LtUJhtXO82Q9iYzY2u+l02QpAgyLmzRdCHwvLg186BhL9X
 PlQwzO45pG7QJ/BfvzCSzY0txBIXBm7y3Qf+nSmMjz4xBLV9UxAfd+Qs/wmH8d3zyIi3auFPRkK
 Zjmt8ngJzNOai9K+B3Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 priorityscore=1501 suspectscore=0 impostorscore=0
 phishscore=0 bulkscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300034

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

