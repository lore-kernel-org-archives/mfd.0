Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621834;
	b=KeW6ll0aV0MHof9stH1nB8gcQ89YCWt40nht80Gq6aUvlx55MaTiE0Pr6QOEORuOjL+U
	 PbpCVpD8K32K1m2CGBY/ZcPS5wr6sQRbsvc6buW+IEkpB73lNvnxLmGc2hEaU/30dtm4e
	 nX8plkIQWVx3YaGLB3/l0ikOxl1MlcNJ5GzAZH8+dJ0iHNkakBPiht/XD0TBMBOuWX25B
	 pXHVUPpuYH4uy5+rOYXkw9B/0P3zji4+TYyi/RZeJyTlZLCiZQQ4cTgmtFv/ugAqkVczc
	 E+KwpfRZjsw+aUQRohRTCNH4JWN6Y0MeYuOc2vbLXInbMtFXy+hvkmkEs9Aa7UV3ynA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621834;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GvUp3rTSDezR1nkM4rN9yAPnz33fzUCvWQwJXQSbuSE=;
	b=rxaOjydDy+QPLAwB+rx0Ac8VcmUYXW8tz7SlJPDugMvzLdNSeyHWzQcS/jXat5jIuZhR
	 FhoZDdLly8QjQLKziUGg/oDJ001J5iH/WKRrkPvSnBq4U23v52n4T3Vg8oU+TsiqkvAXZ
	 EjovbTH/RpfFsAKsBwzIQhfZpbc3gqK3NroyVpzY+NM5EmORV9U5uhw6M39+x2odvl/r5
	 52o4HxKDQimzmZ8MDuM2F6XJvDfJ9+O+VkVvrhBm58bGMXvk2BUID7bSxAbOUu4QI0Ekl
	 DhXCBz7d73bpLIIqKFtuzGDACYcZ7cyUz1q0JdJxm09GEFmEzTLxGHdJH+/MIufVmOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mzpNTPoS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P6mUTG80;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 836F2606A682
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 09:10:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 836F2606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mzpNTPoS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P6mUTG80
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6b0se2295663
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 09:10:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GvUp3rTSDezR1nkM4rN9yAPnz33fzUCvWQwJXQSbuSE=; b=mzpNTPoSHOLR+q5M
	07XM1jiSPC0umaCtE1jBYB70zCbiHc39KVZPfggFGb5WnoFpw7SjP4FBAOU9Nmi3
	dVeK77AfTHPRw2BgkbQm/K05Dgcr8lDxmKDUoj+b0qUPBROzr1Oik/H1scPJBOwk
	XSXhTVONp4RppWmxfe4EQxmbbqpC7cd3a02N62vLkAj93YvWnYwN+C0eKa8aDA1a
	5puMoSFfo85zm4q3sbUlLszyqwxeMne84LT+Lshn7lzeLsJY4D5aTB7nUxd08cO0
	J77vsBTqTUe34oCLhiO08ppOz+XU0sAO479EagLOjdAGXMtl8wEozei0Ehqg0XqJ
	Vg3rxw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvf89jt9x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 09:10:32 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f71fe5dfaaso95209955ad.0
        for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 01:10:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798621832; x=1799226632; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GvUp3rTSDezR1nkM4rN9yAPnz33fzUCvWQwJXQSbuSE=;
        b=P6mUTG80lCVm/FzLBvOnaGh9rjdxP6WV/hdz71fUOYl7wIDpxTYU07R2U7r0nogaOn
         sLT3R6+Ni8pafUnhyahe1FtoTboPgNOTE+YLhnWQyt6wHhgVKtpiin+4bc4RSpCNlPu9
         zhSdH4UMowFeAtUpDRKx45YwKy9UjJJfsON5uS1I8rU48Nh7xcrd0+kt89rR63Vl9ra9
         pdA0QotG2kYA5+D4sHIotmjAoJVFk1gYG4Blb3WJMrcoE3iHfz9OJS8maOOqH/CDzoqD
         MlcjPGb0ZCrgW0nyY8Q4SYSS8u/NRhZzL/OmZe7f1ioyu8jj3IPSXd5Qwy8zuPoRcgAc
         AKVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798621832; x=1799226632;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GvUp3rTSDezR1nkM4rN9yAPnz33fzUCvWQwJXQSbuSE=;
        b=PpsCllGixXXeftdaNOlVqOyH8A0MVZRPx8lSLkZyvCMpFmh1/XecTV7agTD33o/TP6
         45ruKt6s46ee5O1EtJIDgF8jdiEM/2BOLPAjFkTyPz30tw04oB46bfkydZbYfVzjw1jw
         +GjDxlSD7eEFfUrzXDxeYZTPGReDesujV6WVB+YZL28/7434J24VE8VruPig5bBSESSn
         DwlijR9tVD7T68rYps0Gg9d7Si5ZB3IeV5b4Xu+dEpPPEUFvtJSSiTZGZZISNkW8qGSS
         6LD1/0ScTaKfyV817ofHY5H/YJ+jg1FEL7/fghlqnBdbuV2SYbSSU8YUy+n/C++sab5M
         5ToA==
X-Forwarded-Encrypted: i=1; AL+hErGtUlBy9AqEoHb0SZp4pvLlwwYDHLLr9cJ3vjFuQSnO0zpH5txKbFeGDtWbbY9k1Urt8fw=@lists.linux.dev
X-Gm-Message-State: AB4q+uEVwQYmeWfCE1Js6/t+Fg1NBGUoozmvq010pMXUZ3UoyHXj3TTs
	1WijeetV8+2IPiQ9ONoqhLcE95F79FaY/oCd4qa1rMfhvcdROqJwTd+uwMi9Dbfm+Mqxr0x9XwQ
	PMTYZkkczq6Lrk3exxpLoB2lBetX+t2q0A2OzE283mRSt1SBrAUEq0Zs=
X-Gm-Gg: AZFdTZeoNDcvHke0Pe+pfRXoE72tlBzaey4Cx302s/HHbSHliw/1FKkiDUeUPFixSYu
	b//3qub2OtTjEGGfTnJY/eyzKYVSyzGmp2CcHriOaF2mi5iJCCtxKPYUq7mCniAtHOUtRs12Mn7
	FtboFFzdfVdT7huchCjRJiTx648QxbmUIwTJF4hBCtNrzrKsB1NHy8Y+9PlIsJULFYnIctskfOo
	+nnSUKHBVurj44nMw92qaUFoKxhhh6FyeGtYuIgvXMHB1yjgpSfXCSeW4x+p1E8ibWYIGQe7luL
	r4XWe8MSU219m884L9wjjQRoOZdr/hgFwbuJRlzjM3a0l+xq8muTGD+PwKaOR0PDVReOoS5Gl4Y
	2REmtrb9SX/F/Fo94R3xJsJs5a0iC9a2f+qg4u4lTIgbzJcApPOd6f8RzXgy/7dxnixsI6BQ5LL
	KCY0+i2QEGHGoHCQ==
X-Received: by 2002:a17:903:948:b0:2e2:c283:354f with SMTP id d9443c01a7336-2f772320604mr204260575ad.28.1798621831501;
        Wed, 30 Dec 2026 01:10:31 -0800 (PST)
X-Received: by 2002:a17:903:948:b0:2e2:c283:354f with SMTP id d9443c01a7336-2f772320604mr204260415ad.28.1798621831000;
        Wed, 30 Dec 2026 01:10:31 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f71c35eb42sm207331365ad.38.2026.12.30.01.10.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:10:30 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 14:39:48 +0530
Subject: [PATCH v11 6/8] dt-bindings: mfd: pm8008: Make interrupts optional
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
Message-Id: <20261230-pm8010_i2c_support-v11-6-39427d57d98d@oss.qualcomm.com>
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
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798621793; l=2913;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=naORB7y5N81D9+FUYSOuQXXBrCiRddRCiwiJYH1wIi8=;
 b=aXPm26OGJn/AGORP7PNyCVHtNmurM+3JhJk34RBvFkgEnq4lCLNuHeBqhNiNC7j2BvFhQuf7Z
 ns+H/A+CZPACPTxwL8QcQk3WP3ng2H9IXO8L/gXRhO2/PVPWLjdrRmD
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfX4vf540rFWj63
 h+TZabezrF4GxNZutW8dzbO90onTwXixnqdqnB4qrpc+vA79O9QeAbVtJ5PLvrcVquIM4rDoxj3
 wqwf16VhE12mCfldA8OzHgibfMUdV9FifDiw5sRr1JXfPr0AnBQlnEee4nldiMD2K7Qo0VzVdcs
 R4oQjWkvTY5MDPKBl7mXhxWQGdEGYOC3xpsl2SODAWcjQOcg1Dk70CEM2ODxDLYwqrYLNVMZZHl
 ZzuOCLMZmbEoS6txYmOsDq71RtRZkwIxc1vTFGVqW9PKJtvz+I5QznDbgQ4mit6kbEsz92SGgpm
 0E486xWFa6qYoId0sYrYYYKGYSjRyCvW0cJkacIo5jP6iuGbldAPjA+5ML7nW4Wou9BY3cx7Yev
 hctFFmzJePhHHsiilA8TfySpZ7HxPaPlU1C6N2eMWECkyf+EMxeF/y2Ab5XehijyofkZaf7HRAt
 LDw6enywcDELgT3mkNQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfX+JHDPtF5Sc+9
 Wjid2k/34qV2fgZed8H2CmfrKCQ8gZFbPVdO/l7y6RNtVEhtJ9dproF6XojFpgSqSlWZs9Xk+v+
 OZ9n2uXLJpd5czhs/LBXhHdm4ZRia58=
X-Proofpoint-GUID: 5fTI2GgwSCV-F_Nykw5ciQSZE5ZXy4T1
X-Proofpoint-ORIG-GUID: 5fTI2GgwSCV-F_Nykw5ciQSZE5ZXy4T1
X-Authority-Analysis: v=2.4 cv=LPzz05W9 c=1 sm=1 tr=0 ts=6b34ca88 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=4cxIWt7mJY01c5oq_VAA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 bulkscore=0 adultscore=0
 malwarescore=0 lowpriorityscore=0 spamscore=0 impostorscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300034

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Some designs integrate the PMIC with the interrupt pin left
unconnected, deliberately. That of course compromises some
functionality, but the core function of programming the voltage
regulators remains there.

On this PMIC, all internal fault and alarm sources (UVLO, OVLO,
over-temp, LDO OCP, temp alarm) are combined into one signal and
driven out on a GPIO pin. That signal only works once it lands on a
real interrupt input elsewhere, such as an MSM GPIO or a peer PMIC's
GPIO, which is what the node's 'interrupts' property describes.

The same sources are also what 'interrupt-controller' and
'#interrupt-cells' let this node report to its own children, such as
the qpnp-temp-alarm MFD cell. So 'interrupts' and
'interrupt-controller' only make sense together: a node needs both,
or neither. Use an allOf: if/then/else to require 'interrupts' when
'interrupt-controller' is present, and disallow both when it's not,
so a node without 'interrupt-controller' can't still declare
'#interrupt-cells' and pass dtbs_check.

The 'then' branch only needs to require 'interrupts': the common
interrupt-controller.yaml meta-schema already requires
'#interrupt-cells' whenever 'interrupt-controller' is present, and
dtschema already treats a required 'interrupts' as satisfied by
'interrupts-extended' too, matching the existing in-tree qcom,pm8008
users, which all use 'interrupts-extended'.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Co-developed-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
index 19db1cec4621..4354cf8843ed 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
@@ -113,7 +113,6 @@ properties:
 required:
   - compatible
   - reg
-  - interrupts
   - vdd-l1-l2-supply
   - vdd-l3-l4-supply
   - vdd-l5-supply
@@ -122,8 +121,6 @@ required:
   - gpio-controller
   - "#gpio-cells"
   - gpio-ranges
-  - interrupt-controller
-  - "#interrupt-cells"
   - "#thermal-sensor-cells"
 
 allOf:
@@ -141,6 +138,17 @@ allOf:
                 regulator-allowed-modes: false
                 regulator-initial-mode: false
 
+  - if:
+      required:
+        - interrupt-controller
+    then:
+      required:
+        - interrupts
+    else:
+      properties:
+        interrupts: false
+        "#interrupt-cells": false
+
 additionalProperties: false
 
 examples:

-- 
2.43.0

