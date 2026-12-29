Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548115;
	b=zg1gZauZu4e+rtW9wrYWutSUQJDVddPKhfM4NZucxQNxM/nEkCAAuk/yrARGoYjmRIno
	 pVj7PcrikCZB/gxt6+IuKQHcuA0unXSuzyLPY0NMXYjeWZ8Gw8QNX4A4JITlT+tSTJGmA
	 osUvPGzzrBXgtaPTCSBBUY/UddySE/KPbTvzmaysv9w2komZeepTKrXJxvQJxWbFhoRQI
	 P2fMEvqYcox5+i2sbmVoLWiGhcfHebW1Q/lLjckyo8dZuLwFHKuKGGMm/QIfgPc+FyjKi
	 pUMN3e+i8gwb5ck8jrdTYvqxKZR7zjIcjuTQT49udE8XlD2bO7NLs8fipdquo46gLOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548115;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lSsfQEPElW5axUtrxOSf8ee8tpNea/H00Ri70wub20k=;
	b=VwoWg0TotaRivpZGvc2t2Vmnw2jsMIXfJkIFI2OUm12/gAyEX7uBmHk+kDBbiESfhLvQ
	 lpU72j6FxQwqVChYKzSPtSPX+wWJRATTipl4FgG7jH0RUVfLmSsJndL1vxABrrH68Q3Wf
	 h9Pneh1wCVY1pArZ10pJrKZi3QZ2d17OM6wR5RUVRU61P25hZQ5nAagn32C/Is/fWXx3y
	 vGdCsfGKm11fWmVGj8SB/0ak5OtRa9MNsc3f+DHxZry4MISJ1yK4zwU26AQDg+5X7blJH
	 Z4SDScg6tdPMBhMkmr+utzchK30omn+PvmBQ5Am8VwBUDNWwPkHHU9fKWmTTopWImJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nGPCkoxB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=inJ6D487;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B7B8606A31F
	for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 12:41:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B7B8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nGPCkoxB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=inJ6D487
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBkrU22066682
	for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 12:41:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lSsfQEPElW5axUtrxOSf8ee8tpNea/H00Ri70wub20k=; b=nGPCkoxBtH5X9G6K
	lCmWbS+tI2iZM+SX+XRJycluwUZNUGyiaGnO2TFA0eHL+r/KYDP3TBKujni8KzJX
	/pEgtFeQl2T3BvsVvOFnLubl6a7yBMXVAd/0Twsdytr4dUDtzNDO9RI6UypDC5y+
	WR7uB05VWAYJuMw4qDhsOmrZvefWiBLgAsSVUmEJlGHhVE0MPJg0XUDyoV5Esg8c
	bWfDG50A+V+klarTX9h2FdbPJN79cbQ8F8aPrKDRp3QeDnYN6g68c84fBxu5VT6J
	8CoesMeH8dJSKXfD4j+DAM4RbC3kG8v2NuB0K5/7eQoGJASN2UrfPZVMjYJZTlMl
	jkMjaA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juuyd2x76-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 12:41:53 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bbb2d6174aso8313998a91.0
        for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 04:41:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798548113; x=1799152913; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lSsfQEPElW5axUtrxOSf8ee8tpNea/H00Ri70wub20k=;
        b=inJ6D487FsbMJGXfJ3YMAIFyF3qbspLfkkescV+5jK5Nkk//vGNhTy2VNrr1jA+aH+
         iofbM3b1R47fpX8n2whVkDtaFe9um3DyINGCjVUHgsEohCndWSgTNyq93hlmPPJ3ytBK
         4EAvDzjTdeESIK8CDFPXXc6TT3i8p206kzkdqnYBdXRNWeCnbLJjgNWX4APmFp6Nwgze
         to2r8SXPAb7gXGyuleWm2+XC/8El+y86SbjcZFway+5daucF48YpiutaYT3CSSjalk5t
         GCgA9BxR16BMNTsXxIgAzWKrUUkXy28MToVpBD3C8bezzHfFrMcrTqlFVe4cfk05EWt4
         eMuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548113; x=1799152913;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lSsfQEPElW5axUtrxOSf8ee8tpNea/H00Ri70wub20k=;
        b=navYWYErjKB/F1P35n6lyfvZN2/tQ4rzott3d5Zrr4qAoGXMYPgmnE3BmM37adVUzI
         fFhiAgv+9mrP4vuh4QIjxynlVqEZQdtZZrdn0tz4szOxcuDxdZV6dI6ixrYFG0QJ8Fq+
         D6ZC+8avzay/CgCepifqB2gJvvWMpfNqivcshK1zVN6OUPw6z9oUjh8HDaE3CaFQnOiJ
         cCOF2Po7CTNwJWHpW30pjV60Ab9XvCLpgD4L9p0T7OmqcK7Ac+zL/ILeyAhrGMzQtDD6
         NlZZv3HjqAW41krD5I1IqFwYcQFOUZTfjhI5L3mjpnduWKhhT6gJyaP/56dAA0i3G+dS
         hMRQ==
X-Forwarded-Encrypted: i=1; AL+hErE1/ifdThoAFtVyLG32xrskeEKeEFUVLSEWS76sHtAS3TsLoT2knsPDKP6kg+QVrDx3agc=@lists.linux.dev
X-Gm-Message-State: AB4q+uHsDM2xDeRwnE/PuPUKdPCEFGjlufGzgIB2G23yj3ce6PKzI5Zg
	0Cp62LVFCJjTJemdKo+dI/MAO4ZM58wa2yIvvSo2CnEIU+yNusZEi20lWiSwc3AjPQVQcgK6fX8
	yV8d2x3qaQ4LjL9KVmyuR0c8z7MeWn0LcdLyhYh3n7wFUd0iUIWGQ1WTEnD8Uk+E=
X-Gm-Gg: AZFdTZcBp9MbUILPhmM3oyumTFfjpNhWlk0GzOch0zTMK4OQvtMprNsIlq+G5ZMN5Ua
	A0G2lAI1OVoiWOaymbyFj91cBewUJyOWAJgrJCfYQRIU8ZBV55fBmsCb0VNgLVecpjJ+u3EErKp
	vP6N1WV+cuuBgtsvEEASbjRlOUh0eAgWTRoamNcz6vnRajDWqhhKeVVeAzT56/Jr0Fi2urFL9dv
	+Y6OwTRQ0zVHMZzFzcLY6EAEzZvkWGugXyt9RIO5Mpk6pJxQAyjRLx4i+VzL2Y+vZGN7Lcz4zKl
	x+/CGaEqtRRaBkyPkXX/jiZzXhZ6QQYS9QddhX+hGvA8cfzxviWht+TRhVytYB54MRU6TIbyuWt
	wQ6CgYubPAWdW48fVLLInS73cd5uD0bvuMrjUOq8MFIxKwVpwpYk4G28nxO6f04gAJBEJSd+GcO
	Ocus4ylXnGlJJZjg==
X-Received: by 2002:a17:90b:3850:b0:3bb:c456:a8cf with SMTP id 98e67ed59e1d1-3bbc456b1cfmr18215010a91.62.1798548113177;
        Tue, 29 Dec 2026 04:41:53 -0800 (PST)
X-Received: by 2002:a17:90b:3850:b0:3bb:c456:a8cf with SMTP id 98e67ed59e1d1-3bbc456b1cfmr18214990a91.62.1798548112620;
        Tue, 29 Dec 2026 04:41:52 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbe762eb75sm16062134a91.3.2026.12.29.04.41.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:41:52 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 18:11:27 +0530
Subject: [PATCH v10 3/8] dt-bindings: mfd: pm8008: Add mode constants for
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
Message-Id: <20261229-pm8010_i2c_support-v10-3-8aa52effc7c0@oss.qualcomm.com>
References: <20261229-pm8010_i2c_support-v10-0-8aa52effc7c0@oss.qualcomm.com>
In-Reply-To: <20261229-pm8010_i2c_support-v10-0-8aa52effc7c0@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798548089; l=4084;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=cj4EG01bn4sNWXVaJicoyNGdMjeFyFQnS7lnqL2iqWU=;
 b=3mGy5whi/U1mQrfVsnxj7g6eEkNxzgTFZiM8Clyt3nVt7qbHyyId8f+dN8SGSuK0g0dkAHjmE
 RnYVBAFTpDjAUU2fhEkThTbZH4kPFI7P4UfMZjdYdJmSF1maw9DIqjz
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-ORIG-GUID: 2U3h7UAd67Nri6lnwscZsHLcJH72QHaJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA1MCBTYWx0ZWRfXymThm2aqRjhN
 oIDqdNA5gTBAl9Xl8mMCmTO58c2xrXWcMJu0bpbaeOxD+E7XPqFSWsfvdd5DgRbTvfGW4KVt/0L
 bIdfQmZNlTzWo0ye3wkh46g69JFKP4Q=
X-Proofpoint-GUID: 2U3h7UAd67Nri6lnwscZsHLcJH72QHaJ
X-Authority-Analysis: v=2.4 cv=Ue7E26SN c=1 sm=1 tr=0 ts=6b33aa91 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=yNR6ONQkNle-ALBSLl0A:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA1MCBTYWx0ZWRfX7cjQv1yIq1/D
 dTaFG2SWaPwdNtEHWFOk4KJ5xsqqYP7MQX0pCFwZMK9PMKjh6PO7bFwNfLTXR5QiZcCCEfeLLEC
 FSQf+4+iGUKJSEbKavKiRymdq77c/fzpqT3YAV4VSX7tA5QmfSFc1fa1N0hk3it591e1jp9BqVh
 LTsNKfc3+qOAciTkY3RQaZVYdCG1fDnKSu+fVi/DXZRHF5Quy/aRU0wOwiofC/kRuTnr+Labu0e
 TnDIyNEzSfksYEtax4TFJ+k2K5TE5CoMRXzweLorP/0pRh+kn42ZqhkdrspKH6vQiBcZkkHJd1p
 MYGP7Zfq+bnp3apEtyMsXcD8FtRctssMtnB0Te3RR8sw1NCFHlbD182cvP7qgWORAY9TxTv6W1Q
 xcrgUPIr6OPtFg9buDBDg9MAbTEC+ZZfkTrBXP8F7wQDwpWG7gadsPiztrMnTPzUYYTqz4CNu5n
 Cr6rq5JhmDEqBrWRvFg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 impostorscore=0 spamscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290050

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
Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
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

