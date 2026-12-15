Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343155;
	b=m5/muiLKq0CwWy1+syHW3jzLs3XCMvnXEPypHUNh0rIAzXLe3qXrCYfOd8mHNDAeWJhO
	 f1VafcigFD3IrFjkiolJBrHfQ+5ivp0uUJbFHFSs38PKgB6hBRkos4IkKEydsIU3tmhn8
	 EOmBIus8tpupx1Fjy8YivAcNMOZsgB3rgzRv4i8eEHH1OzFYqR2RwgxfVgFSdIQC/OEX5
	 S8WcTK0G5MqigrjXhraGB/BuoppsRw0jr6O7fMiOPw15pv46dctaCMMKEu7qk6S5qQWer
	 b3X/LjmHScx0TQR8QmwTTxgF690SHjV4jJC0wIhGC8HItxR1kk2o89dY86kgKfEEr+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343155;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=;
	b=Y4Jj1Jf6ko/Hr8ELwfWblEtpj70+GFdzyDG+AOwfBP5PmB7WMcFytsBV7rsGMT3AQcWC
	 pMROqTrJm/746slavTI5mxlBJTOkOIEmb+0E0oeFj+yHMImLGNUV9Za8nG7npKteA9Qov
	 WC+tP6ya/qCXpvj6ARTKUzdIjymms3z3cOV+vSEUtj20hel6z/YL5l9DOoeYsh711Z6ep
	 JsdRX/WM0fKu7kwxHwAlJXtJFRz/zAYtrQmvqXjY0AZAwhZBNOU7nNQ2u9pf9L1qu0DGD
	 5sWZ+NiyELf9zCEnh5vwfH2Vyk1llMMeJavidJVUPt4CmCLkUrltDWLJlQopNyY9yHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SxBwqism;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bCra9jh7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E3A3606A68A
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 13:59:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E3A3606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SxBwqism;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bCra9jh7
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1W7V866896
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 13:59:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=; b=SxBwqismWfLtHjdS
	HrFieHnO0ZucZwuABvA5LWJwbyEt6eYhxBMKodfgcXicgTXwVdeIwsGj+RAXL1ZC
	wI6AkY7n/lWbW1KMmmdEB6P+oIx6QAFpj/PlX/zrippsM216suFZq0WlJizB7kZ7
	MHOP1b6XIiWRxv+XxflmuPUVb0D5Yq215evjBdc3o4Izczw0MQ4fUvttmnqDRZoT
	oD6Z1dRTgj1EFaVpRzmKP4yzEfVgyObwIjvDgrJCr0QwT6iMRp7IDHnCT1E3N3dR
	O9LBda9U+KqN3LG5i172qkxWUE43nG+aac9l/Yj1hkaBZ5Ee2wpvu7hMOLECVQ1B
	7IunqQ==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0a5y1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 13:59:14 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8dfc23cde93so686902b3a.0
        for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 05:59:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797343154; x=1797947954; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=;
        b=bCra9jh7Hks32Sl7S/AU6yMF8IIki1zC/f+jhrEQWJYwa2b7ze3lFwWp3srzFrC9z2
         J6IIzGwNFbHweVKFLPKfMF2UXlpozUPyw49vkjA2PevyVdx3QMw2re2w4BzK/cpwkl7P
         Zu4YC30cvVwgYIzSvIrIesqheGWRb78ygDKDMyj6VG+UuEZX6aRLqojn6+OJduyqA8mG
         9WW99rvK95wOgT72mJ0MM9J5xJjthwpAOPleDH8sri/UtO+u1+KkgR8xyAuHv8SzX272
         JZBhaqlZz9TZbSkIoXl5xukQJWIcF6qerBXHzcq55a85XR5f85gk5zdW0fMTVPdaw94f
         nH3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343154; x=1797947954;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=;
        b=nHy5ilPZu1/fAnDp8YNbPTjJzivMj2oCFIZ5uhkO9up20z/o3LWrHSsf+T+37RRAJl
         PV7hQi16yAhf3GKsr6gAF570Nd9TqGPfegYl0+7p+j8DWghDh9VPwFHD4FvdMx4JcJzb
         SPEVm04z9RdauqmE3iUc2eTaUhj/B/Vyn92lKAI4tXWvBsIrJCJojmsc+83ZbpatRQDb
         rJILUCxnYkeMM3J6L9TJ43JfMbrzvCFhOc48swbxEW33Uaq6mpEzHSGOU2gRUGNtR98A
         MhjkhAAXJsQEi4ve/pD9reKGURdIjUGWlivEH/ldyfZ0cOAD39MQB8cd7CQ9Q32flyHM
         MCxg==
X-Forwarded-Encrypted: i=1; AL+hErFXN0CSDuERqyXkavSRqk08sDlUAWdHJS3tA46xNDbYFWCTRGEnS/NHrIjtlPvZRfl3f00=@lists.linux.dev
X-Gm-Message-State: AB4q+uFGLNRBrT6TGh71NqDhYIzZf0bn2Wa+Qy7YBWY0NgJVWhqG7oZ1
	lOYdHICRAy3N5id/VZ57RGbCW0zjbC7X90TSEmhhNC+bTupNDuxr+9yxUB7waqq37DiEoUDxsnI
	rKoWb7ISb962Lec/UQgh0uqm6lOViqFX8WcCgUhspHwOy58YuYYvuw+o=
X-Gm-Gg: AZFdTZemqV/hbf3q/hr58bzWPxtkvMTuZZx+5iJD1N7mDgwg2Vy4aq0SwlLT3XeGbVn
	DeVqSFcRB0wFpZlQ2tiS9E/M6ALW/FXxFZ7IneWZzJGX4wNCqC1OVv5eZ/zHnmXu4dAt2+iGBUd
	OxcBvyFghoPswsJZVedr91zcOEnbKGj3MtNDI3rCGf1MwZRBrKq8ABKsGdlki4WROb4Mjl1Hgoj
	0KDv0ZjSsSiPqLo2YJidE4bzLsq4mIVLw/jmDWjGoC/6BgOXOdtYESJDCnar31eYuHiEdQjSDlQ
	hAr0E3DSrOHqjmAlgi183mK7NGlAtJ+Gi2UGvh201OHBMYGt6t8hCdOOX4Ep2UNjnsaQwyE5x3v
	YWZ9ta7vSPVw+XKUbdBgh02pVBuP7mmfRxWUb/r+skyhMTqC3ON39dlqLr48USeDEkZuhoPlCag
	1u7W09D3C9I2A5
X-Received: by 2002:a17:90b:5247:b0:3b3:cae0:2b68 with SMTP id 98e67ed59e1d1-3b8ea02f518mr7315899a91.48.1797343154106;
        Tue, 15 Dec 2026 05:59:14 -0800 (PST)
X-Received: by 2002:a17:90b:5247:b0:3b3:cae0:2b68 with SMTP id 98e67ed59e1d1-3b8ea02f518mr7315853a91.48.1797343153505;
        Tue, 15 Dec 2026 05:59:13 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbbe5esm4318857a91.16.2026.12.15.05.59.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:59:13 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:28:42 +0530
Subject: [PATCH v7 1/7] dt-bindings: mfd: pm8008: Add qcom,pm8010-i2c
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
Message-Id: <20261215-pm8010_i2c_support-v7-1-928aeadb71e7@oss.qualcomm.com>
References: <20261215-pm8010_i2c_support-v7-0-928aeadb71e7@oss.qualcomm.com>
In-Reply-To: <20261215-pm8010_i2c_support-v7-0-928aeadb71e7@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797343143; l=1210;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=q9JvT+JIqK3fZWs4DQuGy8M9AU/9c4DPtcBX1hOvl1o=;
 b=vDfXEymqDEzUVlFKpeWpYTSDLJVjMaO5sXv6cNOP7qCTT5/4uiU1fWDbZlzzqNxDpf2pccQOl
 vNiCTPlXF1kAC8vCBKomQEVNK3qG6YqCeMEOUwlrxcg/sq3jIh9pjpK
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX/u7Vw+eu/cxk
 wzB8iO3nFCQnbrC6FqkmAeHC6jJfB5NksFrEE4hHb7WQqwxoSA3+3qGc5tfI4PcFBWmX44RBrhw
 ZMFwq0NCM4/7SNdYubMGY4GTto2bu8Hfz7mE6ve3g5kHLo800IPlBDmUTXJ/1h6g5hsjJZs5DPZ
 mqKOkDvLcXn/qEpLL8JL2OSc1bWvjtrofJ0mNuYjtjWQKste2Szbl2FGc1OMndvLOOiEA7C4jqQ
 8/iSXNZ983lkBQ7p4dMfP+PI256tkvYFU1x9wK3IM2oS5MMciMsMBGFKvdIagPzIsn0mJQP9tmi
 txZ3p9FtzNflGs1Pxk7mrlrSiTb3gPOFQyVhIYmFy9f9GwwUeJe0YLk0Fnm490LTDlAQsvUg6KF
 AKDEQ86bhB1P3MHNr+5aANhXdWOAMbQRHNp6Aha+KgsXp2D4EHmgrtvMFpT+Sw2YTMFlvr+FK/g
 YKEuwZaOMJA9nrzKQ4g==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b2147b2 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=a7mYcPY1mUh1UVlms3QA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfXyHJy7c7Liock
 Jx9nefMPblFzmh8l3Xrb9q9xFmrgo1NZWVsACYs8uN2a1xlqfcezIo9Mk/JM8U0Zz6c+s/lcPXA
 bpVGvXkmJKDpLESN3OhLQK7WFiz0t50=
X-Proofpoint-ORIG-GUID: pGJY6I6cQ_CASAilJZyAKCqvK0tlOGad
X-Proofpoint-GUID: pGJY6I6cQ_CASAilJZyAKCqvK0tlOGad
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1011 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150055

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

