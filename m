Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594274;
	b=Ewg+Fcc887/jFrcx/ZaZz/00jmhfAUUI7EuWuxn0lcSwOK5YYdeEGbSYMxlbE7/IsCtn
	 lXXgAcr4/IpyTJzdJ7vT10NN7L0BQhxn6/OEhe5eHKZUW/kWLxctO2OtZgX7cgb1LyqOn
	 qi3+ZKldD8gS2pdCwjHwepA4rNcSc7bJZL1SsJKYfHzO+IZZji0nHOt4nB5rQbK5B/16W
	 ziINFVrIA9b9auMS3jz3gRy/O7ltDup9sd1c6RhXcFi0VforqAMOhGXLDOPFfouYcTM3c
	 ejCfDNv5GBiRARyuQyKIgMeXtGBg6j9epLf6hZuyWZfnyEShw5cxSTeUX+R1rAd5myQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594274;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=laKJ6aa4XmzdyIq6PjlVu67HSXWflOvfQSYcaUjuBUw=;
	b=g9yScKB/KY+cZ2BMqWlepSfggTGa9pb9wXMxaB/2hEnqBixGDJtOa+6+Ywflp82jDdOb
	 bxaQu3YyoumYX87Tdu8ApQi5i5HMUYvlGdZ5p0PBxr8wkr9sWBxXPQWlQR0Lw5FiZTwX4
	 jPi5bwp7HrUOD6qkbXmIrAMBllBw2VFm0DAVGpDUckWTGj3A51yL4gbtudTerZjWW4r+I
	 ok8qTFKO5d7HffPxoH+F6S0GFF9n3HrH5kUfM/DUF12gxNjC/KRHOFt3Br/4MIqp08B8E
	 hZQ8CHdinHXpKCZe2cgQmkbwI6KaHVI5PBCdczIAnv1TqsJ3bd3QdWM8PPHXBSn9g6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ClHEpQUp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=deeglVhF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F2DD606A32D
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 11:44:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F2DD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ClHEpQUp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=deeglVhF
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfkcv3727355
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 11:44:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	laKJ6aa4XmzdyIq6PjlVu67HSXWflOvfQSYcaUjuBUw=; b=ClHEpQUpFLb5vqXN
	ZrTpZlQ5CgaiS8n361SCH0M0n41kqZVHcJ+TXVJCmBYOeiZphhFdOG3LFDRdrXPr
	s7mIIYmcHm+KGgeSKgbJoEnxZAZ41Hq5bIADGn8UWetvqZD5isWzoF+RLj8yr1jW
	s3Pvb1kZENQkOStvJtL/IOLpJ4R2UhP4tE2Uh5m8sO1zxtzlC9Xb/AnvV1p/bt+S
	frSjTJUxyObeHJ8bVFz7rXsa+s461p3ychcuCYU/fgiyW2UHQFrDuYD0M0ZYYt7w
	bakurnVYzCDdDV4vF54ClumVI1Hit1uKgxYJg5CDjMTKN1anYoFjp6qyJu+sSpuz
	cgekLg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea983h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 11:44:33 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b539019e1aso1658853a91.0
        for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 03:44:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594273; x=1798199073; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=laKJ6aa4XmzdyIq6PjlVu67HSXWflOvfQSYcaUjuBUw=;
        b=deeglVhFaKUlpb4na4gu45u/+O/BFpRvt4pyg3hXxQJSa8ZRPP6ShJZbq0CIhNZn70
         iE9M47x5RppfOCRIoIGxV/tatPLAohPE6D5LnULERGXUTS/94isGdEYlTRyRJYiVADQo
         alt2XUtzouJlG1Zf4yJ6sU0iQ5qcEf/Ea4/aHuc6XXeox8mh2qqEczavioKTkcfU0OJE
         0EC8Nexyg7rF0TjhxaLE3YkzVy75ZQFsMP6ujJSmZAWVZwJEi/HLc82C6K0FRCq+38KE
         M9VOpI7v42r2AzNA8pCbmy0xglTuQiYOeNBaL2YHqU7nbefKczrWA+oYU13pqInA6Q/e
         7PSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594273; x=1798199073;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=laKJ6aa4XmzdyIq6PjlVu67HSXWflOvfQSYcaUjuBUw=;
        b=rpIGY8/4BJ8DTZP825hQ+N+fOC2r/QayvPOFTt9bjeQWZDyxKXQGXbEC1PULXjOUia
         YlASTJRv1MOftyfMH07VdC2KR/B511S4gI2mdFlFQCQPExXleELLcuPT0siZpXPQmWUh
         p9KgqotI7yWVU0I+6G28HWrdSGf/1bPFdWl2PEHzgs6YmRUnkoncl8ySTFp/PUrg+zXj
         qvEHTagO15u+ETjlyHIccgufFenC+QNIcLPMUYNY6xTNoARDCyh2v3QNNrsPbPxuX4kV
         xTsM2Wy3BMq2kiT9Xbiy+1gxwtHzMlsI6NP5XvC5ZBYGCuaz0WZyySj8zBl5/6NVEKuI
         lmEg==
X-Forwarded-Encrypted: i=1; AL+hErEHppVO/T+Ckn1vJNF93GRHh/LR+hKJeDQN0iOwxhvl05hSH4WPWGsNhzK+zQtts2I6eB4=@lists.linux.dev
X-Gm-Message-State: AB4q+uEDRecsjdJQhFnmtBMp+t483a37YkEKU/xE5V5m756Yw8Ht47o0
	73Sp+RidSyAIcbBm/0qz1QpTyevy/UYBVz8ffKOC8/S41oHNvZLbazjkMIHDDNckbyRdcT5qkVL
	0olt12HizfeZIVMuGWNx5+10H/FakUAlpM2mGyAVHKWAWX1z4rH0wW24=
X-Gm-Gg: AZFdTZf5yEG4TstAOt4Va+vfVGOfd9MH/LEk5qC2N/60h+WLNtXSiPk/APiaEXMNKRz
	WTKlegaZtC3tADnE+H4T4UsPxjz9bl5EZHqNBbP8TLpl9ow1h1WDks+t2e8Ze9z6MiJsQ2AoWLC
	0UHsCI5A2eg79+eX+yFYfcyRsqKh6iUx4hD+jWdpEJ8Ddv+RZb+OLX/4BPlawNNLZy3cO2KXadf
	rpuJ/K5yoaCEB4hUHA+EBfJg2jrr9YfPsT7i4Pao1znu1h/a1gc0xN28e5ac+PZfyhpgNqFtKSE
	u+GTpWgi6BBcVNI2urxfzJnBZaUG2LfaScBarzNRcqUPwAmIS6VduaSjn2ZAUYUFwATGKhtHeYl
	Cf+p4PyyeRNj87b91ltkN5/PO05/g/DjrO6mxIcM2FDHEdsPsI6qTSi4YSo7d0hOApdL0EWe/Nr
	Sq3MtbUD4T/22YNQ==
X-Received: by 2002:a17:90b:53cb:b0:3b4:1621:ba5d with SMTP id 98e67ed59e1d1-3b96ffcbf9cmr4582033a91.38.1797594272720;
        Fri, 18 Dec 2026 03:44:32 -0800 (PST)
X-Received: by 2002:a17:90b:53cb:b0:3b4:1621:ba5d with SMTP id 98e67ed59e1d1-3b96ffcbf9cmr4582012a91.38.1797594272167;
        Fri, 18 Dec 2026 03:44:32 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b95ed7sm22102515a91.6.2026.12.18.03.44.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:44:31 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 17:14:03 +0530
Subject: [PATCH v9 4/7] regulator: pm8008: Add mode voting support for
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
Message-Id: <20261218-pm8010_i2c_support-v9-4-d2559081e265@oss.qualcomm.com>
References: <20261218-pm8010_i2c_support-v9-0-d2559081e265@oss.qualcomm.com>
In-Reply-To: <20261218-pm8010_i2c_support-v9-0-d2559081e265@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797594247; l=6726;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=SMniNFimxAsKvnn7/y7haIDCh6vkcbMd9IGiKZYuJrw=;
 b=3fNsjh9E7uvUBH+Gy+s+WYttM8y8WnvU80yMnxFB1F74HtvMm59bZOwsyiPb1zvmtiuSNpqIS
 fKzxMoac99xBKI9oQOjeiXtSaYxOFbVkRWqJq+X6+IVVKpytBv+0tiH
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX3I+g302+azQp
 s200em24PUA8XHx66KN9LUX7YkobPeArkGpoyLfP+U1HvfwjYVxcAObRJuJ+JTbsKZjS6apBO0R
 0kHjgJy0ICZJmTXOqk0LXfj9fWP0xi3bulV6qL+GF4yk2qbgh9Dnja1aaf5t2ltszoccf0tIS6D
 oqUtwLLfRM7UqdQOoPtN11dCitcZJ4tLPXZ4JEcpjg+2pE5ueu4RCTq8h8ODBO2cdkDgIwgxRL1
 NjHAC+L5xpmbpnNfsmY+bq5RSbEoK+BVtvRGkGYnmOihUUuPMBs+4B8Qo/0Px6BMRhrR3ydKizI
 SD75nlu96q6qQjwWDUOH7U2znpO4FOLlY3C8e7jIcqr+x2k8TFnIbGhuRO5DRqMbNHv1IuPspNk
 qlnk8GWipzY0peWnO1XEnaR/h+w0JqfyqhQu2qR1hPqHdAJKLVvhAQk3iMoBuTB2EFDco0iRv5f
 LHnq7Z/ONv9pHK5hSRg==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b251ca1 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=hgPl9QUGtXEYX2-Y5igA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: 0aX1VPdB1MZFDHWpQuAzAyYTvLlpRsdL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX9zyxqRPPClP7
 ON1yCJThGxqsIPK+FFCUyIaZrlemF196Te/e9IAGZJztqLHr5rwPm14hrcN8pRQzj5EfALetpjS
 h4byd3KzAUSAR9Cp2i0eT4dvZdfTNec=
X-Proofpoint-GUID: 0aX1VPdB1MZFDHWpQuAzAyYTvLlpRsdL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180046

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

