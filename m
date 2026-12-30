Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798649591;
	b=4cw114Fu/PAtdx6dXtkGmr4vetlPewfmvmixnh3IzY3Thqowxw/ltdCDFfUWMYwvDgd8
	 epeEkk2ExaQWg5/0OLQ8lRDlntM8Kp4GCfhSfXMsSaAdPPKuP1m80W1Ui8k9mBf+R6qSF
	 HuvRKdKKdCUwScffCynfrf3mEZs09EQihFlCEK7gVGbgyLdxj/CRlZRQ9CKCApNBoITL0
	 N9n8A1OlN1JNFHCgxvtSaLpW9aMffwZk6J0jokN7rZDT7wzXTi8apbgclbVeAEZlfT73M
	 rKSGyawH2Dhqc2JpasdxciK2dPDtuWKhamnlvCsyVvb/bc3vgvXg0WYdLUqmho8xyag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798649591;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iYf1Q47d2cFwGqRjXYKVQIMH7ZUgA1rlFM2JI/0l7/k=;
	b=p8JFgtMcmqM99DlqE78/UFCBvai5idGECXOLTIGXh4NODI/IjROa85foaeVMT3DlLwyu
	 ZSHsix/1bRrO6UhOPffbEitLg43xA7TZQQq2WMzaEZ5CBC13SvNqJ8TSDe17gkbtTXJjS
	 bRy3Qf1m+UO1iRsllb3A21a1sUympC1RheHZoMzhroS409SePBA4GjrbVnXNuqVf1LA6L
	 pzZQo3z+Ly5+YmipCMkm/NYGmeJzsx6t2A+3ISIwlPRnZmh/baCeJ1BEDCCELMuvpc6ai
	 JYA9PAN/1hfPcsKHo084hMM0b1gRbjsOIR++e8e1kuf1Uy/yiF03/nJPGMWQuBpxbkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bDK1enj0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jXY5tarr;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81227606A687
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 16:53:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81227606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bDK1enj0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jXY5tarr
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUGqFoO1172813
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 16:53:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=iYf1Q47d2cF
	wGqRjXYKVQIMH7ZUgA1rlFM2JI/0l7/k=; b=bDK1enj0d3ztLWQhxz4Abs/tDGT
	dIRYa2HD1raInUfri5/l63Tw6h82pBckjmdCDuqxee7Gx1qK4XtuxqHDpWcVECLX
	CzBEAAI7InPbNDNHT22OAYzE/RTqxx1We/bUoiU9T5KteDpHB2FrivjGPpI9YRQF
	rwvoIBxdyoGKbr8z6Q98bSE/sJXTJx/dN8rYhYJA5Jx0owYxwYFpGC7W1wASWUCH
	mRmA6BqSiZrqA4VLivht1iRCkVEByM7zmAq149iY6hyWHNGenKlkXENoCIOzNZAX
	NwNdx/rIY3WnowGOaLb1h0mqtCDuFNrtEwJwaH6nQmnbTOSDd+zYuCWbVPA==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvmawk0np-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 16:53:09 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e410e4b8adso5839604b3a.3
        for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 08:53:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798649588; x=1799254388; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iYf1Q47d2cFwGqRjXYKVQIMH7ZUgA1rlFM2JI/0l7/k=;
        b=jXY5tarrmz6cy8tqPECWZtrWycVPTqycabybqAH5exyHy8V5vKUtTCADh8zboUJRfN
         PB3IDljdyVDzOP3/qV7q7XuXzbqZTi8C1KPPxHg8Thq0Ymt/6sZ00IYgMVyRkameX6w7
         VoYjR3wB+/O/DcjqWke8cExd6yJHzq+NiE+Sc0Qqhk5q8Vuha2CNFkHw94Fodx88Qe56
         nGzDligWRYp3xzZf6l7pvsiNp2e08GEIXtoZLmgAfsz+cJzoq+Q2oqdjGXynvEjHUoP2
         pMtCCeNQmCh09/G+FcxbImaDsHSHci90ZmKIo647kfSjqv86ur/TImrdsc+wrZSaprSC
         oFnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798649588; x=1799254388;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iYf1Q47d2cFwGqRjXYKVQIMH7ZUgA1rlFM2JI/0l7/k=;
        b=Srl6AfhlCFCiekAlGz/vKClLEbqTKAmte29ESD7hESAZ275bzLRD6Zo20Z6jHktj7e
         Jx6kE62Y0DdGJOPyuEkBusybZuq/dpKoY5yhkEprM20PvyZ/xD0Py7jkJmMWY9XAkeEi
         RdZZfo6M8NWiakx4Qa2k/FHhtlYPRFzIe0dZMtuF2J/ORDimBn/hVH7LZLs2VshvaktK
         +tOw2y7FztU7gqNI7jIY3S4t+yjx4GAK45L/J62/i6yToLLZ2hU3VkrvmH0wrFOQEzX+
         8/CWWxxTjFoZOCDG9PWhvOt1vd5Uqhc1b2HKhNPdh/Vt1APxjpDpo9MvPvA/pR3axORe
         xBZA==
X-Forwarded-Encrypted: i=1; AL+hErGEjndo/+HzQjssdsks+q6UbI7+4VC3owFEH3TalXIUqltTqCVgUoYjQL+v5K1KKZzimpM=@lists.linux.dev
X-Gm-Message-State: AB4q+uEXrU/7P9ZQxEtWZopg/3tNWbOD1aQldw1fyvGFxYKzxO2XzwwI
	7IUY7upK7uf5IardA0qQ+418JLg7nrqnOpOfsMJTgLIYJXAXBkF+JD5yzAeZ+pqmIH/gCbaKCaf
	QOlBx/gdvi6j545Ddp58S4201SdKG5r6s+0wC+pm0fNxgygfcnS5UxA0=
X-Gm-Gg: AZFdTZf4X94SJIQ0qu0q/h8sME7ryGgVrHF+uwW/NacLHESrQ8Gq6hiaazi0YCQL1/n
	KNZq8OqyFC76da2y0xUtvIDBL3KoXB9l06pWy65/FKkiPD6HjezLg6EtgYMxPHhF/AQ3B6eUI5S
	gyNqFTG5tkeAxi+j18/AR8NoVh0DWV5SyvC3cBemBXn1g2OlE27MFlpv2zaI7auY0/7hQKyeXHO
	USE+lBaoMrp+KbUCkaAGkXzqloLS9xTnP2Fs0gyxIvSDb22C8Q99L9JLIw1cFtWDdtWVTymb8Hu
	P+3q+qR6z9ahQ7MzQJwX2X7p6UwfoNUQgM3Z/4fgAw3YT00N7EgBvDXhqgIMCf/Q0nRfNOPpqcI
	N/F8KjXwb25WCbxcSATMgnIJKrQER+6zfzv+2VzuQQsjVLUTmrUxFRoTyEkJi/4aRNlfSz/bkDQ
	DDBWw5SBVlhOLZUlJ2EihvCinRVNzzdBHL62RcQtwV0ecXxfJZx9SxuCbmMq5cCetPYANcYVBDo
	qY=
X-Received: by 2002:a05:6a00:428d:b0:8e2:c9c5:32ab with SMTP id d2e1a72fcca58-8f274e06628mr21606236b3a.34.1798649588199;
        Wed, 30 Dec 2026 08:53:08 -0800 (PST)
X-Received: by 2002:a05:6a00:428d:b0:8e2:c9c5:32ab with SMTP id d2e1a72fcca58-8f274e06628mr21606219b3a.34.1798649587754;
        Wed, 30 Dec 2026 08:53:07 -0800 (PST)
Received: from hu-rsargar-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623aa64sm24854615b3a.10.2026.12.30.08.53.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:53:07 -0800 (PST)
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
Subject: [PATCH 4/8] arm64: dts: qcom: lemans: Extend TCSR register range
Date: Wed, 30 Dec 2026 22:22:35 +0530
Message-Id: <20261230165239.3626774-5-ram.sargar@oss.qualcomm.com>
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
X-Proofpoint-GUID: EpmxiZdSVRLvyjllbQuUPIKPsy2__RIi
X-Proofpoint-ORIG-GUID: EpmxiZdSVRLvyjllbQuUPIKPsy2__RIi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX827YBU3avxGo
 +46aa3OUZ9sY1TBkCWHXA56SfxVNMt5Ouz7n0KyvL8K28CBhSpz+IE+IwmYjg78kWVh0+IQNvPC
 b8/maFheoNvNzsW7F48hkDGK3dQ1/0M=
X-Authority-Analysis: v=2.4 cv=I+/w19gg c=1 sm=1 tr=0 ts=6b3536f5 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=yMJL7SNBTKvOXhvp9UwA:9 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX5JW4r1HVECai
 XDsweU+qTORjmClTSJUkfzAh/LLyztfjiM0TA9D3hs4RR9GkX0BetiXKnTvhVNlNhh1rSFq62c7
 JkZyKV4csxwaobqqVBmOVAKUjB0B+T6TaLXlYch8cy8atll/2nvu6uGXEGAqs/2cXk7YJqWO3co
 G2nOsk+XsScKwzzEntUIaUJQQ1dnFRyrpA39szRQ92Gfpq/OeuGKxQAfxGVdQWbwJJ5YZHKe6jA
 UJ+Pc9VR2s8qG7AQ3r8KnHUy3S6TQ85jWnKH9FqiH5WeQ+WaudjopP7NjnXXQMuzPRHQBhSBVCC
 O6Z2yQ8iYRKQLsX+jFcYlo8dQYGyaEaLmYhc9zu4jNe10BZIM8eWJqqMOOVyVQ6+1Ty4JXtQ2X0
 pHWdwB7VvI8+Ok8ZXWg2L6CF87Uris5LLdG6j5rSX4TG7/z1Otu4EsCt4RfU3m5+E+zhRGRYCbb
 9AtGmjjuz1fXj1SlKLA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0 phishscore=0
 lowpriorityscore=0 impostorscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300065

The TCSR hardware on lemans includes request and response
registers used for milestone communication between the HLOS
and other subsystems.

Extend the existing TCSR syscon register range from 0x30000
to 0x40000 bytes to cover these additional registers.

Signed-off-by: Ram Sargar <ram.sargar@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/lemans.dtsi b/arch/arm64/boot/dts/qcom/lemans.dtsi
index 88db1863e306..7d915023814f 100644
--- a/arch/arm64/boot/dts/qcom/lemans.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans.dtsi
@@ -3106,7 +3106,7 @@ tcsr_mutex: hwlock@1f40000 {
 
 		tcsr: syscon@1fc0000 {
 			compatible = "qcom,sa8775p-tcsr", "syscon";
-			reg = <0x0 0x1fc0000 0x0 0x30000>;
+			reg = <0x0 0x1fc0000 0x0 0x40000>;
 		};
 
 		gpu: gpu@3d00000 {
-- 
2.34.1

