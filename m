Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621829;
	b=aK4miKjFpN4QeLoufGSlHkMFTGYQa7zQAKrxEOdlRkRt/gsIDxL9707es2nNbvO7+Ibb
	 A9q4Mw5mKo3oy+qx/o08eDVeEO80kSuONkDiXdKHopOw0NI9osZHc9ueBnCcEuKKzc/Ps
	 Ku4YLcpjndSO91pn/v0t7FiqpF+32nCRlwM9BB26TUkMa3jnXahqyVDUvDFvRslanMbGe
	 wrfVLoZprmo57094oRypLNWWlvImisWZWU0uzuqaRFMssxfaMidUR82cw7RHHXLqvu49M
	 SRZQxrTwEj/xVNr9gPAQJnaNWTeWMhKyFDgvD1tEL0zNYUNbIJ2groNqzX729IZLH/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621829;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HiH09qlzo6fHSBsAkGvlfpwQ4u0USWe21WOHdLbalPc=;
	b=KdUIGuOEd0xzuMyLdLiEjYFgZausbdLNNPjdDQ5OkhJapQUAhLy/wueMq4Gd8RSrWjJq
	 mBe4pJpFQjQSjRBctXUPGhwz5GtTc+M8pE4TeKBJzI+W4EtNT2+Jh3VeYv1p6DEsO4+1b
	 nH+4Bn8ZhQdn0nSA7UfmKJbNa4lU1vREKJnccuDTPM6FaO5j2xM90qgKI150etG82rKm2
	 IGCOUUliFJ9jIaRqyBgNyb3TCDEdN1/s8h241fFYjFlJ++gXbeZzxX65KaC3zeN26aoLq
	 YLswtsmVZU7qPTjRYTOnJKOTEFmyqnpmoayi6Yr4cZmmGKBMQkWybYLe/1ouJ+VBecg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UWXJhHpu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BaBoy+CB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5E1E606A684
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 09:10:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5E1E606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UWXJhHpu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BaBoy+CB
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6aEpX1325366
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 09:10:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HiH09qlzo6fHSBsAkGvlfpwQ4u0USWe21WOHdLbalPc=; b=UWXJhHpuITfXaXMg
	6WJQXdsjMhvRj6vgSEkZxviWa6WL6qY0zvwC/y6Eat5gTZcggms7z3cw6ublgeRw
	oVLB37fCxd5X/Dcx/SMtHqOTiu1Ernn/kiNawovCQAk9T0yoSYSPNJodJjVaSj0e
	I9uMBEAgbvR3KGhtpnxVaqWFfRVawzsM5jrcHSTXM0zDdDezBE/2Q1fT30UyDvIb
	QHCD2Lx2Dj5mV/cIDoVsKVPNrVSFL4lSnpUUCHn+u+GqpdHW1FsnfbJfTLNHpg6i
	c8UgFD3bv9R5JZv6c1LrXgiSy+fpcv078RuCNNB0oht9JwviMzkK+hal9j97dL9N
	WZ4N5Q==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjnm26c3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 09:10:27 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f586c53ab6so68013055ad.2
        for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 01:10:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798621826; x=1799226626; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HiH09qlzo6fHSBsAkGvlfpwQ4u0USWe21WOHdLbalPc=;
        b=BaBoy+CBaGalFOq0qNOha5Q2gNhQhGrM29Y05BpxrFvWBZIxXYt5xORYRwjCKqWip7
         654ZU8ke/Yjo62WwvtVY+36da1HwKHl87v00fRGAuE3GMr0Y+dQ8BFQRE1xbIRwo2hOc
         FYDhpghSiWdlr6kmZgkV2TtZurXHQh8+YdzRCkwglscxwRVgdqhvCWJSAPOjD6FFC28S
         ZizbH3ZqnPC9UmYRw7KNK9ZjMog7QnpqC+xciHJml0KGtn3T1C6MucG+O0WzhDVUfYDQ
         UhwgUlpElNPTMMiI5B0wRTbFRhbs7jnDkGtRE4jhw2ICzYq9ZosBREgIjJZvAuMMUjn0
         yNvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798621826; x=1799226626;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HiH09qlzo6fHSBsAkGvlfpwQ4u0USWe21WOHdLbalPc=;
        b=E28SZnuT4eO0tOTVzqmKjkojdEEQAxZeeKNVo8COQqvqaxoGzmHgNWOsfzwNZkYasV
         1VyqWPJTnSitWFkafesW0EgkNOfWQkeB7kOOY2A3MYvp2auMgOIymrhL+RxXimTQ/Y+C
         knHb+JcJp7yAY+fs6iACBgyZI1peJmSdaIsqNRuN4NBDsdGe1SN8Ah64XLYOJmCR5fgJ
         iQ0P65p90Y/EMx95iCD6bVEIyRJSlW5viNG0pfmePwGAbrLJhObX6ScvXd8YzzAkPJI9
         7wJTotEhEHFrnBxJJz57ankee4PXST8NpboR7nnfv1jWYOUYxbZPv/YbNFhXEzPuO+9j
         bliQ==
X-Forwarded-Encrypted: i=1; AL+hErHervC2ksB+N5BZpF4RhZblPJKfXsYh0j1IaTyMjCld4Kn5khNI9kwadiTijcYLRewTfDU=@lists.linux.dev
X-Gm-Message-State: AB4q+uGH9MvyuT5dZcaHzePsvGbzoaMTdw2aRYlNZt1ecqh6WYCe/xqe
	H2DIFSPum9wOgQf8hazqxd7hn+huCT53HUFpVA0jvFzvt2xxgs/rrUuzhGukpcFMfcAYcuh6us3
	hb0/YV+J22PyMMJ9awXjSAdmvT+H4UnelAXz6seNVu1fCwUt+bzmlJYo=
X-Gm-Gg: AZFdTZcLrhRAjcqQ2oIVhLTKpC6N71fRCzCSvWkTV0AIagAq4c4VAyzog4gadl1nHdH
	ylXNEkqvgjviOJ0mlQqe0ijz+ikF5UrgnUukYztwNpA7p+49l+zX0UUfd9WFmyfjRd3dzfmZFP1
	x/axmuNSCfQa46kepUsz0/b1TaXs5EnMSB4zPP2StvYqQ8+fsalX6LAS+/O6aa1cjyAJ5SJe3Lt
	o7vGV67Sh6fY7BYVlmW44bZQ0/jiT7vWu4KkRi30C10aXdbZ9lf8tyUZsF9vw0/RTRRW0gYBA3w
	FQohDbY6nFNduDzJPzMwySuj863iW9gRReVhjbAFLuVtVHksdgb6me5k82vA1RuGi0uOPopr4hO
	IxKpV6AXUbWUxnHQYa/iPV2rYGpa6r71Y7BM6IJNo4TbdoHeKgy3nX2IBUnfvid3irZ7dZsEjA+
	CH31brr04gzuZH+A==
X-Received: by 2002:a17:902:dac5:b0:2f5:5728:e1aa with SMTP id d9443c01a7336-2f772128cc2mr188274855ad.33.1798621826430;
        Wed, 30 Dec 2026 01:10:26 -0800 (PST)
X-Received: by 2002:a17:902:dac5:b0:2f5:5728:e1aa with SMTP id d9443c01a7336-2f772128cc2mr188274725ad.33.1798621825918;
        Wed, 30 Dec 2026 01:10:25 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f71c35eb42sm207331365ad.38.2026.12.30.01.10.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:10:25 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 14:39:47 +0530
Subject: [PATCH v11 5/8] mfd: qcom-pm8008: Add PM8010 support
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
Message-Id: <20261230-pm8010_i2c_support-v11-5-39427d57d98d@oss.qualcomm.com>
References: <20261230-pm8010_i2c_support-v11-0-39427d57d98d@oss.qualcomm.com>
In-Reply-To: <20261230-pm8010_i2c_support-v11-0-39427d57d98d@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Dhruvin Rajpura <drajpura@qti.qualcomm.com>,
        Christian Cortner <ccortner@gmail.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798621793; l=5668;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=nOE4aCPr7gQB/iuHFBCtkc3oW/aS2IyE2Nz9iE7r0Dk=;
 b=rKrMu7j2oRwBeB5YmArFzIc0mFr+Rc4NqKPPCrNxG/35mYTXzV65o3tW0KnVGyWFZp+CxSylv
 NVY2zVeQbkvBUuoDyQk+yIkHGNKz0+qk9VN0SQ/koyhqdXmFNJjPUCT
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfX0wvm+R6dfpU3
 Iq1oPNEbBki7DUL9FVPHCwDc1i5injFMmpb2+3EK4ahbt/egkyEQ7eWSMyBMVPrcg5vVNP/geP+
 HQkqk7+Wfsd9pVXBuDavLQYnXDyEHOM=
X-Proofpoint-ORIG-GUID: WwF8x9KJPUIQ9wv9nzfrfCD77lpILXn7
X-Authority-Analysis: v=2.4 cv=WNDqzXsR c=1 sm=1 tr=0 ts=6b34ca83 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=LamtlsxKl8ZIB2y8LWQA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: WwF8x9KJPUIQ9wv9nzfrfCD77lpILXn7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfX+eoZ8oAecDTk
 QUXXeW1u27yOJpjsbz4x6z7QBUAQ/3ZzbSQnwjLZUbyS9MzOhKfT/XxmjdIcKf+P2KN4togzGFi
 4NDuvjtuQmqO8dPWD0AXF5MdBwN+lTRIxhiCIGkDSDm0SoQ9w2LaYnYT2ik2R1/fhFGpap080w5
 /DtXgBAn3+Y7HRErwoRPcFF7dc0Dv+c92m4YVDuWufraiwDIUe0YfqV/T/jHWEnsQgoFDTYgxkY
 8K1XbGheZJjgtI20apa5tZsZTGOkYKjKC/NeYqprLC6ImE94ElAQwtA+V8hxosFUjA0Fe0llLlF
 a6JaojPHBrZM7Dgfbp3bbkA5whUSGjfpe+OCaQ2q7j52WxIodu4sROsFczGoF0PwXnnknTUZ4vn
 2Ued9cg5qS0hP9VVagEyMPweLZLX4FVy3UP+bEefYfiIKxgsjpcetWF5US8udtHSxEIUZm7bcMd
 wMk7CzWIIth3Y5ie15A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 priorityscore=1501 suspectscore=0 impostorscore=0
 phishscore=0 bulkscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300034

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

PM8010 is effectively the next generation of PM8008. The device is
generally designed to serve the exact same function - power camera
sensors and the associated supporting hardware.

PM8010 supports both I2C and SPMI communications. The latter case is
already handled, since it reuses the same peripherals as other PMICs.
The I2C front-end is more less the same to the one of PM8008.

Plumb in the necessary changes to support it.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Co-developed-by: Dhruvin Rajpura <drajpura@qti.qualcomm.com>
Signed-off-by: Dhruvin Rajpura <drajpura@qti.qualcomm.com>
Tested-by: Christian Cortner <ccortner@gmail.com> # Asus Zenbook A16 (UX3607OA)
Co-developed-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
---
 drivers/mfd/qcom-pm8008.c | 76 ++++++++++++++++++++++++++++++++++++++++++++---
 1 file changed, 72 insertions(+), 4 deletions(-)

diff --git a/drivers/mfd/qcom-pm8008.c b/drivers/mfd/qcom-pm8008.c
index 8cdf4fa5423a..e127b6fce849 100644
--- a/drivers/mfd/qcom-pm8008.c
+++ b/drivers/mfd/qcom-pm8008.c
@@ -34,6 +34,11 @@ enum {
 	PM8008_NUM_PERIPHS,
 };
 
+enum pm8008_chip_type {
+	TYPE_PM8008 = 1,
+	TYPE_PM8010,
+};
+
 #define PM8008_PERIPH_0_BASE	0x900
 #define PM8008_PERIPH_1_BASE	0x2400
 
@@ -47,6 +52,9 @@ enum {
 #define PM8008_IRQ_MISC_LDO_OCP	4
 #define PM8008_IRQ_TEMP_ALARM	5
 
+#define PM8010_IRQ_MISC_MBG_FAULT	0
+#define PM8010_IRQ_MISC_LDO_OCP		4
+
 enum {
 	SET_TYPE_INDEX,
 	POLARITY_HI_INDEX,
@@ -78,6 +86,12 @@ static const struct regmap_irq pm8008_irqs[] = {
 	_IRQ(PM8008_IRQ_TEMP_ALARM,   PM8008_TEMP_ALARM,BIT(0), IRQ_TYPE_SENSE_MASK),
 };
 
+static const struct regmap_irq pm8010_irqs[] = {
+	_IRQ(PM8010_IRQ_MISC_MBG_FAULT, PM8008_MISC, BIT(0), IRQ_TYPE_EDGE_RISING),
+	_IRQ(PM8010_IRQ_MISC_LDO_OCP, PM8008_MISC, BIT(4), IRQ_TYPE_EDGE_RISING),
+	_IRQ(PM8008_IRQ_TEMP_ALARM, PM8008_TEMP_ALARM, BIT(0), IRQ_TYPE_SENSE_MASK),
+};
+
 static const unsigned int pm8008_periph_base[] = {
 	PM8008_PERIPH_0_BASE,
 	PM8008_PERIPH_1_BASE,
@@ -146,6 +160,25 @@ static const struct regmap_irq_chip pm8008_irq_chip = {
 	.get_irq_reg		= pm8008_get_irq_reg,
 };
 
+static const struct regmap_irq_chip pm8010_irq_chip = {
+	.name			= "pm8010",
+	.main_status		= I2C_INTR_STATUS_BASE,
+	.num_main_regs		= 1,
+	.irqs			= pm8010_irqs,
+	.num_irqs		= ARRAY_SIZE(pm8010_irqs),
+	.num_regs		= PM8008_NUM_PERIPHS,
+	.status_base		= INT_LATCHED_STS_OFFSET,
+	.mask_base		= INT_EN_CLR_OFFSET,
+	.unmask_base		= INT_EN_SET_OFFSET,
+	.mask_unmask_non_inverted = true,
+	.ack_base		= INT_LATCHED_CLR_OFFSET,
+	.config_base		= pm8008_config_regs,
+	.num_config_bases	= ARRAY_SIZE(pm8008_config_regs),
+	.num_config_regs	= PM8008_NUM_PERIPHS,
+	.set_type_config	= pm8008_set_type_config,
+	.get_irq_reg		= pm8008_get_irq_reg,
+};
+
 static const struct regmap_config qcom_mfd_regmap_cfg = {
 	.name		= "primary",
 	.reg_bits	= 16,
@@ -170,6 +203,11 @@ static const struct mfd_cell pm8008_cells[] = {
 	MFD_CELL_RES("qpnp-temp-alarm", pm8008_temp_res),
 };
 
+static const struct mfd_cell pm8010_cells[] = {
+	MFD_CELL_NAME("pm8010-regulator"),
+	MFD_CELL_RES("qpnp-temp-alarm", pm8008_temp_res),
+};
+
 static void devm_irq_domain_fwnode_release(void *data)
 {
 	struct fwnode_handle *fwnode = data;
@@ -180,14 +218,43 @@ static void devm_irq_domain_fwnode_release(void *data)
 static int pm8008_probe(struct i2c_client *client)
 {
 	struct regmap_irq_chip_data *irq_data;
+	const struct regmap_irq_chip *irq_chip_desc;
 	struct device *dev = &client->dev;
+	const struct mfd_cell *mfd_cells;
 	struct regmap *regmap, *regmap2;
 	struct fwnode_handle *fwnode;
 	struct i2c_client *dummy;
 	struct gpio_desc *reset;
+	unsigned long pmic_type;
+	const void *match_data;
+	int num_mfd_cells;
 	char *name;
 	int ret;
 
+	match_data = of_device_get_match_data(dev);
+	if (!match_data) {
+		dev_err(dev, "Failed to get driver match data\n");
+		return -EINVAL;
+	}
+
+	pmic_type = (unsigned long)match_data;
+
+	switch (pmic_type) {
+	case TYPE_PM8008:
+		irq_chip_desc = &pm8008_irq_chip;
+		mfd_cells = pm8008_cells;
+		num_mfd_cells = ARRAY_SIZE(pm8008_cells);
+		break;
+	case TYPE_PM8010:
+		irq_chip_desc = &pm8010_irq_chip;
+		mfd_cells = pm8010_cells;
+		num_mfd_cells = ARRAY_SIZE(pm8010_cells);
+		break;
+	default:
+		dev_err(dev, "Unknown device type: %lu\n", pmic_type);
+		return -EINVAL;
+	}
+
 	dummy = devm_i2c_new_dummy_device(dev, client->adapter, client->addr + 1);
 	if (IS_ERR(dummy)) {
 		ret = PTR_ERR(dummy);
@@ -233,19 +300,20 @@ static int pm8008_probe(struct i2c_client *client)
 		return ret;
 
 	ret = devm_regmap_add_irq_chip_fwnode(dev, fwnode, regmap, client->irq,
-				IRQF_SHARED, 0, &pm8008_irq_chip, &irq_data);
+				IRQF_SHARED, 0, irq_chip_desc, &irq_data);
 	if (ret) {
 		dev_err(dev, "failed to add IRQ chip: %d\n", ret);
 		return ret;
 	}
 
-	return devm_mfd_add_devices(dev, PLATFORM_DEVID_AUTO, pm8008_cells,
-				ARRAY_SIZE(pm8008_cells), NULL, 0,
+	return devm_mfd_add_devices(dev, PLATFORM_DEVID_AUTO, mfd_cells,
+				num_mfd_cells, NULL, 0,
 				regmap_irq_get_domain(irq_data));
 }
 
 static const struct of_device_id pm8008_match[] = {
-	{ .compatible = "qcom,pm8008" },
+	{ .compatible = "qcom,pm8008", .data = (void *)TYPE_PM8008 },
+	{ .compatible = "qcom,pm8010-i2c", .data = (void *)TYPE_PM8010 },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, pm8008_match);

-- 
2.43.0

