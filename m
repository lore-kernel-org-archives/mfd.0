Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345513;
	b=gzWf7DfJHFcp0HuL93+wh3N/9oK9pkwFLWAISdRh0BPKHjoyp6DIgDBP2yZpwsv9tclD
	 +f0gcErX5uMGxKZsk8ZcjvwyhLk87cX/GWyt2GRJd+dIA0BhYtJyF15v042hbdgi7vDoK
	 vmMY393hJm8QDDNLxUQYapyYvbSpJa/8Yxr6WbHTtupUwQpbzr6+XgZf3CNgdazwz7r0H
	 eOhRkEKiNL3sy786oSLYC7p1fyHlqDR2OVnAc0vYpcQQc1XUKMwiAxOi9EgncUIkxX2Nt
	 H5NpIcrKfbUhgDxoHfNzeWCGRZybIC3TMAWn3Bv0rtrroE7xc869i/87F4gI9FOB57w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345513;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HiH09qlzo6fHSBsAkGvlfpwQ4u0USWe21WOHdLbalPc=;
	b=XqmBVv59pKggBkbqMsPrWhYSGrzwZSWqFpWJJIxZi6LYZSM9VXWFfh6P3PNcw/LpCPdZ
	 FdXG/jPX29H2rNO17snRkGEKwsEDwYC+RtxXgDsmzvWN0/Uf8dLbLfCP+IQLVog2C9QWH
	 wL3qlRZqUjV7xhmsuvhj8Nf48jtPgI1qR9pFMN8EZb9PXPCHcHchvRWxXya5VtbMlj5Ok
	 N3hm+X/zjXchXonuAdEO8AaOzXlnfWyhQOb6Fq4pfAq2CQc6uLwJNW3G8QCBJ6i88Pf/U
	 JHxXzJX7xNxQepiRnoy4bmwuZrFqDIoozCAbcDnb853IYUDOsIKN/Jf7EG85RB/vcGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ji6TC5oV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SnEtIe+C;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF713606A68E
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 14:38:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF713606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ji6TC5oV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SnEtIe+C
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1D3H2602872
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 14:38:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HiH09qlzo6fHSBsAkGvlfpwQ4u0USWe21WOHdLbalPc=; b=Ji6TC5oVcgx65hU5
	WhZlyqnNq9y+6aPcyrpIS8L867K/chtq/5CFlUJeilqqBQJL0daIRwQJM4ikxg+G
	PQlSfROQL2kRL0lGbCLI85mq/3WvdA++dVdM+7Fb7rfc3XNhPRp7u6k62561gbRN
	iRNv9uvjnmuoVm2JL4FYYRXkCSI7KggBb5yChFlIItcvIHrLW1wXWP+UVXcSZPlp
	UjDmlMid4cAb0XPxl4zZTUrr3qJqFOy11xyVIQnEmpB5MgCB9tPWyJ8M/1D7pPKB
	DnamLzlN8r/Zy4uaJyFzVEnJNl+TcPPcxYNk5facB9LCSreLNy2EsprLZuXXwF+4
	kynUDQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma21ts-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 14:38:30 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b8b92e8480so1082415a91.0
        for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 06:38:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797345510; x=1797950310; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HiH09qlzo6fHSBsAkGvlfpwQ4u0USWe21WOHdLbalPc=;
        b=SnEtIe+CVVNPstHhO8luaiFsncDwGZSXd0SH2j30PhNY3z0PiSiwNenJp+rglm6j4q
         qUgLWUncdPQn7DUNVO+nZEYkPh6nLwlc0WqzuAh1gdVkPq30vMq9Dva7OxvWJbFLxNRO
         MtY67TE7eHILIFTNxuktDiTUty3IbSZUVWXQ1NCxJO+jFMDExjM/yCWuNlg9xNxuFieN
         oPQBmHYTN9RSQEP3z3DAjrkchPGupDi2WJfmiCTN4RHRo5E0nRK62WuOX1zvlPvozV+w
         2M7P+KsiUm5ROZJw7n0Ya0r/zQCeQ7JlSjecE83FU4RJ1eiYRBlU3s2X/3GlmwhQDSEj
         0Jiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797345510; x=1797950310;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HiH09qlzo6fHSBsAkGvlfpwQ4u0USWe21WOHdLbalPc=;
        b=K8o2yy1Nbat24lHM+s2XgXODgZhN84QOdtMk7IteyK++XLH2HJL5ll8FPlTDAY3qYy
         GZ8PRfn3Rq0eAG/2QpDHfGXHExA5FGuZVTA2PEteaZpssAEOXIh0D0VOIfFKmz1Vm8mF
         7IdOkx9ZHZHgmDQk8QaOoLsnES3hoggsfETGqynVQs8yT7SUYtRkByTod25RAF/7uIUk
         Dg4JmXSnxqjZ1vMaG8PFjxgkFkl/6JKIuEYCOawOx17SFCAmsIl66i57ou41x2FqUgFi
         0qQmc+eRPPgraiN0Un1sZQF+9hCSAkvD6egdPxoxG8CL8gz+E8fZQW0dgFtfssoLXwmM
         53tg==
X-Forwarded-Encrypted: i=1; AL+hErFv6RNXgJXZ3WhJ3divMkjG6Al7/72rZmYP/QeKCAUM11uRDuGHjcnXvZgKyJbTW1x0wgs=@lists.linux.dev
X-Gm-Message-State: AB4q+uFcmG+L8E3SCl44PuNOkH8aKjPSJ8/4ckSm09+nGdz2N4gb02VA
	JN4miEQpZmJcTSOLtTzWUQjOQPNvXFC9XsIz6x7kY7iuhw8+Av0HMeu5XJ26v8HqaFGg7jWP2dU
	kynles7I2Z01+s4XZyjk2WfuFjfKt9edfiHqz7I0TrfdBe7GWPBue4Cg=
X-Gm-Gg: AZFdTZeW+kLyMuuDskGdifYeKQUyswDkuJKFN3pQ888ADa54u36x/hzb/65CyNeH2lU
	8hTwCunm6kVdA+Lip7LqDCWOB8HQRPquBoXiHG1FPMBK9NRXMJ8LWmReXGrti68ms+5cT4NKJ8e
	tuCXehpb6+H2xtQOYutdNP1TI6+KZzpCGL86vaZxGvkv1QkRHzus9r1QrmjZhq0upVR4y9W16wO
	igqJVVlmuF4yHZY5zkcsBccvmz50TKAxuHfRRVwOWH6dw+ql3Bg9Ukv2p+Pkbzn30xd79Fr+rZh
	Mj63zYGGCdm0lIlGQIHAHYP9ZJxDvuUr/CMKYFE3Ky0fXr3qJBDNwdxyQoOjW2rKKnpTzxFTH/Q
	yo98MmkTb+FobEPQLTyren0UHPVWdVP2TFDZfjHlxqNw2f5i2MuLP0jPB7Tv6gYlgZq+E2jAan2
	qt8LxiMBg8Jdbq6g==
X-Received: by 2002:a17:90b:2ec8:b0:3b8:adae:c2f7 with SMTP id 98e67ed59e1d1-3b931348874mr2446574a91.50.1797345509568;
        Tue, 15 Dec 2026 06:38:29 -0800 (PST)
X-Received: by 2002:a17:90b:2ec8:b0:3b8:adae:c2f7 with SMTP id 98e67ed59e1d1-3b931348874mr2446546a91.50.1797345508961;
        Tue, 15 Dec 2026 06:38:28 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b90bc98bsm15292878a91.0.2026.12.15.06.38.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:38:28 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:07:53 +0530
Subject: [PATCH v8 5/7] mfd: qcom-pm8008: Add PM8010 support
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
Message-Id: <20261215-pm8010_i2c_support-v8-5-bcc15d4e5c75@oss.qualcomm.com>
References: <20261215-pm8010_i2c_support-v8-0-bcc15d4e5c75@oss.qualcomm.com>
In-Reply-To: <20261215-pm8010_i2c_support-v8-0-bcc15d4e5c75@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797345478; l=5668;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=nOE4aCPr7gQB/iuHFBCtkc3oW/aS2IyE2Nz9iE7r0Dk=;
 b=/KJzzapD/MNQfBiwV3QuFfQa/idDSKD3KWBSj/7clRodCrn/mVHT2vNperGTlJaaqLJw0tTWl
 ytOF/lJ7PQbBaUgBTLdu8JbG5ovQaM64ublmzGUiAWh/5E4VaQxTE7a
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1OCBTYWx0ZWRfX+HwZLz/+Cp/6
 kGUqM31Q6cABQ7XL3E3ITpRRHLXo8lT1jaDQHKQRGT8e48DzUHm6HtJ9X8+4Z+V+7VTQrau0TYM
 kSZjYIB9q3BZUWJqptJDfCP/VS0qSd8=
X-Proofpoint-GUID: u9uHFjJ_8yLAEdGPRtoBMfGCELRSsMT_
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b2150e6 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=LamtlsxKl8ZIB2y8LWQA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1OCBTYWx0ZWRfX4AwfjYOgxWwb
 BgJPYRTuhnQzv04DgpmOQvyKhi7bQw9KLbmgU0Xk7BvMsWf4s5fPrLENKjni0EStodbe7j2B6Fj
 jpNcDe4w6+2snVEYqhzPDL8Taey9ntij4znJj+7ipAw8w7NS23QxmxRH+iyHmNXcUoKFuYaw7fE
 I7Ya07XiObxobu/nqmgtY6+I4IXtGksXGoy1eYMREPluaIJ+0odwZo3L2kgTGOWPBoVgJxrDETT
 P4C3QJdDcaO7j6wxFvmUpZq/jyas1lwMWAa2Azqk9W/aVHrzdO5nYWvmbBWbk7HmYGDLge1Gy+g
 vP5sqM2JqokTHeOFB7Br8j/Z9jIaeriJLpsr0+bb0AClQu3bDv2Ke1mO5Pdx9oFGMbVSbDuCfEZ
 oZLdBGRDEBd3vx2pMUpWeYv+Em/1eBjJDqe/rNdhdDKKTYnXeCyVnIwLQdZ2Rwxq3SJ9T/v/VBl
 HFTg8ziswx6pKTo1KwA==
X-Proofpoint-ORIG-GUID: u9uHFjJ_8yLAEdGPRtoBMfGCELRSsMT_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150058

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

