Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345519;
	b=XnDqqsQPLQ3ePlLm+mF/W7XEmRwHSDqThnCVFnp59MMFB0Ys70qtK0JMV3WbbpVk1tcM
	 FaFxWM6uRWwwI0JEf5UnFitrEyn8cU4ggOfc3VbHssBnzgAbHqp+AZfesot6zx2QO7Nnm
	 20IYeD70wUA2ZoOMjVcvOQCvgOaldU4VZjqnPUMnjR7bGkbhToXSwop0idln5Uv+wp4Mo
	 ESN1/P8fsYilV+RmuSF03zRjY+aQFl+ZYjK+GwS/r+eEo9R2Gx9WWprby/waiUdXF/rh+
	 nYifHPgJuCEwXvpDtCWVG02x6H7TMxQsVexAfyxCgjE0CINgQ1FHljfCe5Bmb5DuoCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345519;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=t4zQnbSwm4r25EEVDxpCUFR6O/ffpd6w/DNX8qYoNtA=;
	b=mcH3ch7pdNl0vcZ2ziRAyhjHpf/bODEvffDaWNYaDQr5cZP4Ze6xUXiDeJPAnxuHsHt/
	 iwhyJ/VZ5LrEOZw150IxsGhQcSmIwOsCMyIy2tElC1OBb7WUivVTAvirlVeSDMnnTCrb7
	 Ke0c7Xl7ieotrFQX4R5PN4vonzIAWLpYj8EZP9VkOrPgrIhskdIH1CtD8NZnGL7O/xveG
	 bGl7nqmwfQv/22aPZNbdxw39xWDe115q2YaQJB3ep4Q59uWdHgp8Qrkkh5sZiXksqsEDI
	 qnbTZAOxB4QAzpW6xr+JkY03aEFRD37Lsa8kA1IQ01hcGNgvcq50nmPxW1OgcYJ7kng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V6it8Ul0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XI3uoK9e;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65859606A33E
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 14:38:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65859606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V6it8Ul0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XI3uoK9e
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1csk4090859
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 14:38:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	t4zQnbSwm4r25EEVDxpCUFR6O/ffpd6w/DNX8qYoNtA=; b=V6it8Ul0VNjPtSqG
	Fh0cv9m0BpX4fy1WYjzeVLYYtOAywWvtAkqAbirXBwzfXmrY0jMuZ5gwY3IeZrNS
	zfpkDibF833nJDCi/K6823zfG032CBYXbMNaZn/PP8n4FPtnSRJqOJFNmKrcUaaA
	EfqUNX/AkF/XnQqdtJLK99yOcVBkoRcUvNRi0E55vU0jE3qrmWa5L7cOXcd6/hZZ
	9iktjfDX33KBFBaS/joy3AaJdAiSXxSAR9U1e+DmXFwbRm5us3+4N0FSzlD+V60O
	DvR882qht2JjSgAwy0H77D4JCmycDiRmkkNsdyoQdM66LNDhndp/vGTt2gW3Hyr0
	oGWrKA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sbuts-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 14:38:35 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b5361fb600so825439a91.1
        for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 06:38:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797345514; x=1797950314; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t4zQnbSwm4r25EEVDxpCUFR6O/ffpd6w/DNX8qYoNtA=;
        b=XI3uoK9exRwpUdTlTumNP/J7YD+e/LLODo5+Lg9HhV4iUCMWb5Q/VpRhuWQ59MF1c6
         FLgSuBretAfy7/GwPLr715zSFhPWlxpVdbukVyqpd9bJgycKPifRrQAy2x2FqwyiuW0D
         PnzfsZxtjoX1dHqb/CAO1ZDDqfRtQ1h8cd+9nepjh4x3IAg36x1UE/fnSeYU6cJ3dM+1
         +J86hXrMRdJP5+jkf9+IGmR7bk8tT9e+wzIjvv217TvQentcnJbeV3kJgcIwr+paT7kX
         ehNx6ZrWRh9pZ9ZhhIqRq26DNBsFELFfFoGcy+3ev6Vox/24uSPYj8RWHplGgWmMlkE+
         StCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797345514; x=1797950314;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t4zQnbSwm4r25EEVDxpCUFR6O/ffpd6w/DNX8qYoNtA=;
        b=YNjxKmQ+Sz3UTEIRDch/cTU/s0ah9IcJzuyrAC0z2mk29Rgl4GOZye98b/R3Ebn8fX
         YLKpj2Ix+eIJHqjhMIGaQ1rlfC/rzvZWl/IBpyoS849wAYrPWNQQz49b1ulpilO05mMb
         3YQak7XXqHWF6yGhB99MEDUBPhWlV+APglC1E9bx3ARA2SqvMMHSCZ2jiFBrMrKJ8sVX
         kKc+CAeP1/FnVrq0z7S1yuJSL0rSbnPJLc3/oA96yTZ6NmqTQh2cwPfAghugG0pRZKlh
         sTKEmOE3yIqzSdJsa5B4AY8gaN5jjT7rJ0rjjHMtx9u9dDNPzsMD06lWYDZguaONuAHm
         ZScA==
X-Forwarded-Encrypted: i=1; AL+hErEtOfKklOrlcRKiuKLddx7xH97Q111sOKDcnUVh2QiJpa4cKneupvGOh2DtM2IdwCBdjmM=@lists.linux.dev
X-Gm-Message-State: AB4q+uFLntqJzNtTXYdqbFGZGjnwvYSCtfuPol+UNUc7eAWgRKQi8Bx9
	Oz/ZyQtGqqjmnH0mbmkGzob4YKuu2zTt54euujAWzGAU06ql+KL6FzPQsjOSMna8Itb34m1rO/C
	e1ji6QsQsAmWZdEsRPOUHvugJ5SAUHAHJuy3GfxGblAhjY6flSdPkdsOi36v7Riw=
X-Gm-Gg: AZFdTZcxSh4moCct1c1s0q71OvGoiq/upmWLMWlrps0CeJgxjw7PL+Ri34yl1gL43Di
	jjzGu2P40KnT/U1nVmOqEqfddhcnRuYuTNGM5Et0HQUU4SrwnDz1t/RdqHyWDVeJZZmBigktdpt
	1Q1gYEdp2B+QAN/if0OIbDlNrSBfSCQvZwLeqXqtShWlddnuuy4br3bQ7LKPW3msZacNq9gX97J
	hhdR5ktIgGI+7LgOpsE0YgxoRl9ODzdfU/6PaO46b4YV1Z5/it+JQNgbMvfJGnp1cYh6iw+Ourr
	ROxaAVLfnD3Nt3MgYSJ4R1RX5Ok+i5O8Q2KDobgbt+24odn/mAbEP4kjWHqcFYtT+cLgiaK/iTW
	zgAGHvYUC74GJSjCY7p3UFT/myHefb7KXcq1MmRBIJXdWpcBbSXTgBPPLrqB3RyzQRLW5WjJfJ8
	u2ouTnNhAjy2hZDQ==
X-Received: by 2002:a17:90a:dfce:b0:3b5:4162:368e with SMTP id 98e67ed59e1d1-3b8e9fd4728mr7162419a91.25.1797345514139;
        Tue, 15 Dec 2026 06:38:34 -0800 (PST)
X-Received: by 2002:a17:90a:dfce:b0:3b5:4162:368e with SMTP id 98e67ed59e1d1-3b8e9fd4728mr7162397a91.25.1797345513657;
        Tue, 15 Dec 2026 06:38:33 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b90bc98bsm15292878a91.0.2026.12.15.06.38.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:38:33 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:07:54 +0530
Subject: [PATCH v8 6/7] dt-bindings: mfd: pm8008: Make interrupts optional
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
Message-Id: <20261215-pm8010_i2c_support-v8-6-bcc15d4e5c75@oss.qualcomm.com>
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
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797345478; l=2216;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=szi9mQHufVfTSqLkFkJICfOR+87zYADLWYRQddi7Kqw=;
 b=01RdCLvWLOE/QLNnwENe2tDlBM29Ua7o5DSYVv3udbKeA+g7NwOPStR6ElHF0Uzf5IJC78/t4
 fuEeNbC0emWBZEhBVJOe3mn/it5Y8ZHgtUV4oIorXRAVpKTDSHAgfLI
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1OCBTYWx0ZWRfX6KAIttL1SCwN
 EeWBwVzPGNZYDWxRlAr1g3r33ES/7fxEwpltLdtUKpOiy2p1sAb0l8VOSw8IjlEcDlJPw0oe+Bx
 +FH26mijiTw4ZHKYDF+FqDQhN5ihtPg=
X-Proofpoint-GUID: fKPbq1f8NXSyPudTUNmzSGEESvkZg8uF
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b2150eb cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=4cxIWt7mJY01c5oq_VAA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: fKPbq1f8NXSyPudTUNmzSGEESvkZg8uF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1OCBTYWx0ZWRfX37w0CN80csWG
 /dJXskx2e4b1ysaY6sHyCrV6Cr4QzzEQDUVSg8ck1XZmCbxhOJAOGOEtexZ5KMAX0QaPK3hx6IF
 RUqTaE3p+iRjqn+Ounx2bGqUR8YcAS4Nqp2IDLVwWxmZKnReBH6+aZDWUpPdlZxSXWkVz+otImG
 X1wxn525leUb7L2Cbvl9heemENujTYKawAXa7wwIS7qY+Fa+mN4xHDWn1rBGmFI9yBl02qUnSfe
 TUj6ndx03aclsp1SBvAiXZJM0TcD/tx7jloWVzpkJQomvjM+VTNRFOvzFCeEqvt3eaQmcA6jRo4
 4xPB0SWUImqwcylMclhpVlG0e34xVa1C4B21WYEXw4nrpKpX7bu/AwsHidf5vuFcVjARxVzHMx7
 aJbPH/bL5tXjB+guRQmUHIVn89LJcXcrn4W5/Ry0jUqL3YLybqasAP/o1tyvkQ0oCMe9YxP/Evb
 Sj6KOMwrrKDxjZhZQog==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150058

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Some designs integrate the PMIC with the interrupt pin left
unconnected, deliberately. That of course compromises some
functionality, but the core function of programming the voltage
regulators remains there.

Use an allOf: if/then/else to keep interrupt-controller and the
interrupt-cells count tied together while allowing interrupts to be
described with either the 'interrupts' or 'interrupts-extended'
property, matching the existing in-tree qcom,pm8008 users.

Also disallow #interrupt-cells in the else branch, alongside
interrupts, so that a node omitting interrupt-controller cannot still
declare #interrupt-cells and pass dtbs_check.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Co-developed-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
---
 .../devicetree/bindings/mfd/qcom,pm8008.yaml          | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
index 19db1cec4621..e409cd7e7bfb 100644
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
@@ -141,6 +138,22 @@ allOf:
                 regulator-allowed-modes: false
                 regulator-initial-mode: false
 
+  - if:
+      required:
+        - interrupt-controller
+    then:
+      required:
+        - "#interrupt-cells"
+      oneOf:
+        - required:
+            - interrupts
+        - required:
+            - interrupts-extended
+    else:
+      properties:
+        interrupts: false
+        "#interrupt-cells": false
+
 additionalProperties: false
 
 examples:

-- 
2.43.0

