Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343166;
	b=tX9DiitHApGbUD3oGcSngPkWtv0Ox/0DK/sXwEUjbNsUfAp0HP22wq/8eDaEnr7ZabFj
	 TZZ5QgOP5YDgeE3RUJvZltOZstlopoqdukv4vdiU5d+CTqQwNkEMJcVMZxMaF90T5YkdD
	 0FZ5mZmf7sxFv0IhTYiGOsXe1r1pXVbgjCA/YJq8V6TugNHWuv1bEYI0x12pnAFhE30tD
	 X0sIHlauE4pjbQv/rrWa+QDwEuPogBRLWWgaYIu4bTWKrIqzgshoM5k1wkwJt1eBWuvCN
	 wUYBZfWiY+1rZH2E76l5eB/Df5UOhPJ/hq972eyy2IjLP7vS+nOiwny/pdtXggLC13Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343166;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hFJbfHHVK0dGHk1TxeggrkrzbqyVZf88uYuPN3FrQtI=;
	b=pZJyQwZ/yL5zszU9Ykmr/2WcMDHNHj6HgHdepvRc2IWXgJRp0NO4s0y44zdXN3JqfL+F
	 dWQY13VyFbxRKBX9SSx6QLW2FSju7un53nxysWlyZDmlXosEresxGdu1tpfa697sNiK9e
	 4ZQuqzmwv/o/T1xAFgkvT64HG/cmFbnGeBF3KnrVH36o1pteDs/vS22m8hLdY51dM3lbZ
	 aj9rrgdEN6ci++HsjhXVzKQL5e9kCknbLSEimwiV14QvPfJ2cnejh4JP9T+Yfjf/16Kgk
	 8xIBFlc8cJViiJddfZj8jTj3DesV5QH68MNnA9aHaGYyhjqURl/waXg1eJnC6UzzsaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WBPT0cjw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rhs6lblN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D55B3606A684
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 13:59:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D55B3606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WBPT0cjw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rhs6lblN
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1B0A1238364
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 13:59:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hFJbfHHVK0dGHk1TxeggrkrzbqyVZf88uYuPN3FrQtI=; b=WBPT0cjwvxNMRgbT
	editdw+Na9a68T82v7CufOpKWSv03eG52h6NKQoVXMVeiwTTK/G3zSJ9jjgS0FkC
	atNFiZNeKwTHfC89DnYXHVUY0kQbcmZOWo+OHsixL3MDrifS7nBR0UJE+AX8JAxy
	/XfAF8BNOxSji8I0CUjpQWIkuPEiYnfgGFIo4haIRyAeQMZJJqB1+5oRPVdGQL0m
	4O68+FIIt6RiB9BwYI1midYgvWIt18I0SYKlDhNqib9DjNDwAhcxm3md7JoRm+yU
	cqJes2Pp1BMo0c14omTQfSOlsw2m5YFd74rmvidfZdgA/24B20uviz2zIIfJBoDx
	SPJECg==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mj801-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 13:59:24 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e2f375c5ecso663654b3a.3
        for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 05:59:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797343164; x=1797947964; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hFJbfHHVK0dGHk1TxeggrkrzbqyVZf88uYuPN3FrQtI=;
        b=Rhs6lblN0fRChfLDi+KrLMDDD6fuTHFj2M4HqClJYUG4hqKPgESjgFGI3UjKfaK6hs
         5SQNSOd4pIHefG6A7SSCMhN2j37I6NtyhOJ421+SVJ/IyIpLheClYb1Nbvt69SPAE3xm
         ad96t4igGsyIQBYUhFAglhRIdR8Ln695oD1y7hpEyctigauy2qjAH65DA2WxGmk/BVUL
         406XoX15b2JnUmlL3pjX0W1OT0eGK8E9zGmAVjQuaeSCisR5Oq1HrckAftyaL0OwPhJJ
         84ZiDZ08fuN3m+O+AsEuaBTtTjqqYPD9OLlB8AzZ3fe6+5u8wTXyOjw+UrUZMA1OvPAa
         z0FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343164; x=1797947964;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hFJbfHHVK0dGHk1TxeggrkrzbqyVZf88uYuPN3FrQtI=;
        b=kkF8n5nrI1gaCbJXF0lgRxJeCkcCD61u+cUsXh/N/K39qvfOjeijsuKwPrZ+w770es
         eW3OyOAaIYkxYE/WHkdeWJpEKkA/17lX8nIy2OVId8aguJ2cLS9fpFzOpvx2UCshYXKd
         WKm+vlrcMXCSxVbzNsfiUuDKDmhSpaqEtLTMgBTERXNIUs8lv5dCMVLZSHId/AZoykjb
         gt4Ps5f5uZ725ioIwaX5l24a0gbFDzuzviMcp1YcsaqJx5YFHPEIXpUJMLmkx8lpbKbP
         BKA4Qci/ZQO1tb6vEPf4suqseBVYxcHYVZYeXuTHeGu02Tu3mbHxQn2Zm7lg6BFaTU5m
         m5NA==
X-Forwarded-Encrypted: i=1; AL+hErGWY/hOZqfQyP0U11TsRHNTM8iJJKCx2aKA3hCFHSD4rAxl9Hb+nbnegXETEo3wiSgRmPI=@lists.linux.dev
X-Gm-Message-State: AB4q+uH2C8UEqO8c3w8Zvh8wKdgzXQ8/DhxjenJNABSgQ8ex4jT5wp8M
	mXNXPu39ZyvT+3VDV1JJwx5fYmKhGoDixynmzfufWJ1k6IEf6iSlOzmihSIRnnPX8PbqTR3gz4F
	KY0BFbsSW78jS26OltT4EozETczAiRFzxUPmlw/F8QLiL6Vvskw2xp9w=
X-Gm-Gg: AZFdTZcjAAOxJjcYd1HbFGAZA3m4uhyADkO/pwdX+RcbnWG/bzInz6R6nqbzFDycm0K
	OQq9X+Ub25FhCLfhiYwhr4B2QKqGj/JWx4CuxdJ69U/9wvMIaek7Mdoojdmp5edEOo9bSkkuOCZ
	nezxSyp2z6kwcrGoktj6bPUIib6YSOYF94MC7S3xQccMvFh0pzZ9+KJ3ULutFRMgPGxC5W6piu6
	4zoFbR6pRwALCPoR2J9/wLLAiPQSyNVNznihms8k1biNx2Bkawc8E+Oj4ot1E8zMXTSz+cdQVRj
	fo3vUxDy+N/uOCjdEzeAHucVAJGd4mS8uOMmM0gm0RELtdThblh2l4FyEn2JmCW+L6NjpePcU4f
	Ui49dQaqvWlYIOR+9oqWEePgX24widJ1RZDkBcZGdF0Ew2OXi3IDuAqmyGE2LhpMGMLmxXI2XgL
	MEPzh5K7NWUDxn
X-Received: by 2002:a17:90a:e70c:b0:3b5:32db:117 with SMTP id 98e67ed59e1d1-3b8ea03471amr8567550a91.53.1797343163935;
        Tue, 15 Dec 2026 05:59:23 -0800 (PST)
X-Received: by 2002:a17:90a:e70c:b0:3b5:32db:117 with SMTP id 98e67ed59e1d1-3b8ea03471amr8567528a91.53.1797343163424;
        Tue, 15 Dec 2026 05:59:23 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbbe5esm4318857a91.16.2026.12.15.05.59.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:59:23 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:28:44 +0530
Subject: [PATCH v7 3/7] dt-bindings: mfd: pm8008: Add mode constants for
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
Message-Id: <20261215-pm8010_i2c_support-v7-3-928aeadb71e7@oss.qualcomm.com>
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
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797343143; l=4011;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=BZZnulonnw1k5/rwt3ooYoprh2qPW2l/RTAB6g/GYqE=;
 b=xsd323g2kQxkmOs/BgwThMkg09b9AqPoKg3zOZZfp/3v/MbxLsypwXIHEg1DNISuRi0ad2CZR
 skbuTHqqK7/BDjyq2cKp3Tdj2x6v8iQX2tmLk7r4jpkyxleBiGUTsu4
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-GUID: pP8dJmt7nyCDuw3pBEAOVyoGGH7w_hkQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfXxvGUZ92he1++
 625/m7ZyiTh8njYEEFK/YbjBzKFp42WMQGnL7W5YuXm79TkbcTeYI0xqFnVt8B/c0HeyWcMsihX
 SBJbq2iWb8HemANVFPTG1mC1GSjfwzjX/WCJxDp85mSWivkGwiN3vB6dB/xUMEhZTNtIMdizi88
 KrCKJjH1c263YnrWte9zCWe69TTkZuAGa+YLNAO68J7HA2rNGvwNV3edGgGIZ7rcNm33JlPrZjF
 5qFxQ5UqPsWJFpSla0/jR24pRUdgz6HoX+6pJF8hPmqDqe5kSlcYrOmj4PCF3FEA735yH0UFm1Q
 QzYQBX37Y2V38nMC4NovXg05A/H+6nhe20LVxqa79EzInB3BamIgD98n96zgFodAkmtpoYthCuZ
 zksLtCOYGch8v2odHgk/H/7UhDqjbg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX3eEA1jLhv/04
 vr9XhGKC1Mjg/Bshd0OlySL/nLeWgb7HQrhMZlOYMtzQ1JhtCnWY/xpOdnRuJyM3O9y+T8BQCmK
 HeIaLLBCe+bm+Svs4w12QqH9VNWlcWQ=
X-Proofpoint-ORIG-GUID: pP8dJmt7nyCDuw3pBEAOVyoGGH7w_hkQ
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b2147bc cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=bbQwfC9MyMpofslKjxAA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 adultscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 phishscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150055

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

