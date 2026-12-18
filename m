Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635194;
	b=MYKBAZ5ifkExPbygn9f3me6zL9bJSVsqYcbKlrZFGr4nzXkqhPquqb8nmdxqUVk4MWa0
	 9y7zeJxMlhKuXCHVwH8IMGmyCgOVstG7F4gzUczp9OmjlE8SaLKiPnE5a8vDT0X6NzySm
	 kBCSHBZpD/gxayuiNSKt9LfqoPYkYNz29/A2o3HC3uwreJnWdR1iMuegtwZ8+N1ru0s9n
	 aVeWOBxCwum300v1RJk6SnAu5BlUvct75Yh3/pV0u/vZLogo7OTzkrddbQmjIMCEfZ62J
	 ZYY9mKpYarbyOXewG8IHtQePmGWOFxBP3BlSxRGfrYY39aaB/GsDc2OkcJcMXvsJRRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635194;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=kd3q4jKq1+Cksz8IIL4ifS5RfIKoG+sNyQ22kdzG6ok=;
	b=AHmhMZGlhoccVejup1IDmZwK+/BEh70yzbhOnXrjLhqEY8qxEu9Wm/y/wq6e0MeIT9Op
	 +zWdYR8nLNX5HYsIO+KOYDVkkUhMtfO6s+F5CxJcuU5BDz1GaJqDbKMxFHBDzRtV1W4D5
	 XTCkTeM25U9m8MW5Oo9zT5VZpxxc7XSaZd9ct6X35k7+fhH8HhlqPuk/HrMLeZaWx2c6e
	 lBXIOjqc3+ZVPR0zVSmS3VBHjm/8/7cnz48etiI37YoX06VmmjzZdAyTLUlrI6C4Ex7MP
	 RMYocuzP7BfPbQBGuGZLP/dVp6bENtUZVAWEAR0DchHrzpe5XA9Kz+CzDtThGsqsNSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nx3HzAw7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fvtlpuRZ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 972C3606A32F
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:06:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 972C3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nx3HzAw7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fvtlpuRZ
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJRAjL106847
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:06:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kd3q4jKq1+Cksz8IIL4ifS5RfIKoG+sNyQ22kdzG6ok=; b=nx3HzAw7eHxo4yl1
	PSRjbetpiiNT3y4DGQ2uiz1zDYNrrX2k7D/UssYc7OheY8ZH/m4XomanBrfyNJs0
	UyRAS2+m9mOXGqJGJdAHWm9ORG83o+HhfYGObereVHT7ONfbQ6eo5qD1L6AdmRZI
	3h4qCdNyre8UzH8/99ZuSVJ+sWQj14PC/SCV+Ma73xFA93gnZ++cdj2XzEGriLbI
	WFH5ZRgzh5sgNXcDjypxhTDIBRAi9CcRvGdj3Mhk617BeTg42VM84DSehAwqnHVQ
	0v9yUglyjHee3R9uxhWF1rTXvJqkWZ0fDXplP9hWEdUtvc4S0Ukjc11vC6If49r7
	Pko7AA==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn2ryjuq0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:06:32 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-9a18605734cso388995241.3
        for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 15:06:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635192; x=1798239992; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kd3q4jKq1+Cksz8IIL4ifS5RfIKoG+sNyQ22kdzG6ok=;
        b=fvtlpuRZBNXBNROPdBBqH9QmdNvT+92oBLVtnsRBK53wSJ/zmtahR89gupmfee0ndT
         1BFoLuJWPw5drR+6H3C2XjK1XC4g1/94SqfklynX6SThQ/93B34wx340f+Fl4VPFtupm
         eqDQwScQNLjWPtm+eP0oTE8pilpXUE0HdPzdI8Gs4ENhc8GAd0/IgtRutjDw32gYXaEY
         bbBYQtRWcBNxt6XZLJa23ec+G+XBiLTfQGOUL30DLaj/SvGFQg11urJQWdQUAaNCfGvf
         mGi1LiU0WNhL4g1uSbJIptcapNOpEara9rNoXdQ02CDhtqpukH67Gjwe1FVpBgJ+staG
         ik/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635192; x=1798239992;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kd3q4jKq1+Cksz8IIL4ifS5RfIKoG+sNyQ22kdzG6ok=;
        b=L7rhMijkrGJnpWINcrISzL8cI1bBC7T1EcZj+dk2Je+6sDESwzdHTOWXAaAGU7E1KP
         6IVZ+R7zBOqW5r3wPSAjo5JZ1TGpHYoRn8S5O6r4MdB45vY7u4u+xFxxMjB+K6La8tVt
         Q4Rg3aPoZpn8kOkNQEUwrjI9TOMZ9Ei1nPtU4iwokvEn3LwJZcF1AUU4YG4OUqYo8CKx
         SKNsXAEqGZUjx33HmOsOwiQEgg0U/lIF/AbiR7rmYe+LUrkWPNLK3Bk6j6ShJMErMavd
         l6DqDCveR8BfMKiNBpx3uoVCiMZP1SrPlxvHEmrCKBRJfmF2IVnULtgA905LhtY0uDZP
         9w7g==
X-Forwarded-Encrypted: i=1; AL+hErFDusLDvvQ2OVdePM6TxntKqP89Vl32A6xP5nObpt8SZJbtqcJBB8kQT4p0sb8VCtcrCy8=@lists.linux.dev
X-Gm-Message-State: AB4q+uHnncL3wqa1wjcGHleVVpsVCXJqtASXAvepj1TyGGqSzvSiGyBx
	9Dq5ZZ4ejvzd5ZuoD87zchxcDPDi8R8s8s6JwG83JIOm3zJLZv96yK0WOMaNFtkqR4udtc3OcaI
	WTGo0cqQHLau0SuRjsl25iwoQZi+Bg3qhKBq6SeUKiPdzw5DPPgO2GiQ=
X-Gm-Gg: AZFdTZdpwLOHj8vDuIJiQ9wH+is9gM+oudANOHHzKA19/W1V8AZv3xH5w4UacQfF/ii
	7QYE0xgB3P+bLL+K1D3YfJlsKD+X6s1LlS1YUML9XTGTWLoZUfC2Pz+UgUOasIC2gVyuAlhnXF0
	Ru4OjYA7D1ak6Ov/Q/qyoD/mW+55cmEoQRGjBQUxSj/7eoGpchmcMQlUCT0NBWRsG9Ll4nZX49o
	UJ4jQaDpfIj2lzRe0S80JOsqq1MxbF9xBHbAnBb1NXw39IJBPZqJSdkr6RO50fUwbVcb6dGEG0C
	QVlCvYzzpIQAMiyRZgpgJcEzgWlVz0A3r2ZjMzyNv/OPCrCQRDKc/JRhaLQHfjEYHdFuuHXiIO9
	ffbQt2ugex3TGO7VSH7kLM5nDZ/Po7Y4t/CFVLzgVwZGxdvLiVbAm1Er9oRIJIJkYqx0VHjgN8S
	nBbBCHSdVYUP8zDI9+bi5VUXpTrk7YSl7xgFPlHn/ZOudKtXR3r+seVVurp/0sGeWePfAN6kUA
X-Received: by 2002:a05:6102:390d:b0:7db:32a8:63cd with SMTP id ada2fe7eead31-7dd908bd443mr57946137.22.1797635191783;
        Fri, 18 Dec 2026 15:06:31 -0800 (PST)
X-Received: by 2002:a05:6102:390d:b0:7db:32a8:63cd with SMTP id ada2fe7eead31-7dd908bd443mr57925137.22.1797635191320;
        Fri, 18 Dec 2026 15:06:31 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.06.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:06:29 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:04:56 +0200
Subject: [PATCH v16 12/70] dt-bindings: clock: qcom,msm8996-cbf: describe
 the CPR power domain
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
Message-Id: <20261219-cpr3-gfx-v16-12-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1206;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=noFFIJ9QEE8FGik5e+wKffVelwJJRqsXdZFz4EQLsSk=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwj3T00csQDrgUg/tzHMo9Vx79sfqFseuz9m
 fl34/DUKkyJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8IwAKCRCLPIo+Aiko
 1df4CACeEJmLg6aZ3x7WD3GFj9Tbwr7f+jfhQL7mpG45vL36O51tgRkL7XU3JPrg0z8IGcypz+W
 q83lwzHJkWSGKgTS/+UrdT5p7sYWJYDS/DGx7k5ZyEXjXiMymMMTdyalkLAC5cqx+LxIvukmz/U
 P6Pc9KE8uKwcRr+CSg7yJ0fIX60NWpQ3mTwQxPaeAt5DSsfkW19xyzmqXj/TFxGo1zKZTsLbaDP
 JyA3WVSNK8Qi8Ew67m8Iu2bWONCCPAo1++glOkD0tNv9MTVKFPCuGXZ3xw2nHYs/WsnWdMt7EpO
 aUNkJZS/njhk+hvswrAItmaO9XBPgJd1SsLE7CS9oYcPZJNe
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: Ed7ws982E2NYVIUShte-tDiKsooxxBzg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX+9Jmsyi6u2JX
 YTcwWtN5/mc+4y/IJpE5+pkSWzGGxUa6AoHZ+MvRt7eJi2X+fjW38Q9nszv8D1q2GA1ssh20l49
 Yivwo6IMaB+MvjmYfT4HL8S0Hi0SEwXth0fCoySMB5oUDpPPdaYnMtH8WT3Tj4v3YFOLr3vgqNP
 vnUQLRjbM0iQV23AgEOkmz+L7jxj0HikK3joDT0GQD8KuOKziSPDsVM9U9IGQ0tJ4bw0afZvord
 G5hf7uVwX7CSGuTS+GbLT5R9It/5Vk//8ee8iu+vk2krd/UTmbVzmUU5tn/PydzrxLng4bBYbwW
 NncIK9Na+TpnlCsr9pS90Hpnoq+GjP+tID7p/1h4a77B8x7RRAMTAMwKK6Deum+F3Mfdb8+8ROm
 KAzsTsWMlFO1axrs4ShusLcSa7Fn70TvBrCiQXQ19NVISWAdNeH0ykqAPeml6B/jaYvtsjvFduV
 p7F9Q+Oi13JvgwUGeMQ==
X-Proofpoint-ORIG-GUID: Ed7ws982E2NYVIUShte-tDiKsooxxBzg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXxLHxBLCn7sJj
 IFBJjKqbLRiSjR3t/Kg+X/Ke+tefIverBukqKnnldP8b0N5nI6IYAB6Se1j9JH0F/25DTIVGLMo
 C4DSPNNzHgk1tJCqqmXnan77zEfZITU=
X-Authority-Analysis: v=2.4 cv=B+EsQ+tM c=1 sm=1 tr=0 ts=6b25bc78 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=3c_CfuSFmBJ1uGK0ELwA:9 a=QEXdDO2ut3YA:10 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0 impostorscore=0
 spamscore=0 clxscore=1015 priorityscore=1501 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

The CPU bus fabric runs from the CPU rail, whose level the CPU CPR sets
for the fabric rate.

Allow the CBF to reference its CPR domain, an OPP table mapping the
fabric rates to CPR levels, and the speed bin fuse selecting which of
those rates the part supports.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../devicetree/bindings/clock/qcom,msm8996-cbf.yaml         | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,msm8996-cbf.yaml b/Documentation/devicetree/bindings/clock/qcom,msm8996-cbf.yaml
index 0dfbd8c4d465..09db7bed59c1 100644
--- a/Documentation/devicetree/bindings/clock/qcom,msm8996-cbf.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,msm8996-cbf.yaml
@@ -33,6 +33,19 @@ properties:
   '#interconnect-cells':
     const: 1
 
+  operating-points-v2: true
+
+  opp-table:
+    type: object
+
+  power-domains:
+    maxItems: 1
+    description: CPR domain scaling the CPU rail with the fabric rate
+
+  nvmem-cells:
+    maxItems: 1
+    description: Speed bin fuse selecting the fabric rates of the part
+
 required:
   - compatible
   - reg

-- 
2.47.3

