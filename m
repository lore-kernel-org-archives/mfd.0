Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635170;
	b=QftkIzNJm44zf00w1bJTy8TohHu8AKlVwQcVY2W9kYpqLPjaQ6rxsD3OSPraBbPW4m0z
	 3TbIhz1ZNN4B31BgqyZFzHdEqxyGYHdHDAuJTCpzgKalppsglBvV+vnemu8npTEocNU5c
	 OcamGdXyu/WaV/fFIx9Vf1Wc8TcFdnlXpHllOMR79UwF6+cQ1zF7LQyhuDUajwzOMQxQt
	 kezoV9ex0JGOdnyFbYkHJ+f7O2DKjgY8bhFRxlFJ/JCqiy2HbQ5bKRFz/FcGje7rLRT94
	 FkHljIT2FDNqeUvh2CDS5U1/epHn4EFIuTZNg/Rzmsx62t6xKn1GMpP+2NXYoKRycUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635170;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4wFnQAtvOZ3sek7Ij4SQb3z83E6DjmC3p9rMdeLNOQY=;
	b=s8X31akquRMrOM5pTz83VODVXdTLg/jxEq1p/rl0s9px1nyil34Bv3ktmCljc5yLLPPI
	 gmepU+X685bgYzgBK2EKgAMqjv/BIoukhTVpNZ9VJZBbwPNsEHFOpvWsv8QlyV8iS8pVO
	 s1sekNEKDQ6PYqfhyUna8jrYjXJ/quiCrrK1PKXdM9Br8CYmc3KwGuh/ij83nXtPCHY6v
	 2ehbgdKBPQGTU0EgQLBvxo76oswW5r+EzzDNb8Ab6Fs+3lGtf3aQ0dgxPWaXma00GWOy8
	 6t/W7A9r+zhBksQWMhDE+84k6xfltEVHCXr1nPlufgojteYGXDCWwSaGKp5y8SAAGZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oFR+1F2k;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IZ3ckZ6u;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 804A1606A691
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:06:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 804A1606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oFR+1F2k;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IZ3ckZ6u
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQgej332115
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:06:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4wFnQAtvOZ3sek7Ij4SQb3z83E6DjmC3p9rMdeLNOQY=; b=oFR+1F2kf7Zynlt5
	E7sKZl/bewzfftK8OHbzRPTb2hV8IWkJzr+3SLhxZ2T20aqEcYnsol1Y1NZ7cWta
	sY38ORBoU3uGPZjFeS8fLFQRfanyhIVwtQKbKCQhvvVNLt4J2NiID6qHTHIvGoEp
	88sSysXIs9le8A/F3mPLYIzLR7ZiWtfzbLIhC+BZXHmtd91+ddwUO5floAQYFDiy
	3QkmUlU1gw6uqx9buli0i0wAMaH1yN5bo3zMtdclKiUpjMdEzQi38LKlmh1Vrt/3
	MNY2VHKB0O627n/RPktDr/v+/bbC4pVArr8qfeUYc8nbj3kAT+io88FeAJV+9lGQ
	xbmwMg==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfbbrhv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:06:07 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7dd7f167864so156488137.3
        for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 15:06:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635167; x=1798239967; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4wFnQAtvOZ3sek7Ij4SQb3z83E6DjmC3p9rMdeLNOQY=;
        b=IZ3ckZ6uNl83Gh4vV6wqic7RfKlebUMnNPGKVw3VQrt8DxFAfWpX0PeaXplfvUTlmJ
         VNFfOu9icOmvMkWudd/n5Ysfj2HTpl62ZYXQpr6UVWoyCEaRd3eQOlWfcdolkRUzQKZB
         y641Eupv/TtIxe/ILmP99UagrhtZphIuLeaemhMjQV0NDLPPKmgoNbqW23fpwNxkf5Sr
         WiJceHrgJp/rRcI7xR1SdbiAJkwo01eduaSlXA4MDKow019O0zKcYR4o/NTeHlXGb1jS
         37/HALJq+zOEzhDolhZbm/Z5V12NODyByDeoITpE8xdtELcfSvX6w+Z95MMHTlq7XT2x
         wIJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635167; x=1798239967;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4wFnQAtvOZ3sek7Ij4SQb3z83E6DjmC3p9rMdeLNOQY=;
        b=roDzzGgCsSyosbBUnVBigerRSiEX+4UsVkGuEonLD/W6306HVtYXTuzpU1TtY0bC7w
         oX70bFYQz+3938zkiotgfhBI7BaoMI8x4Y1Rlwk3snf9UgZ3e7op/itsEG3x6/kJIVQJ
         8+YK7Q0tWTzlOfcKbfcAunxJIvrCBme6TEi70GwykRxNGMlURQ8c813lgQjvKjr8lBd3
         1X1kn+wpVBzXpclYaJO3VCkCxNGCMrX5QDpaEdVGGplFlesy57WVYszKI3Hu9uptkLx/
         M9TSij1X25ct0RQLQogv77yo4uoNV+3X+LTSIEI3fZCngQsgNgjNHdHrqE0C9ntIzEDg
         UW+g==
X-Forwarded-Encrypted: i=1; AL+hErEJKK+9VQW8mXr9YRx2Zrtco+//lexN2hLhTf8mmm4bQlrNqTulF8D7RFDHyFhSMKkiAnM=@lists.linux.dev
X-Gm-Message-State: AB4q+uExqBPlScp+SBdxJQZj7IgVpqVs8s/OjvdR3876xcHVZ3G8VfCg
	qtVguRvgDhuKwfyB/UZ/jlu12NyR0ztx5M2EZLoBgKfb+YkwkYcEoX0GAfd9bVlCiyjO+1ckCTc
	zhYsG/uO7nmI7Exg6ND/oBYvWu1xm2e/KBJMUsoogcA+JXTvcVrjQSmc=
X-Gm-Gg: AZFdTZcZJWN1s0AuqdV7CyuNuAyLR/DexTzdWaDvpl2vn6gBYiOyI/fH6pf6g+hrmx7
	K9hFsjcHbgvIsvL3GlwO0IfdQDV6HB67aUJ0XKPYXtNNhhKdu+UrKMMhJyAaYSlpfgVSlOhTgKd
	sGBUB6klYx7R3EoqDSxa1X61v3AhCzE7SvPxNCXhpDK8NkA0Ued8dqF/0v5mb6z5A/jxu+fA8DJ
	Z1Y2Lzmy/m2NMLgCdcn2QDbGDJAjHqciKJV+Igw9a0ZMeWZvlTXNYy7fyboOFLZyHk4vAjVMesq
	/+pCFRHunDdyfOyO8zH1Wf1rDoLlaRyEruCKqn9rydBTGDL9S4mkXPq5Vo9gETwzQtV3Ois5W5Z
	IG7jb/6jh+S420n8S4VlevcBQauXuLtkMwn30Rza56I1uAOUvp4DRoC9XVvShu4iNNP4aD9bRPG
	tg+lpBt9DACGp4/EeA7gpboDDEMnd4Sgc+GvZadThK3w1pDyd/nyewednC9xnJE31WMuSOmbRp
X-Received: by 2002:a05:6102:f96:b0:7d9:9d68:1bdf with SMTP id ada2fe7eead31-7dd909244c0mr46609137.31.1797635166797;
        Fri, 18 Dec 2026 15:06:06 -0800 (PST)
X-Received: by 2002:a05:6102:f96:b0:7d9:9d68:1bdf with SMTP id ada2fe7eead31-7dd909244c0mr46572137.31.1797635166231;
        Fri, 18 Dec 2026 15:06:06 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.06.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:06:03 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:04:52 +0200
Subject: [PATCH v16 08/70] regulator: dt-bindings: add the MSM8996 Kryo CPU
 cluster LDO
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
Message-Id: <20261219-cpr3-gfx-v16-8-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2724;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=t2pl/Oih+k1R0kJeTNxCxcsXs+hrIbBCbqrb8oraRok=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwh3Ti2Qy8PhSlIsyIjkP8jRS9mS+h0ZwuR4
 gIYMqnR5qyJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8IQAKCRCLPIo+Aiko
 1SFNB/9W9SSQ57PGgE8YEa7KA5E6DPpK6d+O9mnBfhwL+JiYLlVEkwL4zqLZfQmhp6WCd+aO+He
 IU13cL/c186W+Dz5E8HCne6R/sl6WZTEWpg0DiTnIcylYBRCuTASOy4gDh3Ls2ZbbR3EGCiRM+u
 tC/PCeBWkYlskrHC1o4zA9qbjv6ksyTvsd5WRkjxAgonNkBD+vpcFyTTcbVZzzZMNiDAzko+/c/
 khnjCjkKt83m8w+g/fv0xPUKxQSlxw582mqXzeDyjxX6CiKdnQap1E+5gKhPtT0S2Uno01zv0Te
 Sy85yAlylXUgUfnc/eWNrWKpzvbzU7Z8/kuw+KNxQ94KtJPi
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: usFKkluXKNBxnkhlTUDK-PsrJ3KHVe7O
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX5fWm2S0yN3eV
 3ItceSiWW4E2/bkB3OvngyVUWBGgBs1zC7Ttj33R40u1Jrqd+ZESHNG7LsDGfo0gwvy1ZXSfyNn
 VZQK3V3tj+vf2pXq/M1f/363gJ4EigE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX+H6Wfw8SwOKQ
 UGu70slfVrIYsLz0wXFz9d/bcDMEOUUb8rI7bsR1IZmcmAtJrvnfmtSjrgrFXsUrr2MoFFnRRuL
 TH12yMtpbVxR1Zy1WodN+UYuq1Rvx7bky7SfFduSxBmEYsmTb83f93hLsxo8tO//r64oDONtZTC
 J4nkSeJcYpF0hboHy8d9g32SCCD0f02bMxNr0xvdY/MvzhRPK/t1t6kT0FCiIb5GXeFb60UpK/A
 JOBg0LQkX3rFDfN8IeaoV3KNTSAWzd//Lcs27Q0WKSpel8/xnzMfVK93p+2j6qC5aeZzgOtQP14
 SLP2rDo1OugezjAA3/FjhI09ucExFNC/dZ8SwZHxWiUK5TbrWNiy6AlKlcKmYiYbE3tp0LajhI1
 EyYmGaG76zuVlmedeWMYkQ4qTjlE8jwtMfBp/pOQMuF/2XZH65iDMQ4KHQAasO4xUOxUMOvos7h
 sOQAkFzDfgXzgWWTdqA==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b25bc5f cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=BCz9g3GI7oi6A5Wp5wsA:9
 a=0bXxn9q0MV6snEgNplNhOjQmxlI=:19 a=QEXdDO2ut3YA:10 a=ODZdjJIeia2B_SHc_B0f:22
 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-ORIG-GUID: usFKkluXKNBxnkhlTUDK-PsrJ3KHVe7O
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180092

Each CPU cluster of MSM8996 can run from an LDO fed by the CPU rail
instead of from the rail itself, which saves power when the other cluster
or the CPU bus fabric holds the shared rail well above what the cluster
needs. Nothing describes these LDOs.

Document them, with bypass meaning the block head switch to the rail.
The CPU CPR moves the clusters between the two, so require bypass to be
allowed.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../bindings/regulator/qcom,msm8996-kryo-ldo.yaml  | 50 ++++++++++++++++++++++
 MAINTAINERS                                        |  1 +
 2 files changed, 51 insertions(+)

diff --git a/Documentation/devicetree/bindings/regulator/qcom,msm8996-kryo-ldo.yaml b/Documentation/devicetree/bindings/regulator/qcom,msm8996-kryo-ldo.yaml
new file mode 100644
index 000000000000..112636df744a
--- /dev/null
+++ b/Documentation/devicetree/bindings/regulator/qcom,msm8996-kryo-ldo.yaml
@@ -0,0 +1,50 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/regulator/qcom,msm8996-kryo-ldo.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm MSM8996 Kryo CPU cluster LDO
+
+maintainers:
+  - Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
+
+description:
+  Each Kryo CPU cluster of MSM8996 is supplied by the CPU rail either through
+  a block head switch (BHS) or through an LDO, which lets a cluster run below
+  the CPU rail voltage another cluster needs. Bypassing the LDO selects the
+  BHS.
+
+allOf:
+  - $ref: regulator.yaml#
+
+properties:
+  compatible:
+    const: qcom,msm8996-kryo-ldo
+
+  reg:
+    maxItems: 1
+
+  vin-supply:
+    description: CPU rail feeding the LDO and the BHS
+
+required:
+  - compatible
+  - reg
+  - regulator-allow-bypass
+  - vin-supply
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    regulator@99a2000 {
+        compatible = "qcom,msm8996-kryo-ldo";
+        reg = <0x099a2000 0x1000>;
+        regulator-name = "pwrcl_ldo";
+        regulator-min-microvolt = <468197>;
+        regulator-max-microvolt = <892467>;
+        regulator-allow-bypass;
+        vin-supply = <&vdd_apcc>;
+    };
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index 08f70fe7acaa..ee5275471994 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23451,6 +23451,7 @@ L:	linux-pm@vger.kernel.org
 L:	linux-arm-msm@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/power/avs/qcom,cpr.yaml
+F:	Documentation/devicetree/bindings/regulator/qcom,msm8996-kryo-ldo.yaml
 F:	drivers/pmdomain/qcom/cpr.c
 
 QUALCOMM CPUCP MAILBOX DRIVER

-- 
2.47.3

