Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345493;
	b=PPLcAzFSNoaC9bzsuh0uE1ue2Yn97SD4Mr75Y9dkYCT26rVSa6JcGMl0vLIyF+mUTk+x
	 Mqsd5C81OuCNKLEA9S8U5FZBmj3KVomi5ga0aIxjXvgJNeWr65papu0yZfsZrobdbwZX3
	 kdj1O7DhDf59lpSKLK1ikGnxn9qPR4R953JYl4cUurSftanzvabmnww9wRyCXvp0tq6Va
	 2bIBQ22OZFMZVCbeekyMZMnve/Z06N3BR/kLcYVWXbC9YUIEYa012yAJz7icaRN/s42PJ
	 dPl/9agI0CNdi4PFkvw67FHYwmu+BXEjoElUZbh1vCjpH/fKiPIv/qsJEBxZNgftDqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345493;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=;
	b=mbptkjBUvdxd1b9w+rzOPQwpXZn+JmBCBmUgKllT9m6R4sqfLvGQrHkW5AFK/g3Avw/1
	 GS+TYBjamMxpvu+zYp0vR6Ffy1Hl0wePfLV01m4ome+ycPxQ0gj726BAGfoONGZMB8b6A
	 oNE7FiVcZXXLovV/izJDIMtsPfsuAeyL4zLtT/g4E/UGtYbaaQgWAvHKsCigF5GEqID7/
	 rNHLIDssCjW6pZEf8mikCzYz/W6SOi7GNGzhGjMscSiOnv4mSLK6VuZgvwGM/qKTPk+eE
	 sa07j28iTkUta4+6NNN0FUQL1CUicWeRVhW+LIgFksOPq02zE92IvQO0BhgnfJAFgbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E0GgZbhF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kKHobI2A;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B25A606A68A
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 14:38:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B25A606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E0GgZbhF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kKHobI2A
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1G2C2602952
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 14:38:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=; b=E0GgZbhFHbp4jKOg
	65UI0x/fJboI/a9sXTs7f7kDNYH/MMTL1YCEv1ld0uT4MzmJog61tE2AaEDAofgu
	0hICW38SA/xwhukZvIF83GcN9o3ET/TYFyePRAloSow+lG5nAuGg7esIhOyUtVsL
	i2ZvK99PhyGn77SdWOu/lnmFLvof6S5uawA54Ksb+iHlohty6Or9xAIQJb8vvxrY
	MhaMilK5lS0BAA3JqwvRLAkG2p+plMhJhiMFe6z1gemHvyeLMAqg/hBSZ+eYh7ao
	2Z5xKBEjD2whn6n3w5rtrgn+D5v8/tNGl/ZzDuUx/x6RLhg+YYQpUFgegxCKf1HB
	ID+byw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma21rk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 14:38:10 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b8eb2422e2so795065a91.3
        for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 06:38:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797345490; x=1797950290; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=;
        b=kKHobI2As0DejS6kbPwA0AHiYhiWpUtrrIsg3lg7gSU5GRk10O3j0Por+ycRFirqgG
         ndnygSIMFe1z7G0Ui5lycTkZLy70L1+ejNMR3XLzkmX/Ou03YpRBf7cvarO0XICboiuw
         XNffXYd3ToJL4Rwzd7UL5xKRl4ulYRNrAqRNyaNLD7L4D2irqMOYzOuuZCvoqipiPOcn
         Ks50uOKT2hV0hdIU3SlAjNY/EqJ01IlRSVTI01dmFRSyceembmAB85Gv9n015gzdZOwf
         91qKhl5Nr3541HbcnArMuFEp7OJ100D1l+e4uziNCWXEKEqQ2Lfvd6Ku9MzOFFPDDo7D
         KO7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797345490; x=1797950290;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=;
        b=nYC3rIQjS1rIInfoyCbg5DAankGACM7wLUGdX4uWO/qcSt+N2uUYydqltRRFdzk6MF
         agWC++Vj/Oh11cRdcv0T4M2wgXr/AM8cyiK25PKq3xOW04TfalFbk/Z9qVc1E8tIA4EB
         QJkr6l6U5Yw7n4nMCDnOhfzFhRXmT0/UAifcOPRVAHjpB1iBk7j3L+pqXZt33y3jtooN
         YL+VrxZQlI4sn56ju8FOkjXf8NwvvOokjaZDpMTsVJG2pxfkxwK4pSRpPC1v3RPESlW3
         k7BGPuIb90jfkv6nMD3nZ3YkD+qH6kYuELi/M3RtbQmipdJVSym7umt55pxqJXbcGojj
         VXvw==
X-Forwarded-Encrypted: i=1; AL+hErHgniRnqbD094jHtl5JZHjN5rRpXdmKKgDOFILA0QnadVXGC2hePSfermcAG58xfnacwvo=@lists.linux.dev
X-Gm-Message-State: AB4q+uEDJla25mf9/8/mNspdFXQzuKLEitmpM4plIkt3zST9wngQILMs
	N02r2T/OSTExs4xXUsaT77lsE7q7ZLxpyL68/RSRxEFrQtzddwx9NObPmTeTDTU4SUneBeLGK/B
	Ju+AlWi1+5aWQ4pftfuj2WOlz4tUh/ybTvgPAhaooBRF17+DYteLn5zs=
X-Gm-Gg: AZFdTZcFeeWdzlXKS74eF2+wdl3oysQ5GSdcnldi7RXZZRNqOVNj3PHYenpDTySgsqi
	6uA2tXfMhlg8LFYXkkGvt9KjA0RGMV8pR+WW1g7t5ffDW4otTfJv6g2vlnlkeqxJF4GlnR/Cs76
	mWgESirdQDrwmCg83fCPR98X89FzY9ByR9YmKI9rU3CtDRtPl11ybVQpZjdqVIZAAkq+087k1p7
	CPtiLqtxZvPZ7lYzdXNugYZTwaHo8oLZ5BJVZv5k1GZpIN2LWMFubdhnkeS8eItsD6tTYu5zExf
	eyKb6sEcDbcg+UnFw4R6qJr8K7P0LDC8CmyplIAIsCV0nike4Cp9WMmPIKFTCXf1lY79veOqu6/
	3WHF67e9vqAXvdYgg2sPdSOesAQjf3XRrF8RWL3PqH1CyEcxzX8UWF/j7tM/DfrfudkoyYdcEJS
	unBnqZdx9TkXErWA==
X-Received: by 2002:a17:90b:39a5:b0:3b4:192c:a4d8 with SMTP id 98e67ed59e1d1-3b8e9fef2e1mr7873783a91.32.1797345489514;
        Tue, 15 Dec 2026 06:38:09 -0800 (PST)
X-Received: by 2002:a17:90b:39a5:b0:3b4:192c:a4d8 with SMTP id 98e67ed59e1d1-3b8e9fef2e1mr7873738a91.32.1797345488994;
        Tue, 15 Dec 2026 06:38:08 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b90bc98bsm15292878a91.0.2026.12.15.06.38.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:38:08 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:07:49 +0530
Subject: [PATCH v8 1/7] dt-bindings: mfd: pm8008: Add qcom,pm8010-i2c
 compatible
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
Message-Id: <20261215-pm8010_i2c_support-v8-1-bcc15d4e5c75@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797345478; l=1210;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=q9JvT+JIqK3fZWs4DQuGy8M9AU/9c4DPtcBX1hOvl1o=;
 b=vzzEtWm2K1J/1VYTlW69rkmItQXpXD09BCT0TRgjzvl2JZbPyr75oUZuyYdCi/EwyKiAXbpfe
 Cd990wpHwI0BCoOCAkzFflxeXBOgd4/ErXOTFq9sZ4pCl1dkQA2jwz3
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1OCBTYWx0ZWRfX6bpQWduGLeex
 ZSNfI6xnO5P77S/qkRKP+7o0hktylB8rIMpkMakeBSojYXw7Yuub2zey+EgKxjsNqcHhP8OhKJS
 5CyMvRNfHE0iNL91Sz8rPZC4ajljnRc=
X-Proofpoint-GUID: OrU5pMIVUpIuk13tDZDPaVLDdR4cS9th
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b2150d2 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=a7mYcPY1mUh1UVlms3QA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1OCBTYWx0ZWRfXzL7HPwRDgNfx
 pSAQ3HCz8co1rVANaU/2FbpJiHKemcpcVGn22F9Pbu0hbtx+0W6V65EfZWpZ7f7Lcgzd1ri5ggR
 Ph3/W73sUa2VchBxBjflS7R227q6AP2DvK2CdKjfbiNdZc0nbi13mspjigCLKueJ89SqJ4sjsnP
 bUuQYL7tZsSZuY1d1jt3cTBR5SbKq/xvrsO46KQTWVKCex5HMCQu+Ccqkuxei+iuALs1Q6apkC1
 iN+mrf2cFZBcK+sARoxLc+R0kTwl/HA63BI5vK3OZpPgIhgyVIhXzjacTh9FGVafHg98GoPNj6M
 lybM+Vc7Fv9P7Nw1tDDfdL31LqiyiSyYY2MuoVM6RL+feIHs+bZAYQoVdMaJ1WTl/QjEMvlsGen
 OXf9xtb9YSUytMOLoOShK7jvBwxU9+VJO4QVznkayxWMhXWZMtatbvV5BzAAUAU9GRmEU999ZhG
 dPsELCz7kcJsJqfGY0A==
X-Proofpoint-ORIG-GUID: OrU5pMIVUpIuk13tDZDPaVLDdR4cS9th
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150058

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

The PM8010 can communicate over both SPMI and I2C, based on whether
GPIO1 is pulled high or low respectively. Since the qcom,pm8010
compatible is already taken in the SPMI PMIC bindings and that set of
properties is heavily tailored towards SPMI, introduce a secondary
compatible to handle the I2C case.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Guru Das Srinagesh <linux@gurudas.dev>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
index 0c6e1870db1d..2701aa755f31 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
@@ -16,7 +16,9 @@ description: |
 
 properties:
   compatible:
-    const: qcom,pm8008
+    enum:
+      - qcom,pm8008
+      - qcom,pm8010-i2c
 
   reg:
     maxItems: 1

-- 
2.43.0

