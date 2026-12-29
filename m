Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548131;
	b=0g7Rv07++V0fUXegfi/jcsir8Vy9RCRW3Ru04ykhL6eQ873qAREaJakvHhxAzxm5oW3B
	 N2+15bRtxuPNlELe4eUk9Wvg1ykYyqxSR7Z7yfeS7DO4YuNpTXZdhBUmCWXtj1fls5Y5O
	 paFEO4ZFPQJgLjoUfothJD55rEg1LT2/AiOknZ3xvIZ/FuzX/9mNhgLVyXw0htxtBgSNA
	 TLzNhigbU5hNpbllCOX3JnSJmGyhOcXszm9PKNk58POy6QzShmMmAJWCGwuzKC0xf9Pzj
	 E4t2IXoRBvTLIEEW848Cb9s8hVKbGMbtBYqHBX6HSV7M7DdTDej3rjZrA7fyBZJPPtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548131;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zS0e99tmFT2KcfCwM+gGFs5jEz9F/Cy7nI6z6ghk37I=;
	b=QfAYNB3ThaSG/4D2IXIeEvC5FeB2uZEzotCJ6UqgX8JdoWoupMnoiqwk/ObNXDmeWOH0
	 RM8IgN6x7vcyJYV9fNx++nO6tE4jgvWBUAxfzTTh5vyT5H7DO0pjZ+AFLlEKTU5dVd1KM
	 tyoFpodFQH+JVoAA944nSYpg6NzBvnL9YBzGLFnu5MlO8giAjgp0MlGtHRGbLSrNUzF46
	 9IbePbBMiYvRK7pNM/Z2Z2Pw8+KqeZjAwa3JHPeFP4Doh8Bowh456KkSArJEyuydcEIM6
	 wXxwYTb1jMrCw73n6nyMtAO5DxwdKguvEUtaGmx0nCIv8D/R/NtoIMGPSIVLUhMAsAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i3Wf24GH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="LNJLD/TO";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53A1F606A682
	for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 12:42:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53A1F606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i3Wf24GH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LNJLD/TO
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBkWq7011899
	for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 12:42:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zS0e99tmFT2KcfCwM+gGFs5jEz9F/Cy7nI6z6ghk37I=; b=i3Wf24GHua6YIhle
	srj+1Y00yx2bzswfjldhFXGiTmijCZooL1PEIju+YEiDoZsbSBMQNDgMPOrihRPb
	LMcspW7nw8WGGdVVJHlJcozVMEZlMYj/43svbNa2NSo8lxtRqO0mFsGX1VhCGxiT
	XgbQJgABcZJ/kWfEAVe6YTw8STTRzQoog+ngVtyPtKGOcVXiY+TexDZgcZJUXL/V
	CkdjJ+iwwp/SWC4mG1lFdEsCqjXuAQUUWRiw8U/YMawpuPtscOKxYtW6pWqaSyR2
	k/OTrIBlCdQDdm24R1Kq1Y7TpyKaYp39B6UhBY1AIW/PzTxn+2YZRjo0gS/kTfWs
	d7JjQw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jutvqb5v7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 12:42:09 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bc6cd56a05so2877978a91.2
        for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 04:42:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798548129; x=1799152929; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zS0e99tmFT2KcfCwM+gGFs5jEz9F/Cy7nI6z6ghk37I=;
        b=LNJLD/TOFDk5w5HQgVSqMTe/twlEYprMDjmNNDyN41zenwlYO8wgWZMMab2dyrWEro
         HxJ3Wa/AwoRw+WdZ8rpAOSjMa9vbUtlVHJgppPvjrSe4zkzC9ia82vOkz8k4v9NcRDtp
         t2hq+OFoWB4RTwJ9An1F/pR1BDUA5/58/immutQUk54Lm6eu2aBVHeug1yHrLQrJZJSP
         V53kwD9qLDLSaF6AGQpAtCfxa1Kc4EcW07Fh9TCnzuzenlk67czhG8p5f2V+ijq2ac4C
         xLIIcLPoIhajlFES6IMh0nzExKAqPp/YBR5NFNFDCJdRT5eVKvZ5I4/+cLKivwcKGDfi
         IUrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548129; x=1799152929;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zS0e99tmFT2KcfCwM+gGFs5jEz9F/Cy7nI6z6ghk37I=;
        b=GdGha8ZzlsoZm+egYo4YUWmNi5miWHAsVYBRJFVjNibJkyrDSOnyn8ayI3my5AIQ9b
         7JxKRtPOaSezL87XxVaLMRlRUf+UhmK27SwWm/EvbmIcRpxA0PBI8sN/Y1ylzy9PlgR1
         H+w9u+CRN/nfAmT+OgXVnvMTxEHO84xTktk/Nl3tstK5w/i92NFWLwumuOXW1p10lnZz
         7HONUTJhfiowLkcZNeT8vYPhPcYyi3hIVW2FhxxLE5MXIIslvY/3zh3gHlW2I1n+fPYk
         otD3EkB/ixzHILnpzTfQ1mAKiet1k8D2pXaIDxqrEsCuf8IGam0tFuIa9faqf4x8AaQa
         W7fQ==
X-Forwarded-Encrypted: i=1; AL+hErF3M+wrzkrWCTBF7kQJ24ZxFN/rUHgNvBIVp7DtYxXBO8H7rjleR1az+YdZ+3oyjBZINSw=@lists.linux.dev
X-Gm-Message-State: AB4q+uGRy4e07vEJsBlcvuKqB9bCPiRDyIdfks9rD73KXVV0TORIVXkU
	O2rMXF3G1S4ZygdZPYYdqQzn5dg8irYnRruZBdRu48IRMBIfqin6cFdrMY9pDyTN8Fkg7oCdfyF
	YlSJm5sCrUe0FYYA4GIKf57So6cHdZFyUNvRskL3jutT2WeyJmm5kVkHT6Vii8B4=
X-Gm-Gg: AZFdTZeQohjqJ0zsQcZZWL1PSppjNKTDG6gcN8lYbFXbAsNuJauaysGaeLUq5EZq5g6
	Q21rdj7gHft/uEpEURMLfaGzumR/UlD0AHSfqDXKVDyKcEhKzGm1uHVyOZyEzPB4YSQHw6dCvAr
	byy2olCTsslLhXRpfUlY0KdH99MkJEwAay/MzN2z3i2WJ9tq2OmvGaJjlFcj0uJ/4HxX7nG0fYX
	6tQgoRCUgCr7mZ7sfeiufAwECUHovkGGlAG4ZM4UUKOdiyNJmoHKIyAUVU9Y67M/jKELjHWGozl
	JDTOSUyx6nV70ZAYoZ2kvVEL5tptrZBtrj0cshQ9ag4vEGP/0iFyvxNZW0NGzX2GAo219Al840K
	oA8j+eJZRGFs7ljo1TXvZ24/1ol3yNRX3YBA50g+EwOt9bPTwVc9BvSoS0pbaOX+nJaNRArrLyG
	z7KKP0KwrfFT3PnA==
X-Received: by 2002:a17:90b:52cc:b0:3bb:74d4:63fe with SMTP id 98e67ed59e1d1-3bbbbad09b3mr18684648a91.62.1798548128859;
        Tue, 29 Dec 2026 04:42:08 -0800 (PST)
X-Received: by 2002:a17:90b:52cc:b0:3bb:74d4:63fe with SMTP id 98e67ed59e1d1-3bbbbad09b3mr18684617a91.62.1798548128297;
        Tue, 29 Dec 2026 04:42:08 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbe762eb75sm16062134a91.3.2026.12.29.04.42.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:42:07 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 18:11:30 +0530
Subject: [PATCH v10 6/8] dt-bindings: mfd: pm8008: Make interrupts optional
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
Message-Id: <20261229-pm8010_i2c_support-v10-6-8aa52effc7c0@oss.qualcomm.com>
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
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798548089; l=2840;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=GxSZb/Nk+WBE6c67rGK9NrjbrZk/XW2iDxGDmpXgwws=;
 b=Mr4D2/6QfHQQjjzNEuEyQWFMKA/PgBCz3U75gH8MV7247Q2sa6lXXhM8kQDCLysU2zytBNq3L
 JVMkrf48oozANZlBLHzJb0yGlZEMFR6LFWUsz8OcVqqUsR907Us8y+y
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA1MCBTYWx0ZWRfX8ScVyypuYZwW
 P4wz9GnNHqo44A+SENPvXfgSnukm6EjF4JB75BmEgDP7LUyJ5Bnteq/acpaqOnBwyWCA8YWAOIq
 vSG8ceohJ/ec8WsrC0+r6BZa+M8zb654uwdGZk58pqj0+fENZqYXQYszqFYtJP4P4u+R4eKUR4i
 g8gEf+knKbc6FuVaawuW3MYOKDUKcElznyww91+wekQD0J/IscAG5yhvzSID2w2LYFo5qmtMZi/
 CdvNOYRTqAJbfRnbeGxTuqRjT14P3fDADu2m2kRRrQYEvKSvsqPvNsbDTbiA0BzJccBHRiPV5x9
 BPh0kioCuLg4CdY2gzQCJ20uMt0aVOYn4Cz6GLOJYh1xTzOEvlBIcRcsqLppRKHGjMU7+rTVC3U
 OjQTLf1Amm0l6VVYWlUkqXa2NMiSNIhNd4nEK/PJ2PS6sZiSFrsBwy9CZG6ZUBYSNR0rUJoXAfQ
 eRLVL951KUlqZ9IQqAw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA1MCBTYWx0ZWRfX1PdptN30pxWa
 eaMmFzKE5jUb4OGGqVmFP8XLsboziKRzGeywvujE/d9b4B7Tnf5qgVTaqLD24riMDsfSBBd8WrW
 FvJeeXN2VLVPpqvzYvejOELJdem/fEM=
X-Proofpoint-ORIG-GUID: Ioej99kZpL4yBKp0PPc3YKebw-hiERwW
X-Authority-Analysis: v=2.4 cv=G6iJgNk5 c=1 sm=1 tr=0 ts=6b33aaa1 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=4cxIWt7mJY01c5oq_VAA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: Ioej99kZpL4yBKp0PPc3YKebw-hiERwW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 spamscore=0 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290050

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

