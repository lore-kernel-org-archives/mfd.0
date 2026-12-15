Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345526;
	b=nDyucNEhh1bs6n5NSQPgtMYNiL0q7RztWS7vTEkgtm3D7SXzOgbaERfEHFiBXJ0WMxBo
	 R0Cc3yrEt+g4nT2pVakQQqauCMUa1wflUgGGNURwJIIRhSoaisDzYOJJYLTjpP5NC3OBQ
	 8IR0xOOSKVu3ua0RiFtnoJfA+2FcbtMXj+22ra0LTt6RQr5p1itTWwShro/Sjx2cJgm8l
	 Hpe3KPkViiY2ilXjd/MHrvrfEuMyr0NELKcLTU20+gIk/yu0KU7kmr01D+/PmO2ZEzLSD
	 S22dJYeDzctLbqRYbaPZya7DwrolyoCguYxkysqa8DlMzPIZGL9F2MSeRJurVmpVyLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345526;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MEUNnepu7On2EVOvKN1c0RDh8FvomX8zt/nprv5y/vg=;
	b=bp3qLjUqo6nQLOejPyhNp1Yh0RhREGW64YCSx66IF58aHyW2VhfTKuTEtkndwe8wsMOL
	 4q86W4Z015n3ThIWQqrsQXde5FkZdvnIvI74ieK8RnE9cd9nx2K6ecI3fKQ7g8oYZ6zkG
	 +iqAENyqR1yDlY53HkH0xgBKQLJ0hbSputQjw23tPWy+BCeQG7T+ELxCjzXNOD3BAjRHq
	 VbsGlkiDFN5KYN7RTGy2fueI74MupHqN5OsvNKu9agyZbQMzidS7W8KXnYdMowzBpjw39
	 8GcqyqYRCrJq8TAWRMIJleXywO4dYjCThJmkaeUPzglp/afwW2qfwVp13u0p++3TzSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NqpQW1sf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Q/991wPJ";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBB46606A321
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 14:38:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBB46606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NqpQW1sf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q/991wPJ
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1Uww065263
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 14:38:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MEUNnepu7On2EVOvKN1c0RDh8FvomX8zt/nprv5y/vg=; b=NqpQW1sf7Y8btwGO
	7sWN5JQ9ch2yIhJ/TzTDOA/NZvGE+0PZxSP9k+8a42LAhWxQn54qJg+htIUj4kvo
	c+mZrH/F4D8GHZb1u3F/lbDtl9+rutCM/3DI4MAuPegIZ+6B+cF74luzL7RRjAkl
	VB98ENAiYpJ+1pxs6r3fuUOwi8a1PNTZ6q7/h8uCs3dspgR9Q7c6ULU79wDZtTca
	Zn/0kGDMmkeJgwp+EDQ/wF1ZfbMcfBhS/CjpfHAsk15HerAIxTIKgTePbPHgGt4v
	ntN1LwwSB2G6kR/oegPJi9UWaHDR05j7AmVJvSr6ox6uc6LRrV/wDmfMPkhjP763
	28N3xQ==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd52s9t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 14:38:40 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8f04417d2a9so30293b3a.2
        for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 06:38:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797345520; x=1797950320; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MEUNnepu7On2EVOvKN1c0RDh8FvomX8zt/nprv5y/vg=;
        b=Q/991wPJrpCYrv+P4cNvCT98cgM/f4HNrarwzEWhE2zHPe1m1XbarZXb9W8fv0k6ie
         0kfFiFjPu4d2XqUUe6g8Z2l+8jn+J5oKo/OW7JwkSaDEEdsJcEbiiAJid+808Yb4/VQo
         nK5EL9DZbvoHNvwmhrfeqdYFpLjI9u06HXDz/M+CqxMWmk+3jKbkCd3vHObpTQj7Sj+o
         3AyyqSCHWLL66FUzSJpdWDBF45tbldmMxaAqTNuNe7S0APWMhpwxXXEgtucfkB5MkEfb
         QM9QpKvLsG3RS9Rz2fRoywBKCQwzJhoMuLdyOr84HRVYnXRIWAJTBP66jIjt/BCkmG8C
         +6/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797345520; x=1797950320;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MEUNnepu7On2EVOvKN1c0RDh8FvomX8zt/nprv5y/vg=;
        b=gu9noSLtml4r7kXTKYXM3ZWd2qwpyIv0Fe+a6scawlr3+LS+JIBBZbdNYwXchMHTcg
         Hhd2ePbiSGv0apj5r+neze6uSXmYFqMWOAshPhljkZXMr252CX6aZSL+sySqLZDXjZuu
         NcuvS5yM9pzW0ABHwYzwlw/T7ikx4LZAgCttbiLiVAlDLsbmhQJt7yX3kqTf71whZ+tX
         JvRK7b1zsCxR5iJEPyBJ3Xt5p3oKE8G4QXlS/U5/Jku6zktMppx0fJZwMpomCY28026r
         l/vMLtbCFiqxWSTTDBA2A4pfeuFMh0/ElYbTkI50Yyi1iTfcmjN1z6N6PNkwXhKZXKlk
         0wqg==
X-Forwarded-Encrypted: i=1; AL+hErEjd6YXXFIeyT96r38BQ9bsnoIXEV2DBSM6iuYyOFBXfaJCT13oYV5kmLKDMUX8Qocc0eM=@lists.linux.dev
X-Gm-Message-State: AB4q+uFWoaCV6Anu8a1IfyQu6HBwvOEFKBg6FTC023TTUXvXObvUdzHW
	jDto9K7W4143tBSJjBlt3dbiItpU7r5Ma5OH4NENSgfNtSUHL8UhKp5s0i79Wn+J3BIkjuGrdac
	+Sk4zIkkeOCXiFflsDYz7eeB4U4iCdsiVbJViYSecp4IbOuCW0YVFXEo=
X-Gm-Gg: AZFdTZdav3gAh/qn/g1IA/e1h1opHNJeWaGQ0G3NDojmI2m0NDmIB3jMQRQcN0av5Ac
	DV7btxWqkXfYHGXCkS5+R0IEQjFr0+oVX5OqAs9OAEdAtrITGjf8pwULfqGtcqmW8yZQ8dFRQjJ
	LwSvUEHhY5R+TdDqxaSMSpynvLUvFR9XasDTvD+tqe2t3K8C3CyFZKW6vpp5hfIwAbOH7ijZKeS
	vwLvN1uqGre5XOj+0gvOCFt1T8WfXpnnaw/KXjN6dGnhRJ5PCqgyJGwFw/lbegTQ0TLSV8t4PFZ
	etYujE8uiivv/bU4K+tEFEZX8bScViQvTjDTuivUQI1i7PhOfn41nTsrpSY56YaBmkfbX6wuj1M
	FWPiH/FBdzH0LP0ZXAOTdtg2OQQT8hSIaFAr6BzPkIZ7KhyU3B6nQ6VzvbmGlJEJkfpvy/r3RZb
	AZ7WUIlxjgPgjNnA==
X-Received: by 2002:a17:90a:ec8f:b0:3ad:ce34:f63c with SMTP id 98e67ed59e1d1-3b8ea002fb7mr7670217a91.30.1797345519761;
        Tue, 15 Dec 2026 06:38:39 -0800 (PST)
X-Received: by 2002:a17:90a:ec8f:b0:3ad:ce34:f63c with SMTP id 98e67ed59e1d1-3b8ea002fb7mr7670177a91.30.1797345519236;
        Tue, 15 Dec 2026 06:38:39 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b90bc98bsm15292878a91.0.2026.12.15.06.38.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:38:38 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:07:55 +0530
Subject: [PATCH v8 7/7] mfd: qcom-pm8008: Tolerate missing interrupt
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
Message-Id: <20261215-pm8010_i2c_support-v8-7-bcc15d4e5c75@oss.qualcomm.com>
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
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Burke Cates <burke.cates@gmail.com>,
        Christian Cortner <ccortner@gmail.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797345478; l=4642;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=bzuras7slVysESv2t+Dvtqwt02xmmwE+qu9M3jJa0No=;
 b=CroDZ4na4hUxO3BtX2z6N3u1j3vnEwLx+rmGpS9QAAD1SEiMnlSm/am1vb3hW/tHCRWV0CxFM
 YSR8/WJCLGuAiE/swwQP6wXKJw+NezFJRoSrwKG5JJyUext2U5oCbH4
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b2150f0 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=lbcZtXRpr0qBkvjFNboA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1OCBTYWx0ZWRfXweNtgDj4rOQ5
 f77u/NVPEiMx0s1Wc2mI1q9jy/tcg+PQqbejkj1AOm5VlA3KeitA4wVd9g27H/3tPeN8XKpu8D5
 x7x8nbN32EBwrD6DVZWBHAx5VTeiZV75bGVg+gm7YECx9mtWvnbeKV3Zhqy41WU6yJR7RF4Ci2B
 4pt00JLjiiR7beN1FuMb+u08dfeWPdnf1Vqsw0KeawVoN4dmVuftHqQkgRIGgseCkdyeEddu3+u
 YeQDcTIwMJRRcZ7yHzU1HCHaD5R7GSDcrX+Qe6se6n8pF47PzuBIlvXzmu3wnYLRkyxyGuln6pU
 TwiMsmq42Wu7mG/97KtAnF4rRaRPHoTQILX4jeI/Smkprc6WlZ+nimEHaZ6vGE4dm4sz+Rb37RE
 GDaI2afLtNcLjx+K77ISwhzRNQEXzfepstQ/caMlKd3RPW/qD/jJZ9VkdHKMf788hfIw5viJIY7
 ksU4jKePrp7EjIJds/w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1OCBTYWx0ZWRfXyeObfCRmY04a
 K3ujG325xl5gemCsek4CX01gEX/DzaI961wrNozjCdXFsR5qaHI8q4SgZKpPMU9/676SslKeJ3t
 NMikOwKKzy56ir1aJszzyLOTQ7NjSwg=
X-Proofpoint-ORIG-GUID: 7AuABKGOSzvWoOKlr0XnQS060k_n-zMx
X-Proofpoint-GUID: 7AuABKGOSzvWoOKlr0XnQS060k_n-zMx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150058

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

