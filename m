Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635189;
	b=ElShigHZPjpfXh50OTrqA2+cSkwZK3OSFNrVIoC4lOTjfw8tVerrAeAs+frDdmd9QM/M
	 oIj9t5TBoaGhP91VqN8IjZ4A73Jnpa7pev+uhmpe1EcaNbwmsD0dez3Il2uWFHnVT93s3
	 9HBBOM5O0eORNsvuGufAV5JxjScdAuB6jlMkICua8tITu19EltwRoaBjJnSEPFWdFFW1v
	 yhbgBo16PKYF8ieTOQKX2ChUtYm7QFHPN3iBSOrb+mqszvoWg8OJng7yU355WgG5G3xRJ
	 ocAEncmP8tJc9T87keAb7C5EjVxUk6V0/PLLs3WZ9FCZ8h2bEyBWfwhdKhk36dyMRZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635189;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1oNOklJOn56nAcRSHrHdbDoD1JhCkL/T9A1Q4+usY2c=;
	b=DdMH7JOvAM9UTkKqwKvYDKv9HkITtPjddQsyQ0SXWRFR4U7v6ufX4WbA6Nz97vbtyN4z
	 3AV2VBlkcET7XjlfUFLtd0lE4v3SKGHZriFYskBRnJOR60x9SABLuK2p98p6G4iKIh0Vj
	 w9QYVDf7ErAt8u4DppckSQvfm6k3tjjS8h4X8PxTA2fcgFbSFUv9UKfAMDp/zY/7jP0eh
	 Wdu9+41UN/r6+LD14PXfgFJJ15Fjex6UN0JOn4wIEn9ZbVATCcWpeYWRbzI61J1lQ/6Qw
	 K+eNMzQ+oyvE91m+TnrVb5k/6Fg61pY0TRYY2/8an7CwG9qJMWu0ZqoFbNvuw6iKrBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="N/IiOqvH";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N7rFbk98;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 351DB606A683
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:06:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 351DB606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N/IiOqvH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N7rFbk98
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQbPk665616
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:06:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1oNOklJOn56nAcRSHrHdbDoD1JhCkL/T9A1Q4+usY2c=; b=N/IiOqvHfDvD/NUx
	U6A2X7C0bLY0Pj+Xr/VhdlDdzFG/FRbvubHj1/a/ksaGO+QvyAHBP1kYx1zXCC5C
	/v1E1a82kU9GMMMEenXTf7OZ7pZsvmwl00fgJujC2fKO+KZyX6x4wCVyal0hLwys
	3xCfx2886r+gL/WdXZqQqC6kybNCWeL0vxkTLDNY7AvlO7XoPPFqHs8UbdLkCrp/
	FCuLmtll88ei0zPuGsFv958IJaLfoIlIxOaPwzepN25pcHZ9xUvJKvS5UcyS+K04
	V1jsnGc+W56KNyGDBZBnEEiQ68CBYCb60SIclCDLwR7P06Gl3ALJAVwrIjnnPF6C
	sKlYTQ==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn5anj6nt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:06:27 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99e09f506e8so297401241.2
        for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 15:06:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635186; x=1798239986; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1oNOklJOn56nAcRSHrHdbDoD1JhCkL/T9A1Q4+usY2c=;
        b=N7rFbk98R81lA8yCTWvQurf4J539zW0VMXsSlF1GDfNop8ZZ8RvZiBIY/jrtZEDogK
         SwpJC/db/w9kXtxDUtUcslLg0vebkndhpRa/iBKzyAQWb1pNQJ9e1l8hLvo53Q3D9k29
         MAs1PLCLYywTUwCESTJjrPp3jYzhd+co5EDXMPRp/YI4Jkm3c8FJnguPW/1850aYdXuB
         xqYSf/ghP+hujAV1lkGh0wvq7mw/tMEqKFOwNHD/Wcjlmr1/NIqUk6NDxd5+LDoTcaQD
         P4lhRcPl5HwXohPSmsYOONA+xWin0SjprCFl1qVrHCohKxI/r24RIuSP10PCB6uyly2B
         cBWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635186; x=1798239986;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1oNOklJOn56nAcRSHrHdbDoD1JhCkL/T9A1Q4+usY2c=;
        b=sIUfuT367PwcM3o8a3KPS8b0iUY1NdY9RHYoV7IsEQT6bBdGlBZzDIRKlM5KK24tTe
         MZ1brTQtrWc2dv0Ih1TaL65HKzbQ2PhymlbdMD+2ScL4okup14AHNnFq2IghieaLS7WW
         8E9beukAjYcg0CNEKwqRV16tiwExif/QQP/QypNMG911nro6EX8x4d4vIFPnmTQnWT+b
         3PyBT7qTA7d6mDl6ma2+wUJvcHcWtpl5Xbnz9t9rl2LComJexSMFv+bEodrjMx5C1U1Z
         5Em/PAjejS9JQBBmkp/ckooeBqe38GkFHk/cd1TvyCUUdCmlrlr1fsk45YcqTjLsHdsG
         81/w==
X-Forwarded-Encrypted: i=1; AL+hErFtP9gyoWu4xRDm4mgeZIYR+sPevdYF1D6VbE0dSX4D7xffmaf8575Du3pbEVZPDN8rRd4=@lists.linux.dev
X-Gm-Message-State: AB4q+uH5w8lsdtRFNVwWpTRWfBZzig4hJ08ZH+JY+D5pYBfmvX1kxUwP
	Jx/nqtMPf5hbzBEK1oKU02nwszSnhiiJfxmITe6AsgfMHaB7NYDGsxS96DKim1KFD0mJ/iBhJWd
	HBUwYT2hmkCcW6EE+4Rw7Cdn15p9BOKMoG1oGtiyJvaeJ5XmSlz5BPP4=
X-Gm-Gg: AZFdTZeJHXpN5FmxjyHb35C9GzJU/+XpZ7pk7K4naSZkYSK74Ew/Wq/ef2DynhacVX6
	ruVV6exNhaydpfFSHLXvLEOfbYLytKPCSClMDFnv2rv0fVTE7g47DLrPaZu/KQ1IbkYmNqfTVzi
	v9WU8Ufg0RCtYBSJpwJImU9cV1IqsXSJhPukb/4cf5nH8ZFoA41dQAuqUP1azW8FFQKq/e4kyUx
	+GwNU+5zbejkHggsySvgY078YE5dCyuV98m8NZNdKD/K6YhZ45ScQbmVBKIfD1an2jW3zn3wph7
	sfv4qapb7qnBAHJhdMyfG0N/6W0pUleYuNjwZUlwXZlXBU3P7evL0BSqvDcz39fmlWQlQxAE/82
	W61Y9Rkf0d5QGf+iedmnfN4grL4t4dY/Sj3rIxm1phEJ6027krCnbA6hpdGqgRSI+Ye+uTAtJPS
	kEFS7XYO/zEOop+aEzDnqx3tKKmQHZGYKfAGY0Zy5T1QaEYU3NcYw+5OZQ5IZaAuYhHZH2Yva5
X-Received: by 2002:a05:6102:a47:b0:7c3:2b19:6266 with SMTP id ada2fe7eead31-7dd908971a4mr53525137.22.1797635186497;
        Fri, 18 Dec 2026 15:06:26 -0800 (PST)
X-Received: by 2002:a05:6102:a47:b0:7c3:2b19:6266 with SMTP id ada2fe7eead31-7dd908971a4mr53513137.22.1797635186020;
        Fri, 18 Dec 2026 15:06:26 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.06.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:06:16 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:04:54 +0200
Subject: [PATCH v16 10/70] dt-bindings: mfd: syscon: add the MSM8996 APCC
 global block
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
Message-Id: <20261219-cpr3-gfx-v16-10-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=983;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=qLxAPvJ0EpGqyBLpyvRcbXuuq2tiZ6yUV2qnKHUKSEM=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwi48lcDkDUh7l3gx/XT2OW4B2MY3usiFidR
 VXSZTWP9UKJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8IgAKCRCLPIo+Aiko
 1apJCACX93NeZyhSbFMx6K4LWwuE5Np+DGnE+0ECIGSMOidFoApCwVh9byr85YK5VB6Mp4cFdxB
 lExs49fR3b1PK+QfUBJ3MRnKLlBuLch+1/rOh9ia37E6IylEkRKXKAXpVGQfZI7I1k+BpLmnVKq
 q5mvq1dCbAOS5ZMue57GTL9DOEx8yk2SpMJpBDakxx4D1lyQsX8OMoIGfwfsNbLs3bNASZX6dZ+
 KSZKApbxcLhD/sCPMdRkq0AeBUzK+7cSPlcz8JbYmyZ/aELx+U+m3XHfTur5D4DzRYLgEOFidxi
 SPzNkWdGzvraF7ge6AJPMNW6vCqN3PXyycQB7xuQ48pLlatc
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=Q4JHcI2a c=1 sm=1 tr=0 ts=6b25bc73 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=6yU68FyUe7NTxhNvBrQA:9 a=QEXdDO2ut3YA:10 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX6ynOVB/f0Y+R
 i1+dyyHwtkaog+dHtSqcrja53VSGNaXzge2JmGPuI6a6T+gei0TSgB6OqJclfwOHGHVEHFO1mnp
 DsTlYCsATlq4oO+MBtaR5Qv0yYB0PFuWja/k8Op5D4ZSeFm6Qi2gkwC51Lnc0AK2orAIKDYYDLY
 limc8+fEvXz2/+dl6FQKp+R+YBgj+2dxvEX4+Aq0NjM7SLJv1SfNqgN9wHBoMuAAivQVWjEqzKq
 qOsXE6CiXvjIekSDr6hwMMj8uw794kaQhBbvhalcYW0DhQeBz2ZIcZFPbOrLr4Qbhb5tn5m+BdH
 +mr0HCwgtYNeTw93jC5gNAu55LXAJedKxLgCLW9Cn5bU5rXSQizybsW8VsuP2m3kIeF6whKDbcM
 MWjz4YmZqkwrPhy4BkPRJW67v7GMONPGOcPDXhroMcz3WEfCcwg6FYZlWN+DamHWRILvtqO5+MG
 7rKKIvVjkbfzxn3lVdw==
X-Proofpoint-ORIG-GUID: OXxFjU-EnJF0X-HRKXfCj_vucH2wg8FW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX2fLu/Plgn4Ir
 S/g4vFausmQswQNEl6kzU+5Cf+ejTw30cW5IGCsIrUJxhDL9oBg/9QgG6B17XCBx0UWJkgy0YB8
 J9ReaIHJY5FeNdXY8mcy/8MjOQiipVo=
X-Proofpoint-GUID: OXxFjU-EnJF0X-HRKXfCj_vucH2wg8FW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 suspectscore=0
 priorityscore=1501 malwarescore=0 phishscore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

The APCC global block of MSM8996 holds the array power mux and memory
accelerator selectors of the CPU subsystem, which the CPU CPR switches as
the CPU rail crosses their threshold voltages.

Document its compatible.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mfd/syscon.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/mfd/syscon.yaml b/Documentation/devicetree/bindings/mfd/syscon.yaml
index c8bf46035913..4be7edda3ff6 100644
--- a/Documentation/devicetree/bindings/mfd/syscon.yaml
+++ b/Documentation/devicetree/bindings/mfd/syscon.yaml
@@ -115,6 +115,7 @@ properties:
               - qcom,apq8064-mmss-sfpb
               - qcom,apq8064-sps-sic
               - qcom,msm8960-sps-sic
+              - qcom,msm8996-apcc-glb
               - qcom,msm8996-saw3-cbf
               - rockchip,px30-qos
               - rockchip,rk3036-qos

-- 
2.47.3

