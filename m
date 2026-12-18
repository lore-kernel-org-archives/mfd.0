Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594259;
	b=eQEXHouqA0niDvtEEGprgERcv169KbijUz8eAJKjJJTUEUmLdqh5q2/QYP0kP/7UcwIS
	 3I42AvoqkfhvFRwCj4wC2kBsoca/CCl3pt9CrXs4Am5s5TZaaORwx2lCJCs7AKzzwwyC2
	 QJrl+DUx3kV8xhXITaoFTKSPKfc/X3g4Ra/c/+MWio2KmOZ3kmD6o/LDV0z9hW0FqIoY1
	 oby5mlSe3oPHxhzJE1qPRdlAYwkw68fbxn7LSNOkN4uolnHKKiXizQcAt0yi8IimbWyCS
	 2ZVcHxm1SVh4TNjgOuMY57RQqwuHU6RSQVgjZ0HTZkqfqn599x/H5hB7BoHt50XAg0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594259;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=;
	b=bLx3s/xlTWMHzsVcl2DAIKe23e8I1cA50uW6MuOPHujiEKHc2wwcr2IKBbdX94pCx2IU
	 hMqYSv0WJsmd/8XHA6mssLv6Q46xY4ToU5XA/cukE2CBnE3f1S2OawY8E/oLCm0k63XSR
	 ANdU/4VttLVw4wPsi7fVC0wN/RcmSbjXElCgqeAklZcAR9ap36sCdfbCa/VWR7mkC/X+K
	 jnsSV3eYBsZjH1eG3L4eMtKM5CvlgpqMbSt5xQ8NPCKqspiYSME/m4uvxgvOtPqi/jos+
	 zzNepe+hzJlqxZtWe2sik23scza0rJcPn0FgBigveKr2xue/NnmZX71PeyTpCsccOTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UOVbX+yW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Osy2SEUJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 585E3606A685
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 11:44:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 585E3606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UOVbX+yW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Osy2SEUJ
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg2HC173421
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 11:44:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=; b=UOVbX+yWX0a7hBFb
	FmDDAiT3W11sJEgKL93f4iCsWshdXXeJDPFl1LlAZxp/wua4U6Iwv3RSwIHFszfQ
	+q7tRMaDQKtqdWRByF0J9glKV2D4K4Dc8unrA4O3bKugbg2JGE5ID8+s/b3OufLT
	XKzGaNAZrF1n0sdLgPfgCSzd0hyzjnisKTbtraiXSlxE6nFYkEg92fv37+mGzUf+
	8LKd+Q33Jvr9hgDbQ9ksGZFEbKZYRtJMK2pbTEbcxBCpt9RuZoEspK1yqX9QXG7T
	8zkMF9fxAawU14tOO3jaP0OrLM2e1yJqDBZZbrCDwDoysy5g2FWmhO1dQT5kdse+
	Q/clew==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90vjhf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 11:44:18 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b539019e1aso1658649a91.0
        for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 03:44:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594258; x=1798199058; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=;
        b=Osy2SEUJXX+kijUdzjcptkGtd9lqrOY8Cxq+tj1HVohysNUPUqOLx5KCZmoIoykqbb
         fca6d4Jquab3R3Ffa3HMBiTq+gn2EhbvOk33hY/C1jfQk664gbefWvJVM56k8u5HfRNy
         3xBzjy2PK4UcFoPplFfD5dBiTbqhL1LI2ofvgHW9ECKP5kMb3Pu1/J7UgcxT+BqBwh2c
         2m5sGD2cjIFmE9x43SMFXOJ+ZObVu4F/y2mthz0rDKm8mZr2lcxjzSBd0PAGJJKoftDz
         q6ztOLZSD/kO8OTM7E3AVfdLORdh7b+XP54QRiGjRGrF8VcsXwgWZpUymo5efkzxBpkX
         kfag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594258; x=1798199058;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=;
        b=ECWS47+kK2dmM0UIURDHGsLKIjCP+H5CcmLtr67NRvXDczmRP5/11G9/t3FAQlflCV
         0rNopAMbkxIiX2Tl3/g8QQ9Ocj+jiCR87MXTEsgjU1QVQjjyxNvFbbPd8GwwbrOt8nZq
         WvlRMt7U6q9LPlOxWmf0uQtpNTo1M6bKWmPUJGINm3i4VokbuCjaUoKqsAcdNXpXt57D
         AQvoeFrmvHP1SMNmAF/Lhe49kPN8q8VKWmC5mlpQekSNej5ASIx53agAaGuWMz+zZdH3
         MUkiIZj8sJpUrgk9I11sgb1VV43+UmFqCHAv7hBHYZTik5wAZiFxkSPlyiptOOhBdEON
         rtzg==
X-Forwarded-Encrypted: i=1; AL+hErE1rhzF/AciiGXxOVz2fTqwa9OQs46YXctgc/mVsmUPylGfJkJ3eEFe96Ixa4Bz1lQO1iE=@lists.linux.dev
X-Gm-Message-State: AB4q+uGnz/S2C95IS79Xmzfj/zm2VhY4uj+vMdp7zPndFfucBzvOGDx+
	rp0grPSgWfp08vScPNbjTMYFpduCJbEr3Xb0PKRjKAehmqy55TyyqowRmzvXakdvuj+eyZ3cfgs
	bXfO+THFzOYS1k8/twfu3O5oqRcevbQR7Mz5s/ccB0W/aWjotyB9lR1E=
X-Gm-Gg: AZFdTZe0W3HfZXWnxjG66JvFjW1NSn1UwNQy9qwQvZp/GrICW3FjwXPZ/sP3OSSEYu4
	rCOFUOkI8NOWjvWUoqMH372inQ/Jgez13gbGtLSSAECb7gnGJ6dY5vayMA1sMMJogzI8sfiur94
	D82/Kl/WHywiRgbm9+7my1HzubuYxGx6HWR1EXFIpzhmEHfeTpuEg/BhkgH+8dombwdNyCKMpll
	XYCMmnbBYsinGXgYda9Gnbd0Ff0kGrVuRJZpos8YBiYJ8t8Nhe0VLGyLg0LKbz/4h1bm/bTDP8R
	voXGbGchHGP5QMT2U0dRFc6pMhBrGc1qxiw581+vNNrGozURxwcwZe97dtTdw5fkoNoTVTbPdzg
	KJ2a3kOp3UCWByJJ+bcpt8byOB4ZXrWwrArbyUEKym7CjeGqZlkH0zWK9B7A0KnH97IeEnOZVF6
	3CxNwFt2SgacdLig==
X-Received: by 2002:a17:90b:4c41:b0:3b1:83aa:5b53 with SMTP id 98e67ed59e1d1-3b97000dca5mr3900554a91.58.1797594257934;
        Fri, 18 Dec 2026 03:44:17 -0800 (PST)
X-Received: by 2002:a17:90b:4c41:b0:3b1:83aa:5b53 with SMTP id 98e67ed59e1d1-3b97000dca5mr3900528a91.58.1797594257350;
        Fri, 18 Dec 2026 03:44:17 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b95ed7sm22102515a91.6.2026.12.18.03.44.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:44:17 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 17:14:00 +0530
Subject: [PATCH v9 1/7] dt-bindings: mfd: pm8008: Add qcom,pm8010-i2c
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
Message-Id: <20261218-pm8010_i2c_support-v9-1-d2559081e265@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797594247; l=1210;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=q9JvT+JIqK3fZWs4DQuGy8M9AU/9c4DPtcBX1hOvl1o=;
 b=sYS4uLh+RM/QnovhGW1s5/zjCPs9unY/g3P4WxlorZTJrEPtWxmaZxzZCg/uzDW1fppzLy+5E
 rA60DScB9vFBdsSPUxblwQ7YN05etE05Z2cFz1zXcLiUAC52GJEUG0a
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-ORIG-GUID: 1G9bmzpdcWMiQRszgA3jpbzMa1C38yD_
X-Proofpoint-GUID: 1G9bmzpdcWMiQRszgA3jpbzMa1C38yD_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX+67dYJceMXed
 mjM47Lsd1ejUSjCUoebKI5Z1kOi2NmHXhNVtfedqDVQxTexqL2MU1cgidqOTo5WNeG2slNmcPZU
 pbFk9orElgMPr9fyi2mT6xE69Z0L3x1M8ZYbyXSQ2f6g8H+HH+cuKHvO29TCdaE0Gi9nXFNG70/
 Vl1npd2crlbV6wdppmUZVEC0x8Gc7Q8IhJVC4YHdPTTWR3XEDY5jk34/FRs4r1UvMIj5/nTQo24
 A7A8CYKfkinLzhLEGPhMjt0tLxNaY19CFqBFxS6IeiuNhgw+m+CSbIPO1XWzUzs+YDliXVDbv2F
 I7NLa38WpLuFl6uosuK0gXs3qcIAJ6vXLAjcPXDX04WH9QtlULqq1GgqJHtx8ktNlimzLsIbPdN
 PbPT1A2yZACNTozGZiClet5oBhf1B/lNERPjg9mbs4n6RJZ/sTOwd3DBaXLEtDtgZjq7wMIJFdN
 DSg5dOHZDgRglpOzl9g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX5cW6uqEiSKJI
 6hdq+Ajj3d70zVA/sSSul2WuwHD3x5TyvAnG6sq3km6FVgiJm3bUL+X2Dg6YPBXDY0g7/ChVYnG
 JlpAa3r7UCFnfqPYx1C6nLFgS+3UIBw=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b251c92 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=a7mYcPY1mUh1UVlms3QA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180046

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

