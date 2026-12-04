Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363485;
	b=BR3cQVc0V7UvQ1yFPlmQGU5ywAM/hZrAZBRb6ffMSz3l+jX2hpVIE/WYvNU5ZIqYWsNJ
	 tpa7dGFt/O7mq24WA1w6U7FcPECq8pCspC+Y1vetuIArWudsfb+uTn2HzvX9PCUcHjr5Z
	 fCFVP1TRio1eVB/ogo3VcCtco5ssY8PouePhgztr2RYr1zAprBVK0g0wxvbNZMvkI9S25
	 uG4P58hN1jC+sXo8x/sAC7K5tbVLARGUDkXAI8Ao0CN7c3JBXoM1k7S/VD00QzziagrRZ
	 /C1twWzCVVxSxN+yZkxKfGvX/U6wCtqR6cYkiIC2kX6YL7Y65pmqOFUVGuhVhLGYAXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363485;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=INXBz3MAuxsIB+dcDC1D5/ZjR1EdJAvwxCA+VhF1HmY=;
	b=t2or2pOFyVBcrSV8vzDC8Rph42WVGnZM4cGWeigpXmi9WRzZPoFHGWmtaJZI07zM3rYU
	 zXI42e39I0DcT4GbHaG0d2VP86RbmLl0zlGY0GRLDlY2zrrfZhwEJkzUNymM8Xmnqgyf6
	 LTXsK2Oke5JPiiUz71qlAE/ZyaDNQxGnVXhxrL1s2scUEgg6J+mobgCUNwti7lgE3JdmM
	 XXWT6ThI333NGjuWgNm4nfSBNlnvWbgHdPHP/D6shTBFb9FH/cD+RKj4EFZh0f9JZFDVJ
	 B4VnWF/8HYsERJIC5hcQ9eVmf7CVuP9I1VAePF1PiJa34QP4+/EiTY8wLiGhCPtWHBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=knWru3vN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JtSetqbi;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90628606A32D
	for <mfd@lists.linux.dev>; Fri,  4 Dec 2026 05:51:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90628606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=knWru3vN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JtSetqbi
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45GKFf2075681
	for <mfd@lists.linux.dev>; Fri, 4 Dec 2026 05:51:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	INXBz3MAuxsIB+dcDC1D5/ZjR1EdJAvwxCA+VhF1HmY=; b=knWru3vNJEMBjcmj
	RYHc127Kx3tLGH9vd8n3F0CykYLznAQLeTHrU0nF9homNnlZnj87r90PAyed4gFV
	RBBn3jgLCSBzF/DZF+TzXfrIZWeR+/r3jitow7gfi46yTouYneHWRz5shR9RXFZr
	x2KW0NxZ8meayAhZ7+bt/L/bWi5u+PmBEoU9xUJpPkSFP84RNgPYzerm/KaxmOVY
	eONhWE0XGm9OhZl++hHIV1L4HAtSKcniBKQW+8qzNAUUlR+nRcmWTA+Lq/wjWvJT
	ji9cqNy5KdDvX0shi8sFjeX8M/YWgf8ZMFz5p23ffc4/Y5s2ohBivDCqXFPKC7eN
	lLsBVw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7qg46j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Fri, 04 Dec 2026 05:51:23 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b40b011aa4so889711a91.0
        for <mfd@lists.linux.dev>; Thu, 03 Dec 2026 21:51:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796363482; x=1796968282; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=INXBz3MAuxsIB+dcDC1D5/ZjR1EdJAvwxCA+VhF1HmY=;
        b=JtSetqbix7WGGSA5IYzhQVcAu5987QiSUwy35oNdhNKF5/qGchbYy/wMZdw2zTSnii
         TtP1Guw2w1Shk0ei18GRUYSJso1RvIKkyrVPs4OuPdaZoOJtZa22BKSAqnlC91YhA/5T
         s+R+NgGV+8GDNh0K34/PfwvRZvyaDd0u6biEk6N+rpkWy0JbjoYkVzNQRPAgivGdfFK4
         FVcfDRmC2x+doXj8tjcWMs8HTQ6we8Ua5jd8W9rc1BANHg33YLLmTdjR2Jn+u24jzRBz
         fYPtPbMJptqEq0lvx4Usr7tuOGf7y9lmjV2E8fBYzWU6OYl3Wn4DSV+HiEPyWpTB/NWf
         +ToQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363482; x=1796968282;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=INXBz3MAuxsIB+dcDC1D5/ZjR1EdJAvwxCA+VhF1HmY=;
        b=QjDF0O2Uk/MszK6ryc9OYjRHmdMkhliszWfY/PlU9z050VOn+U3BrR9/hK0/sD8qEf
         Fjl2CfcxIKbGswblsEhZYhv8PsOQ1/+2rutuxjSa1cr1MjtUSdwfJ6X67z9ZfC2/A29C
         /62ofF1GEIXqfs1VKMb94g17230LrYqL94U1tVC/3/UJZhHRSY0bBbMlGb2ytZA9NCfX
         YfeodsnoEW/nqUBmg/4yJeTN82CRN0Y7j+5tQxJvACKzudEppSAM8ugXfcScBCBap5T9
         p/7NAPKLiuU3I8t12LQAzyocN+C6fzNWijPtnL9DM/m+9yYUtrgOirWTIwfE2tUA/L1v
         90hQ==
X-Forwarded-Encrypted: i=1; AL+hErFe6HQLbXpMT2gga4TNlHipRvwIw3fsw6xTtUhv6HoG2RBH966XaD5+11JVxsDVWtrD+LI=@lists.linux.dev
X-Gm-Message-State: APuU4Z+lKhAm196srZB2vr+SJ4Kiu/mPkO9u57R1ZRoipvvXuOrWN/+r
	FoeCW3TKTLraK6cyTJX/1soBTz3Z6DbSsJ9SkRJeND4NVyUQD1dMPOpgIfeHQUNBK/QgUxNOV9t
	tTdwuJiZrJrgyfgA7I7vj4fCibmVA8DJMLBrve4OWT9+lxy9nkPUePkP+yHkom68=
X-Gm-Gg: AZFdTZeKeo739g2k2M22D3E2YAX3c5ATVmS6sknAy06EowsGupLV4yVx6Ca+7UK+fHa
	YbsmpYAGCnzO4UB7pkp6czKm4py26oW6YqvU4EWBwOxEoWrj5K3mO0X4HUb/cCC+9H8BiPu1Yn4
	cDgn01BG0IGN8sXovweyxIOPSGN9FpB/xjusmyQQ6TL5SJLcJI7IqK1gwTL9S3fXZaxsgHHBasf
	Iuba7U6vQitJmHfgp5ANT6cuZeVycT7FRc9AxzL36FmO6rrNGyNLOoj/AgNiFWf2GLFksyAC45h
	uSbfrBNTVNmmoAhHZZ15iXHXDO/hDffR2PCXaKXiAbxVmXFLUXHgbLwtg5IJbUhLvcpNeFIfCpJ
	Tb1aOP6MpwkAP7t7AtUiUulDKj8zC/ElN6LHR+yDTwFOjGAA/A9uqN+/KWnA47kJeiByD
X-Received: by 2002:a17:90b:2b4d:b0:3ab:3384:1a44 with SMTP id 98e67ed59e1d1-3b5e063eb61mr784426a91.12.1796363477510;
        Thu, 03 Dec 2026 21:51:17 -0800 (PST)
X-Received: by 2002:a17:90b:2b4d:b0:3ab:3384:1a44 with SMTP id 98e67ed59e1d1-3b5e063eb61mr784401a91.12.1796363477095;
        Thu, 03 Dec 2026 21:51:17 -0800 (PST)
Received: from [10.213.109.130] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843c25sm7584988a91.1.2026.12.03.21.51.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:51:16 -0800 (PST)
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 11:20:08 +0530
Subject: [PATCH v6 7/8] dt-bindings: mfd: pm8008: Make interrupts optional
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
Message-Id: <20261204-pm8010_i2c_support-v6-7-55c4146e1bd4@oss.qualcomm.com>
References: <20261204-pm8010_i2c_support-v6-0-55c4146e1bd4@oss.qualcomm.com>
In-Reply-To: <20261204-pm8010_i2c_support-v6-0-55c4146e1bd4@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Dhruvin Rajpura <drajpura@qti.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Oleg Keri <okerixx@gmail.com>, Burke Cates <burke.cates@gmail.com>,
        Christian Cortner <ccortner@gmail.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796363431; l=1341;
 i=jishnu.prakash@oss.qualcomm.com; s=20251014; h=from:subject:message-id;
 bh=ctmBmEEISolVZCH4Je9OW6VvzJxryq5edQfZJfZlgxs=;
 b=IHtemtCECS1DibLEianMZ//3TeFoDrc5ash1Nj3BlxNMUXmlJHBSrN8SxfgKQGUxF2GioAfkd
 4CsShQD2pRnDENyiSPv5XxCM0cXNZf7BjyDT0kY1ioPdvh4QLGyjq23
X-Developer-Key: i=jishnu.prakash@oss.qualcomm.com; a=ed25519;
 pk=g89pXdLVwRjdTeQ+uX1QzvBO346E3hQAc1N7fcTXgmk=
X-Authority-Analysis: v=2.4 cv=Cpsq4X4D c=1 sm=1 tr=0 ts=6b1254db cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=Su-V-MYFMjrvs2extU4A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAyMyBTYWx0ZWRfX6MoYYXcOSr1U
 Iko1mTyxebZ5bXjDXa1uLVR+pzzOvJaLxqECh8IZqjp0uhqEIHk8I32z4N/HA+c533sZYz57arD
 WSSze+cSGWyeKFnUcOonf6jNBD9WQJc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAyMyBTYWx0ZWRfX9IX5NWVQLipN
 0MRbtR9OG8soA2D2/1Whzj9OtJdsQyFvukTyPlma1ZX4RHopAmuFsf+g+x5AvgGl2899gS6kk1c
 w92QxjcXT50uEGUdp0Es4lvtMpY1xTybph4InwpDdzC/0UPWfk3cEBgZg1tSOZ5lYsmQlm6AFN/
 4+LBHLvfvLeUtPvReoLVzXEsIB4JymIcSTrV5NohwR7yX7Xu3GGlfqlGeG1ir7ANB/+pG6uJ+g5
 rEnh0eZpKXtfxvWL+6enWNhY58NDBN/HQZibyLLrtuz+iBu2LnZEeXsBK8KwakmTLDh9UBzBPGn
 gjzw4OMZGwJ9NQ0y/ECSDv1no/K0HFJeLzJYa12WavQMRNwVxqfWXXSS9AM2BjJn/FZYPuMAg4g
 nl/k92qQxGUdTLC77dzr7rITA/8wDxsnp4ow/idBI89P2jv4onhyjakIHsM234dfTg5OQaSBfXA
 FLiebzCxGaoSu3KQJ9A==
X-Proofpoint-GUID: pHtffWQ0_wE0XSDk-rSIIYzPtg6b3Ryf
X-Proofpoint-ORIG-GUID: pHtffWQ0_wE0XSDk-rSIIYzPtg6b3Ryf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 spamscore=0 phishscore=0
 malwarescore=0 adultscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040023

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Some designs integrate the PMIC with the interrupt pin left
unconnected, deliberately. That of course compromises some
functionality, but the core function of programming the voltage
regulators remains there.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
Co-developed-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
index 64d4e26d16fa..e6f2f1a9614a 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
@@ -121,7 +121,6 @@ allOf:
 required:
   - compatible
   - reg
-  - interrupts
   - vdd-l1-l2-supply
   - vdd-l3-l4-supply
   - vdd-l5-supply
@@ -130,10 +129,11 @@ required:
   - gpio-controller
   - "#gpio-cells"
   - gpio-ranges
-  - interrupt-controller
-  - "#interrupt-cells"
   - "#thermal-sensor-cells"
 
+dependencies:
+  interrupt-controller: [ interrupts, "#interrupt-cells" ]
+
 additionalProperties: false
 
 examples:

-- 
2.43.0

