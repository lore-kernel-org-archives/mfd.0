Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635280;
	b=CgwZ5VmS0sRKfnfBcSvuXQUAeX7le92bCfgB2gXsl+kLjESTphQZvzSprCdAJ+ww4uul
	 +ak27949z7als9d1xv45S+HZ7kJDvNVZxh28Bc500Zq+a++miWguHoAfEF6dA1fGaSScK
	 Z0qk0ntchXO9ZB82QdnVHB4FdnfOveH0i1ew8SiZ6cvVSZ31IyDEu6MWHjbp970ljD9HP
	 bn6xs/UabfarO+flHKG3br4ko2XaMGm+sp3YbkHtFC8uh4aYb9KNKou3qPZKKnElqhge8
	 Oirz83L2OXXFna+IeenFn4LRjRWwXqrb5Bk3B1kULN5WHT63YaMnUSrareMNP59jgXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635280;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=L79xMsoENkjuA7hFRqJpKkhIFq2AnIlF3Z5rgPFPQ0o=;
	b=36UJOVYAOCJHpWN51KOtlp54iWX9LGdWz15dvPFftgnlnszdFyUbERXwVWf1tcg1rygE
	 ko2uQPgh2/CnrGB4RCAQ13UAMustBj3bsWX+V0I/FzkKgNsG+lNEGpR9xrZI+icuCgNZ8
	 EjpbwHtH3K9U5aFvylzyn9AaTFJVS7g6UMOunT1sk+YcJYRe4oKZwyN7jm7D1jzMoyUM6
	 R9jTJMW5Ljy7pENiq4zFh92oraxp7oafeBu266iA0X065USweNbEZGgRJeVjXbokyeouF
	 SVXP/C2Phznoylu7fClR21LKasIIvlb1dOPQNy2QDNxcTLSrNU0WqdhZTUZZwHe6RVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cB05A3m1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gE6Fidhg;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC81A60A6F50
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:07:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC81A60A6F50
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cB05A3m1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gE6Fidhg
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQYqF1239211
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:07:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	L79xMsoENkjuA7hFRqJpKkhIFq2AnIlF3Z5rgPFPQ0o=; b=cB05A3m1dYlTWbon
	rIR/Y0Sb+/pMbZ4F4A7AiCtpOtH++QXV86YB+rOVl8C+xRLwmvY7DVQGCUvNs77g
	o8fEOCv3X1v+rumlE5754U98ZgS/ag5JAcVSUBTDv2hjHSi0kwAyQbnhwNr9rK07
	TX42uWQxAnImivec+oWeS1SX0xtUQoi66jctVj+QWdqUGetryq8uuWHxuzXoXSPz
	WlqDnj+pNrrhBGyaVGyGbEfRUoP9Bll7/u84WQRojujOcAMB5IQnu+GMjf75/AFo
	sHUcx3jiN4lUKaNijLY9a/U/aLOo/nmI+xJR6ELtph0lGmIAGZp5sUybaC/o5K1U
	tshm9g==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn50e2646-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 23:07:58 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921df40991cso27379506d6.3
        for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 15:07:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635278; x=1798240078; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L79xMsoENkjuA7hFRqJpKkhIFq2AnIlF3Z5rgPFPQ0o=;
        b=gE6FidhggEYzE/Nsjf9t9ozUoJ57DUwIaM41Z6z0HNb31KX3su3sVcm9MfxPDS94Bi
         4cWqHED9d/Sy0Kg+xJ316sX6IQrTv2UTUcyCGNYy63HYnxMRIbYAOlQXTbM+FSdp+rWX
         JtHJKJXwD15m0LvlGOWnswMQVapHW/j60Vvbbb6bd1d+Dw5rZ+Xb11Wy5gl7VXgvHjgB
         xDRkd1g7SSpne0DW1UFqFxKyU+273alSZa3YHUqoJJuTwo+aAz3ODAQFTsSowtWwwGej
         WbxGuM05qo5+lvMJHSJHtHaiZsKDWyciwjp5W/qo0gKD3Hus+8iA+M1D8kRpRQbVn1uv
         XHrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635278; x=1798240078;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L79xMsoENkjuA7hFRqJpKkhIFq2AnIlF3Z5rgPFPQ0o=;
        b=tD/Er9bNKrpiO9plMXTELKiwnc2/ViM8K6aFVKseBQmG7IlueUa3XDboNvEuKSnlXf
         6mGyd34NCNl7EJ6G6O78mNOuImgB3NtP2jfn/1/pjN7sX+zoO0+bxAQE6Cimgu7eAFNe
         HSDKQ7jlziwWaW7oLhpf/U6Grio6NcUsuhqoTjg8OXbf3hLaI0HXkRHm+TP449f2gxLH
         weGNnggtIPtFEo5IBnihxZLaW4+VpgMwaGVpn/qiwvAGF+Vq/lrnSi02pfUb7BglD+07
         +n7aVF6Jq64ZSofq/9EWD310oqbqrgJgGfcuLVgUtsw+tlluD7JOFehikTru+TjuCEUH
         ajZQ==
X-Forwarded-Encrypted: i=1; AL+hErFQaqFTxsuhPywDXy3UA/2DlNb2FMiVBVXNKSj4rMrNI/awTloo3OQt2xdDxiMs9RDoo54=@lists.linux.dev
X-Gm-Message-State: AB4q+uFYcPEnvF9GX9rj7j/Pb5zSRsGWyhk0nL7+gQCKzVKzv1WwkWta
	AsV9D5WWnskYCIVTWkrwfLOU9oCX4T2NyU0+pduJN/6ARCwnVpVKqn7KFDXrWPFHqX/jQh5DYqz
	wPPovssTI8zZ6eFzxq7KYI4uKdRv4druuZj0IPDmmBOgc2f3yz4Rjmo0=
X-Gm-Gg: AZFdTZdxg/5EP6aEIymUBGLCYNsWzcmDS/VuXJTtGPtMUoBI7cGQfTScMjapHxpeHja
	tLwWxxCncHdN8DKl3Kmr3reu9n0OwfwtQaafPOBJwiu20a6Yac6N5D/vz0BRd6inwh1K4rIDwvg
	017SqzdEVcoS2jGJk0GZeHR63rdWRkFBNwVyPirgD9D1mu+zuTHxl6TCxr/XwjBgHAZFrNK+0qE
	sM9OZi9VbkSitj0xd4ZQXr4hnKwZiRbLq0vbFy4o5Zp94CO01bOT5Sj+WmhMBIYbqdud8+lb5bk
	0DBsE2TQuXr3yXlKkRdO3Nj4wG3cWkHpCqzT+5fil80nxU7Rrmizn7xrx0nVzDwpmEdYbN4P+Ha
	TKP2qLKJAgwSN9TsutOMT5I649VOaZ+TPXnOZMmCTtM1kL6Q90RuYBOf/gCK1ItkHd+uun/wLgZ
	XUaVTzXNMXTJWAjQda0KYGEiXiWlqit2pqir4yoLrhkuOvADbEJt17fMb+OpkydKwnzCeFBTeb
X-Received: by 2002:a05:620a:45aa:b0:94d:91ed:eefc with SMTP id af79cd13be357-951dd1d1d88mr12424185a.42.1797635277679;
        Fri, 18 Dec 2026 15:07:57 -0800 (PST)
X-Received: by 2002:a05:620a:45aa:b0:94d:91ed:eefc with SMTP id af79cd13be357-951dd1d1d88mr12418685a.42.1797635277152;
        Fri, 18 Dec 2026 15:07:57 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.07.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:07:55 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:29 +0200
Subject: [PATCH v16 45/70] pmdomain: qcom: cpr3-cpu: compensate for silicon
 aging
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
Message-Id: <20261219-cpr3-gfx-v16-45-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=12991;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=HPTqDakKXdDcQopGn1jaJTtckcB4f8Dp/wFjZiVYkCk=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbw323LfQwHfMY3Lkt6R4LOLfio/h6NbQst/j
 G/JJosTOjiJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8NwAKCRCLPIo+Aiko
 1dw5B/97uCZq008PnKOvRcKlRGmLg7D69xMfZupw8DEldRPZLZy9WD7KLPDvbXkkqKuSmWdpjMe
 x0rO3yzsr5L9TTGgkf5J06EvyVJ45b74jFl8EVfg0kDL/vhI1gsoJ2Hgrlu+GSl81TJ7vzxGZDD
 DJIrSemd24HSH0aDO6/Ottoljt8g3RPkM+UebFIJsk+z19Tkv4haqPIMsecrF8m9hudWP1vmKTB
 ZkArWE6FW+kXCFr+s5FVu0z/5XYVsnIqKlCIanhwthRUle/2d6roeG6Nq+OBePyjhB4EAh0yOCj
 3SU7dgWikY8XRYgN4/r9GCaLZM3x38WdB1YQ/PO+JSlH/2qK
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=DbaCOftW c=1 sm=1 tr=0 ts=6b25bccf cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=eZEBTJroMvcq-wpACz4A:9 a=QEXdDO2ut3YA:10 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-GUID: 921Fnxphw6GYkGb6vnSqwy1XwtAdwTwH
X-Proofpoint-ORIG-GUID: 921Fnxphw6GYkGb6vnSqwy1XwtAdwTwH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXzWv/p8Ejw1Jp
 FpcQpAD7e+6Hgpr/Znw9E9UiJ/HwBHlbWJHUNlAGoNh2VSp6ZPUIyfAzGs2YAoTVLgQp7SX7VwB
 gW3DPdaKeqMxeh5pi+8A9GdQ5+3qBaxdKNA/5d4lkF+ttJwfbcgxV+nQ4RzuW2KyLdfrYX+Y8l2
 YkfSd22NFiXt8Xh2LQH1/rXGeZYzXZHVKjexsdRDeEUxS+7WrKHeqZEs7AwHvTRTW8V69qUOZdt
 JWrh0uqYlntU7d4FDWB6iFi7npDUmZNB+ZIly9UXBqHua6Pv1B/39bwzsskyPCkh47LvXvGNyWh
 xKWbeyeAAbkQikZN3I372ELxW3fElcakqrhKJvDVFndb0sEc8ywGxxBtKypTPH9G81pZ3iiR4+Z
 eMNow4l8mpv3i0zluv8JswnHxgM/17v0WtYJRESgHUbNBJyN13Hd4Z79HKHLWtXUBYCrq0HY/8R
 nWid+jsjOvA+YmZHV8g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX+rUPkknsPy7C
 aBTUK7hm/ljQkntdGrpF+ujsqve68otbwSG/R+SLbXeSG67IZeBIpOMi0VPmaCtt9xqDmbXWlaQ
 JSnSXLbuGz3PrlvJzBqOhqrUxFRNZz4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 phishscore=0 bulkscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 lowpriorityscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180092

The CPU CPR targets the quotients fused at the factory, so as the part
ages the closed loop settles closer to the edge than the vendor driver
lets it.

Measure the aging sensor once, like the vendor driver: as soon as every
domain has voted for a corner up to its NOM fmax one and no ceiling is
above the 905 mV aging reference, move the rail there and compare the
sensor with its fused initial difference. The difference, capped at
15 mV, raises the target quotients of every corner, and on MSM8996Pro the
open-loop voltages, floors and ceilings too. Until the measurement is
done, or if it fails, the corners carry the largest margin. MSM8996 only
compensates from fusing revision 3 on.

The rail is forced to PWM for the measurement, as the vendor driver
does. In AUTO the FTS2 drops to PFM and the ripple swamps the reading:
on a db820c it ranged from -6 to +26 in AUTO and from 7 to 10 in PWM.
If the mode cannot be changed, the full margin is kept.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr3-cpu.c | 249 ++++++++++++++++++++++++++++++++++++---
 1 file changed, 232 insertions(+), 17 deletions(-)

diff --git a/drivers/pmdomain/qcom/cpr3-cpu.c b/drivers/pmdomain/qcom/cpr3-cpu.c
index f27b66e925e4..b6271b8e2e51 100644
--- a/drivers/pmdomain/qcom/cpr3-cpu.c
+++ b/drivers/pmdomain/qcom/cpr3-cpu.c
@@ -57,6 +57,7 @@
 #define CPR3_CPU_NUM_FUSE_REVS			8
 #define CPR3_CPU_NUM_SPEED_BINS			4
 #define CPR3_CPU_MAX_OFFSET_SEGMENTS		3
+#define CPR3_CPU_AGING_TRIES			5
 
 #define CPR3_CPU_LIMITATION_UNSUPPORTED		2
 #define CPR3_CPU_LIMITATION_NO_CPR		3
@@ -163,6 +164,28 @@ struct cpr3_cpu_ldo_desc {
 	int max_uV;
 };
 
+/**
+ * struct cpr3_cpu_aging_desc - silicon aging compensation parameters
+ * @sensor:      aging sensor parameters
+ * @min_rev:     lowest fusing revision compensating aging
+ * @ref_uV:      rail voltage of the aging measurement
+ * @max_uV:      largest aging margin, 0 for no aging compensation
+ * @ro_scale:    aging sensor RO scaling factor in quotient per V
+ * @diff_step:   quotient per step of the fused initial aging difference
+ * @diff_width:  bit-width of the fused initial aging difference
+ * @oloop:       the aging margin also raises the open-loop voltages
+ */
+struct cpr3_cpu_aging_desc {
+	struct cpr3_aging_desc sensor;
+	u32 min_rev;
+	int ref_uV;
+	int max_uV;
+	int ro_scale;
+	int diff_step;
+	int diff_width;
+	bool oloop;
+};
+
 /**
  * struct cpr3_cpu_desc - CPR controller description
  * @min_soc_version:    lowest SoC version the parameters apply to, 0 for any
@@ -199,6 +222,7 @@ struct cpr3_cpu_ldo_desc {
  * @voltage_offset_min_rev: lowest fusing revision with voltage offsets
  * @voltage_offset_step: voltage in uV per step of the fused voltage offsets
  * @voltage_offset_width: bit-width of the fused voltage offsets
+ * @aging:              silicon aging compensation parameters
  * @ldo:                CPU cluster LDO parameters
  */
 struct cpr3_cpu_desc {
@@ -233,6 +257,7 @@ struct cpr3_cpu_desc {
 	u32 voltage_offset_min_rev;
 	int voltage_offset_step;
 	int voltage_offset_width;
+	struct cpr3_cpu_aging_desc aging;
 	struct cpr3_cpu_ldo_desc ldo;
 };
 
@@ -267,6 +292,7 @@ struct cpr3_cpu_domain {
 	int *oloop_vadj;
 	int *cloop_vadj;
 	struct cpr3_cpu_corner *corner;
+	int fmax[CPR3_CPU_NUM_FUSE_CORNERS];
 	bool voted;
 
 	struct cpumask cpus;
@@ -296,6 +322,9 @@ struct cpr3_cpu_drv {
 	u32 limitation;
 	u32 partial_binning;
 	int voltage_offset_uV[CPR3_CPU_NUM_FUSE_CORNERS];
+	bool aging_pending;
+	int aging_uV;
+	int aging_init_diff;
 
 	struct cpr3_cpu_thread *threads;
 	struct cpr3_cpu_domain *domains;
@@ -640,6 +669,88 @@ static void cpr3_cpu_program_quots(struct cpr3_cpu_drv *drv)
 	}
 }
 
+static int cpr3_cpu_corner_init(struct cpr3_cpu_domain *dom);
+static int cpr3_cpu_corner_compute(struct cpr3_cpu_domain *dom);
+
+/*
+ * The aging sensor is measured once, at the aging reference voltage, when no
+ * domain needs more: every domain has voted for a corner up to its NOM fmax
+ * one and no ceiling is above the reference.
+ */
+static bool cpr3_cpu_aging_ready(struct cpr3_cpu_drv *drv)
+{
+	unsigned int i;
+
+	if (!drv->aging_pending || !cpr3_cpu_all_voted(drv))
+		return false;
+
+	for (i = 0; i < drv->desc->num_domains; i++) {
+		struct cpr3_cpu_domain *dom = &drv->domains[i];
+
+		if (!dom->corner ||
+		    dom->corner - dom->corners > dom->fmax[CPR3_CPU_FC_NOM] ||
+		    dom->corner->ceiling_uV > drv->desc->aging.ref_uV)
+			return false;
+	}
+
+	return true;
+}
+
+static void cpr3_cpu_aging(struct cpr3_cpu_drv *drv)
+{
+	const struct cpr3_cpu_aging_desc *aging = &drv->desc->aging;
+	unsigned int sensor = aging->sensor.sensor, i, tries, mode;
+	int diff, ret;
+
+	if (cpr_read(drv, CPR3_REG_SENSOR_MASK_READ(sensor / 32)) &
+	    BIT(sensor % 32))
+		return;
+
+	ret = regulator_get_mode(drv->vdd);
+	mode = ret;
+	if (ret > 0)
+		ret = regulator_set_mode(drv->vdd, REGULATOR_MODE_NORMAL);
+	if (ret) {
+		dev_warn(drv->dev, "cannot force PWM, keeping the full aging margin: %d\n",
+			 ret);
+		drv->aging_pending = false;
+		return;
+	}
+
+	ret = cpr3_cpu_scale_vdd(drv, aging->ref_uV);
+	if (ret) {
+		regulator_set_mode(drv->vdd, mode);
+		return;
+	}
+
+	for (tries = 0; tries < CPR3_CPU_AGING_TRIES; tries++) {
+		ret = cpr3_loop_measure_aging(&drv->loop, &aging->sensor, &diff);
+		if (!ret || ret == -EAGAIN)
+			break;
+	}
+
+	regulator_set_mode(drv->vdd, mode);
+
+	if (ret == -EAGAIN)
+		return;
+
+	drv->aging_pending = false;
+	if (ret) {
+		dev_err(drv->dev, "aging measurement failed: %d\n", ret);
+		return;
+	}
+
+	drv->aging_uV = max_t(s64, div_s64((s64)(diff - drv->aging_init_diff) *
+					   1000000, aging->ro_scale), 0);
+	dev_info(drv->dev, "aging quotient difference %d (fused %d), margin %d uV\n",
+		 diff, drv->aging_init_diff,
+		 min(drv->aging_uV, aging->max_uV));
+
+	for (i = 0; i < drv->desc->num_domains; i++)
+		if (drv->domains[i].num_corners)
+			cpr3_cpu_corner_compute(&drv->domains[i]);
+}
+
 /*
  * Aggregate the corners of all the voting domains on the shared rail: the
  * highest floor, ceiling and settled voltage win. Until each domain has
@@ -656,6 +767,9 @@ static int cpr3_cpu_update(struct cpr3_cpu_drv *drv)
 	if (drv->cloop)
 		cpr3_loop_enable(&drv->loop, false);
 
+	if (drv->cloop && cpr3_cpu_aging_ready(drv))
+		cpr3_cpu_aging(drv);
+
 	for (i = 0; i < desc->num_domains; i++) {
 		struct cpr3_cpu_corner *corner = drv->domains[i].corner;
 
@@ -700,8 +814,6 @@ static int cpr3_cpu_update(struct cpr3_cpu_drv *drv)
 	return 0;
 }
 
-static int cpr3_cpu_corner_init(struct cpr3_cpu_domain *dom);
-
 static int cpr3_cpu_set_performance_state(struct generic_pm_domain *pd,
 					  unsigned int state)
 {
@@ -992,7 +1104,6 @@ static int cpr3_cpu_corner_init(struct cpr3_cpu_domain *dom)
 	const struct cpr3_cpu_domain_desc *ddesc = dom->desc;
 	const struct cpr3_cpu_fmax_map *map;
 	unsigned int bin = drv->speed_bin;
-	int *oloop_vadj = dom->oloop_vadj, *cloop_vadj = dom->cloop_vadj;
 	int fmax[CPR3_CPU_NUM_FUSE_CORNERS];
 	unsigned int i, fc, n;
 	struct dev_pm_opp *opp;
@@ -1014,11 +1125,10 @@ static int cpr3_cpu_corner_init(struct cpr3_cpu_domain *dom)
 		return -EINVAL;
 	}
 
-	memset(oloop_vadj, 0, n * sizeof(*oloop_vadj));
-	memset(cloop_vadj, 0, n * sizeof(*cloop_vadj));
-
-	for (fc = 0; fc < CPR3_CPU_NUM_FUSE_CORNERS; fc++)
-		fmax[fc] = map->fmax[fc] - 1;
+	for (fc = 0; fc < CPR3_CPU_NUM_FUSE_CORNERS; fc++) {
+		dom->fmax[fc] = map->fmax[fc] - 1;
+		fmax[fc] = dom->fmax[fc];
+	}
 
 	for (i = 0, fc = 0; i < n; i++) {
 		u64 freq;
@@ -1051,10 +1161,54 @@ static int cpr3_cpu_corner_init(struct cpr3_cpu_domain *dom)
 
 		dom->corners[i].freq = freq;
 		dom->corners[i].fuse_corner = fc;
-		if (i < ddesc->num_vadj) {
-			oloop_vadj[i] = ddesc->vadj[i];
-			cloop_vadj[i] = ddesc->vadj[i];
-		}
+	}
+
+	dom->num_corners = n;
+
+	return cpr3_cpu_corner_compute(dom);
+}
+
+static void cpr3_cpu_corner_aging(struct cpr3_cpu_domain *dom)
+{
+	struct cpr3_cpu_drv *drv = dom->drv;
+	const struct cpr3_cpu_desc *desc = drv->desc;
+	const struct cpr3_cpu_aging_desc *aging = &desc->aging;
+	int margin = min(drv->aging_uV, aging->max_uV), oloop = 0;
+	unsigned int i;
+
+	if (margin <= 0)
+		return;
+
+	if (aging->oloop)
+		oloop = roundup(margin, desc->vreg_step);
+
+	for (i = 0; i < dom->num_corners; i++) {
+		struct cpr3_cpu_corner *c = &dom->corners[i];
+		unsigned int fc = c->fuse_corner;
+
+		c->quot += cpr_quot_adjustment(desc->ro_scale[fc][c->ro], margin);
+		if (!oloop)
+			continue;
+
+		c->ceiling_uV = min(c->ceiling_uV + oloop, desc->ceiling_uV[fc]);
+		c->floor_uV = min(c->floor_uV + oloop, c->ceiling_uV);
+		c->open_uV = min(c->open_uV + oloop, c->ceiling_uV);
+	}
+}
+
+static int cpr3_cpu_corner_compute(struct cpr3_cpu_domain *dom)
+{
+	struct cpr3_cpu_drv *drv = dom->drv;
+	const struct cpr3_cpu_domain_desc *ddesc = dom->desc;
+	unsigned int i, n = dom->num_corners, bin = drv->speed_bin;
+	int *oloop_vadj = dom->oloop_vadj, *cloop_vadj = dom->cloop_vadj;
+
+	memset(oloop_vadj, 0, n * sizeof(*oloop_vadj));
+	memset(cloop_vadj, 0, n * sizeof(*cloop_vadj));
+
+	for (i = 0; i < n && i < ddesc->num_vadj; i++) {
+		oloop_vadj[i] = ddesc->vadj[i];
+		cloop_vadj[i] = ddesc->vadj[i];
 	}
 
 	for (i = 0; i < ddesc->num_bin_vadj; i++) {
@@ -1066,11 +1220,10 @@ static int cpr3_cpu_corner_init(struct cpr3_cpu_domain *dom)
 		}
 	}
 
-	dom->num_corners = n;
-
-	cpr3_cpu_corner_voltages(dom, fmax, oloop_vadj);
-	cpr3_cpu_corner_quots(dom, fmax, cloop_vadj);
-	cpr3_cpu_partial_binning(dom, fmax);
+	cpr3_cpu_corner_voltages(dom, dom->fmax, oloop_vadj);
+	cpr3_cpu_corner_quots(dom, dom->fmax, cloop_vadj);
+	cpr3_cpu_partial_binning(dom, dom->fmax);
+	cpr3_cpu_corner_aging(dom);
 
 	for (i = 0; i < dom->num_corners; i++) {
 		struct cpr3_cpu_corner *c = &dom->corners[i];
@@ -1470,6 +1623,33 @@ static int cpr3_cpu_read_voltage_offsets(struct cpr3_cpu_drv *drv)
 	return 0;
 }
 
+/*
+ * Until the aging sensor is measured, the corners carry the largest aging
+ * margin.
+ */
+static int cpr3_cpu_aging_init(struct cpr3_cpu_drv *drv)
+{
+	const struct cpr3_cpu_aging_desc *aging = &drv->desc->aging;
+	u32 val;
+	int ret;
+
+	if (!aging->max_uV || drv->fusing_rev < aging->min_rev ||
+	    drv->limitation == CPR3_CPU_LIMITATION_NO_CPR)
+		return 0;
+
+	ret = nvmem_cell_read_variable_le_u32(drv->dev, "cpr_aging_quot_diff",
+					      &val);
+	if (ret)
+		return ret;
+
+	drv->aging_init_diff = cpr_fused_uV(val, aging->diff_width,
+					    aging->diff_step, 0);
+	drv->aging_uV = aging->max_uV;
+	drv->aging_pending = true;
+
+	return 0;
+}
+
 static int cpr3_cpu_read_hw_state(struct cpr3_cpu_drv *drv)
 {
 	const struct cpr3_cpu_desc *desc = drv->desc;
@@ -1543,6 +1723,11 @@ static int cpr3_cpu_debug_state_show(struct seq_file *s, void *unused)
 	seq_printf(s, "speed bin %u, fusing rev %u, limitation %u, partial binning %u\n",
 		   drv->speed_bin, drv->fusing_rev, drv->limitation,
 		   drv->partial_binning);
+	if (drv->desc->aging.max_uV)
+		seq_printf(s, "aging margin %d uV%s, fused difference %d\n",
+			   min(drv->aging_uV, drv->desc->aging.max_uV),
+			   drv->aging_pending ? " (not measured)" : "",
+			   drv->aging_init_diff);
 	if (drv->desc->voltage_offset_bits)
 		seq_printf(s, "voltage offsets %d %d %d %d %d uV\n",
 			   drv->voltage_offset_uV[0], drv->voltage_offset_uV[1],
@@ -1755,6 +1940,10 @@ static int cpr3_cpu_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
+	ret = cpr3_cpu_aging_init(drv);
+	if (ret)
+		return ret;
+
 	ret = cpr3_cpu_read_hw_state(drv);
 	if (ret)
 		return ret;
@@ -2063,6 +2252,19 @@ static const struct cpr3_cpu_desc msm8996_cpu_desc = {
 	.mem_acc_mask = GENMASK(4, 0),
 	.mem_acc_low = BIT(4) | (2 << 2) | 2,
 	.tz_clk_ctrl = true,
+	.aging = {
+		.sensor = {
+			.sensor = 11,
+			.bypass_mask = { GENMASK(7, 0) & ~BIT(3) },
+			.gcnt_scale = 1500,
+		},
+		.min_rev = 3,
+		.ref_uV = 905000,
+		.max_uV = 15000,
+		.ro_scale = 3200,
+		.diff_step = 2,
+		.diff_width = 6,
+	},
 	.ldo = {
 		.max_headroom_uV = 470000,
 		.min_uV = 545000,
@@ -2281,6 +2483,19 @@ static const struct cpr3_cpu_desc msm8996pro_cpu_desc = {
 	.voltage_offset_min_rev = 1,
 	.voltage_offset_step = 10000,
 	.voltage_offset_width = 4,
+	.aging = {
+		.sensor = {
+			.sensor = 11,
+			.bypass_mask = { GENMASK(7, 0) & ~BIT(3) },
+			.gcnt_scale = 1500,
+		},
+		.ref_uV = 905000,
+		.max_uV = 15000,
+		.ro_scale = 3200,
+		.diff_step = 2,
+		.diff_width = 6,
+		.oloop = true,
+	},
 	.ldo = {
 		.max_headroom_uV = 470000,
 		.min_uV = 545000,

-- 
2.47.3

