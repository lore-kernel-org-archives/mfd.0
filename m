Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621840;
	b=s4gJdf011CZvQPRGFs5Fo5PdkZHsIkTO39t+2VWPGs6aYIKLto3dPkPiNFVjsiBTrTlF
	 eSVWqV/gaO7aYekN+yRKd8EpyJpPzKwOhzxVDgxr6Nsxd3bAx1HWzxVh6u37yrrZRN38D
	 /k6DH34UeoIN2n6YJW57PgjYsWe0Zx9py/+5llDyqoW/baO+54bJWRKs9+BgZzyHJUHOT
	 vE37CB+7URVIaGpb9ku00ltE/fojPQmQ/DgPjQseg+AwZzlX0ZXkJmC7gUlt9PHbwfzd2
	 sQASXqMBiOH5K3IAex9dzMNac2m5ujnIPoztxJdbfbsdci3zjd00tdv55p5CZsr+41A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621840;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WS4iHudFxFU7yZrWXO/DANzGzMqDqIYiF4SSklJgvYA=;
	b=QwbS4ri9KyV0IRUFPdqm53HfVQTeqoFt3RFAoz0SUhStLKW61zdaBrh+jpxpZ9ssAswE
	 45FX/Ep5sTN9YPdDcq+u0GHo2kti2Jw76Fx5gINRI/fmZhxFiLvCFBjll0c0aPz9QGMWk
	 WcnCsU2DqdIIwFJEm7Z+zVzm6YULBAvM519HxStVfzOKdnwvCfp3JJLylxboRxScZum1c
	 yjLGp9KyyPINNcX0biH2eGE9lZh/XT+3A9W4M8g3kjYPPAff5D2G/yXKbgLld3fU0C5tC
	 MUbK+7GCM9ijGIZCisKwf94J6smYqD+197hZdMefIJ687kwTQ0OGBvHOjMQY9B9baOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SgAeReOR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BhKalBKe;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8AC4606A682
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 09:10:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8AC4606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SgAeReOR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BhKalBKe
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6aS1c4016916
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 09:10:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WS4iHudFxFU7yZrWXO/DANzGzMqDqIYiF4SSklJgvYA=; b=SgAeReORkRi5MrFI
	Dg7KQK0ZJOF996PA/jDsVFh9adl7IRsbZC2Q2KpIg5A5SaNuLKX+K65z5ATxfGu/
	oSuVhy83l25RmRX0NSkicnb/hKLTf2R9QOs7CP8/kd8BUD5EjvOegO1UdqA6gWI8
	R/FIS+oQs5D9ZzEEn2Hnl/h8exJC0nkpOdt/pfquU1tKpAUTKJRrbgC5zL0w+8fO
	CbvyfJCA4a1v20mXgwfm4k5BnpGvUnsDO6kSnlzR3zVjnAsj89fHQLsgVntGsHlX
	tRbsC7SVhOearAsMazgVqiB0Em0wF+29NUHg+U/w/v2u3Zoz4VA63dmaS0kNH1LE
	h4sfPg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvmawhsef-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 09:10:38 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f775b08b46so52555485ad.1
        for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 01:10:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798621838; x=1799226638; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WS4iHudFxFU7yZrWXO/DANzGzMqDqIYiF4SSklJgvYA=;
        b=BhKalBKegWLum31OyDWnfixASYUcm3Qkua+AM7Mm1C5EndnATGYfRbpwcarY560ojM
         6UJQ/VLjwk2qU6k8pCp2+LO/NXXLxTsT9reE6CM6HgTklZPu9e4Q4RgplQKL3rXebG9R
         d1y2SYRcg6HwyhZKCzK3ZHD1Qj9SoNXnaQsnA1DHJBlijsdmwuVFMD+58eyQ1s/fjq1G
         DxrvHGFYA5XeaWqjY1bMNDqCLzG5lvSPoAOqe/PZpP55HpgNKaDitjENGoftB0rIFGOg
         FhQaRr9MHpGMV1ABVUNLdmfbI57Zip1HUUqU561RGhlX/BXghv9BLknFCstZRLDkFfHn
         SbKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798621838; x=1799226638;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WS4iHudFxFU7yZrWXO/DANzGzMqDqIYiF4SSklJgvYA=;
        b=kytGexmlQRYZzBtOjcKhhiknkXcYimdHfdOK2lzJB5sohpfCT5rFAioDP34Lw/EHYA
         7linZsQVKVu27RYqMZLe25tV58V67zKmoEmpprp2Bmk2LAVGweyO63EFptSMkv3ZREM9
         KZABuZs30rqlATru88tv2XQCKgffzXeev+rAnY6hohKCTc764UPNrvtOLhlfJ5faxKtR
         8/zejVYMVsCnIyLYnYj16q2vXRRIjCVmjM1HxcSoqJdY3O2ScglaNqtj4ekixAzcCXKg
         yprNdU/OyBHoNOBHWXweF/gQD8FT+jPsMFDMcbS+tQe3fEtxIR+3MWcI/8vnWWpjRI3w
         yalg==
X-Forwarded-Encrypted: i=1; AL+hErHniyFZ2b//zw2RTJTe3JRZYTKZesp+PlKikC0kBogXCBVQTdRsMVCA97AqjnVuWWzN/vY=@lists.linux.dev
X-Gm-Message-State: AB4q+uFjGxKZ5NUBkkfur9tdoyGvlJIqFmkz7pP45tDb+6KyNoWVmGp2
	QehqlIH3WzAlXNfVC+l57zYNe1f2zJ77TX0MIn5lATsjJiGYJuYM3faolu0cqElzkXd8hVJYMXq
	oSBs8qXdQxosVSZYcYKhE3qgna/mS5zILpa6xrhYnwpjfQt4Mw7PW/HY=
X-Gm-Gg: AZFdTZcKZxhmPxMIFXn0yrAjJs9Hhk6ttM0bCDQxlIYqE2x7UI0rIp23KQbgYlJpTF0
	MVT8ublhppZ+vaLMcOiWHVt/0eK/lhJsEFmKajNAeXNiARn1ErndQKznkqbWpyw6Vsf6/rCny44
	1IDTuuMDj5ZSiwO82ca3hxGF0fzHduvopMAUSyOYWcRAHrU/JsKWHBn/dluix8w+TVrKXKl+OyB
	i4lis5IAmT0L3iCRuyJfUbgzFQOv+YNpYbOKL5P/U5aKZRHZ4Gn6Rn0/p42kq3DeKXzjEaUb6/p
	w8fJuPY+5gP9850rO//OkkpHqTcDkXHb+C60HcKmBiJB+LVAZhKcf7ak0xnrljM8HhXWI04k/vu
	Peye+3tyo8XgSVDja0CJ/amUC+9w31TPmz5wiLxiSOFd+5nkaQ5/17LotgnSGDoxCGPr8YwqYSI
	qRQLxrwF6c1NKpqQ==
X-Received: by 2002:a17:902:e891:b0:2e8:4040:792b with SMTP id d9443c01a7336-2f7722c8b5amr202043665ad.22.1798621837727;
        Wed, 30 Dec 2026 01:10:37 -0800 (PST)
X-Received: by 2002:a17:902:e891:b0:2e8:4040:792b with SMTP id d9443c01a7336-2f7722c8b5amr202043345ad.22.1798621837242;
        Wed, 30 Dec 2026 01:10:37 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f71c35eb42sm207331365ad.38.2026.12.30.01.10.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:10:36 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 14:39:49 +0530
Subject: [PATCH v11 7/8] mfd: qcom-pm8008: Tolerate missing interrupt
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
Message-Id: <20261230-pm8010_i2c_support-v11-7-39427d57d98d@oss.qualcomm.com>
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
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Burke Cates <burke.cates@gmail.com>,
        Christian Cortner <ccortner@gmail.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
        Adine Vikash <hello@adinetech.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798621793; l=4691;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=0NgYdDdhD1MEXzSohjfP03Oi4TQ/jM3cFEsjd3Jn7Gw=;
 b=1ZyxSrxIzB665L6fMEVwsOnGDrM22xi0GfehpKbfLJpXp16D1AMEXRt24RTilwJDrT+NOa4nh
 dzrc+NSgBkQDLktI9lh4AIf8Xx5gQr6Y7IFyV+MzyAKPk94+hyYcuQ0
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-GUID: 5QKpB4MSrTvmkebPGyBGAcd0pDfJglGq
X-Proofpoint-ORIG-GUID: 5QKpB4MSrTvmkebPGyBGAcd0pDfJglGq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfXxzbs9QY5TjPT
 BibSd2FAPy5OR/U1EAyFcl/YTcZ49HkR+qvy+q/Mhco6CQXHmhiRpnj5ynFe9XjDmbTZgDTZJBU
 qFQmuwURlbv+rBp5wuOTY6PC1az/4Uw=
X-Authority-Analysis: v=2.4 cv=I+/w19gg c=1 sm=1 tr=0 ts=6b34ca8e cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=BGDOunw4AAAA:8 a=lbcZtXRpr0qBkvjFNboA:9
 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22 a=Qvf6fRXNrUag_2cH1x3C:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfX8FzFi/pfqOE1
 STWZAS+zht57m6qytp28WERyOXhc/NI+4qZBqppkkuNKeYzb+vaUX0X6k2EAyize0J4mtaO3CHm
 sGa6QeDA0KgfxqCS45GmdUTq7ih5p8e0zwt+zNKAUs37hK91zaSaOp6otXIR7BtuU4ljDWwlKvX
 A7A/Ubkpi3cpTH/hSy+MEeWQcL4UiMzo4Dju9CQS3RB+hNfay7MNA2f2UEoQ/a7tzSEymetHVe/
 YSmafyNwoxPa3+JMAfNOc7T0ekg8xkEAibLwGECYqAMndNdY9TPrUTuCvHZAoBEOFyRijEbZTvx
 lWL2JNZUbAb8VraPqCJ9UQk2Waur76hMbgILLF4Hx3PzhkEkZIUaO24OY4ftbDbqg9ww/sVRZOx
 N1N9oNuyK2pHe7yPZ8kHpEydMZWnhQMlaLK8+hnzNPh2aIZ6NiVXvGrMLrklGE37UAs45/VmEP5
 MmWEg/jCHnS3pzOaYzw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0 phishscore=0
 lowpriorityscore=0 impostorscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300034

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

PM8010 is often wired up with the interrupt pin tied to ground. Only
register the IRQ infrastructure if we have a parent irq.

When there is no parent IRQ, also skip adding the qpnp-temp-alarm MFD
cell and its IRQ resource, since that cell depends on the IRQ domain
created by pm8008_irq_config().

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Co-developed-by: Dhruvin Rajpura <drajpura@qti.qualcomm.com>
Signed-off-by: Dhruvin Rajpura <drajpura@qti.qualcomm.com>
Tested-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com> # Glymur CRD
Tested-by: Burke Cates <burke.cates@gmail.com> # ASUS Zenbook A16 (UX3607OA)
Tested-by: Christian Cortner <ccortner@gmail.com> # Asus Zenbook A16 (UX3607OA)
Co-developed-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Reviewed-by: Adine Vikash <hello@adinetech.com>
Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
---
 drivers/mfd/qcom-pm8008.c | 82 ++++++++++++++++++++++++++++++++++-------------
 1 file changed, 60 insertions(+), 22 deletions(-)

diff --git a/drivers/mfd/qcom-pm8008.c b/drivers/mfd/qcom-pm8008.c
index e127b6fce849..968af642a934 100644
--- a/drivers/mfd/qcom-pm8008.c
+++ b/drivers/mfd/qcom-pm8008.c
@@ -208,6 +208,14 @@ static const struct mfd_cell pm8010_cells[] = {
 	MFD_CELL_RES("qpnp-temp-alarm", pm8008_temp_res),
 };
 
+static const struct mfd_cell pm8008_no_irq_cells[] = {
+	MFD_CELL_NAME("pm8008-regulator"),
+};
+
+static const struct mfd_cell pm8010_no_irq_cells[] = {
+	MFD_CELL_NAME("pm8010-regulator"),
+};
+
 static void devm_irq_domain_fwnode_release(void *data)
 {
 	struct fwnode_handle *fwnode = data;
@@ -215,20 +223,51 @@ static void devm_irq_domain_fwnode_release(void *data)
 	irq_domain_free_fwnode(fwnode);
 }
 
+static int pm8008_irq_config(struct device *dev, int irq, struct regmap *regmap,
+			     const struct regmap_irq_chip *irq_chip_desc,
+			     struct regmap_irq_chip_data **irq_data)
+{
+	struct fwnode_handle *fwnode;
+	char *name;
+	int ret;
+
+	name = devm_kasprintf(dev, GFP_KERNEL, "%pOF-internal", dev->of_node);
+	if (!name)
+		return -ENOMEM;
+
+	name = strreplace(name, '/', ':');
+
+	fwnode = irq_domain_alloc_named_fwnode(name);
+	if (!fwnode)
+		return -ENOMEM;
+
+	ret = devm_add_action_or_reset(dev, devm_irq_domain_fwnode_release, fwnode);
+	if (ret)
+		return ret;
+
+	ret = devm_regmap_add_irq_chip_fwnode(dev, fwnode, regmap, irq,
+					      IRQF_SHARED, 0, irq_chip_desc,
+					      irq_data);
+	if (ret) {
+		dev_err(dev, "failed to add IRQ chip: %d\n", ret);
+		return ret;
+	}
+
+	return 0;
+}
+
 static int pm8008_probe(struct i2c_client *client)
 {
-	struct regmap_irq_chip_data *irq_data;
+	struct regmap_irq_chip_data *irq_data = NULL;
 	const struct regmap_irq_chip *irq_chip_desc;
 	struct device *dev = &client->dev;
 	const struct mfd_cell *mfd_cells;
 	struct regmap *regmap, *regmap2;
-	struct fwnode_handle *fwnode;
 	struct i2c_client *dummy;
 	struct gpio_desc *reset;
 	unsigned long pmic_type;
 	const void *match_data;
 	int num_mfd_cells;
-	char *name;
 	int ret;
 
 	match_data = of_device_get_match_data(dev);
@@ -255,6 +294,19 @@ static int pm8008_probe(struct i2c_client *client)
 		return -EINVAL;
 	}
 
+	if (!client->irq) {
+		switch (pmic_type) {
+		case TYPE_PM8008:
+			mfd_cells = pm8008_no_irq_cells;
+			num_mfd_cells = ARRAY_SIZE(pm8008_no_irq_cells);
+			break;
+		case TYPE_PM8010:
+			mfd_cells = pm8010_no_irq_cells;
+			num_mfd_cells = ARRAY_SIZE(pm8010_no_irq_cells);
+			break;
+		}
+	}
+
 	dummy = devm_i2c_new_dummy_device(dev, client->adapter, client->addr + 1);
 	if (IS_ERR(dummy)) {
 		ret = PTR_ERR(dummy);
@@ -285,25 +337,11 @@ static int pm8008_probe(struct i2c_client *client)
 	 */
 	usleep_range(1000, 2000);
 
-	name = devm_kasprintf(dev, GFP_KERNEL, "%pOF-internal", dev->of_node);
-	if (!name)
-		return -ENOMEM;
-
-	name = strreplace(name, '/', ':');
-
-	fwnode = irq_domain_alloc_named_fwnode(name);
-	if (!fwnode)
-		return -ENOMEM;
-
-	ret = devm_add_action_or_reset(dev, devm_irq_domain_fwnode_release, fwnode);
-	if (ret)
-		return ret;
-
-	ret = devm_regmap_add_irq_chip_fwnode(dev, fwnode, regmap, client->irq,
-				IRQF_SHARED, 0, irq_chip_desc, &irq_data);
-	if (ret) {
-		dev_err(dev, "failed to add IRQ chip: %d\n", ret);
-		return ret;
+	if (client->irq) {
+		ret = pm8008_irq_config(dev, client->irq, regmap, irq_chip_desc,
+					&irq_data);
+		if (ret)
+			return ret;
 	}
 
 	return devm_mfd_add_devices(dev, PLATFORM_DEVID_AUTO, mfd_cells,

-- 
2.43.0

