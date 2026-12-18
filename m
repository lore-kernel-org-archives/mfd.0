Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635166;
	b=QYwOOMzuZ2naJBLK7UgjBxX8//KCzxy3kVX0coISpueI2rpZEgbikrvmF1pXYX0W9le2
	 kyF/QxqIaqzy3UPV+cyjY2XsuwDFQ2+tvGKJkFkw6xMS9+S9hsmgeAuMpV5gm6XX8DkX3
	 y+AfV7RtoEvXCbXv/o9oCs7EwWIRTuUA/DIUOoFUFcqWD1phgRzHXSn9cSWgHStHdKrKz
	 89K5J32oeC7/RDpemYQXmxb6vEsLXFPIsxPgOGiF5aAAy5eM/L93NkzD8/vzLxTiIY0im
	 QrlmHPxeMhQPCYR9SgdyVGKWg8OA5gjhq1thVfi/3D5+R0hGpadO+pFIg++Jk5nIQIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635166;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ayKMWe5dB2jJPYGR/1WDzhH8i345KSy1s149jtkD2o4=;
	b=POvhs0KlxoqTQ+L3VBNMTXhZe1OHDhVI5Q54UxzHXhYLcqco6t9a8tim4RIg47gx2I2O
	 SgiERTQJ+Jv+lmiSvoX32AD6bPg16wSC3Ljaxr0z/TmZFxjJLf0vXXPqHFeyRHYJ4BR1N
	 BCTXGv/Yv/PB52TsJ78mYbZJCPwbE524ULyM0hg5yT2RGTUT2AUipEhj+/CxMOOezKF2+
	 ovpt6KvuK+xHNgYa+Q3WmNSvTC9mUUBu0kGSFBrzkd27oqkmXQLqRMDZ/QSlE7BhsuMkn
	 uyjFdnfmvxwqCbrc+JGAzFny1CQHcIPUi9kwxSs8gcXMgy57UjEB5fZa1LUimc9DW+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SyYNAo+y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UgQeAtWv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B892606A698
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:06:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B892606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SyYNAo+y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UgQeAtWv
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQb1n665573
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:06:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ayKMWe5dB2jJPYGR/1WDzhH8i345KSy1s149jtkD2o4=; b=SyYNAo+yajiCPANb
	omieqsnCOPHGJdOIY16tFw3tEeQkAcJU8YYBGS4TZmTvMUm8yoRDXxehYtLyf5dH
	Vg3X0Hq1oauTNBPw/LyxdCQ9H8yO4r8BmPuFtY7DnX38sxgwISX34Wb1W57I6mVH
	ogOvb+PYp/c8hnnJ8JC3J4WQeC4L22kyTp7nTZF0dpJd9quQyu5RknXh9eeo1yri
	eDvKagw79/43DyzOlTBc9dGm1kbzA/L+hikdrr/Sc8WqWel9E5ncyxqKxhWzmQjH
	Sh+GHjP32Eei696c6W4/wsJ7GfoD5/aEuzM5/926Gv+czQlzgE1jyJiBbspELeen
	UR+aVQ==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn5anj6ky-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:06:04 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-9a1868f1d81so364297241.0
        for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 15:06:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635164; x=1798239964; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ayKMWe5dB2jJPYGR/1WDzhH8i345KSy1s149jtkD2o4=;
        b=UgQeAtWvXT47vZFf/fARPlqDfghvMMFbpXnGgG/LQD7mxmozva47gG49Ebzmqr4oeu
         ZekB/Rnt5Y+ooLIEasGQJQkyiFIdWc+cr9L4rWy+3rgd/f0r3Nv8ziiEfP8IppNLWGqx
         nP0zUBo7vTnueGKNrFhcrvYMv8I5qRIQ+1+JNFmHXbAG2QdraZWxFFpQz/JqmH5xm2bS
         D7fi5+OW90HHJpKCvUOXCra08uV0N5m9MBms/VqiyyUR6e3BimV+1wDEAMBpzBhwxKFO
         Dg3MnPNMAvqBwmdWCm9WWhSwhfF76GhoRQAwVG2DbAv9acVCqrnS+Sgij/niYJfiH6XB
         PzoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635164; x=1798239964;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ayKMWe5dB2jJPYGR/1WDzhH8i345KSy1s149jtkD2o4=;
        b=pMkLqQ53/hZ/iWU/6TTaVDaS+xMOJMKt9I0ugOl9RAfCuWIKUo5Lvlw398nWisP0xR
         y1vnjwlgnFssagq+5v0L59mFlUqrD65XCevctj426ljrNiRjwmtAgobOWSnZPQDeu8ng
         Z7bUgE2yFZFKH2b03AYypexFJLJrFH7pOrkQRaFsbQHv3KHTFlyk2a6AGRzTrXFmKcu6
         V0CrCTi4Pt6gzhMuLAFgol8dGs79SmUi1gvJA+EekC+eRUt5J8NflfzZvatmonwGrtIq
         7H52Udz2A0mIhHWMbnPwBaX6Vpkar27slH1Yvyl10O3YEIxHGD0VywIn/kcBYjDD8NzO
         rY1A==
X-Forwarded-Encrypted: i=1; AL+hErETMGKi905e1ps1822jc8vE17MgxGZA8IH5wzZO0eFjfZyCi67y8yC3Z0NIRlq7csb70mM=@lists.linux.dev
X-Gm-Message-State: AB4q+uGswzW1nKQBDky5s4NxPrY6i/DBOiZseOf/+ic7RIHXVjsYhXrs
	uutBTJohDiXn9cR6H1fonumgeEzr9MiPYpBlAxJXaYjon5tGWr7QiGczwTTZzau1CRJFrPlmDZN
	1eMJqBPDcX+2wLRxDSV+ggau/vkPwYzNJ8NiU0ZlqDdnEV3ZX3NANQ24=
X-Gm-Gg: AZFdTZdLBotivMqWzTF2nq9lWRs4qEEIQf8jJXNgm1Fe8WCM/ISSGZ+G8GxvzUUK2Cc
	5aJhUchOq0UfFgvps3x9bwW4taAVNM+NO5sJuJJnEA81HflvLTxYDPF5xhWUkSVkTvk9qLou3y3
	/0XycqD82ns6Ic8TTBbPZUvn6EpNJFW5UpU5CCcjFMWcB2J/64ZJM2IuBem5TW/yPLGa0MT5sYk
	kzPIYhnB62gNwiDcd3da1/HkA8IENIQaSY2JGBKQf6PbsCMIDpvEntrx3O+re48p+PT4edb2hoB
	0GAiZBqFNl6YNc+pMIoJeos8mmDW7cdQpv3BrzSgZ7YaJZki2Zrz+NsbDxqAsNw11SiojLqDEqe
	+BMhW3Zaa+t8G2EB34Qj69b5PIJgJzO2Nf7aNAGCSzwKFHyBz8x/0f2EXmPR3330weATxHwUhG3
	pqA9h2t7ugtfbdTaEN4oSD6aFkj6fUoMrqxVBqFKUHwKXeZoyhEtDmgq9csi1BMU1088bdE5Uc
X-Received: by 2002:a05:6102:161f:b0:7db:58dd:b9cc with SMTP id ada2fe7eead31-7dd908c4c18mr61825137.31.1797635163681;
        Fri, 18 Dec 2026 15:06:03 -0800 (PST)
X-Received: by 2002:a05:6102:161f:b0:7db:58dd:b9cc with SMTP id ada2fe7eead31-7dd908c4c18mr61787137.31.1797635163163;
        Fri, 18 Dec 2026 15:06:03 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.05.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:06:01 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:04:51 +0200
Subject: [PATCH v16 07/70] regulator: dt-bindings: qcom,spmi: document the
 regulator modes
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
Message-Id: <20261219-cpr3-gfx-v16-7-1c47a84870e3@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2284;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=SPn8kifcOqVqEhGS8cGyVyMu7Gq7GPQQ7KBR9PDh0RM=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7bqHoUGxvD67pnP7dIuPWtxF9i6OFsvk+tFi5fujY9lz
 /9MUFPrZDRmYWDkYpAVU2TxKWiZGrMpOezDjqn1MINYmUCmMHBxCsBEKlM4GJqPnL/R3tylNKHr
 1ez9BbWPwvS+Rmtar7D2DeZ5LmEi2Ds1vOO/8WfuB0/3/F4Ypu7P2pBr4PSmvOnSio16BrwLt1T
 +4Bb5ucVS7vqGByq/Z/84ceFv4c9XkW1yu6Q3tlwPM1kpuSJgq09rfVVLVMnkhqcWU4LnZ7Mvmr
 f/xYPmgv4NJVbvZ24sL6465nIt9VCu43W3wNZbwTqp1851/0pwmzCDYU7er8IcZbauE3rtR5qjC
 qUfh7PaJq7LZM+7KurIetvUWXd2Wk375oNMPEyVrFlfuxO/1bKbiF4QTjV9YxlgLKe05Z/XhuMX
 tBRZzXVdzFd3f1pSvuBavmlEp8VEz+lzlzC0WHzwKU0FAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=Q4JHcI2a c=1 sm=1 tr=0 ts=6b25bc5c cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=9bCsQruBRjYJu1ijA2AA:9 a=QEXdDO2ut3YA:10 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXwK8dRNqGccy7
 LKtIOkGkfnlvqMZ5NoOfl9Mn5/BZ6ORO/LKP+Ca4AVhYIEALmyHMrGooUIcxnmE3OIqOI0QA1fc
 wRW/kL5wr1VcQsVOOsWd5kQTsBSyYSe+Hx2L9N9iAcyC6TfcArsjUnHUHAehv8PgSdWPqPxoVAO
 v7tqC9czGQgV8UawPO0JHJUch74xqHYIWD6WxiXaC6a/2WgsUwNvf1BZkJlbcgCRBTIs1y/Fx7B
 EoGE+pFj4cPU7CrxNtOxH8TVfIKvuQeX+H7lNx6JYo6OpKsx91XDFZaBQUis1DxEmi7E544gYbU
 qC3qJ0CqqFLn1cVVPVZMljYSZ4bc7OBQkC7tZHh7MJHFGPK/vvP4Gxrq52DZ4WUqalQF0/g2UtL
 3J4VETCfsvrdWTNZg71zkpK+OIIEj03x0gIOE6XhYYxEl0arA4iJAtdiphrp6OG+MiOg34ltcFg
 urnbtnPMPTrSPBzLjGQ==
X-Proofpoint-ORIG-GUID: AM_Xy_D0wfpLnAubvSAvws0uEpa-kKH9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXzkZePk+d07VX
 FNtRvzxMDIsDaGFy5/DlWIPTBLr+k6fRXhKkW3M1h3e1vHMJNl+V4tK60oGIrKGyh8nPyIGIBHq
 chNdUbpwb9ZrGtrgEm/ZDvZLwOhQh6Y=
X-Proofpoint-GUID: AM_Xy_D0wfpLnAubvSAvws0uEpa-kKH9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 suspectscore=0
 priorityscore=1501 malwarescore=0 phishscore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

The driver maps regulator-initial-mode and regulator-allowed-modes
values to the PMIC modes, but the binding never said which values
exist, so a board wanting to restrict the modes has to write bare
numbers.

Add constants for the three modes and document both properties.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../devicetree/bindings/regulator/qcom,spmi-regulator.yaml  | 13 +++++++++++++
 include/dt-bindings/regulator/qcom,spmi-regulator.h         | 13 +++++++++++++
 2 files changed, 26 insertions(+)

diff --git a/Documentation/devicetree/bindings/regulator/qcom,spmi-regulator.yaml b/Documentation/devicetree/bindings/regulator/qcom,spmi-regulator.yaml
index aea849e8eadf..c6299233ea69 100644
--- a/Documentation/devicetree/bindings/regulator/qcom,spmi-regulator.yaml
+++ b/Documentation/devicetree/bindings/regulator/qcom,spmi-regulator.yaml
@@ -43,6 +43,19 @@ patternProperties:
     unevaluatedProperties: false
 
     properties:
+      regulator-initial-mode:
+        enum: [ 0, 1, 2 ]
+        description:
+          Defined in include/dt-bindings/regulator/qcom,spmi-regulator.h.
+          For switching regulators HPM is forced PWM and AUTO lets the
+          regulator choose between PWM and PFM by load.
+
+      regulator-allowed-modes:
+        items:
+          enum: [ 0, 1, 2 ]
+        description:
+          Defined in include/dt-bindings/regulator/qcom,spmi-regulator.h.
+
       qcom,ocp-max-retries:
         description:
           Maximum number of times to try toggling a voltage switch off and
diff --git a/include/dt-bindings/regulator/qcom,spmi-regulator.h b/include/dt-bindings/regulator/qcom,spmi-regulator.h
new file mode 100644
index 000000000000..0566fc9e67bb
--- /dev/null
+++ b/include/dt-bindings/regulator/qcom,spmi-regulator.h
@@ -0,0 +1,13 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef _DT_BINDINGS_REGULATOR_QCOM_SPMI_REGULATOR_H
+#define _DT_BINDINGS_REGULATOR_QCOM_SPMI_REGULATOR_H
+
+#define QCOM_SPMI_REGULATOR_MODE_LPM	0
+#define QCOM_SPMI_REGULATOR_MODE_HPM	1
+#define QCOM_SPMI_REGULATOR_MODE_AUTO	2
+
+#endif

-- 
2.47.3

