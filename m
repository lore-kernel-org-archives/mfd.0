Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594279;
	b=H1GeZr544DT7zHryvqtbRy8c2O3c47r5hGP9fsJZ4BtsEz1VAKHPQSUu//iRRAjSKJlp
	 +nMuw4rMuS1uagicm4NBAF7eVuj6lVYp3gqIxO+tEZZul8FzoRBsq7L2pe9GPkXOo5oOz
	 0bP1qxmWq5mdsa8SCKQYMINVlwJOBqMEGTOkzhN2YjdQ4WksvP4OiERR5V8AlRS2PVJw1
	 VS4NPv6Nf6cIn78UiR9ZjdnUTWYsO5dSs219hHkQ61vWQeDQCWVmWfkMiE0S/AyggFhwo
	 ouIT8FDgvgkVown4AuEYm3aLsAtrxZHd147Y86fWKphghH0IQNNEhc+dlpkRT91XpIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594279;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=HiH09qlzo6fHSBsAkGvlfpwQ4u0USWe21WOHdLbalPc=;
	b=XDaec30vEPE3cjMImFPNH5pm44nXO1kuAKaIL+BRuup31o4r/u12XuvvaUepPiXKxChd
	 9NBcSk5VZ2NLJWDB2i1BNH/ACNVQRQFvqgKrwytfG+gDBMiZ/9HtZ7DwdLSI5zaeGoOJ9
	 v7/HAFEco/vXrV/pSX9m7HWhEpRXQOizW217V64gknEcU5lY2edf6+FiDGuW/+4QjZD1E
	 q73sLn9qpTxR/XGkL1yqkfOradY5hsSkF3cBwsVwfRz3du+3io5Y/9LpPRASDf7tDixFA
	 cvSUVVH1HXJkdXIsDzQmZgtHLgIZiobQbpMJwvZmHW2l9AGvplArMyJP8uA2gJlkqCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fbic2501;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VYS2JebI;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7405A606A331
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 11:44:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7405A606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fbic2501;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VYS2JebI
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg6Xb173565
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 11:44:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HiH09qlzo6fHSBsAkGvlfpwQ4u0USWe21WOHdLbalPc=; b=fbic2501/7/HfVHu
	ZHX1pIn0g1bh/bVAJPoq2ntqanqH6dczsrqH4gFNv2ixUj546xyCcfcgDmT70agC
	6lxn6WNecvb19SnCw4oyJj9q08cNVp9bRqL2aYGYnD0KPDyPQ3BFBaLcditDH2SE
	vVRMwZIFWtXe4A6XeJvqOd4nDR4uhzy97RHcO4PqkZyXbBiehN2zfuEbDr5+4Px0
	c7L+4bNy5KAA81w1GM9bCbFyLyO1ZtVHpZn/5jD6ye8GaOAbeROXyAebPg8APQ5n
	F5qCmTaQSYJYzv+eu9QRXrG5Zy32iH0vXAzcTx8xba2IaDwTuUbKGkr50udqoxtO
	FViB3g==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90vjkn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 11:44:38 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b93133b79cso1460243a91.2
        for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 03:44:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594278; x=1798199078; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HiH09qlzo6fHSBsAkGvlfpwQ4u0USWe21WOHdLbalPc=;
        b=VYS2JebIK8uzQAOrGUyzOSkz5B0iv7NS64X5ddno/h8XWH80pVP/0rVJcjw6zCnN7l
         AY+zBTpkuIvb4nXGBRMCO+AfWVV/nmUia86Gs1bPLabgjkXXdIyWrjfzzo8Nd5Kpf1lM
         AlIcfjXS3afehLLqXWKMZ23pP1pYg9d/8lHthWi96CBJ0tiBYwNz6ovUcVnhUDmouM4U
         ORgt0PXUPuHGKPpJmHHOcD1u/TfarumkWNhoioAAIzXDn0Vu1kXY2Htm5pzHndofDK4T
         nCVbvDjyaewRCZGTyWnrQBmVG748+VzL6moZr4G14ehxhgrZhbyPorpSdc2U4iU6Gqxr
         QUhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594278; x=1798199078;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HiH09qlzo6fHSBsAkGvlfpwQ4u0USWe21WOHdLbalPc=;
        b=IgPEevZlmzhvGXk6c3fyVNLyjXqVjQ2bXlIE2eHd5/OphGflX8cJW5sFQd+9sOMFHi
         GFCkNcWbpiCF62w4qp4PFemFtjX7S4+uxVRVwZsqo/xnxIsmuZUTQRL/+1Y0jOUUCuZs
         SEfs5kiacvhNmB+Im0wIAuwC+/F/fyCbE7Bs+N0US2WlvL8Ff6jzlqx4Xi3oQVOF5n9f
         lzYyTajTmeZVgXIpMKKwtZSVteri6IvhiXlgGmgxTJlRq1DqTMz5L3vBDnZxsE7RdZxK
         jMwtj8VBt30kNJMhtBf91QF8xe4pNbdsdTYwA89GI4OeMeBMzOFc718FImFmjWQlsg/X
         lCDg==
X-Forwarded-Encrypted: i=1; AL+hErE6k1vt6cT5oIkyiDASaXf4QqycBjePfk39yjkCPFaxvuQ9KQ2niW3EEzgM9s+o50VJJ9A=@lists.linux.dev
X-Gm-Message-State: AB4q+uHBi8YKh9iil0Wq198c/P1Rz+Vb80XIzkuWpQvzH0KZOHKbg1Pp
	gomdw267TNOtfiPPEZbM27SSqRc5OxYdJLno3nsuylYbXrp4rg1kUzkrQcmp51MSe7ZbGWXn9dn
	8ukVxfEOcwDtKAaDnfNvEVibwc9L/gDbKj151UeGhXua9gWbbQIn+r/M=
X-Gm-Gg: AZFdTZcH0AlEs0feEAUTSxB+c2MFYnTYJVn/7ayGDbbl7RI20WxUDqoyKsAEb/nmqqE
	nOdKnqKXpguoiFy7oHNWh2NUPocq7x1qv2e5J1uXNYnjDn8oQiomYfMirudk66azPc1uDXfFp8C
	0h5qdW7aHY+PXh/0EU1QfsSQoTuZZQftU0xEheilrvjfqLFbYbXGS2Ovm37VfO03TTsw3hc9jVh
	tbmcgxlZmXYkhRBnJfP8swK+bQCon/tbVv83JuUWLQdIjYeizI7q7Mz8fa97yjkirTwteFvBfLV
	hEZIm/viE/hgB8KpC+4sYkzCsU9Z5AW91chL6TEzBXOdEjiuy3V8lJw8OcyJwd697eKTVxulGIP
	e5Wx9Sjb9LMX6ozin1+iRxWjDEn0IzhaZMhYbVUX8j1lOSbJn+J0zq1kJ8s8gcpGFNkv4/3oqzb
	5KG12i9WXNycerdw==
X-Received: by 2002:a17:90b:4c41:b0:3b1:83aa:5b53 with SMTP id 98e67ed59e1d1-3b97000dca5mr3901288a91.58.1797594277955;
        Fri, 18 Dec 2026 03:44:37 -0800 (PST)
X-Received: by 2002:a17:90b:4c41:b0:3b1:83aa:5b53 with SMTP id 98e67ed59e1d1-3b97000dca5mr3901250a91.58.1797594277154;
        Fri, 18 Dec 2026 03:44:37 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b95ed7sm22102515a91.6.2026.12.18.03.44.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:44:36 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 17:14:04 +0530
Subject: [PATCH v9 5/7] mfd: qcom-pm8008: Add PM8010 support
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
Message-Id: <20261218-pm8010_i2c_support-v9-5-d2559081e265@oss.qualcomm.com>
References: <20261218-pm8010_i2c_support-v9-0-d2559081e265@oss.qualcomm.com>
In-Reply-To: <20261218-pm8010_i2c_support-v9-0-d2559081e265@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797594247; l=5668;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=nOE4aCPr7gQB/iuHFBCtkc3oW/aS2IyE2Nz9iE7r0Dk=;
 b=8VLsl8tmo1NT2W1VDCha9RCLNGrhOXevbDRPZNFXyBIr0D1ObyXz+zZaR3fwryjBAdk38ESZf
 i9IXWY8vJ8gA8mfZ+JPU2bT7/D/hoTmXTQVbg18TtuTcgS6/RTETWx3
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-ORIG-GUID: Ph0H4hPcsyZm8lktFPDfiX5njzZzXTWh
X-Proofpoint-GUID: Ph0H4hPcsyZm8lktFPDfiX5njzZzXTWh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX+A0G/BY2LKCZ
 cIPOeBKKROe/l0R7P1rhtct7WoLS/X6x9Ux1NQ9I4buJnuEsOXENmzFS+VecjRsewP2RQp85W5d
 04Cc4Zx0a1r+sEH7nBsY34QCY2VAJxKtvNfJXNFqKRnIY1DEvW8SJ8dhI1SI+dEyEMV3M6ThE2g
 L6a3qCUaRYkaiSI/iewQatFV2hhuUIphufK/mBYwbf7nPjbXoW/MI3XnEB6kpbNLM1NLor4ZaKl
 Qnhbca9CziX6xxZzqTKv8AvmN/lSVTNy5mpZnQ5AoQOslidutBeIy30Aq6ZJhYx8v/dD33mnWUM
 l58OFWH3WRJlqQrZqvEBZfuQL1bKztoZEBpJg+JyQgQuEparGAm3oPxSHO9pEOI8xyRycz1b8+Y
 eQSIpLwEj8bK3uO9uxXbXz5YU5StScM0mZU24uHF/q5aFa9dYH6PYSWlQJ57tx7+HAcX7uPJlUL
 3rkL5xiuoKW/t/hHkqg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX4HEuvcD+koDX
 fhy8Wu4yDJ55W/xEkSbgOXcPGFlQRanLRwXe6X3xJTlmclGd4duP0eyamnxZjcopygq0SVFvNgF
 oV1nXagTEpFTAXwNZNdvS/0rtJUP7Pk=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b251ca6 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=LamtlsxKl8ZIB2y8LWQA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180046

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

