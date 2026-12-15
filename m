Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343185;
	b=0aziuR0Q6NrfpbGHTzehjZLK9iab87p9TT1Nj+iWhDlibr6OEKpD6XEYEeLaeRVf6DPI
	 MzrV8QUv88w/2mAiHtJa5f1+ckl1NS2kfdwo5d2+tk07gSEjJ6fh3KRUQmy4EN+1ZRbxt
	 dMTUYdx21h4JiOjcoENgxiI3oD9yu0Yo9Y3GmkNWAkUbB6PZYpsW9zg7HW9iVcAnhRY4P
	 8q95xcC9vyUNlgONDdQEASTq8eEnaUZnilQGefK+I6v9KBLzlbV+td1sbaHv32UE9dRvB
	 yrDUP7Z87sG9xHHqYqnA9kv28Cl9mGFnv4G7o8FfqNRLtcUkslh+M7j2Ep7AlHwodag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343185;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=MEUNnepu7On2EVOvKN1c0RDh8FvomX8zt/nprv5y/vg=;
	b=cXC9/nG2Qd1R6Nd8vU9MuM9GkWN41lzdTIhvv+EreLx7CPaXi3V4Ndup9JiHHtSlsSQY
	 Ph0WqjNAKb7W3xHd7rw+Bm98u3h4O6RTxNkpJyVGfVQoTYy0f2z2BOCPA1ePZ5p0WVmAG
	 ZB+1qxaDO/YxZADJ9aFG8GRMkp8RONwTFoi4fA7rAD1aKrmesYMPayVGusg6HDxI6ZRUm
	 Ymof2uYq8/6xCAY56SwMZU9h1WSklXnkfGwBHrh8VQ+pdA7qVeGmVrDxt9W4nnHGpOTzk
	 Sv9y9Q/1z2x98ElxPsrDjunfebYuhu97u1adpB17Gmxp4zF7AFYCXkTAgZQRR/nM/0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="HctU4X/q";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ELvXC5dg;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5589F606A321
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 13:59:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5589F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HctU4X/q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ELvXC5dg
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1ZGm1263495
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 13:59:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MEUNnepu7On2EVOvKN1c0RDh8FvomX8zt/nprv5y/vg=; b=HctU4X/qHQox4zgJ
	0fk8+1xtlpFM62wSbbaVm0l9k32a0vNT1tXEGZEFzlGK2GoXpy3Y9yjRQKdPgK5p
	hznsh6oKBps2USDUSKsx/Qnh1KaYbGOMqA9mzzyAepNm0FDTCsvWq1MSrFUGXjgW
	7KcZ0TUG227xvNQ18OexzJFgPxeXBXxh6+J+YkvHaZqf+3K0fzbxBNcFF2DoxnSp
	azzPX5+abY4RKUMd2Il6zEF5CCT2TF4aFVOceuD0qG3luPZYO7Qj0Rh2htYyex+W
	KZjrEtNu2wNgCCrkX1YlqEhYcX+2hzcTAdOdxWkQVdf77PM+QfXnEt5dA0sFBCzu
	H5fTSg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf34pm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 13:59:44 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4139b7abcso746927a91.3
        for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 05:59:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797343184; x=1797947984; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MEUNnepu7On2EVOvKN1c0RDh8FvomX8zt/nprv5y/vg=;
        b=ELvXC5dgLsK/pjN1TvRKcCsZLNRJmwdNIjpmoOew6kgjM47G33nEH2amKTBlkKCX96
         egms4ihmusfA020mYE5ReeORXC+ALNQb1GcOKPdW34m9vkYAA0FlEVdeWoREAKtleygC
         rRJzoUHCkuo6//VqTTtm0o1E2mC9zAyW7vtzOdnaUrUhiEMDAV/3Dtd4Vfth6dTaNuMI
         SOsBOeHZd/9IPp/9SMYutwyQ1q5cg3ruYmEzyHuFL9KcktAOO5WFYXQxOP/rIekk9PsD
         3VldMXon09YBTwIH/McDQ3Pcsb+mecyHYAYT98Mmso/tuIDi2W/G7SkMSE81b5QbNixC
         U8Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343184; x=1797947984;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MEUNnepu7On2EVOvKN1c0RDh8FvomX8zt/nprv5y/vg=;
        b=el4ULn0uVp5EsK9iYbifd578Gg/VRBjwvKa9efIHkyrCGn4WJf1ex8MTb9127JvTWU
         a0qQQszNhLHvi8ndwpOdgoKbN6mMdtS4tWy/zHj2AGDp6BhlZJs6Oi76uu8J6PEMi3tB
         WxVp3f7I3xY2UuYEr9It9iiIzWNs2glXiqMVqhVQzp0a7rgunm3Dxsap5HHhayEdpdIL
         thwjqWEc1y174EWFRQqmzcR0UEzC/OPDS2tCYhiVaFZc5GU9ny7K3U2e80p5PiEud8wc
         xI8zxI1zNdvm0ednXR7gtlCdop1tRslFga0zkF7iXRXPwnCJFNsLrP7iAGX3ycCAe3mU
         A0YA==
X-Forwarded-Encrypted: i=1; AL+hErH8bFqZ6Fhgen8fZuLES12dV+omWI67P34kC9iD9XYKZvfFjxnCLYFRbB5ZcDfpViInyGc=@lists.linux.dev
X-Gm-Message-State: AB4q+uFu8otTLZEBlV3xkR5b5i6jRcXObEUgdfzzuUJxItTF8PzSFYs5
	cXc75V0cJULmnhryLoGnWWLpcGwv7i83pdQusNiYFilVauchEsETQzn3wZlh7ConAseaPT59Tsh
	Y6XhBJAIdBEpzFEAtg5hjhqQVYlbs53OHU6+94/A8TKIuX8vp3GQ688Q=
X-Gm-Gg: AZFdTZe9UNL7rGPevcbe59huMYlh3WCuYXaKvuJ31IUc2UC+lsmfm8MvLzDlR+UFC2i
	4hhWSRCu73sSkV1sP6e8z+C01Ce28gytsb3f+9C3KP27KtgOnRCZJttJBwmvQNi0oSPNcZWs0Ey
	z2VhMhxeTS8fO8I7ifhKVnORmh5HQVHZ7FDoysU+N9TM8AN+OjMACdWkUDAOrxb65qNBh07ApVg
	Tc316eS26gNDx5mlWjZpcKrDYs8sF9elxF61bz7N7Aq5CtRvr603GDKBYgXHP8fDsPQ78ftB+zO
	Lk80okCQ3QIKIFMxhpcEj6b1SInd7gktCIgwVHJKmR0W9ba1e5RZukKM9Uq+y7pNXEkEgec3k9f
	CoVbpAjdWEZDw86IBs3XocBZxoxEQ1b6/NfUZBMuF1hOkSBH/CMYjhGCRycCd2jT4Xsqt5BUy9T
	fqEadiwtqS+m2r
X-Received: by 2002:a17:90b:4794:b0:3b4:f260:72de with SMTP id 98e67ed59e1d1-3b93141a189mr1548020a91.64.1797343183950;
        Tue, 15 Dec 2026 05:59:43 -0800 (PST)
X-Received: by 2002:a17:90b:4794:b0:3b4:f260:72de with SMTP id 98e67ed59e1d1-3b93141a189mr1547988a91.64.1797343183373;
        Tue, 15 Dec 2026 05:59:43 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbbe5esm4318857a91.16.2026.12.15.05.59.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:59:43 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:28:48 +0530
Subject: [PATCH v7 7/7] mfd: qcom-pm8008: Tolerate missing interrupt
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
Message-Id: <20261215-pm8010_i2c_support-v7-7-928aeadb71e7@oss.qualcomm.com>
References: <20261215-pm8010_i2c_support-v7-0-928aeadb71e7@oss.qualcomm.com>
In-Reply-To: <20261215-pm8010_i2c_support-v7-0-928aeadb71e7@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797343143; l=4642;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=bzuras7slVysESv2t+Dvtqwt02xmmwE+qu9M3jJa0No=;
 b=FkCsTbDU8T6YGdONn1oLNck+tCVIw7IAU5y0VFelsf/CsFhxCqhikwfCCiPbeW5aEga9QfP2W
 xs8CmIOJatZATmBAsdD/qHoRw4cw76yxtF5NQkI7vGsjOxKsDx3heWJ
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b2147d0 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=lbcZtXRpr0qBkvjFNboA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: 5VmVVOz9hDe6LWHLwSNenRRnx9F20CO7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX2JNIWXYWezQn
 0AzF/YTqp4EBex8s0FtjDCx2LJMUOm39nYqklNK0OVLv8/U8013csEv2vAuYCIXQJxP6z0r8/Am
 08+NojiyjHwdOL2uSqaaFEus99p0syL43W8JN2UdMITslWTtPRPn/rs+sQGqIfKb23hfNjGb2xv
 kpTufBhlYvKDzPmgDye7GmNVmcvtHcCqmyqNB5NVhYO+LJYtiLPm9+RmDzzdDydMDtn2pS0qi9Y
 WC59x+lyihKOmyrCusQtwYme8i+aEDoGaKwupoBFXZwzITY5aSX3N4u9Ld8RLZssQNDKgJeKbSC
 d1P7yGni8Iwlzy4jkkWodPXxtw8smHEbbmZ/RU4sVv4zSS6DdxPtdxJKQCAD35C4XPOpJ2s9eqV
 jfoPaU7530MykRpTw/MUj8cSvIcZMN9sjMGaMvzRfjrum9zneONKgAwHKcjZ6cgx1l2IwUljlwt
 sIQLvJWCEzdBhhLi6Nw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfXzEzEa6FUXKJh
 /6nd34HYAsCc22tsTw2pkxg/fC6EtsyBXOviUAT249TvuGQbic2PCS9XyUKqnnFfeC1xpdXI6N1
 sJtw3vt1m9uQWFGaHfr8QVWYN7vtZBQ=
X-Proofpoint-ORIG-GUID: 5VmVVOz9hDe6LWHLwSNenRRnx9F20CO7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150055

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

