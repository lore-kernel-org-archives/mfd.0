Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548142;
	b=ZHl0tjb3+gK6f8gm2MwIMqhT8RQOhATZ28bm5DKzZWEwjxOUyEv1LIbJH5Cp2ZAiJuK4
	 BLSXfuq1aHX9oL4mxmpPf3jOGTGfda/679dxaj95QYje6lKH1CBd6xM2n/JBlZn/KIj2t
	 FDqTvQt0uOvsNThfRl1Y81u0qrYFX7CJ52mMo+8ogntRuK/2uHVctS3vqNRFf3gpT6dne
	 JYtslLOUnBRY064K80n3K2i+QhuO2Wl/k2aPhMCC+xRUyG5i2K2iRDmQamN8Uj/sAxS4/
	 Vra+cXsRUQ03sAsLzfS3ITytgIXKtxyrQmSdG/KtXkCozEB/13l7J0ekVnnD0lczhZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548142;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PXcKmdqXXDo/IYpz8BZ/4hEC/ihnkzrFWPEVTrUbP2c=;
	b=Hp5iZVwa+3clYTgHuYrvPnId7qLfov1ZUD7askOTKpPnCF81aqfuSuYpim37g5qPSab5
	 Cvv7ZdNEM+OZ4To2D90aIfayyp98QkCAgM689Wkzo7ptLrd9vCxgNOVwCq3au8CjThnUt
	 +3nI1VFzxbxTVyGPvnFLI1t7SX1jcDsz3FO1lyZ6cERCxxrgzKG/bCP9IRLFSqzwsUf4V
	 8mqL3ssOGSiVf9ZAKhbec5Cf8+1SVznlkPYKSzXHSOu3xEDJBodJ8lAlbBrnE7Vo1+E6w
	 jucUwmaGb0TfqRvrYqSJF/SHjXqXUNTYwOoTvX9RK/j8PcTvolGNDTPAJRQIACVKGAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S57TOqsq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RR7lOb+B;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE75A606A68A
	for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 12:42:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE75A606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S57TOqsq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RR7lOb+B
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBkxQE3196745
	for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 12:42:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PXcKmdqXXDo/IYpz8BZ/4hEC/ihnkzrFWPEVTrUbP2c=; b=S57TOqsqz4ZitrQi
	sZt4rCb6xC7EB2fU7fAgnrxCuKih2v3NQ/GWqEXiBt4wWJ9NQotGTe5sDAfEEtDn
	mdWOmldNYHQ8UYt9BgyVS6rwmfatz7MoczXIi/B0w6duhHz0gZg92z+v8YNzUNac
	RsXZ3qy2C1UIrbAi1iqCoUQN+LuVSaM8Bnkn0LDNBCgEYbhi7boRRnRqWNBDR7P9
	ymKWUapmcNxbohMJga1Z51wbzQ7/4rjVgzJP3NX+V14sKomywc3SkUAQct8pqTDt
	TbU8Mgnb54xSvJXIKIsROhStU5J/NuXXRrEC25C4P+2WaRbMGG6rXHqepq8G21Po
	V+jdKw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juuu7juke-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 12:42:20 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bc6cd56a05so2878206a91.2
        for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 04:42:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798548140; x=1799152940; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PXcKmdqXXDo/IYpz8BZ/4hEC/ihnkzrFWPEVTrUbP2c=;
        b=RR7lOb+BLuAEgLzsCt3isoCQV3plxSGiWAl3BFrlxaf53QLQ0yo15d2jwsoPcOsoMI
         O0hIIV6eUl2nR+BUJPXnIxGrJewO/WFL6FoZFSaW4zOhqknUiqKy3h5MVbBfVcGp1Mo/
         0bISiwA+BcNZxkBo/DvqwA7hnxk4PhyywZ26uATFND3M9USLRoKe7kT+ojhjkTJv9Nf3
         BF35XPrh+FVpFfrxOEwDk1PtC2hkHlSrOwn54ZeJTJgV7t2MWJkrTahhNOhYILK1nw94
         PrFHbTtIJxhHPL/L+YQzaX4sTl6HONz3K9utsGX+fwU5D7ID1qTx0sgjjVhgjdLVMGr4
         Dc9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548140; x=1799152940;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PXcKmdqXXDo/IYpz8BZ/4hEC/ihnkzrFWPEVTrUbP2c=;
        b=kMYMxOsWHOg0wAX4PGVqDmOygFOwdqfovLTTaapBLgBjp0okd8CE6wWWm56T8cW1sx
         pSR3cVtTrH92qaLnLyKgFsl/x7YRCUgMCDkC0AfQGS+dJtT6+zBiBtTJCiK/+tadW+lW
         lCqHJovdZkTZP3cOA4EN4PQZSHIrIVs1DczBv6GW+FfgZiCNsn2xLG3QFSmnY6sKr/Gr
         YFqn7ZPQvSo/UWaLlIKEBX8j5Bh5n3piw/ZFUo0GXrCKvtDGPNJEOvLsokAuoaJSxbEl
         piIesFpLkdYCVLVwGrBG6LP/ni6YBstsLbjjISbaqb8qzuBfXTqvdOm5wAxIQGicgbux
         x5rw==
X-Forwarded-Encrypted: i=1; AL+hErHI2J01qRuQbIk49fOAuL3JiOq0M6JZBV0nzUKVQu3Nj3EwkHY1t5QvhlvF8uISMt0LaQE=@lists.linux.dev
X-Gm-Message-State: AB4q+uHH+X4QwLnF7xm9BK15c+e3YDM/tN3Yy+zKTKgVLN5PA7QF8JyZ
	dxGgoN1sDGtqNz3PH6F4JyLS2sKWZjG+Dhhzgfwfqv2J7JWAAEg7EMH0A1080YGwJk72kGYmiMw
	uNP04IM+riA/hCIItIiJnw4scSoLQDXvIcbjbgIAnwur2jwlikJX1CYQ=
X-Gm-Gg: AZFdTZd3sSQxI+PYGuVuTPWVb3AB+rvf3GySw3HftMt317A8gsyq2gYKWipqK1UCeK7
	TygPF7fUe61t0Eb4NswG6kdbjS66/6/fgBQrVZNViK3QOhOcyAFRvVHrMHEL0mIdn4ZKO9R2bB9
	ap8CL5pTXlTNQ6U+22Y4PgGcKN9gbaVfaMsoHYJzBNsb1/SHPsh2eMAbx8U0/CKUI6ydzDkfC3X
	wgDNy0JsiWVq4f9nUbFTogSFqqLjcbAKqNnFjgo3QV3hT4mZEvU5VjLqHdc30T/4REwlEAM8If5
	xBn36FBo+N/lsFxSe/uTOIWt6kg1eCxagkrmmEc2p216lciO7msHnv2J8nehCST3AfROBMIH9At
	zENv56/kaq7/iu5JD+khu3dp2tYK3LeoL2YrLho8t5AvdkNrmH1lwrlsXOPc3W69Vgw6XOXGELm
	4vPO72oxL2VTOKZA==
X-Received: by 2002:a17:90b:578b:b0:3bc:2859:d807 with SMTP id 98e67ed59e1d1-3bc2859db53mr11508247a91.30.1798548139792;
        Tue, 29 Dec 2026 04:42:19 -0800 (PST)
X-Received: by 2002:a17:90b:578b:b0:3bc:2859:d807 with SMTP id 98e67ed59e1d1-3bc2859db53mr11508235a91.30.1798548139265;
        Tue, 29 Dec 2026 04:42:19 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbe762eb75sm16062134a91.3.2026.12.29.04.42.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:42:18 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 18:11:32 +0530
Subject: [PATCH v10 8/8] dt-bindings: mfd: pm8008: Make vdd-l1-l2-supply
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
Message-Id: <20261229-pm8010_i2c_support-v10-8-8aa52effc7c0@oss.qualcomm.com>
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
        =?utf-8?q?Lo=C3=AFc_Minier?= <loic.minier@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798548089; l=1690;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=zujWA82LHDgkrMUIUJ+m0ROglEeTr4CJ0fdz/qw5QVU=;
 b=vBdXkNOXNshsZFdbebpOXs+1xIMcYmb2V8Fl/xgryvD5w8mKFVgSKV9AB7t07e3taB1+TT+9i
 by0m0yJyDKaDB8cm1r9lGF5/O6tSNZfFqEJSEDKvLYssNijw1EASblR
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA1MCBTYWx0ZWRfX9LDSh1UidChU
 1+OiwIx2it7GOz1zLBeTsuF3eYjNZvR4RmDukRPszDzi1Fg9Ba1R0oN2B8mZC7phRUM+lkD3ASt
 C55ybwOcYveKdYXFFk0klAKQ8pFFlZw=
X-Authority-Analysis: v=2.4 cv=QqfLTlyd c=1 sm=1 tr=0 ts=6b33aaac cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=Ob_ApYZQ64-Ihhx3Js4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: zL58Qy5n0_ZAAZTtFLd88b7SxWjb5JLD
X-Proofpoint-GUID: zL58Qy5n0_ZAAZTtFLd88b7SxWjb5JLD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA1MCBTYWx0ZWRfX8fNn0ljVvHXa
 wa1ixk3UQS49UF4H83MI1x71+lHN7/lOjMsYZLIWp3Poar3zj0v/KY02GUQLdg/tJlPQVvF5xN/
 8twqWvmPBno29FMwvAFa1GQjiHAZMqEIvmXMay5hAfRK+ttzRxVMYm2+KYlBd6/QOH9Hdz9OLH5
 I0P1c4KF6KN6XJP6Ffb2RLYIrM7jpxR58VYZ48eWuAE4I+4ec7M6wVozQhBlVFfRWm7XgIxCrlS
 EEnGXDvb3mxwTcESAznORuSlWcBZafH1jPNt72tw1h97+YeP2iOhzU/lUoLe5cvSY0OIppMC/t5
 5KmGp1GLRQgHp+NFaO0RVXCHctUH741H2+zlKf1z2z13fnL7Hlu+61dZYtS+jGdij3wWZiQUC3g
 JOWnW17w0MYxuyBnrzvWfpM8WdBiQwj8oiWQoPGKE7z4z7spAazWTNOr8j6Vcbd4CPvH6VpTYzv
 Oi0nAGqjPEsizuHUeWQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 clxscore=1015 phishscore=0
 priorityscore=1501 bulkscore=0 impostorscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290050

Some PM8010 designs don't use LDO1/LDO2 at all and tie VIN_1_2 to
ground instead of to a real rail, so there's nothing sensible to put
in vdd-l1-l2-supply. Right now it's in the top-level required: list
unconditionally, so dtbs_check rejects a node that correctly leaves
it out.

Only require vdd-l1-l2-supply when the regulators node actually
declares ldo1 or ldo2. Boards that use neither can now omit both the
LDO nodes and the supply; boards that use either still have to supply
it, so all existing in-tree users keep passing dtbs_check unchanged.

Cc: Loïc Minier <loic.minier@oss.qualcomm.com>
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

