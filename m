Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621817;
	b=Ler3x4sWHP9SSEVurrWy4w9U11diWAknglzWdbdLRE9XB5deW/2uwYw//SowRNtbbAcU
	 Kt4zxTa36ALUKiZ5uLmAMdU2MNVsZJ5xf4NtsA7u7NK24ARsVft/cdcMKDKrsSPp9vOUx
	 Dgo2aK7Kv90KsowC96upnpIHamHMksnd0DVw9LmTVZoJtiIkS6VUW9HoYAxsbr37Qo9wD
	 3wnGJdeUiuWgVXdY5vNIxKtyCCZIYnEESvvusGTPQSEp3SK0sVk7nQt0N8pVKBc1UQhls
	 68Ol+dabD2QLa1sscxLCnrOYuvCH+vTdA6E0ER/M816DT7MYaNyiD9XPBNyZHv2Uu8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621817;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Tc+80MybJLGOt69ny0N/bQdJKYQGCpP4VNraSOl7PwI=;
	b=b7kmD5W1f4lve8bWx/jXAqnzDWTetezdhmd+f1FhUTGv2T4z2JQFIoPnzuFjNiY3Yd5+
	 m4mcI1W57rNFKX2TQsL+8ZN9NPai/GUlNr7mNrDG6WbpMJDCoqLzFRWmymdH3nd2mWmz9
	 iT/H6RQjWQVa4IQTwJEuJsg9WlC6GVwc8TD0EcFsRHD7fGpxFfxbMxR1DG3Q/UG7c8BDf
	 Ur5BazdKqAmVT21uHhVZCkyoY83SwKrXQOwxof7y/s0ShjDUoNSCEdtysZzxmZ/b+8IcH
	 zCISiCrQEDUIoZxSRIf+4prKa5QlsoQwNBYLcBn+FKSrz5BvEjkoD5/AMyC7VcmPcpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gjp0fFrG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EcV5QbiK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C942606A335
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 09:10:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C942606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gjp0fFrG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EcV5QbiK
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6aBiW2475485
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 09:10:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Tc+80MybJLGOt69ny0N/bQdJKYQGCpP4VNraSOl7PwI=; b=gjp0fFrGGIa7uAoN
	4DBbITSkmNDgBmtFil69r+rffnN8Od4bWz4l8naD5hLH+f8smyH2X6Y3c7KR+4cD
	htiXv7GwOrFpOVzEan8iu1KUk9Jl5AJX23J0c12YDikvjLymc1aBfu8lsRwVGL2g
	VZsfgcadJPYd1+CFiYOhTpqIlGtRpzzr06mBlV3Cx2pR50eOMftmnb7zYqtTVu5e
	4wxHLbG7wsmHnPeIZaKF8ihy4bvUT30ufQhhWuScMq5lghzEpkpRfiKfAmSVudjV
	tpz1fWybWgwx2YyBLraA+riwkLNK5s79pPQJHcPHiIsXVlwPXr5KbCG2Ewq9PXSI
	FiDtPA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjne25rh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 09:10:16 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f7e7a760e0so24915295ad.1
        for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 01:10:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798621816; x=1799226616; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tc+80MybJLGOt69ny0N/bQdJKYQGCpP4VNraSOl7PwI=;
        b=EcV5QbiKHW58nw/ifp4KK6SrJSipjTfN6QebJud1OeeNhls7SWUet2pNat/dSloM0S
         r+m3fHYdbQMml36fbXkO8BB8DtMyAQtQCb8dEl7c5lZ5mzQ50xQdVt6jV9oUWHdNImY/
         GSIOzYeLb/QMUVA9tMYo6cY2v/NaKyvhDir/jzCKqT25zvtaq4ZVV4M+naz40hr5y8rt
         DOHy08nzqCQOano0z+JXDw3n82J3e+LcmRFFQHaD8y4S0c2mqcMlr2oDAUAZPdzzqVy2
         zWO9Rq3x45TPWwvmOP3DjziFaTHAI5hz6AGiNIUjdgdyyyMIBSc3gChMs+zwT7Ar31x1
         +NaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798621816; x=1799226616;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tc+80MybJLGOt69ny0N/bQdJKYQGCpP4VNraSOl7PwI=;
        b=Z4AAALiXud4Et1TpxOyJbavRFZZVJNiGdwTlrZWjzBUiFX8A4iImkSb4RDIKOx2nwH
         aIZS/aOHQkPip5BXIveXhRSkupq5Nz4gR3jHsNCEUgn7GqzgZZoBY9NjzAaF8UWNLFtO
         HCxuMhNs+BqS2YYsntNq4C0NJBSYkv0KGSPzePA7XcYo8CreMxfr9Mkl2U2lCs75Jhgt
         V1IWT1Ic4VKoLD0rw34YM+ZIdsbji0bcWDqEjO6M+HWxF/aFyhJM6J8512jg/AMFKYv8
         MlaQ2UVxThLUktKK74YD6xGZryd7iwkyyoc0E7pCPerYj9CAaVExANdcCEP9ucfQCqpE
         /RBQ==
X-Forwarded-Encrypted: i=1; AL+hErHNEP3Ll4HwSQi2+lQ/OCpIPhQxOkXmLfQ33cdNgK7PEk9luzN5pJO3daluvuiY7yDa82U=@lists.linux.dev
X-Gm-Message-State: AB4q+uHBKrcphwlGJSBSZuqxAR9vj5wPSfnXr3hvgHdNqc1xCvS+QTLx
	4UtlutIg1qPZVYlDnGUrSMcQLb2rG2NwPdYo9j+OHWsL/wvrU47E9Am8AvKB4rYaXSKljLgvPIZ
	5elXbsC1ZNBMaLUE1V/G51Jbd0tjwng0wOW+ZfQL2PwTJ5TAlU20kLfk=
X-Gm-Gg: AZFdTZf8J0rccV4/3OONf/7IUXvSCL2ZoWSf4Arh+SnOV7vE3dOU5cBLZdtTH6E5+NA
	uj/GsEGH7a0BH4jmW2OUiHqXelxK8HUgmYFZ0I6+yx2ycg5+2LRFdgMqnf/B2wjIz3BqAiR3hRp
	9y73SFMEFJP6wqo5ustzRc31qNDrn0h/AhGEPbYxh5KJPcUHKqtz69fX4QoyM2M588gujEu41ra
	Xfawue/mPcqmKfQ6zNcw623qC12zkDQnll1hOxwowGJHGHxjAYe2FV5XGLkysRaYeKWy9hqd3Rg
	wVc2WvDFKA3wvaHj8wHwIiSXeMay1u5KjTe6lhIYa+w+SBqsxTRgWP1EW7IdYpOfegRyQzifbX+
	eOLkqm7GeM+sF8SiyTPH/T24s8WmjrnGBgihm5RriMeDYDo6H2XStUsM9Sp7owJM+WF3dyyi0bZ
	s30b+dgmlocHOaVA==
X-Received: by 2002:a17:902:ef4e:b0:2f7:6f9a:34f3 with SMTP id d9443c01a7336-2f771d44023mr180007805ad.3.1798621815968;
        Wed, 30 Dec 2026 01:10:15 -0800 (PST)
X-Received: by 2002:a17:902:ef4e:b0:2f7:6f9a:34f3 with SMTP id d9443c01a7336-2f771d44023mr180007595ad.3.1798621815397;
        Wed, 30 Dec 2026 01:10:15 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f71c35eb42sm207331365ad.38.2026.12.30.01.10.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:10:15 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 14:39:45 +0530
Subject: [PATCH v11 3/8] dt-bindings: mfd: pm8008: Add mode constants for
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
Message-Id: <20261230-pm8010_i2c_support-v11-3-39427d57d98d@oss.qualcomm.com>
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
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798621793; l=4084;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=xxy7EspLcl+W0XmW1WcA1OdRcUJbHiCpc3z3QZsWrLg=;
 b=vObN6Ahe0LGAnAXpgwV+qJykhuJ32k2VIwWcLUkgBxQBzsQ38U/PQDFmt1PHqU36FFUdEqC0l
 B0EC0Wr7yaiA19ToMevRr5lwlp+fa30laqT6ANm7Ctl+hi8ypXtm8dI
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-GUID: xACZ5X8WiQnO05m96QEYKPeZ3-dLIvSl
X-Authority-Analysis: v=2.4 cv=Y/ZtIReN c=1 sm=1 tr=0 ts=6b34ca78 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=yNR6ONQkNle-ALBSLl0A:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfX+FIZBvjJnZpU
 J78CrrjrHRlSDqAF8MIfwPRAIjZ3rIzGD5aakfE4Gi8RAqU0gnPzPnVM8ynHlF6+2O0L0fjauFS
 i50yh/4k3eCMlTlY6nQ6nGCMYv9AIgk=
X-Proofpoint-ORIG-GUID: xACZ5X8WiQnO05m96QEYKPeZ3-dLIvSl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfX8xngTLPimwJ/
 9K1TikA3z0uqri7HW/i9LLyPnYtoW0P3s0nzVPu8VfHPB6ElIeJsx7GPrUHQx9CK6miJ36SNzRD
 9mWqutTsa3/NxeAhv+pEK4v3iaWHuu4K4YiPeEyh0y/mFi7RTrx0l78CWLfrjRRFC8l4ZhA7mbl
 6LjBIAAqXnjjbagDwdi2GGpMcuPLJw30Gu+WnzC3VXKPpirvL0/7Pqdf76ow8Llh/A+5QEvNUkg
 3PbPZPBlkdHNOqDbcRFdr8B1Cxv6RxpcexrPLXu1nyOH3EJVz2E53RMT/cbN1mpz8gPxrWjvoCV
 5/FgnSAJqZPhls3ELKI5yRriXUJAdkz0OELb4l4cyxdU5prJDvVmcSmsPr5uXtAEh6NqP/w8Igz
 hqYR4Qx93UnrRNyfazh/pRhYF6r47Q9f4rJJDfg41eu8N6RkraGMpu1jy++HZtaImAL+Y35v8Ph
 30+o8jPPTHG5oklmREQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 malwarescore=0 impostorscore=0 adultscore=0
 priorityscore=1501 bulkscore=0 clxscore=1015 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300034

From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>

Add macros for the raw mode values to be used by the PM8010
regulator-allowed-modes and regulator-initial-mode device tree
properties. Document the values in the binding and note that they
apply only to the I2C-connected PM8010 (qcom,pm8010-i2c), since
qcom,pm8010-rpmh-regulators uses a different set of mode constants.

Also constrain the regulator-allowed-modes and regulator-initial-mode
properties in the qcom,pm8008 binding to the values of these new macros.
Mode voting is supported in HW only for LDO1 and LDO2 of PM8010, so add
constraints to reflect this too.

Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
---
 .../devicetree/bindings/mfd/qcom,pm8008.yaml       | 40 +++++++++++++++++++++-
 .../dt-bindings/regulator/qcom,pm8008-regulator.h  | 22 ++++++++++++
 2 files changed, 61 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
index 2701aa755f31..19db1cec4621 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
@@ -82,9 +82,32 @@ properties:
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
+            description:
+              Values are defined in
+              include/dt-bindings/regulator/qcom,pm8008-regulator.h. 0
+              selects PM8010_REGULATOR_MODE_LPM (low power mode) and 1
+              selects PM8010_REGULATOR_MODE_NPM (normal power mode).
+            items:
+              enum: [ 0, 1 ]
+          regulator-initial-mode:
+            description:
+              See regulator-allowed-modes above for the meaning of 0 and 1.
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
 
 required:
@@ -103,6 +126,21 @@ required:
   - "#interrupt-cells"
   - "#thermal-sensor-cells"
 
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
 additionalProperties: false
 
 examples:
diff --git a/include/dt-bindings/regulator/qcom,pm8008-regulator.h b/include/dt-bindings/regulator/qcom,pm8008-regulator.h
new file mode 100644
index 000000000000..4b4b41c2a78a
--- /dev/null
+++ b/include/dt-bindings/regulator/qcom,pm8008-regulator.h
@@ -0,0 +1,22 @@
+/* SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause */
+/* Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries. */
+
+#ifndef __QCOM_PM8008_REGULATOR_H
+#define __QCOM_PM8008_REGULATOR_H
+
+/*
+ * These constants may be used to specify modes for the regulator-allowed-modes
+ * and regulator-initial-mode device tree properties of LDO1 and LDO2 on the
+ * I2C-connected PM8010 (compatible = "qcom,pm8010-i2c"). They do not apply to
+ * qcom,pm8010-rpmh-regulators, which uses the RPMH_REGULATOR_MODE_* constants
+ * from include/dt-bindings/regulator/qcom,rpmh-regulator.h instead.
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

