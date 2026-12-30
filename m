Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798649601;
	b=112FXVzpqrf9P4+BdgwCSKT25/9BHLVbT4/6ZWPsy9VMGrx3taL/xkmzCW22ejkviOYO
	 aB2koI+GhH68fbXh7QJUCtfysfJ4PBBlR/EqPIHeHv7q7kbfw0foawLv4xh85iExnCYHx
	 ObkFARazPzT5GK3itgAxjYAsuUNCGITGm9ZvtkTSc+UYmi+BHxL7UmeluZ/ta6jDfQp+K
	 ChPxsJq4dvTBUTFZHpberD7h4P8ky2Nn48ocUfhCnTh2oMc59I6+nPaAiackGXkt/2Yk+
	 qCjdHHtEAn3gPz5wdk8vX5PitScKhi7yYxCmcrXrl1ixzixHsZ/Q32IquUOjHlzEzxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798649601;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ACG7v7EddVMNyo4H6W87ql48C+AS+G2PVbrIrKZacHU=;
	b=0ym1XwgOr2E774YGtqJbsA9r0UYGJOsBVU6OozEQVAGciG0sgj0H24n9jMD75OP8JRe/
	 w8KBriLaiGNXTI86MY8jHsEcp7wHxEQO2jxBGKoAi7GERvTfIBOqAKde5o5i9P1RciMKl
	 TXStavvYY055ey1iEeItV1TjC5FKlQb4NXUUlRZeantVjgHSvjYr3mp3QDd9gAr49gXw7
	 LrwwREYI1Z4TE8SRpoa7s7AHTIDCrbjGOkOJtT22Yy8xvc8ykeCkLVHJvJ0lSGrM3kMWL
	 QAtyZ32ZFfPUIoJEZ9R3nibN9Ni7eH2rG5MnW85UQAjVHjV3e4njx748Msf26Qbe5Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EaMywJtV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="D/ptS5Vl";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 019AE606A693
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 16:53:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 019AE606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EaMywJtV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D/ptS5Vl
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUGqmE13648866
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 16:53:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=ACG7v7EddVM
	Nyo4H6W87ql48C+AS+G2PVbrIrKZacHU=; b=EaMywJtVHPYkfnApat/H9I1+VGZ
	1kIMv9OoU5oiNilyjOJB8xdaCXzAuWQI70BKeB57v5lalvxGzCUEsSURJLx9EDdU
	nbQD3/4NtNjwEG4j+BExSz+EKu2Rrx+jPq/u2txmpU/L9w6vMcYuOV10E+JO1a9e
	/hKtm1cQZ9lK53lDT4wCKr4Zp1oAlybYiIgY3dUhXpVAvaxmA6Nh1PRqIQq4zuHx
	2Xzzc5/qwOn1aDCZjenU5YofeLTW9uBLbYm39Ln+1QhYRRukt6d+jeRkHrV5IFuS
	clStB+6FMnuAoNw0h3dR/tb0KeiuG0uqFBgQ6YFXhuNhUl8MwMYr7snf96w==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m38d42-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 16:53:20 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce1dd962a3eso5419514a12.1
        for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 08:53:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798649599; x=1799254399; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ACG7v7EddVMNyo4H6W87ql48C+AS+G2PVbrIrKZacHU=;
        b=D/ptS5VlNGT64cXZO3Nkz2l6Iy5Qj0p3AB0cErw4ODNqQ99YS79DOt1XBuziBDHfYD
         3tGp629H3ktRMLXkdR1uA/ajtkp26u/cjb8+j5cePWirw1YvzeCo6ocNxgWLIzVKHp3G
         n+xVkrTFwkettJEozDFZRpmm0MThY4MAx4emHin8lCIjCU1ZnCksnPd9JGVF6vpZzVXK
         gmGMlV0wx+3ghjJt3rUIWCq8VPum778MK88V1WxnmuL2XOLVLubx2c1WWLunVBr5fO8a
         ut/DUgULnwq7f/05dbjfg2hkza9PsS+guqsZ5uZ39ZMqLv89cUMgSCf56wHjBSqbEZGR
         S1Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798649599; x=1799254399;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ACG7v7EddVMNyo4H6W87ql48C+AS+G2PVbrIrKZacHU=;
        b=HPqZ10jxxOaAbPAWRe43/Pd394lIVMB0TjjlKygOuKdFircHlfZ9gVZeqTLtyN8oDN
         2466JfabcGlz6UIVKYfsgSyA8UpTvajlaQar+5Lzhav/VcjQ29g1e+lWryWewWMscRyI
         DqkcTwh+gr4h7e56Oqd/4EVf5K0RaCHMHTWbNn6J32rvEB3CXEK4HcxlaiOpFKs2SFOR
         wR0HrhMEKVWCsGUvmBnfACy6knKw4DfSeHL3ogu/PczsIpjb/gBxnHCiqib/CTERSATN
         1dyFLz6zeZEqATiGrd7jtR0Rw5hnXtMLehzri3gCY95f9jWt3rJAuB73svg5kO+UukS7
         3eKg==
X-Forwarded-Encrypted: i=1; AL+hErE2JCU4Fks2k/kSpxaBmupp1dZZAuMGaruzUS4JarLorRJVQgNdEROMF5+slDv1ZhJoBTQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uHX4NO/yxmMeI/7218XiLmhEz+xu+1Y47hyNXR+NywtgQ1JFyi6
	4RzGgxmV+5Ik4X0c2EMJrA/1YVTL3EqPn4T60HlFykT+BIg47+mJvHFV6xqj+4Irs+HOKLW1beD
	QUs/+bmhCscnMdHwVwSbZs+7GpVRtRvojRuf7aEZe7U4BCRHTJF6ezaw=
X-Gm-Gg: AZFdTZfUbss60M3+OBBAHk+j+Iuxg5u7gebafHw8ppIVSyo+wWnlDO6rmvRoc3z0OSG
	H52j+aZBmBD6EAw4NKsWx9ZBOIucEIqwQQ2Np5I4wx3nQBg4UXrg4n5K20UBLWHy6IKAmHlwzIY
	moYkG+iiVgPIN4Pg9Pw8PZTaU1237ywq2UgrEmBK7qkXe64h3MQ0/YLGHs+bOLTHzu5Ciszu2o1
	htU1mLMsL7Rspq6wmPNhnqHWKuhnqJL3koK3v+OoYujtgO1qExE33G217brTRM0JCfMT6KFqkRN
	rJWVYudWg8XSPnwNepS7mFsGfyloVH7Ib8r7apwFfAB88LQ22z3KpAefE6gAjzZF/wTfAc9nOaf
	LZj3fQm7iYxZM6uhsdMSY0d9XFsYM7hay7pmVk1/rh2U4BLT9ULPA0BGxvD3rx4sO4S2M3PVza8
	/2WCRnbQDbMvwrJKFx2fHBrDW0tXTBD7jyHDlc0Q2CdqMm6C9wDCo+y3QbMxqehwLA8j9anHh8H
	9Y=
X-Received: by 2002:a05:6a00:4f8c:b0:8f2:453b:5b4c with SMTP id d2e1a72fcca58-8f274ba7503mr21419654b3a.7.1798649598777;
        Wed, 30 Dec 2026 08:53:18 -0800 (PST)
X-Received: by 2002:a05:6a00:4f8c:b0:8f2:453b:5b4c with SMTP id d2e1a72fcca58-8f274ba7503mr21419641b3a.7.1798649598280;
        Wed, 30 Dec 2026 08:53:18 -0800 (PST)
Received: from hu-rsargar-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623aa64sm24854615b3a.10.2026.12.30.08.53.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:53:18 -0800 (PST)
From: Ram Sargar <ram.sargar@oss.qualcomm.com>
To: devicetree@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        linux-arm-msm@vger.kernel.org
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>,
        Komal Bajaj <komal.bajaj@oss.qualcomm.com>, mfd@lists.linux.dev,
        linux-kernel@vger.kernel.org
Subject: [PATCH 6/8] arm64: dts: qcom: monaco: Add ipcc1-ipcc4 mailbox instances
Date: Wed, 30 Dec 2026 22:22:37 +0530
Message-Id: <20261230165239.3626774-7-ram.sargar@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
References: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=KLTPn1Fo c=1 sm=1 tr=0 ts=6b353700 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=ZrHD1dmZhezOraXbfL8A:9 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX2vqlQSSlus1E
 cH0Z0u886H89jMirtp0XyKWDChUshiQU0YE97UIZO7JdPsOThJPOp+jRVv6a8oPEO7wmWJQB2dN
 VOwfjela+2kv/p3n+8H1wikGdTRg32k=
X-Proofpoint-ORIG-GUID: DyVleaRxJL14f8hikHu5-48zs-0Zty6C
X-Proofpoint-GUID: DyVleaRxJL14f8hikHu5-48zs-0Zty6C
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX9iOU2L0WP77I
 mZTXoUT07GdhHvd+us7qDHPc93Y2M6s2EnE6tB2LyZ+/m43dEqxj2l+wR4sIRgZWuRsS/JwLe+Z
 PAQFRatqVXhvZZEIo0+hCuplz9TxUMzHw3D8WN0ZVv3t7KG5m8LHt4JcViNjUDYo+2YLLMEJrx+
 YuCVabbJkArcyWj1qCu85niNRY8wc2ZmRdQemse7w8zhupQ/c+EjNo06G684hH8zOvzJ5v5ldan
 vMjETyNZhw3gBRZZw0wDUOVfZu+S+cLGT2cbLgQrHWVtNV7r31xm5lNil0qIAaro5q9/fhWgW9e
 UxJRpXrJBtazcqK2KS1XReFZdHZ4IZYfIo0/wBI/fFWHw/qbrN8skgJU3QNRJYPOqZ4aphAr0jt
 TNNRH/ZaVcXJYW+n23YNcYB///evU2DUzQsd2lRStGflIB7gQVi0e7hLlBLK8tYdY89dhwDmJTK
 ZRi+74WMu2fmIO+SJRg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 suspectscore=0 adultscore=0 phishscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300065

The monaco SoC provides subsystem-specific IPCC hardware
instances for inter-processor communication.

Describe the IPCC instances (ipcc1-ipcc4) associated
with the RTSS IPCC interface.

Signed-off-by: Ram Sargar <ram.sargar@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco.dtsi | 36 ++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/monaco.dtsi b/arch/arm64/boot/dts/qcom/monaco.dtsi
index a4943cbcc96c..074915ed2dc6 100644
--- a/arch/arm64/boot/dts/qcom/monaco.dtsi
+++ b/arch/arm64/boot/dts/qcom/monaco.dtsi
@@ -975,6 +975,42 @@ ipcc: mailbox@408000 {
 			#mbox-cells = <2>;
 		};
 
+		ipcc1: mailbox@488000 {
+			compatible = "qcom,qcs8300-ipcc", "qcom,ipcc";
+			reg = <0x0 0x00488000 0x0 0x1000>;
+			interrupts = <GIC_SPI 231 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-controller;
+			#interrupt-cells = <3>;
+			#mbox-cells = <2>;
+		};
+
+		ipcc2: mailbox@4a1000 {
+			compatible = "qcom,qcs8300-ipcc", "qcom,ipcc";
+			reg = <0x0 0x004a1000 0x0 0x1000>;
+			interrupts = <GIC_SPI 553 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-controller;
+			#interrupt-cells = <3>;
+			#mbox-cells = <2>;
+		};
+
+		ipcc3: mailbox@4a2000 {
+			compatible = "qcom,qcs8300-ipcc", "qcom,ipcc";
+			reg = <0x0 0x004a2000 0x0 0x1000>;
+			interrupts = <GIC_SPI 554 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-controller;
+			#interrupt-cells = <3>;
+			#mbox-cells = <2>;
+		};
+
+		ipcc4: mailbox@4a3000 {
+			compatible = "qcom,qcs8300-ipcc", "qcom,ipcc";
+			reg = <0x0 0x004a3000 0x0 0x1000>;
+			interrupts = <GIC_SPI 555 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-controller;
+			#interrupt-cells = <3>;
+			#mbox-cells = <2>;
+		};
+
 		qfprom: efuse@784000 {
 			compatible = "qcom,qcs8300-qfprom", "qcom,qfprom";
 			reg = <0x0 0x00784000 0x0 0x2410>;
-- 
2.34.1

