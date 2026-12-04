Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363457;
	b=hoa0U3ir2+rVzi/NofUEIW2RlMJzTjmKOyhzN1O1sVs9EgtTU2Q3Wgq06frJuDJIrYWU
	 FeDsrVpq882JD+USTv3cy+rvXb4adh+3vUMyi+ELhJ/YKd7xkS1hNRgE4FuqJiaZJKL+0
	 g2zlx2nuhfsfLpimbAmw1FZJA2cf/K5OWRQowwTwUesp4KeT9eYoN85KRVw6YyaIruz5D
	 hEz0QjiwVZ2g3MYajkIVZ/9iuHhRAnS2RUIvzCY9anBMy1hnjy3LqoBEPpu+wQnnzLamZ
	 aozFqEKOC+mm3haUhdX7+ZEvQPqsX7oOCCMSG1IAwkbEMr8jSjKixNTIfUM3Yzog/tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363457;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TNVldNvcK86rS+lcFjGZ1W5fkUahHqfSsBHFqoiI+wk=;
	b=J8pDtq+eayGM68fUdfz1gmUJG5MWPN8kXyJXLRaNr0w/XubHZykzNXGoyJjPyH99jC6j
	 cG+rWdkQsPtO+cF4WdsM3t6u8WQJRAtFVXAatSzSP8xwHmusAhDuikePBBscxeZuWXVlj
	 DpxEStBeWUjGe9gxW2ZAg5klw4z2E7ON+WKvaihUOodqxSInZyJA5JBLQeUJjGGRhH3Vi
	 4EkUWmQuKNypo1acfu8NdEp9/hZTlTbHjvFRoEaGfpAqhtTOmGHDxdQVUdBi950CSHV9S
	 95Rdh4fPdhIbjDLLOgVZ9qwHTRRSbvNAH33JETXar2PBEA73rX8XOPSUTre4RXY5wHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pvyU4o1r;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FNQdk4bw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20CAF606A338
	for <mfd@lists.linux.dev>; Fri,  4 Dec 2026 05:50:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20CAF606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pvyU4o1r;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FNQdk4bw
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45KFG63656376
	for <mfd@lists.linux.dev>; Fri, 4 Dec 2026 05:50:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TNVldNvcK86rS+lcFjGZ1W5fkUahHqfSsBHFqoiI+wk=; b=pvyU4o1rRHzW+S+7
	ANAqHH+YSbkl70Er1bNQv449GV98shfCFVzTchG4dRS3O25DxyJFDmiI6ZG3n1Hi
	TFqksmbStffjKOvxscDNqM17FHWVJZrfk/yQG4aR4lhixX/fmvHvWQY9dK4yxv3x
	NKD7GJQOuI8VjV1wukgALA7aoJj6KLiQ02gYoHHpGhz6mzOdxa1s6HVQS46MizvS
	REuaxKTfSDGRZYB4ROAOfU4E90HICTSAc8RR4hOdDhPIRXQ7DRw9SZzcqCvA8pZE
	E/YZs5h0cMU4hhnCbzms4BU3P/8Nwyomiw/If1yUmlBwSnGZw8d/DgNlB6f4Ju6r
	GRvZzQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7w84dm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Fri, 04 Dec 2026 05:50:55 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b5361fb600so542949a91.1
        for <mfd@lists.linux.dev>; Thu, 03 Dec 2026 21:50:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796363455; x=1796968255; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TNVldNvcK86rS+lcFjGZ1W5fkUahHqfSsBHFqoiI+wk=;
        b=FNQdk4bw9RsPF3iLus9cENVEyb2sNBdqm0nLDUJX7qt4cnPqrdBUx7XvUP9qetsFTc
         phTbwgM1ELMXBqZ9fQ2zt6YvNFdJQTIFkar2A9mjxhIXUFPSQZk9IICg1r2Pz+m0Fe6v
         VrOWcFZLus3gb7yu1DJ65eh6Wq1u0asvIqawns1ncReJIJa8z+pNq1XAfbvg0aGuOooD
         5T0eg5QwlVbLwSym1YVfob+b89fTNB6Yw1ZKxbVIb2E6XBooj/bRx7O9kaj4vO542aac
         yDdN+jLaz3D6lSj8RrK3wKvNb81U5yLleW/97FdfKnUKfnZg/D9FRdUrFf3svQBs7KwU
         +suA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363455; x=1796968255;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TNVldNvcK86rS+lcFjGZ1W5fkUahHqfSsBHFqoiI+wk=;
        b=P2quBat3pEazLIkHGhGi9Jy9xDvGPBGJg+fa+LDSiyyJG4G045famv0U+pFQ93Xfex
         dI8Qv79H7ZBDff4UzFPjjdexQOFE09ka8U/hwSbnRCjlyXzmd2iVUJB4DTslrYdW8gPw
         7UXONznzU3Aafb03wpZ62Skr5qtLQejLeGdWdF7bDDuTOFVTZ6qZrcHvTfwjUMYrqdFG
         65wEata/QJMjrYmBNuiZfhkhhjUVOl46Tk06p88tcs5WEL4oYYek1unBNGpeil4Un5t9
         Nh5RigG+66SFLH+HqHhGqRmljHAj3zGkvtsTBs2UPTD5v8mROrcmsc0L9xxb33AH89Dy
         stNQ==
X-Forwarded-Encrypted: i=1; AL+hErEzzjMIVs2niOazn9Xcfc40JGxkk7a2LV+CBAcRxOqqBzjq0emQni5ird2gyOQCiVOpI2U=@lists.linux.dev
X-Gm-Message-State: APuU4Z80YY2TWw/+M2wXDszjf1XpPTF3NUXamvkfzEB8vSQxFfkJl7og
	TTLIJi1NX/j1Kyxxd/oJ6v7WVhnDvhzn3dhmQEyTSuYSdNz7t+GFVY2SiEHqCRnyVfUHvTOANsf
	canS6SuyYpbx0mZfxga844bQummagKZUfCwpPn2jlXdqd/J0lZkFV+SE=
X-Gm-Gg: AZFdTZfJegICpbaEm9Y84XqNtXN6JllA5xMvUHHcKbGnLJfTiOUN/7PkjT5iUO8Ew/2
	XIDFP4I4zTaMURf1HOHQSzj0hlQb4lnw6NXWKBVgEu8DOCwcWhrumjXhXzZInv1LJSO7AV+f3rn
	qscPprb/kk3gP4dOD6qzZ1DXHNY/mrfR6Iuo3QkExutkbt7VLLXtbnhbMSwcGO8fF0yhMWqxLtT
	s8D3bekUVD5WunTHAdnqfIow5yNu6lpdOrD7hNoQsKmk1FnaJUwNZUumaH/PR9zQdSfI4gmni+x
	CBT3hKXTwWMAW8L3X03Nz1kRwImEQFYNNarnLldtQiZAxRyUI0KV09zxb3+ouzJn5KIsmeGRmBu
	6HLirhMUzP7PaSJhKR1MQn6x1UC3lcaPqynDfLk+sgIh0s31S6bVi9z2L92j30O2aCuQn
X-Received: by 2002:a17:90b:5688:b0:3b5:b5f3:52fa with SMTP id 98e67ed59e1d1-3b5e061c059mr842336a91.10.1796363454952;
        Thu, 03 Dec 2026 21:50:54 -0800 (PST)
X-Received: by 2002:a17:90b:5688:b0:3b5:b5f3:52fa with SMTP id 98e67ed59e1d1-3b5e061c059mr842305a91.10.1796363454325;
        Thu, 03 Dec 2026 21:50:54 -0800 (PST)
Received: from [10.213.109.130] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843c25sm7584988a91.1.2026.12.03.21.50.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:50:54 -0800 (PST)
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 11:20:04 +0530
Subject: [PATCH v6 3/8] dt-bindings: mfd: pm8008: Add mode constants for
 PM8010 regulators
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
Message-Id: <20261204-pm8010_i2c_support-v6-3-55c4146e1bd4@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796363431; l=2975;
 i=jishnu.prakash@oss.qualcomm.com; s=20251014; h=from:subject:message-id;
 bh=k0dAzlc1xO1DIvtQa9QwSP3IAqPb6/PUW7sWWTZ2C9g=;
 b=3qTCf4L2XHt1fy8T0NoqPqNzGNRDfHzstzMYQbCwukNihtSvuwnPYbYI9DXl//svxE09Lsurk
 mDloMa1cbRaAi02puO9teOhFEgXfnyQCtfIZ0h/CpWOGVoY9Ko61MUR
X-Developer-Key: i=jishnu.prakash@oss.qualcomm.com; a=ed25519;
 pk=g89pXdLVwRjdTeQ+uX1QzvBO346E3hQAc1N7fcTXgmk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAyMyBTYWx0ZWRfX8IP4WP98ia8+
 1uY63kQ/fEh1PgQncjKTCMadsOwIyKw5GdRPykL0qOno7QUqwIVjy9XTA0R4cwzKIMEcgaVLKvP
 NohiCI0PWLrtlKzxbm9l69FqxrF/+rUdfPcf0U7t42zLo+4hF8MWOI398tzZwBZfiRninzx6R5b
 WAtr/rlV9KDuzi7YK5NB2SB0Jj7gUZdNAn7Q18mu8w8bKGYc4sJ14zQ2sR/8ARk8EzvcivxgK7f
 Mhx70uvANvV/f032KSVwqkYgwBk5MOmZcpYyUTcvWsOOvhReFFhl4WIZMRV/mbV2AyIx/6bm8Vw
 /fgowWE4i01FCHPsaqqEOm7umztqK3R71QEO0XJgwdov87g9JkZy4BRrr3xb7JuoNdf8K5l0mLx
 O5oSDTN4N734x9F9B6gyHYfKntSfyGdA+GRz0l0rRJ7FohYeH4APePu8Rx9+uypMcqTDM+w0D0/
 Fz0GqORo1UjnGUjn9IA==
X-Authority-Analysis: v=2.4 cv=S55MU4sP c=1 sm=1 tr=0 ts=6b1254c0 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=b4tvTeB4hZa7ZnYZCL8A:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAyMyBTYWx0ZWRfX43QS4/C0NA99
 Gc5sTrOa1RPWQt+S+OCxUlYeCmnjWM3WWFFA5lHj+2g+jFYRS57y9TdilGmGR/B8xrz6EGf5cmK
 1bRQmiKE+fI179aPXqZa1OXmei80qMI=
X-Proofpoint-GUID: _OF4WU1HDzS3AzpLMCz8i_-3_gSn97PP
X-Proofpoint-ORIG-GUID: _OF4WU1HDzS3AzpLMCz8i_-3_gSn97PP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 malwarescore=0 adultscore=0 priorityscore=1501
 impostorscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040023

Add macros for the raw mode values to be used by the PM8010
regulator-allowed-modes and regulator-initial-mode device tree
properties.

Also constrain the regulator-allowed-modes and regulator-initial-mode
properties in the qcom,pm8008 binding to the values of these new macros.
Mode voting is supported in HW only for LDO1 and LDO2 of PM8010, so add
constraints to reflect this too.

Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
---
 .../devicetree/bindings/mfd/qcom,pm8008.yaml       | 33 +++++++++++++++++++++-
 .../dt-bindings/regulator/qcom,pm8008-regulator.h  | 19 +++++++++++++
 2 files changed, 51 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
index 2701aa755f31..64d4e26d16fa 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
@@ -82,11 +82,42 @@ properties:
     type: object
     additionalProperties: false
     patternProperties:
-      "^ldo[1-7]$":
+      "^ldo[1-2]$":
         type: object
         $ref: /schemas/regulator/regulator.yaml#
+
+        properties:
+          regulator-allowed-modes:
+            items:
+              enum: [ 0, 1 ]
+          regulator-initial-mode:
+            enum: [ 0, 1 ]
+        unevaluatedProperties: false
+
+      "^ldo[3-7]$":
+        type: object
+        $ref: /schemas/regulator/regulator.yaml#
+
+        properties:
+          regulator-allowed-modes: false
+          regulator-initial-mode: false
         unevaluatedProperties: false
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,pm8008
+    then:
+      properties:
+        regulators:
+          patternProperties:
+            "^ldo[1-2]$":
+              properties:
+                regulator-allowed-modes: false
+                regulator-initial-mode: false
+
 required:
   - compatible
   - reg
diff --git a/include/dt-bindings/regulator/qcom,pm8008-regulator.h b/include/dt-bindings/regulator/qcom,pm8008-regulator.h
new file mode 100644
index 000000000000..26d5d5c427c9
--- /dev/null
+++ b/include/dt-bindings/regulator/qcom,pm8008-regulator.h
@@ -0,0 +1,19 @@
+/* SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause */
+/* Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries. */
+
+#ifndef __QCOM_PM8008_REGULATOR_H
+#define __QCOM_PM8008_REGULATOR_H
+
+/*
+ * These constants may be used to specify modes for PM8010 regulator device
+ * tree properties.
+ *
+ * PM8010_REGULATOR_MODE_LPM: Low power mode in which a small load current
+ *				is allowed.
+ * PM8010_REGULATOR_MODE_NPM: Normal power mode in which the full rated
+ *				current of the LDO is allowed.
+ */
+#define PM8010_REGULATOR_MODE_LPM		0
+#define PM8010_REGULATOR_MODE_NPM		1
+
+#endif

-- 
2.43.0

