Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594284;
	b=a2C47gUrX30SwB04snVxG1ES741UqEmSZEdC2/0OtbYuUvtv4EO+HbRauo3xGNZ+OgIJ
	 xy4u5CG8Jsm2XX9U8HBxSZBRhYjgOTwaxwSp9YSQIYpCrFZ2CK5l5WhAwsoA5EXtdPKdu
	 CG7HggMbSt/E1bLxkmWHPw92RdRHSZst6PfNPymGaNQ1ISActAiCqDnM3qkwTU7Er8vX3
	 nojQ1FpT8pvu0RDP1iN95R5I/RwA1NtMs0gU6iBLNL4KHfNhC+WmyoQ9syfWbGURfAoPR
	 u6QmFAKMKCPDqddedV9+h+DQKnVq9V9UYy6TM/m3lPJ469cK2+6/osMuRvRgedX2Pzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594284;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zS0e99tmFT2KcfCwM+gGFs5jEz9F/Cy7nI6z6ghk37I=;
	b=m1/0e/2yoJjJza1754xqlRJW6LXjKL2OhRXU4bAst0Ig/RLOc7PYzdarAAGGovLt6wz+
	 9oAclv+T8lfoQrPhB8fdrK9Nt9WOUqvZ7HqocebJrWffzuLm4z+TdAc9HvPQvtwQ/wykt
	 +wwEj4H9vNDMs+MfT9M7baAhS9GXE9GJ0TA85abcZg8Ahq5P0t40rR2Z/Iv3CPsEreKI9
	 o1FOXvtfDJj7cCLgYnTOppF15ksXffM88MewEBv1rZIqV9dBtQij+xvQGQyGw6oFVL4wv
	 D/2/mpk1ehqJoBvboxQfFwfkExRmyclyY4H2eFfBOGGax2E5wR8BXjLoufibMhUL5Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G0NOQd0N;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IzviCl2P;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42D8D606A32F
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 11:44:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42D8D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G0NOQd0N;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IzviCl2P
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfkmK3727360
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 11:44:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zS0e99tmFT2KcfCwM+gGFs5jEz9F/Cy7nI6z6ghk37I=; b=G0NOQd0NbfcPp3FP
	Oi1y2FrCzbT4lh96xjuD4nVab0mRn971+AaG4uNIYG0Qzs8WDx3wnCp8Fsw1fTMs
	32vMGj/SyDXAB2oEarIdh25ttHXrrIPrDK7z6Dc+ZX9fo/di6vvHOgJmEnU9YL+0
	eBuV/gNP6p/esZUWOaF0NbqHdjLyAbCgG5bOGDKbi9+0Pz7QRMp1sty1wzWBctmp
	qwSPrdrA2z2izr7Hdod1fb9IpU6yiLgXSHAfvDikqDnNQpXQPrVonNKglRrhP79G
	gHY90IOAMr6jX5sJE1EMZV5oOKZBQMEKfYH6I0cYHeWsnAycj7r2IJHCpaYjR+xo
	bH+k6A==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea984n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 11:44:43 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b92ffca1d0so1682536a91.1
        for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 03:44:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594283; x=1798199083; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zS0e99tmFT2KcfCwM+gGFs5jEz9F/Cy7nI6z6ghk37I=;
        b=IzviCl2PteLvwFBVvw0GBsUeU95nSn1YsuF6ceBVoqKgPH8IVmqSq+4LAdtwyu39Um
         MQQ4pH4aWay8dt5Al4i//0kxGp10+uNKcUM7MlVsspclogvUOFIgbVZpAJvbtWaUCAUl
         ggfbLsHLBSMTPn1S+FlkC1HP4v1hHVWabb8D7BUbdW1wLW1HdqChOKJwLdAa5WSlseH3
         lcgt6cnAq45QwesjXJKuFLunbzCrswwYGTiL0Gqsc5DCRSIkZYLgx6lgw+HMK2QmC+et
         jZ0rt8XM2aUP7IbVTf1m+GnhKTTOTAnhDkCoPh+CmogpDyB35B+LRKtX86XPhyFrLCWM
         lm7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594283; x=1798199083;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zS0e99tmFT2KcfCwM+gGFs5jEz9F/Cy7nI6z6ghk37I=;
        b=KWEJUnSLKfDTK7Sy44gpe3eQx+xROl581DVcC3/dhbTyyuxYAzb9z9mIDseziWFl5Y
         i6njzW6RognSXanyuMOsqi36mYvB7CGe+apZUHLyTD7tYQ1ZkiGNiT0sM/xMC2UX6xm3
         OpeNbsJ94z1ZNdH8Cyi0Q4PRSZ9ug58K6EuYYOdG5wO6muZwmlM/MmSLUDZuBg73ZPRc
         FxjHbxVeNf44R9GmgqoaGjoQ8poSee4Eimi7MI6gF7j0yG74yLlE/sJlMYrSEfD7v+JK
         hu8cGxyWlzuwXlC7A3B+5QeUVuoy5YcaEiJrEH/QbrCiHWfAwGOhsGTHqTf80tqrRstv
         B4Lw==
X-Forwarded-Encrypted: i=1; AL+hErEUQU2Rw+k3ApR2Gqs2XKupmqsUcr9Kow3u0YLhDxTbJL5/Z2g0P7QYE7JDIC+vOJxJwV4=@lists.linux.dev
X-Gm-Message-State: AB4q+uEkocFfIsZdp2HehgSXNj4XfpHsvTFfxG/li+vvwVLZUh1lsk0/
	piQ9RrSydtwbusKjcJDAjRU30vSUW0hig9OdJqc2Rk7XGO1pQyHGWNW3tfhyCSE3SDU7vW3IJhh
	2EnqSn1CMhAYOJXQB2tBl3/LxkC/TnPwR3IjGVcGQLkiC+X5CBR0Y4Yk=
X-Gm-Gg: AZFdTZdKMlT+qnrPZizY8ZofJUhpFrf5Kjphs5zawJpM89V1sjOFu6Ewdq1X8oXTT8T
	s/kr51ahO2tAZonMArZJMAHkqIRdt+XlHbG0sJidC7SAgGq2u+iDE9jkPMcwExFEfLmCR7F5rhS
	pdEQLDfZr0FeP3Mf06HmutNKBJqOinBxuS4kJXZRWh67A6Y0enumHgz+L1gjqrCSonMw3ZH6ocu
	lHvOfSPGZTtc6fR/SAG1opS/RpCPeI13CY4ebNEnSimsQXJ6NQlmyIXHK7Ozfe61Tyai60uq/Fm
	IJbsrZDqd2kPwrCf60qlMRdp3oma//kSH7JXJg7uLWi/t7L7utxAsi8WDR09YmqwTSy7PkZr6eJ
	nZFqbZppGTAlrTnp9jygP/02iGX6lrJY03K8LR3BHqajQd/SCZquDaoXxRZKC1CCuUo3XCpdHqh
	Gd6Oh3mNeo4OWBgw==
X-Received: by 2002:a17:90b:580f:b0:3b8:cfa8:7102 with SMTP id 98e67ed59e1d1-3b97029eba8mr3375249a91.42.1797594282649;
        Fri, 18 Dec 2026 03:44:42 -0800 (PST)
X-Received: by 2002:a17:90b:580f:b0:3b8:cfa8:7102 with SMTP id 98e67ed59e1d1-3b97029eba8mr3375220a91.42.1797594281936;
        Fri, 18 Dec 2026 03:44:41 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b95ed7sm22102515a91.6.2026.12.18.03.44.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:44:41 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 17:14:05 +0530
Subject: [PATCH v9 6/7] dt-bindings: mfd: pm8008: Make interrupts optional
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
Message-Id: <20261218-pm8010_i2c_support-v9-6-d2559081e265@oss.qualcomm.com>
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
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797594247; l=2840;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=GxSZb/Nk+WBE6c67rGK9NrjbrZk/XW2iDxGDmpXgwws=;
 b=eV7NaE0F594gs1xJ0fOgpZgg1xd9cerQqEZ37nnMsMUrKeGf7VIi/+NoGMYl/LT5CqV/1Yba0
 aZXqgw/wulbDckUVzGsjxUkOPkIBwU0ciyM82I3odiVjjvab64lVMAZ
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX8AMGP4sZ7mZI
 85HYSkW77FatDBFjJxy9VpPE2sdpWMPk0n7YzTJFwi50d4MOeOYN5/626NXnaJJE+0pY1Zl29HC
 u3sFFu9tqR32sB/1hJiojc+mTXHdYL7GNeV57kxLZQ3t9A2dYpqN/tR9VrU5cUhpLvuiw04U8Hg
 R0NHo1EPKXkLHjPXBMZ/oAFsDX9VuGiSd6X4SMpElCuq6tCSRhYE4NTW9rqGeNSLP5QqDYjvoml
 tGlH4yi5PbwhoBcKNty1CwYpOWdyL/bleLQeZTSd210iyPvupwSUYIhCvlemtmuHc8qVe4+9wwb
 5bOwSy4k3txCCdjd0l9PFR5ZZJWMU1AJsYALvuMR+oVdc46dAXrEEc8lcSfYJO/NycTGJQtJZEp
 B7yAWIokkhgo98MT55x2/PztQB5dzPsAQ3/GTaeA/6uAxhdV8GCjEOZyWVEHDLrhkp/rj6JYHs7
 MOYhDDKEqFRjHbNHhag==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b251cab cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=4cxIWt7mJY01c5oq_VAA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: XxtF1QQNGuFf_tLsWAvkXiW8ybYRyHRd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX9awQKR0yimD7
 O4dqCvU0eRGX5Yddd2mMavjIAATs5U2aVAQsUX0YqS1Sok8UPVOL3tIGIvdrGqPr47pLZzeAf/j
 Et2XpMdahK9TdsVMmnBeiNvI6+Jvp3E=
X-Proofpoint-GUID: XxtF1QQNGuFf_tLsWAvkXiW8ybYRyHRd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180046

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

