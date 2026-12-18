Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594291;
	b=G7nO+iQMhFupLEi9iQTbCi97TWfow8Ot0u9o0Kfh4DieaDIXjUfuqocBeRakHad1W3Jg
	 ikhDjiMv3421OKbS9gtr3BQ9wYbvL3Tq2O65XTg06kWKHD4XTXr4WgsIMwX498AtBJrbR
	 H25ICcqlfZw0AF7n1isWsmdxDN2dj10/9TH33V6W/pub5qu5EmMkFaJgQ5dqITM1pxJMW
	 yITBzfQk+yF1yxmrvEyCZshIbnFIRdJDGPOtbt0lGaZicslsO5nsTmUA1Q7qoHKfYpO8K
	 JW2R8GDZVdq4A1skpyU6mIwfkE5OSS6BNvuBxprBA8UBvklihrqnwaiNIygxcCFLZgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594291;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MEUNnepu7On2EVOvKN1c0RDh8FvomX8zt/nprv5y/vg=;
	b=hukNAEefq+68xHR2tmLQ20wOUZNC2bE6LnHNVlV3BQm1yO5XFbeVnC3M8EApf23txLHM
	 TZ/URTD6Kec+R21f0y4ZS5tYvfqpQ9C9nnD4GqYGqXZviRi1mfog0LYRyNE7hHTgNDL4a
	 XOvUCYQ5myRlRBW6ZaiV94znU9ei+KYdLLrm+np/fF2DZe/ONowsTaYtGJVkG4JYwtEu/
	 wKRyglzYMgXAR9bvjt2Kx+7v2uuGwvBM3uo1ouJmLPNb/9FFuFYgfLOHzT1P7+kbbBqJ6
	 o/UGF2cSI37idwj5Wb9WE4apKCT/mTxV7IJK0hNbcEfjr07CoUaVQwM8EoRd3z9RzAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n5WGRpu9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AG0nkocT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86BB2606A33E
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 11:44:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86BB2606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n5WGRpu9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AG0nkocT
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg3nY2620342
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 11:44:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MEUNnepu7On2EVOvKN1c0RDh8FvomX8zt/nprv5y/vg=; b=n5WGRpu9870ul7vO
	cQuobGLzv/fhVTK1E+znz7K3BSSkDLyuNpAae2gIC16iv2qcCHC0uBtn9/yTQDK4
	8tkEXozmCsfT73KtivPq3MaG5GZNALAFkd5aZNEWGgQgrfJZdbzxTXU/Pza8QPIp
	xu3Pg/aicIO9AsMLX6m/gfwcsF7aoM7pCF+Q6HP/L5ifTGteL/jU52+88A4bK0Ii
	J+n5+tJ1EEpqNUwhG5nTTXnLuRowC0RJKr/tX7ycnI6pNcQFIezEdbFYdpSxcVso
	za5RLVIFQ5+x4aD8/lL15LzbPSq2Q3Qd6M18DtWJJouvvZ9S4M0C09FdRh2MO4ww
	3QPVNg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7abger-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 11:44:49 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b7f8421792so1417234a91.2
        for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 03:44:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594288; x=1798199088; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MEUNnepu7On2EVOvKN1c0RDh8FvomX8zt/nprv5y/vg=;
        b=AG0nkocTWkiO4USQ+1NQ5RpC7CFWcSVcQPXKLHhG+hXRMphotRF3u6t4mbSPqNb5s5
         Yotdb9Y/RMSuINx/nW/UjV2ou00ohEa/k7rZwP+Ud7tH9UVmG7uQ2nBJjdsLW6RM9uaX
         NDyhbuFIDGdoN7WLuqOfEwu8YP38KKVE6Q4LiaECl2+JGG3gwljSESPKQBHakYmRLP/B
         +mpx5Oop/n3nBIx2C78XAshvnzrLOtKDIreftOnhzss/s3NYJ42rMIeCKxmg7FxSoTJW
         E90uJuqYRD3wn16rKJby72iV8YOqXshJyS35uInGTsHe5QWfqr32OMQBC9pcRHq3MUvh
         6LbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594288; x=1798199088;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MEUNnepu7On2EVOvKN1c0RDh8FvomX8zt/nprv5y/vg=;
        b=sQTncH2b89/R51N2W+ePy6JuHdAArROonskWQgDiK/eCTA94BiOmyViBAmU/exa4dl
         BVhyS/8+E1gnV2gRWUnlgLuNn2VoFQBDACEfYctSTXg+3AHGlRUVNrzdsj+ylMjzDs8v
         +qqEeT/J5FvJ7NaU7YepsrwfwiQrmhMN66vaHqoG5yjRzP/cSA2+QFZftJHS2eRZZxY+
         2nuQPUHOLWnEDlyDqL4lY6nIqgWt5iuZgUXsChnN0zcrHJyn88PwTY8epF5ufdDw9RIw
         Nq0rG6bY4fMiLPkcKonwVHTUnox0mUOvYV0xeJD28JhTBiIsyRrlUnTJo72+Fy0sqghc
         njiA==
X-Forwarded-Encrypted: i=1; AL+hErGHXWbtzOnnyBqJHbtDCJOTON+E45HDo4mS6uKwSTnORDh48LtSv9w6eFxomL1vM83dN7w=@lists.linux.dev
X-Gm-Message-State: AB4q+uHB6u1y30T6vC/PqVLyXjsLn+FhEyWhw18cHXAsUGXbithHlc1G
	6UXysF/qyO6pIJhkjEAXlT4zGJHkQEYfzD2wOaEgPNdnDAMSyvZnJnC+yrJsY9liR41ZAvS8FBZ
	q3R9JzQeFCszYAKCoPuj08OWoKMjH6G12ozBzMKDnaH27STLDr/i6ipa+FSFt/6Q=
X-Gm-Gg: AZFdTZew4WBVqerbJgErsvL/jJ+4QX+cJ+ekPrmdjtCrq8UGO5ZTRCVZToxJUdKrmdA
	IvfVNluqNAxPiNcP8gAR3STrzXjEKhhexauP3gWAel8cGN9J0uLHaz2uzMQ9OtR2ipp8S+9kn2I
	lwYyTn3uDipan2+DvcUKsn6MLVIa+Hij1Ox+82SF50B71JGLBuctBf4+FR2Xy8rRpD0OlT3oZxe
	Wffn/5JGBz+EJnuawTsdSMlAJxUeqYyuNPm5DEHm0bdukXh2Zk9jIUkzQ4h/um4TgwMk8C6LX58
	UeIif9lMc8QIsrxwO2B5eJ7U4YqnuTRUg2xbe8hEcxMIykd1c5HdOQpZSc0pFLKTWgatPbBiwEX
	OcY+y5lCbW2O8teAf/FL+pPfyg9gAh5MZShzpA70CCUuz2fUQaD/sUaXQswz+r0De7gYNB1Ddfl
	XXlqFyJ5JVyigIHA==
X-Received: by 2002:a17:90b:2681:b0:3b5:c68f:3325 with SMTP id 98e67ed59e1d1-3b9702ee624mr4074994a91.61.1797594288253;
        Fri, 18 Dec 2026 03:44:48 -0800 (PST)
X-Received: by 2002:a17:90b:2681:b0:3b5:c68f:3325 with SMTP id 98e67ed59e1d1-3b9702ee624mr4074956a91.61.1797594287382;
        Fri, 18 Dec 2026 03:44:47 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b95ed7sm22102515a91.6.2026.12.18.03.44.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:44:47 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 17:14:06 +0530
Subject: [PATCH v9 7/7] mfd: qcom-pm8008: Tolerate missing interrupt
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
Message-Id: <20261218-pm8010_i2c_support-v9-7-d2559081e265@oss.qualcomm.com>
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
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Burke Cates <burke.cates@gmail.com>,
        Christian Cortner <ccortner@gmail.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797594247; l=4642;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=bzuras7slVysESv2t+Dvtqwt02xmmwE+qu9M3jJa0No=;
 b=Kombc1ceJkbFRWYaM+8JaJcIgRTrzfwebNoicRYat5EPAAE4+0WVldqMfVbnHTQ5VGlDfGVIy
 aZzLrMMABhcBiLVAqQBFDB6Tri6TQaSkxpqzcL4198/3NxTVDCADI4q
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b251cb1 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=lbcZtXRpr0qBkvjFNboA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX/xvlyaVjzuwF
 JF84TWocIaRU0pWkVQGHCu1SqyNSUyugkHiNhrb0rv1CbSC1eBwR6L2I1OnIRY6UVPeFmHaDLew
 NnKn5IMxOO4oE6JkCeYNzD6xO43K0y8=
X-Proofpoint-GUID: zDtieWu6ZMmLOIW6Fext7ttWmn8DWP80
X-Proofpoint-ORIG-GUID: zDtieWu6ZMmLOIW6Fext7ttWmn8DWP80
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX6UuWLXIP7ju8
 lF7l3LhRUbmhaGEsElZT9otIOyaSVOdfwOqiYoNREowqymHHZ013fIoD/CBG3/qu15uKck0VJE3
 Bw08omckBiZD05GOaeain8xTa2a9v6ybmh/PgQee99mDUfeK4oSwbqmJD7lkyCS1eD7I8JcMSr6
 YpRzTPmOYrIRvkFs7XJf/rHhYzyD1nhXMwGcP3rWkajujcP5BoHD+UnhWjTS3VY12pEMek014RV
 Mi0PUQf1Zv/aaXkiSsCHmJvRFr3Vll1XY1XltQqyQsWU6V++MFtoIF+r0Oi82qtDMk+iW7CPipu
 JDxff7C4Cf26YPztgiyL4y1F9CpHCEWKs3S0ZmaYf2FI+85M3P7AvEpjb0I0eaepFXesPqAwbRu
 tAgLnAa8/km3+DzLAGtb8JdNDc7fM7DB6YzfI0l+FA5fIuHAbrzxkYqvpwn56fZa0xSTiiF/pmL
 2zLdIXTMkP6/xEw1Y8g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180046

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

