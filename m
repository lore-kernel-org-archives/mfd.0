Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363485;
	b=FwEvWZUwAdoar9pmaWso+KqSVwjBFoPjnbHZSv8Rgieb/knYfjfGPHJ1ALAQFoHSu/rt
	 HbAI4KZnmR9VSnt1yR35SPmB2AzHbyKyxJjh8xrBislcDv3wbyLhUeXs9vE3SOiGrlPBg
	 /qeFvdSedJWviN71lIeB91pa73XKgIiLe0uN1dTFE12Co/SCQnOEsQQXqifXAxIsa6Oic
	 y5VNE1GWAHOpTMGq43vWJKpgnA4JHYriFqGZRLKtfBx/0EPnPZWHgQRLy96cM6aVyiVHI
	 0n03SkaBSjfiuNWQi2HnnLV4es2m6uiG+u7lGE7UpGyz5tbSXpY+kz4noPHGzbfY7Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363485;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ocAwe0f7bB/erQYy7hKBZSAQrR3c4eaXJsU+ofOBGG8=;
	b=LAlNGe2SfoLiP2gi7TfWT5z5aD8zP+visd0yEK3JBwxEzRzVEocIHGIjxVwPfXzfh9VI
	 uQbGL4Z2uGU56WFhWZZppSpRuuNp8XnN9Gx3IBGf3a7CD6SbcsHowR8/RuNFYWLqoQnsx
	 OsYqbKISdZRAPwRT2yiC+b0Os7m40lxWPk314oxgeV7F65oEwNTET3kNGysYsthI+3ekE
	 H4Y6HrS19Tiywb54rpIfvfGKIS8TIVbkl9DFR5VqmIcfQur7lOlcNrqBABb7H0rU+nFTa
	 mvBnJKGCUYCEUNkNZryL4CYF+2IWgJ/BzAnZMG2iEtXPK+aj+usUK4MM5RrRRGjdgXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NKTzDQWw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q9eA25Rf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E413606A32F
	for <mfd@lists.linux.dev>; Fri,  4 Dec 2026 05:51:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E413606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NKTzDQWw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q9eA25Rf
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45HrRJ1688308
	for <mfd@lists.linux.dev>; Fri, 4 Dec 2026 05:51:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ocAwe0f7bB/erQYy7hKBZSAQrR3c4eaXJsU+ofOBGG8=; b=NKTzDQWwBIV4Gk9p
	8X6ge+oXJyMCwVe+KFOiNRZhX0+Rm9IHfDtEFd9BLiLYdbIEQjvtrQ8zt1JgHZS5
	9frKxAM2pi8R3JjtwNYR2IDk+4jYP7E3evLL+2vUYUUIjmmXV3GIPp6Wbgl+DKka
	RQVXiZzZNv+FhXVtLr3Io/GpoxrMX4ItraXDe6EgNMFmzGPDSsKs5T6OLeTBT8YH
	jnlo77vJtMKzVH0ieukEgjj8N2ee0T4bOEPBE3L/UokC8PewFyTnouRsiz5G6QBr
	R7zX/lCn3lDptoho5GHDJENRSImysD4iaKXZuR2HTNWMoNfbVpXN/PjCYvevde0W
	bUlG0w==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7xr3ej-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Fri, 04 Dec 2026 05:51:24 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b41f4ca1bfso499678a91.1
        for <mfd@lists.linux.dev>; Thu, 03 Dec 2026 21:51:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796363483; x=1796968283; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ocAwe0f7bB/erQYy7hKBZSAQrR3c4eaXJsU+ofOBGG8=;
        b=Q9eA25RfzW5n9S0HTWPDHDs2kIssQHFjPsiYXTXfVySb1/iSRgrV1b75XAnH8pN0tz
         uLR0ijpux7vMnJZNs3F9gQn11Y+pnOagAOmCoeLoTNwgMn17qoVkG2oYThWqAdFdWTuS
         BGQN6feiK9iPsDeFMJVuXoZVx/rWNJQRJdVXc8DXzHXCw06m3wuMAlR50wlZG+wyDGiS
         RfRbUCtJpYnD3CUinhSoAW5ButHtIxHdKSxLdyVlE/fBSw0e7pstuxJE5igmypjemsLB
         6gB4gduLUVR8uJLbXnCQHgxZr4qdo8VIb/9N2B2uQIc1+ipYkDa6VbMNn9+55y7zbUr8
         Un4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363483; x=1796968283;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ocAwe0f7bB/erQYy7hKBZSAQrR3c4eaXJsU+ofOBGG8=;
        b=l9Vrt/B4jgIrcOP8BTt5PAOPVrkxkfDssrNSqtTwiVLwtW4Q1o+xgjBFm1MkOQFbBr
         tFpbWewBw+ERIC8BLJz/94noIdD5EeItAz/4JV6Hvq1VI+4ST+wxbbS3DLdPH0LkRT/r
         mTZ9zrczOtkzzJtoEZatQZZal1dCDihahvYE/xFo2cdcXbc/rZSdueBcvPuFMMouklNP
         GXXuCi9Pozm7axG9ldlWrxiwIYTstUSBxWpomz1MmVaErEhzQG5tyvptDa7VzkNXRfg5
         PE09ETJn6L3IN3aL7XfBfb48Op86R//mDCBdKWYI1ENrIE8AfjiaPMxBnqE0uxbGiEBo
         hAHw==
X-Forwarded-Encrypted: i=1; AL+hErHf7FiP+GPUuH1U1V40vMP90Ld7lEGvN2sLlWJzvdoRpdGmGNrhchuzyLEyZb9GQrLNfDI=@lists.linux.dev
X-Gm-Message-State: APuU4Z+ICNg8hHmOl6IueJ/Ah71KKf77vdtxDm8Mx91frUGYcESsp6mm
	iKpH+PhYwGbQlp5qn2O0JkmDRGB4FAR27KCoY5ojIebUgjem8mkglHry83Be9UrImGrXigrwtDA
	wvK4XX906buKdVQqdtIR3hQos696Lu2wV/n/6maP9y9tJIO2Nrcfzkfs=
X-Gm-Gg: AZFdTZdsNF3ML6M4L1M8oUIa7SKWhaphQF0Pnvi44aw1CaL46LyOs8D6vMzPj0TgMjx
	LB/xqhBPAnErK7RW4CdLafp5PfP6tV3hG1Sqi6l/COP8a38stPq6M3nzfJb6IWX2wBi6D9iqUiU
	JjAH+gQQzl2FwpHbdKw1BoEvxOHmFdDAEtU1iLRv8Id75gkKtd5wYe9myzbCQNVGoYIIlBwExxu
	49PlOP4SDuwXP/WZEjWcw9ER6pdq9+obhTLjyfzCt+x392VHJWbtjrNMLNer33ZJYW163pyy9wM
	LxywR/1pXyxSSgKfwxUegB/Ks3UD1ZN15ZK+KXs5MLday054/ZezzZ6N72JEgb55Rzz0ZFDDWRX
	bLNQ4f32gBm/YCzjTGPgEeq43o0UPZ1y9GTnahwDiOZisER2E+griPAF40qL0CeIlhvPA
X-Received: by 2002:a17:90b:2812:b0:3b4:e3e:647 with SMTP id 98e67ed59e1d1-3b5e047e6d0mr840664a91.0.1796363483150;
        Thu, 03 Dec 2026 21:51:23 -0800 (PST)
X-Received: by 2002:a17:90b:2812:b0:3b4:e3e:647 with SMTP id 98e67ed59e1d1-3b5e047e6d0mr840647a91.0.1796363482634;
        Thu, 03 Dec 2026 21:51:22 -0800 (PST)
Received: from [10.213.109.130] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843c25sm7584988a91.1.2026.12.03.21.51.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:51:22 -0800 (PST)
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 11:20:09 +0530
Subject: [PATCH v6 8/8] mfd: qcom-pm8008: Tolerate missing interrupt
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
Message-Id: <20261204-pm8010_i2c_support-v6-8-55c4146e1bd4@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796363431; l=4405;
 i=jishnu.prakash@oss.qualcomm.com; s=20251014; h=from:subject:message-id;
 bh=L++wvT1fD60jI5CFS/avdgYMqFT88xQgOaVCzynX6u4=;
 b=2nafdG0927IAT+g1SaEQWczbe/q8l8Sj4504vA8QbFaWndujNCIosN71Fn+ay+I9/+Yns+9Y3
 CxHPmYgqfFMBauVJdJjilWtlTJaVorxLBbsc/MPIljscKKnh9ACTFm+
X-Developer-Key: i=jishnu.prakash@oss.qualcomm.com; a=ed25519;
 pk=g89pXdLVwRjdTeQ+uX1QzvBO346E3hQAc1N7fcTXgmk=
X-Authority-Analysis: v=2.4 cv=Jv1kP84C c=1 sm=1 tr=0 ts=6b1254dc cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=lbcZtXRpr0qBkvjFNboA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: o-QlRcau_358wYSU_-v_b-LKFVVYH7zu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAyMyBTYWx0ZWRfX6B8vDJL/vtHN
 7oBjPDD0S4q3ao7w8Nalr1iPpyZb5yXrzaCP7A0RJD//xXTU9/8yvJOk+Mwg2SqBAHUlHU+buAE
 qKobspJAqiMgdRu8dkuSHRZmfPGxevv1NHGryIA53O+RqMCbSBxIz14YmJjDkoD7fcCw3RoZ8kQ
 +Al/bygDdoxm5CQbD21IdUdqj0EVENdxmQWx8x2R00ancUZIVT2d6ozGwIXX2OnXO2Ud/fiooOf
 WKG1yev2qbsA4DL62i5lEdal3OE26bEEfEXzEiAbSLfGISo13NirMYIkk8CdSYxt4++D8S2L8GT
 XHxz6Y0GjeF0w59SpBoaZYqgPOUy8cTb+n8FHJOIITsRGCa5hf5RkRJ9UaC0PtniaItQ8FNpWOQ
 zmV1qmC31rAZV9qxtkXwFiuK5n4rJlSRZe6+9KQYp2z0myIiS07QwcvMO6CQNptpe8HTRaq7I8T
 M31ZoPhxGEekaTyL3iQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAyMyBTYWx0ZWRfX5MYeGSez0aEQ
 gDA98i1IX1c56cxk0l9Eyy1zjAE3nPrMZWdfZ/8jjaTsqaSGwUidUFtBKnfdBqn2BSpezBLfE7i
 039G87LInGeO1Me3dXt4IqrYlgw2q/8=
X-Proofpoint-GUID: o-QlRcau_358wYSU_-v_b-LKFVVYH7zu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040023

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

PM8010 is often wired up with the interrupt pin tied to ground. Only
register the IRQ infrastructure if we have a parent irq.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Co-developed-by: Dhruvin Rajpura <drajpura@qti.qualcomm.com>
Signed-off-by: Dhruvin Rajpura <drajpura@qti.qualcomm.com>
Tested-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com> # Glymur CRD
Tested-by: Burke Cates <burke.cates@gmail.com> # ASUS Zenbook A16 (UX3607OA)
Tested-by: Christian Cortner <ccortner@gmail.com> # Asus Zenbook A16 (UX3607OA)
Co-developed-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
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

