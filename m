Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621846;
	b=sOOfFV2E6XhQzyjrgfZvx3FUt2/x5evEYRHb8enB6oqOs3MsFqDkuIZlmR3kaLxs6xzU
	 UaFLvBn4rAIs6hb6aqXtq6asHlULo8Tc0xvq68gQ+EoGxzkpvswiFQIgNcwcGz38o0IOi
	 Dbv84F45jNBWNytYzQYrvX0Fx2i8EMgjtrLJ7J0CJlpNXlxloYxIeTi1tsH9n/6qOMegB
	 eZuvadsewJ0xvylSY4wbljdunklHXB2/NBAkI5H535Z7CU3Tttf1jSqt1Lo1gsc3p2LRB
	 SeAj0jw6zWldpWSL3b5IARUv7iRIpGLCOcgozJ2Xcv9936h/22tFL5f7cPoC708R7TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621846;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Dyni1926esE57Db88SUL+g1ysFotVBnIc9EYnTG2t68=;
	b=WN0gCebTW7kibr3X1D++qs5KLiFZ4ZfRSnUJpIymtyQN+6a1Ymc9x1si8sZJGXrzLI6U
	 Lu6Mj9SWvQJzX795T2zPLHTWrrs1GTtfShfgk1QOjAECdVkFP7k+0dC9UUrvIjpZZf+X0
	 MxeixV9C35jVMIUQiJHZYVKsHGN3ma4FHGS0s/XrnjKm+bTtdZY7/pwT8Zt9E1wXWtMU2
	 RUeQvHLYQbrclW73ONVu+5q151NEvymqpWRhNgGpFvdQdLLdE2B7Zn7g1fwL0LYh2ZDVn
	 f7ynOlIFnYJX++GFb1Qs0+4WfyaSEqR6CWm1xuaE19C8nS9Q2blEdPTzPicbN20RQbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DHHiaveA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J23XPcwh;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4185606A685
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 09:10:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4185606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DHHiaveA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J23XPcwh
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6aAxu1325243
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 09:10:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Dyni1926esE57Db88SUL+g1ysFotVBnIc9EYnTG2t68=; b=DHHiaveAJrlvxf4D
	vv96ZOQbr1+76HTO/9HEx4OGDL8BvuRSiZag1bqGIVCIl5MC7xM9k5AnCWI838lv
	BN4tHEQVENQ8PYMSOjJgN8Ilp3hPYvZjpgFa2x7wiRylDib7uvlcT9QsoaVdtmxP
	A5BiILf2JAe71C7UmyQ1L6xQJFPgvas60QFL7wNVmCHJZdQk8yQHjrgWupI3z16h
	Rxpi0SiZgUvgdMypTXghnnX99SLCecRstZVcXmzbBHzuIUGhWnPMch5XKl3172jc
	TuA2vLg19xtDEFPkNrnWuSAy8RZcRpZepJjgybPeDT+61TUCabY3rjZDzDZ7BcT8
	/BkWSg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjnm26dm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 09:10:43 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f71fe5dfaaso95211035ad.0
        for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 01:10:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798621843; x=1799226643; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dyni1926esE57Db88SUL+g1ysFotVBnIc9EYnTG2t68=;
        b=J23XPcwhfez13DLgdCFoOWtJIIQFPptStJQ7J/rKUB/U3wo3Cm4wLSFz5ndpJZm92O
         SbxEehNp0zwG6FIb7hOwSIHe6yXxeuYC2RkUR854gEPiZ6wjm3+9tRY/BLlBjvUSTlNN
         0TgtFAKw4iWUk/dHjVg/Zq/WdEWwPKX98ACkGTf3XcZIEI+RgMKh1SKLOiCZcNgsrYs4
         4H7zrdM7L1CFksh7UVaFewEuir4EqhyGOwYFNg84eL8c0ijxyLhgrDG1wM1w51ha1q0f
         IDRX6CJbpXfY2okU5q6/EovAZqb2Mve+R4LG0GJmEfbemgdJLCu44ANoz1EZ2NcBziJk
         yddg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798621843; x=1799226643;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dyni1926esE57Db88SUL+g1ysFotVBnIc9EYnTG2t68=;
        b=FVtfIsKpg4V1GczVne21RQc8oRfTHVLIVfpJJZpWsoczXiPl5QZ+rB3XhfuOoSBCsm
         pM7A1h0/za26J1xAKiulrdL027JAJOHXkryJ/j6MQ6EGhkPshJjHrTbOSxM8BazvDkC+
         tsrgkEd0bFImvyp7bllq1SMRDjuOOXJVzp6WM22ZNs86bCs4JHq13pitpboFMFxtJJrC
         fKv1sZWURxU9MdkOK6JGdnE1nUB5Z290/qng0U+U4/V22s+jirM/J061Nd/K/8fWP945
         ZZ8IYBejhikD5E1GazgOKKfkwtkukc3ZcureEtJzmsLAr0Jp727BS22+0RpJaS3fnz+k
         /A8g==
X-Forwarded-Encrypted: i=1; AL+hErGKOy5GTcNW2Zg36pc3Mh0gw7yyCkb8st7nFQYqqhOmTuqbV1x6OwUGWZUnJYa/X0U71WM=@lists.linux.dev
X-Gm-Message-State: AB4q+uHevfZIZZW1zQWes+6LOfzhdKSr3qry912QWRNCDBRH7/q25ybT
	V84yLAD37Pir65XgycW5NQFYEdjg81tI/OmZfLynJtSOM32rTYAZ+ECfT8tErr5Fj3xdvD8XCmU
	Nt8hbiTp7Jwisf4xsIR3Zd38XG9xioKRWP9L6cBTsFNn9xOevppkA34Y=
X-Gm-Gg: AZFdTZe3q2rgbMIRlhxf9x3K3jvbucg/KNbFox0POV5sdiTdCS9sDk0YdTm1ThonlsU
	h35PiPBMUW+b7L5k7wzUbaFNMp/BddHu3FR+FljJZE/Xw6VdjOETliiazLowPawDyxHmANI2Ug6
	n4vPuEZ4HJbhZAdwi9H/1ntKw+tXdmc2mihQJnMADI1C3896ZK662Y0ZpLjSzoQtLH+WrxgKxiI
	8yeS5v2fmklUsfq/Wn4iJcVSwau9j6JCD9nfu1dWS0FxNRCzqXZD0t46FERZvM/S237dc0muf25
	1NJ1GL0+FziWXMX5x3cSmvAndvfreYEJSDdB2EikXPHx6J6EzYqVvIjRowQOLx68GZiL+qKObaO
	yoxqRxlONmg1P2pHmwNdUg18rXszUfiLkzH1FRCM7d4pCHPBgtWVg2hG0pv3Rfh27qLrPHzoTzb
	qiSzv9Gu/ONp5ddQ==
X-Received: by 2002:a17:902:f651:b0:2ee:1f51:32ea with SMTP id d9443c01a7336-2f77232060fmr198983735ad.25.1798621842753;
        Wed, 30 Dec 2026 01:10:42 -0800 (PST)
X-Received: by 2002:a17:902:f651:b0:2ee:1f51:32ea with SMTP id d9443c01a7336-2f77232060fmr198983375ad.25.1798621842081;
        Wed, 30 Dec 2026 01:10:42 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f71c35eb42sm207331365ad.38.2026.12.30.01.10.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:10:41 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 14:39:50 +0530
Subject: [PATCH v11 8/8] dt-bindings: mfd: pm8008: Make vdd-l1-l2-supply
 conditional on LDO1/LDO2 use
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261230-pm8010_i2c_support-v11-8-39427d57d98d@oss.qualcomm.com>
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
        =?utf-8?q?Lo=C3=AFc_Minier?= <loic.minier@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798621793; l=1773;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=a+LTtyeHxzLQcstmJb8PImPYOrNd+n2OFHLt266S8Vc=;
 b=54H3Xx5VfDvyOry9uRcVfNEl0PBv4rmwqd2rlsX6lyKM2jm9Bp5wzMq6FLDWIx6XFo7AodaFY
 tthP8Hu0FJuD46ZJkNZzjaM9uPGnUOaoTciAayS78M6wl2CsLxT15tl
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfX8k3s9rGBhDj+
 ECV4lTiPDa345s3kt1nIq4Ovuzrd3xHq5M25ld+CCCu4FYtUFMKSvaDIxDp3UQ5MTsTwyu7GF0F
 Xp4uundrqnV+VOEBJkrEbu5ZO8FrCuY=
X-Proofpoint-ORIG-GUID: usSqDW-eyI7e1WaZjXSclsz0M7N26N5F
X-Authority-Analysis: v=2.4 cv=WNDqzXsR c=1 sm=1 tr=0 ts=6b34ca93 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=Ob_ApYZQ64-Ihhx3Js4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: usSqDW-eyI7e1WaZjXSclsz0M7N26N5F
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfX/lKxmNcKO+9e
 m7ID8iMN3IlRXBBRjIwjdR5+2Vabq3LvhE898Wenh38iVYTqGLnfckn65587u3GTPrBSefesGIo
 aR0gTY5iC1OaA6avvyxYnkW6doeKa7QS/GnwrG950HW4L8HXqmPU5dcHyiu5kabRtUPhdg09IHQ
 4koshHN9xOWNcJjHA2S4rHJSU2PYaCjUZj6ywURZCeziDxdSKQYvPLKoy8soBcVx1/sVzaxioFF
 8S1rxcG4b1+M7fmd7BRrwD40A8LT/aXpqJYsMortxwlUr9zbGEVjEDWtFIkAlZ1HTmRusR3qgu7
 UBj5VqeUYjJJoTSbmjBePkhT48jmPx99gZ+X8yK+yJVJKX2ED3MKzP/DtLzoLitE+LsAX+VUdcr
 TQsBQdc9o0nhVFFRy90ZZZbxwMJ5yhdgkCwLLgwp5snjDwyQ7YG1GQLFDJVjyf8zs6OItlBispI
 n0VHe2lBdWMX3H7s1MQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 priorityscore=1501 suspectscore=0 impostorscore=0
 phishscore=0 bulkscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300034

Some PM8010 designs don't use LDO1/LDO2 at all and tie VIN_1_2 to
ground instead of to a real rail, so there's nothing sensible to put
in vdd-l1-l2-supply. Right now it's in the top-level required: list
unconditionally, so dtbs_check rejects a node that correctly leaves
it out.

Only require vdd-l1-l2-supply when the regulators node actually
declares ldo1 or ldo2. Boards that use neither can now omit both the
LDO nodes and the supply; boards that use either still have to supply
it, so all existing in-tree users keep passing dtbs_check unchanged.

Suggested-by: Loïc Minier <loic.minier@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
index 4354cf8843ed..4d424784e2b3 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
@@ -113,7 +113,6 @@ properties:
 required:
   - compatible
   - reg
-  - vdd-l1-l2-supply
   - vdd-l3-l4-supply
   - vdd-l5-supply
   - vdd-l6-supply
@@ -149,6 +148,20 @@ allOf:
         interrupts: false
         "#interrupt-cells": false
 
+  - if:
+      properties:
+        regulators:
+          anyOf:
+            - required:
+                - ldo1
+            - required:
+                - ldo2
+      required:
+        - regulators
+    then:
+      required:
+        - vdd-l1-l2-supply
+
 additionalProperties: false
 
 examples:

-- 
2.43.0

