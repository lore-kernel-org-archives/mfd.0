Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363469;
	b=U/0p/L3uDm0ZX0B4b3YQqn2BztzEnXzEGVZQ0O0zOUS4omXWSqk4jBkNfumSFXnOq9LM
	 JnohJZCoFpkzaMVF6UlRoLukzukKbGZlmg7wmWH7CDBeah8ClQBFXbjgYIXTFXX3YrPSy
	 l+NPp+AOp3mnn3yraLRpH22etzJMz5IzL9zJ0QDIJdLYff2cXqVnrfQUfRCe0KoQuJeUr
	 rCx6KLuZ4Fv99gbO/WEuG5sbiaFKE9mA1lpvhEGd/6lhcQIynRCjdHvpCeb/j5JkRV6No
	 hzltSOpRG6hUh+jzFKkvDfeOsGjJl8Z9TG8cpsM3MnU+o1Trx/8/L2AkBqI80ZEIAbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363469;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JmoLdnDTGPMiuV7ApfFGBrW90ra/dy0u++XQZSCrlrM=;
	b=VNmPZVYSp6lyvXMrO2vy7VGqfS5Uw5kSiBEwCHhLHPeP6mkHXZK4mxZ6VsdOVzon/rn4
	 v1p7F5hlysWfxxGzp0YZhY6m1IAIx7BKb1fLzZ3vHB1ALxNlmCfc7M3ZCkz/dt6SY3Zyq
	 LznbR0sE4Q5J2fwfQwvl6mhSganPhpr6pC5zLZawMOblNfyd9ar434uZozmMx+m5fx/4U
	 7U+m3b7AsuMnRAQfL3q02ipREQfhzZRzzSJyl7eYCS6+ziQ0Iw0yo9EIZMXQbJiL+SShy
	 4AV+5lRh1+MoETuYCIS6k1k3fxj2YgEiBLw/699dcv/gYeYflzLeXIOKr6XvHgM4eMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EQLdLkCI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="jmdGKYC/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5118606A32F
	for <mfd@lists.linux.dev>; Fri,  4 Dec 2026 05:51:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5118606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EQLdLkCI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jmdGKYC/
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45GHP8053047
	for <mfd@lists.linux.dev>; Fri, 4 Dec 2026 05:51:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JmoLdnDTGPMiuV7ApfFGBrW90ra/dy0u++XQZSCrlrM=; b=EQLdLkCIrWmOFarF
	xVUiuVunfo6xLs6fRMhyfh+6xDWbqxeUPR7jTIUcDJD0JFSMO5S6Z6L7xBmbTOl0
	DULKl7eM+6pUYexuTPrJmifkSJjGkcfVmbIXFZZChwgC7Qn4F+5trWvpOMZ5tN/T
	Y5IJ7hOzh/Qeaw/Bga1pHG0DNKq2rC2v9ZJ1AOHI6W/5iTEKnyeBIibiioDXJASD
	V0R++s6R6xk5TJDSTbKlgcPieqX32sAksh9xQtQabVG48V/vg9AUCRbXlFXQgmoY
	oAJT6vF0DCkW1qPJwa2W4Oov5o34aEgI2FJ+4+a5/KuZnslgUCvsOt1AwHpXiYV0
	ACVksg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7pr3w0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Fri, 04 Dec 2026 05:51:07 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4092b645aso534405a91.2
        for <mfd@lists.linux.dev>; Thu, 03 Dec 2026 21:51:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796363467; x=1796968267; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JmoLdnDTGPMiuV7ApfFGBrW90ra/dy0u++XQZSCrlrM=;
        b=jmdGKYC/QQZb38izXV4/GEgiuZCNScrCCQWfd1j1V4fd3CCKW6UV3MIe2odMMN02k6
         SOvK9W2JVgc6IIbPBWBBpES/7vfZ3FKkOlZ4S0FmezK/9ptQbggXkMkqK86A5/wWZAHO
         69vuyJ4hoMwjn9MBdxx5ZNtAJSVql7Wj09rbM44VnlJgJ4QCA6e15NGTDGXowHyQqk0N
         RHi0Qf+jRD6ipoODVgKdjuXnJuR7DUdiq8aKayCSilc5+XDWag9i7bznXLXgR1kI3ID5
         k/MpObb6XhB257BeBDvtkO3V7/TtIZ3g0FiHhGv3KXtAV5w6EPqqewaGV1yiSEe6KXqg
         ZD1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363467; x=1796968267;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JmoLdnDTGPMiuV7ApfFGBrW90ra/dy0u++XQZSCrlrM=;
        b=K1O+Dx15VAk7wg6uoh2mRLDMm2nQvMDgK8n+gQ1LGSiKHIp/kHdanwOkHAbIFOadfX
         osJCTzFYpuRCMl1TpjlVAuxoty/X1rLxls7191tsnx2jwTWqTgRgFf45h49aJpo4uJnq
         wssSgyNqsWjgWv2S1yN046BNmNBsMv7EJK5o0QAS6Id9z1d+M3D0oOHd13kzAi8N7hrN
         9E7jUg5W5oMO9fic1+NJPZf9MkPeGq8d3ftYhAq9uDczL1jn4BrOUZMGQ08kyCRsie1D
         sTs8Q4VNz/yMf8bAk6q6EQDKNJ4jQrjhxEr5VTGTn3FIkGWxGXtVZw0F438kmhifi9a0
         ZcxQ==
X-Forwarded-Encrypted: i=1; AL+hErFB3z4qi3z5sdNNUZhbBt/r9r2Vd+ELGoRdMWrz3iYi+VIDYhSWucPaPcJfNF1z5/OOSbc=@lists.linux.dev
X-Gm-Message-State: APuU4Z8nw8PzG2TfeCB4Hg5M3UBtWzYLfUX7FCzyhjCZBxB1YOggUERY
	ydjEoK0b54wlB2Q7glxVZ0O93NqT8IzAfZ36VqHczuNBEzCMRT9R+Fb2k3F00RDIDnFFXgezWoC
	2rmDKSD5y1QZb6iGX+0EZwBotfMhIsCvbkSsfImYsm2untcwlCm2hvUk=
X-Gm-Gg: AZFdTZepqsvxzRIJhMra4LUzoBpH78bamwVmQag3BPJUaU67fRMwDC7FV+5gfwJRexG
	N6BlCG3jqz8vnhvWkIHfMOe6+WMfSeRnFku5ZvJDVmqmRpnK8bfP9My0LQdT3VNmrBW08rW21uI
	VJcrYWp48MSgW1txKS9xU1lJuL345e4eUup9ELfDSivuv03+ZZIIBwssfvW1l7AjP7/fR0LbX6O
	yzmRUgwebocu7LSJmHzUKXrd9WZf25T2SityJVaup9+lvTQnHiOvajjJ6vDdSMvHINbcicjRC3+
	AiW9v0imrWRPcWSKsW5WU1zn6rB6i8z/25QiJKnkDd3l7kjArjUXUNydoeHqAJBHl1jbI4wJbzW
	TfEdIwrPWVmMokeZAUcga0viObIYFfhc1Cm9EwIL34HJQm9j6NnFaDxgp6zs076alBgyT
X-Received: by 2002:a17:90b:5904:b0:3ab:1b1c:8a70 with SMTP id 98e67ed59e1d1-3b5e06bbad5mr811810a91.38.1796363466515;
        Thu, 03 Dec 2026 21:51:06 -0800 (PST)
X-Received: by 2002:a17:90b:5904:b0:3ab:1b1c:8a70 with SMTP id 98e67ed59e1d1-3b5e06bbad5mr811772a91.38.1796363465759;
        Thu, 03 Dec 2026 21:51:05 -0800 (PST)
Received: from [10.213.109.130] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843c25sm7584988a91.1.2026.12.03.21.51.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:51:05 -0800 (PST)
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 11:20:06 +0530
Subject: [PATCH v6 5/8] mfd: qcom-pm8008: Drop GPIO support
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
Message-Id: <20261204-pm8010_i2c_support-v6-5-55c4146e1bd4@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796363431; l=2884;
 i=jishnu.prakash@oss.qualcomm.com; s=20251014; h=from:subject:message-id;
 bh=p45ltCTOXmm25G6aHTO3+F2gbZklXBgNcF/v7eXUuOk=;
 b=MhKwp1U5nBzloKqEGU30UFrOCNexQ3Qva+YZtgHHsXT7H+TDWDZ2rM0nkwk3iazmVPzrqw50h
 p5dVZD7XEhcDVy0pXqsMPNwm085jyDTGE4JmpeWaVc3cTWqjOtcOWhk
X-Developer-Key: i=jishnu.prakash@oss.qualcomm.com; a=ed25519;
 pk=g89pXdLVwRjdTeQ+uX1QzvBO346E3hQAc1N7fcTXgmk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAyMyBTYWx0ZWRfX7fiLBJ3YahGo
 b2meQe0Ahq7orJ10l8N/4G3LHhJlc2dSukKYi0KVywsZBln+71viLsKsqJvkgwVX+CB1nQplG7s
 yi5RqkwpGkYoIlMFvHAHD9V1cHSWhFq1GNoi7d37+PSiPpxe7EvgrazMzaNB4SHX9/D8CzZntxz
 6npa9kAHmu8hDVgSCZGiEL56NWD1QQAZDxtKz+RUUUvHxBuCO41Dx0Kc6pjSWshLwhf6VUrxRCz
 N5oi8P9PELpb7fO2K3dTFSjb+/37suGr4eePDH8dC3gB/EFlirZ2K/xpdLhsWC+B+eDbvk0AvX8
 rEH3UDDjNGxly4j6TmhvHCb4aeQIuKEiTM8pFt3pwLcZfQOHxH2GhbolqLJ2XWQqyPBMT40OnRP
 H8usC7i8WhtuBp/cWlEhc5tuBoy4flFzZHzjUZ+N4IS8bXkNZVMP2020qMmpiLhWDVMo4+hoBgj
 NTWo0P9Tq+31/ADdN3A==
X-Authority-Analysis: v=2.4 cv=DMUacCNb c=1 sm=1 tr=0 ts=6b1254cb cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=-NFQ3DzUh64S9De9z5UA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAyMyBTYWx0ZWRfX4OOQUZamSCdB
 l79RSCIQAq3ofaxg52OCzjxudKcWYTBpF3Zm2+jBnRawjQZCMzhK4UhCWUxOCK8FqYzgDvaZCLW
 nMeuWTMaglLr7Ta+oIivGCUFfYTy0RM=
X-Proofpoint-ORIG-GUID: yb-VEfD0alsMVjTOJqAQCpJYbnz4BVjE
X-Proofpoint-GUID: yb-VEfD0alsMVjTOJqAQCpJYbnz4BVjE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 suspectscore=0 phishscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040023

GPIOs used on PM8008 and also the upcoming PM8010 have fixed
functions (reset and interrupt input functionality) so it is
not useful to expose them for general-purpose usage. Drop the
GPIO MFD cell and associated peripheral definitions.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Tested-by: Burke Cates <burke.cates@gmail.com> # ASUS Zenbook A16 (UX3607OA)
Tested-by: Christian Cortner <ccortner@gmail.com> # Asus Zenbook A16 (UX3607OA)
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
---
 drivers/mfd/qcom-pm8008.c | 16 ----------------
 1 file changed, 16 deletions(-)

diff --git a/drivers/mfd/qcom-pm8008.c b/drivers/mfd/qcom-pm8008.c
index c1d522ecc938..8cdf4fa5423a 100644
--- a/drivers/mfd/qcom-pm8008.c
+++ b/drivers/mfd/qcom-pm8008.c
@@ -31,19 +31,13 @@
 enum {
 	PM8008_MISC,
 	PM8008_TEMP_ALARM,
-	PM8008_GPIO1,
-	PM8008_GPIO2,
 	PM8008_NUM_PERIPHS,
 };
 
 #define PM8008_PERIPH_0_BASE	0x900
 #define PM8008_PERIPH_1_BASE	0x2400
-#define PM8008_PERIPH_2_BASE	0xc000
-#define PM8008_PERIPH_3_BASE	0xc100
 
 #define PM8008_TEMP_ALARM_ADDR	PM8008_PERIPH_1_BASE
-#define PM8008_GPIO1_ADDR	PM8008_PERIPH_2_BASE
-#define PM8008_GPIO2_ADDR	PM8008_PERIPH_3_BASE
 
 /* PM8008 IRQ numbers */
 #define PM8008_IRQ_MISC_UVLO	0
@@ -52,8 +46,6 @@ enum {
 #define PM8008_IRQ_MISC_OTST3	3
 #define PM8008_IRQ_MISC_LDO_OCP	4
 #define PM8008_IRQ_TEMP_ALARM	5
-#define PM8008_IRQ_GPIO1	6
-#define PM8008_IRQ_GPIO2	7
 
 enum {
 	SET_TYPE_INDEX,
@@ -84,15 +76,11 @@ static const struct regmap_irq pm8008_irqs[] = {
 	_IRQ(PM8008_IRQ_MISC_OTST3,   PM8008_MISC,	BIT(3), IRQ_TYPE_EDGE_RISING),
 	_IRQ(PM8008_IRQ_MISC_LDO_OCP, PM8008_MISC,	BIT(4), IRQ_TYPE_EDGE_RISING),
 	_IRQ(PM8008_IRQ_TEMP_ALARM,   PM8008_TEMP_ALARM,BIT(0), IRQ_TYPE_SENSE_MASK),
-	_IRQ(PM8008_IRQ_GPIO1,	      PM8008_GPIO1,	BIT(0), IRQ_TYPE_SENSE_MASK),
-	_IRQ(PM8008_IRQ_GPIO2,	      PM8008_GPIO2,	BIT(0), IRQ_TYPE_SENSE_MASK),
 };
 
 static const unsigned int pm8008_periph_base[] = {
 	PM8008_PERIPH_0_BASE,
 	PM8008_PERIPH_1_BASE,
-	PM8008_PERIPH_2_BASE,
-	PM8008_PERIPH_3_BASE,
 };
 
 static unsigned int pm8008_get_irq_reg(struct regmap_irq_chip_data *data,
@@ -180,7 +168,6 @@ static const struct resource pm8008_temp_res[] = {
 static const struct mfd_cell pm8008_cells[] = {
 	MFD_CELL_NAME("pm8008-regulator"),
 	MFD_CELL_RES("qpnp-temp-alarm", pm8008_temp_res),
-	MFD_CELL_NAME("pm8008-gpio"),
 };
 
 static void devm_irq_domain_fwnode_release(void *data)
@@ -252,9 +239,6 @@ static int pm8008_probe(struct i2c_client *client)
 		return ret;
 	}
 
-	/* Needed by GPIO driver. */
-	dev_set_drvdata(dev, regmap_irq_get_domain(irq_data));
-
 	return devm_mfd_add_devices(dev, PLATFORM_DEVID_AUTO, pm8008_cells,
 				ARRAY_SIZE(pm8008_cells), NULL, 0,
 				regmap_irq_get_domain(irq_data));

-- 
2.43.0

